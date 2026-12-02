//go:build windows

package main

import (
	"fmt"
	"math"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
)

// Plugin Options page: edits the .ini file of a plugin with switches and
// sliders. Everything is derived from the .ini itself, so a newly installed
// plugin is editable without any extra metadata:
//   - values 0/1 become a switch,
//   - "Range a..b" in the comment above a key (or "@range a b [step]") gives a
//     slider range; "N = meaning" lines give an enumerated 0..N slider,
//   - other numbers get a slider with a range guessed from the value,
//   - text values are shown read-only.

const (
	poText = iota
	poBool
	poInt
	poFloat
)

type poEntry struct {
	Section  string
	Key      string
	Value    string
	Orig     string
	Desc     string
	Kind     int
	Min, Max float64
	Step     float64
}

type poFile struct {
	Path    string
	Entries []*poEntry
	Deps    map[string]string // section -> plugin key in [Plugins] it depends on
	Err     string
}

type poSB struct{ TrackY, TrackH, ThumbY, ThumbH, Total, Visible int }

type poSliderGeom struct{ X, W int }

type pluginOptionsState struct {
	files                      map[string]*poFile
	sel                        string // SettingsPath of the selected plugin
	search                     string
	searchFocus                bool
	listScroll                 int
	scroll                     int
	listX, listY, listW, listH int
	optX, optY, optW, optH     int
	optTotal                   int
	drag                       *poEntry
	sb                         map[string]poSB
	sbDrag                     string
	sbOff                      int
	anchors                    map[string]int
	edit                       *poEntry
	editKey                    string
	editBuf                    string
	dragGeom                   poSliderGeom
	sliders                    map[string]poSliderGeom
	entryIndex                 map[string]*poEntry
	visible                    []*Plugin
}

var (
	poRangeRe = regexp.MustCompile(`(?i)range\s*:?\s*(-?\d+(?:\.\d+)?)\s*(?:\.\.|to|-|–)\s*(-?\d+(?:\.\d+)?)`)
	poAtRe    = regexp.MustCompile(`(?i)@range\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)(?:\s+(\d+(?:\.\d+)?))?`)
	poEnumRe  = regexp.MustCompile(`(?:^|[\s,(;])(\d+)\s*=\s*\S`)
)

func poParse(text string) ([]*poEntry, map[string]string) {
	var out []*poEntry
	deps := map[string]string{}
	section := ""
	var comment []string
	for _, raw := range strings.Split(strings.ReplaceAll(text, "\r\n", "\n"), "\n") {
		line := strings.TrimSpace(strings.TrimPrefix(raw, "\ufeff"))
		switch {
		case line == "":
			comment = comment[:0]
		case (line[0] == ';' || line[0] == '#') && strings.Contains(strings.ToLower(line), "@depends"):
			if i := strings.Index(strings.ToLower(line), "@depends"); i >= 0 {
				deps[strings.ToLower(section)] = strings.ToLower(strings.TrimSpace(line[i+8:]))
			}
		case line[0] == ';' || line[0] == '#':
			comment = append(comment, strings.TrimSpace(strings.TrimLeft(line, ";# ")))
		case line[0] == '[' && strings.Contains(line, "]"):
			section = line[1:strings.Index(line, "]")]
			comment = comment[:0]
		default:
			eq := strings.Index(line, "=")
			if eq <= 0 {
				comment = comment[:0]
				continue
			}
			key := strings.TrimSpace(line[:eq])
			val := strings.TrimSpace(line[eq+1:])
			if i := strings.Index(val, " ;"); i >= 0 {
				val = strings.TrimSpace(val[:i])
			}
			e := &poEntry{Section: section, Key: key, Value: val, Orig: val, Desc: strings.Join(comment, " ")}
			comment = comment[:0]
			poInfer(e)
			out = append(out, e)
		}
	}
	return out, deps
}

