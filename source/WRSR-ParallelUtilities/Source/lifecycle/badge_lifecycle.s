.intel_syntax noprefix
.section .fix,"ax",@progbits
.global badge_lifecycle_tick
.type badge_lifecycle_tick, @function

/*
 * Runs from the existing construction-frame hook with the current
 * construction controller in RSI.
 *
 * The badge texture is borrowed from C3D's managed texture table. Whenever
 * its owning context changes, clear only ParallelUtilities' cached reference
 * and acquisition-attempt flag. The checkbox path then reacquires the named
 * texture from the current manager during the next safe draw.
 */
badge_lifecycle_tick:
    xor r11d, r11d

    mov rax, qword ptr [rip + last_controller]
    cmp rax, rsi
    je .controller_same
    mov r11b, 1
.controller_same:
    mov qword ptr [rip + last_controller], rsi
    mov qword ptr [rip + live_controller], rsi

    mov eax, dword ptr [rip + guide_mode]
    cmp eax, dword ptr [rip + last_mode]
    je .mode_same
    mov r11b, 1
.mode_same:
    mov dword ptr [rip + last_mode], eax

    xor r8d, r8d
    xor r9d, r9d
    mov rax, qword ptr [rip + host_api]
    test rax, rax
    je .compare_context
    mov rax, qword ptr [rax + 0x10]
    test rax, rax
    je .compare_context
    add rax, 0x9eacd0
    mov r8, qword ptr [rax]
    mov r9, qword ptr [rax + 8]

.compare_context:
    cmp r8, qword ptr [rip + last_renderer]
    je .renderer_same
    mov r11b, 1
.renderer_same:
    cmp r9, qword ptr [rip + last_texture_manager]
    je .manager_same
    mov r11b, 1
.manager_same:
    mov qword ptr [rip + last_renderer], r8
    mov qword ptr [rip + last_texture_manager], r9

    test r11b, r11b
    je .done
    mov qword ptr [rip + cached_badge_texture], 0
    mov byte ptr [rip + badge_acquisition_attempted], 0
.done:
    ret

.size badge_lifecycle_tick, .-badge_lifecycle_tick

.extern host_api
.extern guide_mode
.extern live_controller
.extern badge_acquisition_attempted
.extern cached_badge_texture
.extern last_renderer
.extern last_texture_manager
.extern last_controller
.extern last_mode
