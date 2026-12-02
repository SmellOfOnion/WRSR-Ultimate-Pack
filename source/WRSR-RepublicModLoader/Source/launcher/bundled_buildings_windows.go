//go:build windows

package main

import (
	"io"
	"os"
	"path/filepath"
	"strings"
)

// syncBundledBuildings copies the building items shipped inside this Workshop
// item (<base>\buildings_pack\<id>\...) into the game's media_soviet\workshop_wip\<id>\,
// because the game loads buildings only from BUILDING items or from workshop_wip.
// Only folders that exist in buildings_pack are touched; a file is copied when it
// is missing or differs in size or is older than the packaged one.
func syncBundledBuildings(baseDir, gamePath, logPath string) {
	src := filepath.Join(baseDir, "buildings_pack")
	entries, err := os.ReadDir(src)
	if err != nil {
		return
	}
	dstRoot := developmentRootFromGamePath(gamePath)
	if dstRoot == "" {
		return
	}
	copied, failed := 0, 0
	for _, e := range entries {
		if !e.IsDir() {
			continue
		}
		from := filepath.Join(src, e.Name())
		to := filepath.Join(dstRoot, e.Name())
		_ = filepath.Walk(from, func(p string, info os.FileInfo, werr error) error {
			if werr != nil {
				return nil
			}
			rel, rerr := filepath.Rel(from, p)
			if rerr != nil {
				return nil
			}
			target := filepath.Join(to, rel)
			if info.IsDir() {
				_ = os.MkdirAll(target, 0o755)
				return nil
			}
			// never overwrite the user's own workshopconfig.ini of an existing item
			if strings.EqualFold(filepath.Base(p), "workshopconfig.ini") {
				if _, serr := os.Stat(target); serr == nil {
					return nil
				}
			}
			if ti, serr := os.Stat(target); serr == nil && ti.Size() == info.Size() && !ti.ModTime().Before(info.ModTime()) {
				return nil
			}
			if cerr := copyFileSimple(p, target); cerr != nil {
				failed++
				appendLauncherLog(logPath, "bundled buildings: copy failed %s: %v", target, cerr)
			} else {
				copied++
			}
			return nil
		})
	}
	appendLauncherLog(logPath, "bundled buildings: synced to %s (copied=%d failed=%d)", dstRoot, copied, failed)
}

func copyFileSimple(from, to string) error {
	if err := os.MkdirAll(filepath.Dir(to), 0o755); err != nil {
		return err
	}
	in, err := os.Open(from)
	if err != nil {
		return err
	}
	defer in.Close()
	out, err := os.Create(to)
	if err != nil {
		return err
	}
	if _, err = io.Copy(out, in); err != nil {
		out.Close()
		return err
	}
	if err = out.Close(); err != nil {
		return err
	}
	if info, serr := os.Stat(from); serr == nil {
		_ = os.Chtimes(to, info.ModTime(), info.ModTime())
	}
	return nil
}