func poInfer(e *poEntry) {
	f, err := strconv.ParseFloat(e.Value, 64)
	if err != nil {
		e.Kind = poText
		return
	}
	isInt := !strings.ContainsAny(e.Value, ".eE")
	hasRange := false
	if m := poAtRe.FindStringSubmatch(e.Desc); m != nil {
		e.Min, _ = strconv.ParseFloat(m[1], 64)
		e.Max, _ = strconv.ParseFloat(m[2], 64)
		if m[3] != "" {
			e.Step, _ = strconv.ParseFloat(m[3], 64)
		}
		hasRange = true
	} else if m := poRangeRe.FindStringSubmatch(e.Desc); m != nil {
		e.Min, _ = strconv.ParseFloat(m[1], 64)
		e.Max, _ = strconv.ParseFloat(m[2], 64)
		hasRange = e.Max > e.Min
	}
	if !hasRange && isInt {
		maxN := -1
		for _, m := range poEnumRe.FindAllStringSubmatch(e.Desc, -1) {
			if n, err := strconv.Atoi(m[1]); err == nil && n > maxN && n < 1000 {
				maxN = n
			}
		}
		if maxN >= 1 {
			e.Min, e.Max = 0, float64(maxN)
			if f > e.Max {
				e.Max = f
			}
			hasRange = true
		}
	}
	if !hasRange {
		if isInt && (e.Value == "0" || e.Value == "1") {
			e.Kind = poBool
			return
		}
		e.Min = 0
		if f < 0 {
			e.Min = f * 3
		}
		e.Max = math.Max(10, math.Abs(f)*3)
		if !isInt && math.Abs(f) <= 1 {
			e.Max = 1
		}
	}
	if isInt && e.Min == 0 && e.Max == 1 {
		e.Kind = poBool
		return
	}
	if f < e.Min {
		e.Min = f
	}
	if f > e.Max {
		e.Max = f
	}
	if isInt {
		e.Kind = poInt
		if e.Step < 1 {
			e.Step = 1
		}
	} else {
		e.Kind = poFloat
		if e.Step <= 0 {
			if e.Max-e.Min <= 10 {
				e.Step = 0.01
			} else {
				e.Step = 0.1
			}
		}
	}
}

func poFormat(e *poEntry, v float64) string {
	if e.Kind == poInt {
		return strconv.Itoa(int(math.Round(v)))
	}
	dec := 0
	for s := e.Step; s < 1 && dec < 6; s *= 10 {
		dec++
	}
	return strconv.FormatFloat(v, 'f', dec, 64)
}

func (e *poEntry) number() float64 {
	f, _ := strconv.ParseFloat(e.Value, 64)
	return f
}

// poDisabled reports whether an entry belongs to a plugin that is switched
// off in the [Plugins] section of the same file (UltimatePack.ini). A section
// belongs to the plugin of the same name, or to the one named by "; @depends X".
func (f *poFile) pluginKey(section string) string {
	if strings.EqualFold(section, "Plugins") {
		return ""
	}
	dep := strings.ToLower(section)
	if d, ok := f.Deps[dep]; ok && d != "" {
		dep = d
	}
	for _, p := range f.Entries {
		if strings.EqualFold(p.Section, "Plugins") && strings.ToLower(p.Key) == dep {
			return dep
		}
	}
	return ""
}

func (f *poFile) pluginOff(section string) bool {
	k := f.pluginKey(section)
	if k == "" {
		return false
	}
	for _, p := range f.Entries {
		if strings.EqualFold(p.Section, "Plugins") && strings.ToLower(p.Key) == k {
			return p.Value == "0"
		}
	}
	return false
}

// sectionOff: the whole section is inactive (plugin off in [Plugins], or the
// section's own enabled = 0).
func (f *poFile) sectionOff(section string) bool {
	if f.pluginOff(section) {
		return true
	}
	if strings.EqualFold(section, "Plugins") {
		return false
	}
	for _, p := range f.Entries {
		if p.Section == section && strings.EqualFold(p.Key, "enabled") {
			return p.Value == "0"
		}
	}
	return false
}

func (f *poFile) poDisabled(e *poEntry) bool {
	if strings.EqualFold(e.Section, "Plugins") {
		return false
	}
	if strings.EqualFold(e.Key, "enabled") {
		return f.pluginOff(e.Section)
	}
	return f.sectionOff(e.Section)
}

func poLoad(path string) *poFile {
	f := &poFile{Path: path}
	b, err := os.ReadFile(path)
	if err != nil {
		f.Err = err.Error()
		return f
	}
	f.Entries, f.Deps = poParse(string(b))
	return f
}

// poSave rewrites a single value inside a freshly read copy of the file, so
// edits made elsewhere in the meantime (e.g. in Notepad) are never lost and
// comments, ordering and line endings stay untouched.
func poSave(path string, e *poEntry) error {
	b, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	text := string(b)
	eol := "\n"
	if strings.Contains(text, "\r\n") {
		eol = "\r\n"
	}
	lines := strings.Split(text, eol)
	section := ""
	for i, raw := range lines {
		line := strings.TrimSpace(strings.TrimPrefix(raw, "\ufeff"))
		if line == "" || line[0] == ';' || line[0] == '#' {
			continue
		}
		if line[0] == '[' && strings.Contains(line, "]") {
			section = line[1:strings.Index(line, "]")]
			continue
		}
		eq := strings.Index(raw, "=")
		if eq <= 0 || section != e.Section || strings.TrimSpace(strings.TrimPrefix(raw[:eq], "\ufeff")) != e.Key {
			continue
		}
		rest := raw[eq+1:]
		suffix := ""
		if j := strings.Index(rest, " ;"); j >= 0 {
			suffix = " " + strings.TrimLeft(rest[j:], " ")
		}
		lines[i] = raw[:eq+1] + " " + e.Value + suffix
		if err := os.WriteFile(path, []byte(strings.Join(lines, eol)), 0o644); err != nil {
			return err
		}
		e.Orig = e.Value
		return nil
	}
	return fmt.Errorf("key %s not found in file", e.Key)
}

func (a *application) poVisiblePlugins() []*Plugin {
	po := &a.po
	q := strings.ToLower(strings.TrimSpace(po.search))
	var list []*Plugin
	seen := map[string]bool{}
	for _, p := range a.plugins {
		if p == nil || p.SettingsPath == "" {
			continue
		}
		key := strings.ToLower(p.SettingsPath)
		if seen[key] {
			continue
		}
		seen[key] = true
		if q != "" {
			hay := strings.ToLower(poPluginName(p) + " " + p.Manifest.ID + " " + filepath.Base(p.SettingsPath))
			if !strings.Contains(hay, q) {
				continue
			}
		}
		list = append(list, p)
	}
	sort.SliceStable(list, func(i, j int) bool {
		return strings.ToLower(poPluginName(list[i])) < strings.ToLower(poPluginName(list[j]))
	})
	return list
}

func poPluginName(p *Plugin) string {
	if n := strings.TrimSpace(p.Manifest.Name); n != "" {
		return n
	}
	return strings.TrimSuffix(filepath.Base(p.DLLPath), filepath.Ext(p.DLLPath))
}

func (a *application) poFor(path string) *poFile {
	po := &a.po
	if po.files == nil {
		po.files = map[string]*poFile{}
	}
	f := po.files[path]
	if f == nil {
		f = poLoad(path)
		po.files[path] = f
	}
	return f
}

func (a *application) poReload() {
	a.po.files = nil
	a.po.scroll = 0
}

func (a *application) poEditSearch(r rune) {
	po := &a.po
	switch r {
	case '\b':
		rr := []rune(po.search)
		if len(rr) > 0 {
			po.search = string(rr[:len(rr)-1])
		}
	case '\r', '\n':
		po.searchFocus = false
	default:
		if r >= 0x20 && r != 0x7f && len([]rune(po.search)) < 64 {
			po.search += string(r)
		}
	}
	po.listScroll = 0
}

func (a *application) poHandleAction(id string) bool {
	po := &a.po
	switch {
	case id == "po-search":
		po.searchFocus = true
	case id == "po-search-clear":
		po.search, po.listScroll, po.searchFocus = "", 0, true
	case id == "po-reload":
		a.poReload()
		a.status = "Plugin options reloaded from disk"
	case id == "po-open":
		if po.sel != "" {
			openPath(po.sel)
		}
	case strings.HasPrefix(id, "po-edit:"):
		if e := po.entryIndex[strings.TrimPrefix(id, "po-edit:")]; e != nil {
			po.edit, po.editKey, po.editBuf = e, strings.TrimPrefix(id, "po-edit:"), e.Value
			po.searchFocus = false
		}
	case strings.HasPrefix(id, "po-jump:"):
		if off, ok := po.anchors[strings.TrimPrefix(id, "po-jump:")]; ok {
			po.scroll = off
		}
	case strings.HasPrefix(id, "po-plugin:"):
		po.sel = strings.TrimPrefix(id, "po-plugin:")
		po.scroll = 0
	case strings.HasPrefix(id, "po-toggle:"):
		if e := po.entryIndex[strings.TrimPrefix(id, "po-toggle:")]; e != nil {
			if e.Value == "1" {
				e.Value = "0"
			} else {
				e.Value = "1"
			}
			a.poPersist(e)
		}
	default:
		return false
	}
	invalidateWindow(a.hwnd)
	return true
}

func (a *application) poPersist(e *poEntry) {
	if err := poSave(a.po.sel, e); err != nil {
		a.status = "Cannot save plugin option: " + err.Error()
		return
	}
	a.status = fmt.Sprintf("Saved %s = %s (%s) — restart the game to apply", e.Key, e.Value, filepath.Base(a.po.sel))
}

func (a *application) poBeginDrag(id string, x int) bool {
	po := &a.po
	e := po.entryIndex[strings.TrimPrefix(id, "po-slider:")]
	g, ok := po.sliders[strings.TrimPrefix(id, "po-slider:")]
	if e == nil || !ok {
		return false
	}
	po.drag, po.dragGeom = e, g
	a.poDragTo(x)
	return true
}

func (a *application) poDragTo(x int) {
	po := &a.po
	e := po.drag
	if e == nil || po.dragGeom.W <= 0 {
		return
	}
	t := float64(x-po.dragGeom.X) / float64(po.dragGeom.W)
	t = math.Max(0, math.Min(1, t))
	v := e.Min + t*(e.Max-e.Min)
	v = math.Round(v/e.Step) * e.Step
	v = math.Max(e.Min, math.Min(e.Max, v))
	e.Value = poFormat(e, v)
}

func (a *application) poEndDrag() {
	po := &a.po
	if po.drag == nil {
		return
	}
	e := po.drag
	po.drag = nil
	if e.Value != e.Orig {
		a.poPersist(e)
	}
}

func (a *application) poWheel(delta int) bool {
	po := &a.po
	step := a.scaleInt(54)
	if delta > 0 {
		step = -step
	}
	in := func(x, y, w, h int) bool {
		return a.mouseX >= x && a.mouseX < x+w && a.mouseY >= y && a.mouseY < y+h
	}
	if in(po.listX, po.listY, po.listW, po.listH) {
		po.listScroll = maxInt(0, po.listScroll+step)
		return true
	}
	if in(po.optX, po.optY, po.optW, po.optH) {
		po.scroll = maxInt(0, minInt(po.scroll+step, maxInt(0, po.optTotal-po.optH)))
		return true
	}
	return false
}

func (a *application) scaleInt(v int) int { return int(math.Round(float64(v) * a.scale)) }

func drawPluginOptionsPage(c *canvas, x, y, w, h int) {
	a := c.app
	po := &a.po
	cursor := c.sectionTitle("PLUGIN OPTIONS", "Plugin Options", "Change plugin settings with switches and sliders instead of editing .ini files. Changes are saved at once; restart the game to apply them.", x, y, w)
	po.sliders = map[string]poSliderGeom{}
	po.sb = map[string]poSB{}
	po.anchors = map[string]int{}
	po.entryIndex = map[string]*poEntry{}
	po.visible = a.poVisiblePlugins()

	gap := c.s(18)
	listW := c.s(290)
	bottom := y + h
	cardH := bottom - cursor
	if cardH < c.s(200) {
		cardH = c.s(200)
	}

	// ---- left: search + plugin list ----
	c.card(x, cursor, listW, cardH)
	sx, sy, sw, sh := x+c.s(12), cursor+c.s(12), listW-c.s(24), c.s(36)
	fill, border := palette.Background, palette.Border
	if po.searchFocus || a.hover == "po-search" {
		fill, border = palette.SurfaceRaised, palette.BorderBright
	}
	c.roundedRect(sx, sy, sw, sh, c.s(8), fill, border)
	disp, col := po.search, palette.Text
	if disp == "" {
		disp, col = "Search plugins…", palette.TextFaint
	} else if po.searchFocus {
		disp += "  │"
	}
	c.text(disp, sx+c.s(11), sy, sw-c.s(38), sh, fonts.Small, col, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
	c.addHit("po-search", sx, sy, sw, sh)
	if po.search != "" {
		c.text("×", sx+sw-c.s(28), sy, c.s(28), sh, fonts.BodyStrong, palette.TextMuted, dtCenter|dtVCenter|dtSingleLine)
		c.addHit("po-search-clear", sx+sw-c.s(28), sy, c.s(28), sh)
	}

	ly := sy + sh + c.s(10)
	lh := cursor + cardH - ly - c.s(10)
	po.listX, po.listY, po.listW, po.listH = x, ly, listW, lh
	rowH := c.s(48)
	total := len(po.visible) * rowH
	po.listScroll = maxInt(0, minInt(po.listScroll, maxInt(0, total-lh)))
	if len(po.visible) == 0 {
		msg := "No plugin with an .ini file found."
		if po.search != "" {
			msg = "No plugin matches the search."
		}
		c.text(msg, x+c.s(16), ly+c.s(6), listW-c.s(32), c.s(40), fonts.Small, palette.TextMuted, dtLeft|dtWordBreak)
	}
	found := false
	for _, p := range po.visible {
		if p.SettingsPath == po.sel {
			found = true
		}
	}
	if !found && len(po.visible) > 0 {
		po.sel = po.visible[0].SettingsPath
	}
	saved, _, _ := procSaveDC.Call(c.dc)
	procIntersectClipRect.Call(c.dc, uintptr(x), uintptr(ly), uintptr(x+listW), uintptr(ly+lh))
	for i, p := range po.visible {
		ry := ly + i*rowH - po.listScroll
		if ry+rowH < ly || ry > ly+lh {
			continue
		}
		id := "po-plugin:" + p.SettingsPath
		sel := p.SettingsPath == po.sel
		bg, bd := palette.Surface, palette.Surface
		if sel {
			bg, bd = palette.AccentSoft, palette.AccentSoft
		} else if a.hover == id {
			bg, bd = palette.SurfaceHover, palette.Border
		}
		c.roundedRect(x+c.s(8), ry+c.s(2), listW-c.s(16), rowH-c.s(4), c.s(9), bg, bd)
		c.text(poPluginName(p), x+c.s(20), ry+c.s(5), listW-c.s(40), c.s(22), fonts.BodyStrong, palette.Text, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
		c.text(filepath.Base(p.SettingsPath), x+c.s(20), ry+c.s(25), listW-c.s(40), c.s(18), fonts.Tiny, palette.TextFaint, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
		if ry >= ly-rowH/2 && ry+rowH <= ly+lh+rowH/2 {
			hy, hh := maxInt(ry, ly), minInt(ry+rowH, ly+lh)-maxInt(ry, ly)
			c.addHit(id, x+c.s(8), hy, listW-c.s(16), hh)
		}
	}
	if saved != 0 {
		procRestoreDC.Call(c.dc, saved)
	}
	poScrollbar(c, "list", x+listW-c.s(12), ly, c.s(6), lh, total, po.listScroll)

	// ---- right: options of the selected plugin ----
	rx := x + listW + gap
	rw := w - listW - gap
	c.card(rx, cursor, rw, cardH)
	var sel *Plugin
	for _, p := range po.visible {
		if p.SettingsPath == po.sel {
			sel = p
		}
	}
	if sel == nil {
		c.text("Select a plugin on the left.", rx+c.s(20), cursor+c.s(20), rw-c.s(40), c.s(30), fonts.Body, palette.TextMuted, dtLeft|dtSingleLine)
		po.optX, po.optY, po.optW, po.optH, po.optTotal = 0, 0, 0, 0, 0
		return
	}
	file := a.poFor(sel.SettingsPath)
	c.text(poPluginName(sel), rx+c.s(20), cursor+c.s(12), rw-c.s(230), c.s(30), fonts.Heading, palette.Text, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
	c.text(sel.SettingsPath, rx+c.s(20), cursor+c.s(42), rw-c.s(230), c.s(18), fonts.Tiny, palette.TextFaint, dtLeft|dtVCenter|dtSingleLine|dtPathEllipsis)
	c.compactButton("po-reload", "Reload", rx+rw-c.s(190), cursor+c.s(16), c.s(80), c.s(32))
	c.compactButton("po-open", "Open file", rx+rw-c.s(100), cursor+c.s(16), c.s(88), c.s(32))
	oy := cursor + c.s(70)
	c.divider(rx+c.s(16), oy-c.s(6), rw-c.s(32))
	oh := cursor + cardH - oy - c.s(10)
	ox, ow := rx+c.s(16), rw-c.s(32)
	po.optX, po.optY, po.optW, po.optH = ox, oy, ow, oh

	if file.Err != "" || len(file.Entries) == 0 {
		msg := "This file has no editable settings."
		if file.Err != "" {
			msg = "Cannot read file: " + file.Err
		}
		c.text(msg, ox, oy+c.s(6), ow, c.s(40), fonts.Small, palette.TextMuted, dtLeft|dtWordBreak)
		po.optTotal = 0
		return
	}

	barW := c.s(8)
	textW := ow - c.s(300) - barW
	if textW < c.s(160) {
		textW = c.s(160)
	}
	ctlX := ox + ow - c.s(290) - barW
	// Two passes: measure the content height, then draw with the scroll offset.
	type rowGeo struct {
		e      *poEntry
		kind   int // 0 entry, 1 section header, 2 plugin link, 3 plugin without options
		header string
		key    string
		pl     *poEntry
		off    bool
		h      int
		descH  int
	}
	plug := map[string]*poEntry{}
	for _, e := range file.Entries {
		if strings.EqualFold(e.Section, "Plugins") {
			plug[strings.ToLower(e.Key)] = e
		}
	}
	var rows []rowGeo
	hasSection := map[string]bool{}
	for _, e := range file.Entries {
		if k := file.pluginKey(e.Section); k != "" {
			hasSection[k] = true
		}
	}
	lastSection := "no-section-yet"
	for _, e := range file.Entries {
		if e.Section != lastSection {
			lastSection = e.Section
			name := e.Section
			if name == "" {
				name = "General"
			}
			if strings.EqualFold(e.Section, "Plugins") {
				name = "Plugins — click a name to jump to its options"
			}
			k := file.pluginKey(e.Section)
			h := c.s(34)
			if k != "" {
				h = c.s(44)
			}
			rows = append(rows, rowGeo{kind: 1, header: name, key: k, pl: plug[k], h: h, off: file.sectionOff(e.Section)})
			if strings.EqualFold(e.Section, "Plugins") {
				rows[len(rows)-1].header = "Plugins"
				rows = append(rows, rowGeo{kind: 5, header: "Without options — switch on / off", h: c.s(28)})
				for _, pe := range file.Entries {
					if strings.EqualFold(pe.Section, "Plugins") && !hasSection[strings.ToLower(pe.Key)] {
						rows = append(rows, rowGeo{kind: 4, e: pe, key: strings.ToLower(pe.Key), h: c.s(36)})
					}
				}
				rows = append(rows, rowGeo{kind: 5, header: "With options — click to jump to them", h: c.s(28)})
				for _, pe := range file.Entries {
					if strings.EqualFold(pe.Section, "Plugins") && hasSection[strings.ToLower(pe.Key)] {
						rows = append(rows, rowGeo{kind: 2, e: pe, key: strings.ToLower(pe.Key), h: c.s(34)})
					}
				}
			}
		}
		if strings.EqualFold(e.Section, "Plugins") {
			continue
		}
		dh := 0
		if e.Desc != "" {
			dh = c.textHeight(e.Desc, textW, fonts.Small)
		}
		rows = append(rows, rowGeo{e: e, descH: dh, h: maxInt(c.s(56), c.s(32)+dh)})
	}
	{
		acc := 0
		for _, r := range rows {
			if r.kind == 1 && r.key != "" {
				po.anchors[r.key] = acc
			}
			acc += r.h
		}
	}
	content := 0
	for _, r := range rows {
		content += r.h
	}
	po.optTotal = content
	po.scroll = maxInt(0, minInt(po.scroll, maxInt(0, content-oh)))

	saved, _, _ = procSaveDC.Call(c.dc)
	procIntersectClipRect.Call(c.dc, uintptr(ox), uintptr(oy), uintptr(ox+ow), uintptr(oy+oh))
	cy := oy - po.scroll
	for ri, r := range rows {
		ry := cy
		cy += r.h
		if ry+r.h < oy || ry > oy+oh {
			continue
		}
		clipTop, clipBot := maxInt(ry, oy), minInt(ry+r.h, oy+oh)
		switch r.kind {
		case 1, 3:
			hc := palette.AccentBright
			if r.off {
				hc = palette.TextFaint
			}
			c.label(r.header, ox, ry+c.s(10), ow-c.s(150), hc)
			if r.kind == 3 {
				c.text("This plugin has no options.", ox, ry+c.s(24), textW, c.s(18), fonts.Tiny, palette.TextFaint, dtLeft|dtSingleLine)
			}
			if r.pl != nil {
				id := "po-toggle:pl:" + r.key
				po.entryIndex["pl:"+r.key] = r.pl
				tx, ty := ox+ow-barW-c.s(52), ry+c.s(6)
				c.text(map[bool]string{true: "Plugin on", false: "Plugin off"}[r.pl.Value != "0"], tx-c.s(110), ty, c.s(100), c.s(23), fonts.Small, palette.TextMuted, dtRight|dtVCenter|dtSingleLine)
				c.toggle(id, r.pl.Value != "0", tx, ty)
				if ty < oy || ty+c.s(23) > oy+oh {
					c.app.hits = c.app.hits[:len(c.app.hits)-1]
				}
			}
			c.line(ox, ry+r.h-c.s(4), ox+ow-barW, ry+r.h-c.s(4), 1, palette.Border)
			continue
		case 5:
			c.text(r.header, ox, ry+c.s(6), ow, c.s(18), fonts.SmallStrong, palette.TextMuted, dtLeft|dtVCenter|dtSingleLine)
			continue
		case 4:
			id := "po-toggle:pl:" + r.key
			po.entryIndex["pl:"+r.key] = r.e
			on := r.e.Value != "0"
			col, tc := palette.Good, palette.Text
			if !on {
				col, tc = palette.TextFaint, palette.TextFaint
			}
			c.circle(ox+c.s(10), ry+(r.h-c.s(10))/2, c.s(10), col, col)
			c.text(r.e.Key, ox+c.s(30), ry, textW, r.h, fonts.Body, tc, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
			ty := ry + (r.h-c.s(23))/2
			c.toggle(id, on, ox+ow-barW-c.s(52), ty)
			if ty < oy || ty+c.s(23) > oy+oh {
				c.app.hits = c.app.hits[:len(c.app.hits)-1]
			}
			continue
		case 2:
			id := "po-jump:" + r.key
			col := palette.Good
			if r.e.Value == "0" {
				col = palette.TextFaint
			}
			if a.hover == id {
				c.roundedRect(ox, ry+c.s(2), ow-barW, r.h-c.s(4), c.s(8), palette.SurfaceHover, palette.SurfaceHover)
			}
			c.circle(ox+c.s(10), ry+(r.h-c.s(10))/2, c.s(10), col, col)
			c.text(r.e.Key, ox+c.s(30), ry, textW, r.h, fonts.Body, map[bool]uint32{true: palette.Text, false: palette.TextFaint}[r.e.Value != "0"], dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
			c.text("go to options  →", ox+ow-barW-c.s(110), ry, c.s(100), r.h, fonts.Small, palette.TextMuted, dtRight|dtVCenter|dtSingleLine)
			hy, hb := maxInt(ry, clipTop), minInt(ry+r.h, clipBot)
			if hb > hy {
				c.addHit(id, ox, hy, ow-barW, hb-hy)
			}
			continue
		}
		e := r.e
		key := strconv.Itoa(ri)
		po.entryIndex[key] = e
		mark := ""
		if e.Value != e.Orig {
			mark = "  •"
		}
		off := file.poDisabled(e)
		keyCol, descCol := palette.Text, palette.TextMuted
		if off {
			keyCol, descCol = palette.TextFaint, palette.TextFaint
			mark = "  (plugin off)"
		}
		c.text(e.Key+mark, ox, ry+c.s(6), textW, c.s(22), fonts.BodyStrong, keyCol, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
		if e.Desc != "" {
			c.text(e.Desc, ox, ry+c.s(28), textW, r.descH, fonts.Small, descCol, dtLeft|dtWordBreak)
		}
		midY := ry + r.h/2
		switch e.Kind {
		case poBool:
			id := "po-toggle:" + key
			c.toggle(id, e.Value == "1", ctlX+c.s(248), midY-c.s(12))
			c.text(map[bool]string{true: "On", false: "Off"}[e.Value == "1"], ctlX+c.s(170), midY-c.s(12), c.s(70), c.s(24), fonts.Small, palette.TextMuted, dtRight|dtVCenter|dtSingleLine)
			// keep toggle hit inside the viewport; greyed rows have no hit
			if off || midY-c.s(12) < oy || midY+c.s(12) > oy+oh {
				c.app.hits = c.app.hits[:len(c.app.hits)-1]
			}
		case poInt, poFloat:
			trackX, trackW := ctlX, c.s(190)
			v := e.number()
			t := 0.0
			if e.Max > e.Min {
				t = (v - e.Min) / (e.Max - e.Min)
			}
			t = math.Max(0, math.Min(1, t))
			ty := midY - c.s(3)
			c.roundedRect(trackX, ty, trackW, c.s(6), c.s(6), palette.Background, palette.Border)
			if fw := int(float64(trackW) * t); fw > 0 {
				fillC := palette.Accent
				if off {
					fillC = palette.BorderBright
				}
				c.roundedRect(trackX, ty, maxInt(fw, c.s(6)), c.s(6), c.s(6), fillC, fillC)
			}
			kx := trackX + int(float64(trackW)*t) - c.s(8)
			id := "po-slider:" + key
			kf := palette.Text
			if off {
				kf = palette.TextFaint
			} else if a.hover == id || po.drag == e {
				kf = palette.AccentBright
			}
			c.circle(kx, midY-c.s(8), c.s(16), kf, palette.BorderBright)
			vx := trackX + trackW + c.s(10)
			if po.edit == e && !off {
				c.roundedRect(vx-c.s(4), midY-c.s(13), c.s(92), c.s(26), c.s(6), palette.SurfaceRaised, palette.AccentBright)
				c.text(po.editBuf+"│", vx, midY-c.s(12), c.s(84), c.s(24), fonts.SmallStrong, palette.Text, dtLeft|dtVCenter|dtSingleLine)
			} else {
				if !off && a.hover == "po-edit:"+key {
					c.roundedRect(vx-c.s(4), midY-c.s(13), c.s(92), c.s(26), c.s(6), palette.SurfaceHover, palette.BorderBright)
				}
				c.text(e.Value, vx, midY-c.s(12), c.s(84), c.s(24), fonts.SmallStrong, palette.Text, dtLeft|dtVCenter|dtSingleLine|dtEndEllipsis)
			}
			c.text(poFormat(e, e.Min)+" … "+poFormat(e, e.Max), trackX, midY+c.s(8), trackW, c.s(16), fonts.Tiny, palette.TextFaint, dtLeft|dtSingleLine)
			if off {
				c.line(ox, ry+r.h-1, ox+ow-barW, ry+r.h-1, 1, palette.Border)
				continue
			}
			po.sliders[key] = poSliderGeom{X: trackX, W: trackW}
			if hy2, hb2 := maxInt(midY-c.s(13), clipTop), minInt(midY+c.s(13), clipBot); hb2 > hy2 {
				c.addHit("po-edit:"+key, vx-c.s(4), hy2, c.s(92), hb2-hy2)
			}
			hy := maxInt(midY-c.s(14), clipTop)
			hb := minInt(midY+c.s(14), clipBot)
			if hb > hy {
				c.addHit(id, trackX-c.s(8), hy, trackW+c.s(16), hb-hy)
			}
		default:
			c.text(e.Value, ctlX, midY-c.s(12), c.s(280), c.s(24), fonts.Small, palette.TextMuted, dtRight|dtVCenter|dtSingleLine|dtEndEllipsis)
		}
		c.line(ox, ry+r.h-1, ox+ow-barW, ry+r.h-1, 1, palette.Border)
	}
	if saved != 0 {
		procRestoreDC.Call(c.dc, saved)
	}
	poScrollbar(c, "opt", ox+ow-barW, oy, barW, oh, content, po.scroll)
}

func poScrollbar(c *canvas, name string, x, y, w, h, total, offset int) {
	if total <= h || h <= 0 {
		return
	}
	thumbH := maxInt(c.s(28), int(float64(h)*float64(h)/float64(total)))
	if thumbH > h {
		thumbH = h
	}
	thumbY := y + int(float64(h-thumbH)*float64(offset)/float64(total-h))
	hot := c.app.hover == "po-sb:"+name || c.app.po.sbDrag == name
	col := palette.BorderBright
	if hot {
		col = palette.AccentBright
	}
	c.roundedRect(x, y, w, h, w, palette.Background, palette.Background)
	c.roundedRect(x, thumbY, w, thumbH, w, col, col)
	c.app.po.sb[name] = poSB{TrackY: y, TrackH: h, ThumbY: thumbY, ThumbH: thumbH, Total: total, Visible: h}
	// Generous hit area (wider than the visible bar) covering the whole track.
	c.addHit("po-sb:"+name, x-c.s(8), y, w+c.s(14), h)
}

func (a *application) poScrollPtr(name string) *int {
	if name == "list" {
		return &a.po.listScroll
	}
	return &a.po.scroll
}

func (a *application) poSBBegin(id string, y int) bool {
	name := strings.TrimPrefix(id, "po-sb:")
	g, ok := a.po.sb[name]
	if !ok {
		return false
	}
	a.po.sbDrag = name
	if y >= g.ThumbY && y < g.ThumbY+g.ThumbH {
		a.po.sbOff = y - g.ThumbY
	} else {
		a.po.sbOff = g.ThumbH / 2 // click on the track: jump, thumb centred on the pointer
	}
	a.poSBMove(y)
	return true
}

func (a *application) poSBMove(y int) {
	name := a.po.sbDrag
	g, ok := a.po.sb[name]
	if !ok || g.TrackH <= g.ThumbH {
		return
	}
	t := float64(y-a.po.sbOff-g.TrackY) / float64(g.TrackH-g.ThumbH)
	t = math.Max(0, math.Min(1, t))
	*a.poScrollPtr(name) = int(t * float64(g.Total-g.Visible))
}

func (a *application) poEditKey(r rune) {
	po := &a.po
	switch {
	case r == '\r' || r == '\n':
		a.poCommitEdit()
	case r == 27:
		po.edit = nil
	case r == 8:
		rr := []rune(po.editBuf)
		if len(rr) > 0 {
			po.editBuf = string(rr[:len(rr)-1])
		}
	case (r >= '0' && r <= '9') || r == '-' || r == '.' || r == ',':
		if r == ',' {
			r = '.'
		}
		if len(po.editBuf) < 16 {
			po.editBuf += string(r)
		}
	}
}

// poCommitEdit applies a typed value. Numbers outside the guessed slider range
// are accepted and widen the range, so the slider stays usable.
func (a *application) poCommitEdit() {
	po := &a.po
	e := po.edit
	po.edit = nil
	if e == nil {
		return
	}
	v, err := strconv.ParseFloat(strings.TrimSpace(po.editBuf), 64)
	if err != nil {
		a.status = "Not a number: " + po.editBuf
		return
	}
	if e.Kind == poInt {
		v = math.Round(v)
	}
	if v < e.Min {
		e.Min = v
	}
	if v > e.Max {
		e.Max = v
	}
	if e.Kind == poInt {
		e.Value = strconv.Itoa(int(v))
	} else {
		e.Value = strconv.FormatFloat(v, 'f', -1, 64)
	}
	if e.Value != e.Orig {
		a.poPersist(e)
	}
}
