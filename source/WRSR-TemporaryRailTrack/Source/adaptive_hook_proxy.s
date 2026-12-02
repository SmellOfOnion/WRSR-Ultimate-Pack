/*
 * Temporary Railway Track v1.1.1 adaptive HookCode proxy.
 *
 * This code is linked at fixed RVAs in two added PE sections.  init_proxy is
 * called from TsmPluginInit after the original function prologue.  It makes a
 * private copy of the API-4 table and replaces only this plugin's HookCode
 * slot.  Every existing HookCode call in the reconstructed plugin therefore
 * reaches adaptive_hook without modifying TesmioLoader's shared API table.
 *
 * adaptive_hook keeps the original exact-native signature check.  If that
 * fails, it recognises a deliberately small set of entry-detour encodings:
 *
 *   FF 25 disp32                 RIP-indirect absolute jump
 *   E9 rel32 / EB rel8           relative jump
 *   48 B8 imm64 FF E0            mov rax, target; jmp rax
 *   48 B8 imm64 50 C3            mov rax, target; push rax; ret
 *   49 BA imm64 41 FF E2         mov r10, target; jmp r10
 *   49 BB imm64 41 FF E3         mov r11, target; jmp r11
 *
 * Position-independent absolute stubs can remain in TesmioLoader's copied
 * trampoline.  Relative/RIP-slot forms are installed through HookCode, then
 * the plugin's saved-original pointer is prebound directly to the validated
 * prior destination and HookCode receives a private throwaway output slot.
 * This prevents even a startup-time race from observing the loader's unused
 * trampoline containing a relocated relative instruction.
 * Unknown or unsafe layouts fail closed before the entry is modified.
 */

.intel_syntax noprefix
.code64

.section .text
.p2align 4
.global init_proxy
.type init_proxy, @function
init_proxy:
    test rcx, rcx
    je .Linit_passthrough
    cmp dword ptr [rcx], 4
    jne .Linit_passthrough

    mov qword ptr [rip + original_api], rcx
    lea rax, [rip + proxy_api]

    movdqu xmm0, xmmword ptr [rcx + 0x00]
    movdqu xmm1, xmmword ptr [rcx + 0x10]
    movdqu xmm2, xmmword ptr [rcx + 0x20]
    movdqu xmm3, xmmword ptr [rcx + 0x30]
    movdqu xmm4, xmmword ptr [rcx + 0x40]
    movdqu xmm5, xmmword ptr [rcx + 0x50]
    movdqu xmmword ptr [rax + 0x00], xmm0
    movdqu xmmword ptr [rax + 0x10], xmm1
    movdqu xmmword ptr [rax + 0x20], xmm2
    movdqu xmmword ptr [rax + 0x30], xmm3
    movdqu xmmword ptr [rax + 0x40], xmm4
    movdqu xmmword ptr [rax + 0x50], xmm5

    movdqu xmm0, xmmword ptr [rcx + 0x60]
    movdqu xmm1, xmmword ptr [rcx + 0x70]
    movdqu xmmword ptr [rax + 0x60], xmm0
    movdqu xmmword ptr [rax + 0x70], xmm1

    mov r8, qword ptr [rcx + 0x50]
    mov qword ptr [rip + original_hook_code], r8
    lea r8, [rip + adaptive_hook]
    mov qword ptr [rax + 0x50], r8
    mov qword ptr [rip + plugin_api_global], rax
    mov rcx, rax
    ret

.Linit_passthrough:
    mov qword ptr [rip + plugin_api_global], rcx
    ret
.size init_proxy, .-init_proxy

/*
 * BOOL adaptive_hook(
 *     void *target, void *detour, void **original, const void *expected,
 *     size_t length, const char *name);
 *
 * Windows x64 entry stack:
 *   [rsp+0x28] length, [rsp+0x30] name
 */
.p2align 4
.global adaptive_hook
.type adaptive_hook, @function
adaptive_hook:
    sub rsp, 0x78

    mov qword ptr [rsp + 0x40], rcx       /* target */
    mov qword ptr [rsp + 0x48], rdx       /* detour */
    mov qword ptr [rsp + 0x50], r8        /* out-original */
    mov qword ptr [rsp + 0x58], r9        /* native expected */
    mov rax, qword ptr [rsp + 0xa0]
    mov qword ptr [rsp + 0x60], rax       /* length */
    mov rax, qword ptr [rsp + 0xa8]
    test rax, rax
    jne .Lname_ready
    lea rax, [rip + name_unknown]
.Lname_ready:
    mov qword ptr [rsp + 0x68], rax       /* name */

    cmp byte ptr [rip + resolver_announced], 0
    jne .Lafter_announce
    mov byte ptr [rip + resolver_announced], 1
    mov rax, qword ptr [rip + original_api]
    test rax, rax
    je .Lafter_announce
    mov rax, qword ptr [rax + 0x38]
    test rax, rax
    je .Lafter_announce
    lea rcx, [rip + msg_active]
    call rax
.Lafter_announce:

    mov rcx, qword ptr [rsp + 0x40]
    mov rdx, qword ptr [rsp + 0x60]
    test rcx, rcx
    je .Lrefuse
    cmp rdx, 5
    jb .Lrefuse
    cmp rdx, 64
    ja .Lrefuse
    cmp qword ptr [rsp + 0x48], 0
    je .Lrefuse
    cmp qword ptr [rsp + 0x58], 0
    je .Lrefuse

    mov rax, qword ptr [rip + original_api]
    test rax, rax
    je .Lrefuse
    mov rax, qword ptr [rax + 0x60]
    test rax, rax
    je .Lrefuse
    call rax                              /* IsReadable(target, length) */
    test eax, eax
    je .Lrefuse

    /* Preserve the exact native path. */
    mov r10, qword ptr [rsp + 0x40]
    mov r11, qword ptr [rsp + 0x58]
    mov rax, qword ptr [rsp + 0x60]
.Lnative_compare:
    mov r9b, byte ptr [r10]
    cmp r9b, byte ptr [r11]
    jne .Lclassify
    inc r10
    inc r11
    dec rax
    jne .Lnative_compare
    mov byte ptr [rsp + 0x38], 0xff       /* native */
    jmp .Lcall_host

.Lclassify:
    mov r10, qword ptr [rsp + 0x40]
    mov rax, qword ptr [rsp + 0x60]

    /* FF25: inline pointer is copy-safe; nonzero disp uses direct rebind. */
    cmp word ptr [r10], 0x25ff
    jne .Ltry_e9
    cmp rax, 14
    jb .Lrefuse
    movsxd r11, dword ptr [r10 + 2]
    test r11, r11
    jne .Lff25_slot
    mov rax, qword ptr [r10 + 6]
    lea r11, [rip + kind_ff25_inline]
    mov byte ptr [rsp + 0x38], 0          /* copied trampoline */
    jmp .Lvalidate_old

.Lff25_slot:
    add r11, r10
    add r11, 6
    cmp r11, 0x10000
    jb .Lrefuse
    movabs rax, 0x00007fffffffffff
    cmp r11, rax
    ja .Lrefuse
    mov qword ptr [rsp + 0x70], r11
    mov rax, qword ptr [rip + original_api]
    mov rax, qword ptr [rax + 0x60]
    mov rcx, r11
    mov edx, 8
    call rax
    test eax, eax
    je .Lrefuse
    mov r11, qword ptr [rsp + 0x70]
    mov rax, qword ptr [r11]
    lea r11, [rip + kind_ff25_slot]
    mov byte ptr [rsp + 0x38], 1          /* direct rebind */
    jmp .Lvalidate_old

.Ltry_e9:
    cmp byte ptr [r10], 0xe9
    jne .Ltry_eb
    movsxd rax, dword ptr [r10 + 1]
    add rax, r10
    add rax, 5
    lea r11, [rip + kind_e9]
    mov byte ptr [rsp + 0x38], 1
    jmp .Lvalidate_old

.Ltry_eb:
    cmp byte ptr [r10], 0xeb
    jne .Ltry_rax
    movsx rax, byte ptr [r10 + 1]
    add rax, r10
    add rax, 2
    lea r11, [rip + kind_eb]
    mov byte ptr [rsp + 0x38], 1
    jmp .Lvalidate_old

.Ltry_rax:
    cmp qword ptr [rsp + 0x60], 12
    jb .Lrefuse
    cmp word ptr [r10], 0xb848
    jne .Ltry_r10
    cmp word ptr [r10 + 10], 0xe0ff
    je .Lrax_jmp
    cmp word ptr [r10 + 10], 0xc350
    jne .Ltry_r10
.Lrax_jmp:
    mov rax, qword ptr [r10 + 2]
    lea r11, [rip + kind_rax]
    mov byte ptr [rsp + 0x38], 0
    jmp .Lvalidate_old

.Ltry_r10:
    cmp qword ptr [rsp + 0x60], 13
    jb .Lrefuse
    cmp word ptr [r10], 0xba49
    jne .Ltry_r11
    cmp word ptr [r10 + 10], 0xff41
    jne .Ltry_r11
    cmp byte ptr [r10 + 12], 0xe2
    jne .Ltry_r11
    mov rax, qword ptr [r10 + 2]
    lea r11, [rip + kind_r10]
    mov byte ptr [rsp + 0x38], 0
    jmp .Lvalidate_old

.Ltry_r11:
    cmp word ptr [r10], 0xbb49
    jne .Lrefuse
    cmp word ptr [r10 + 10], 0xff41
    jne .Lrefuse
    cmp byte ptr [r10 + 12], 0xe3
    jne .Lrefuse
    mov rax, qword ptr [r10 + 2]
    lea r11, [rip + kind_r11]
    mov byte ptr [rsp + 0x38], 0

.Lvalidate_old:
    mov qword ptr [rsp + 0x70], rax
    mov qword ptr [rsp + 0x58], r11       /* kind string; expected no longer needed */
    cmp rax, 0x10000
    jb .Lrefuse
    movabs r10, 0x00007fffffffffff
    cmp rax, r10
    ja .Lrefuse
    cmp rax, qword ptr [rsp + 0x48]
    je .Lrefuse                          /* self-chain */

    mov r10, qword ptr [rsp + 0x40]
    cmp rax, r10
    jb .Lold_outside_entry
    add r10, qword ptr [rsp + 0x60]
    jc .Lrefuse
    cmp rax, r10
    jb .Lrefuse                          /* jumps into stolen bytes */
.Lold_outside_entry:
    mov r10, qword ptr [rip + original_api]
    mov r10, qword ptr [r10 + 0x60]
    mov rcx, rax
    mov edx, 1
    call r10
    test eax, eax
    je .Lrefuse
    cmp byte ptr [rsp + 0x38], 1
    jne .Lcall_host
    cmp qword ptr [rsp + 0x50], 0
    je .Lrefuse

.Lcall_host:
    mov rax, qword ptr [rip + original_hook_code]
    test rax, rax
    je .Lrefuse
    mov rcx, qword ptr [rsp + 0x40]
    mov rdx, qword ptr [rsp + 0x48]
    cmp byte ptr [rsp + 0x38], 1
    jne .Lhost_real_output
    mov r10, qword ptr [rsp + 0x50]
    mov r11, qword ptr [rsp + 0x70]
    mov qword ptr [r10], r11              /* valid before the entry can change */
    mov qword ptr [rsp + 0x30], 0
    lea r8, [rsp + 0x30]                  /* discard unsafe relocated trampoline */
    jmp .Lhost_output_ready
.Lhost_real_output:
    mov r8, qword ptr [rsp + 0x50]
.Lhost_output_ready:
    cmp byte ptr [rsp + 0x38], 0xff
    je .Lstatic_expected
    mov r9, rcx                           /* already validated live detour */
    jmp .Lhost_args_ready
.Lstatic_expected:
    mov r9, qword ptr [rsp + 0x58]
.Lhost_args_ready:
    mov r10, qword ptr [rsp + 0x60]
    mov qword ptr [rsp + 0x20], r10
    mov r10, qword ptr [rsp + 0x68]
    mov qword ptr [rsp + 0x28], r10
    call rax
    test eax, eax
    je .Lhost_failed

    cmp byte ptr [rsp + 0x38], 0xff
    je .Lsuccess
.Llog_chain:
    mov rax, qword ptr [rip + original_api]
    mov rax, qword ptr [rax + 0x38]
    test rax, rax
    je .Lsuccess
    lea rcx, [rip + msg_chain]
    mov rdx, qword ptr [rsp + 0x68]
    mov r8, qword ptr [rsp + 0x58]
    mov r9, qword ptr [rsp + 0x70]
    call rax

.Lsuccess:
    mov eax, 1
    jmp .Lreturn

.Lhost_failed:
    cmp byte ptr [rsp + 0x38], 1
    jne .Lhost_failure_log
    mov r10, qword ptr [rsp + 0x50]
    mov qword ptr [r10], 0                /* preserve HookCode failure convention */
.Lhost_failure_log:
    mov rax, qword ptr [rip + original_api]
    mov rax, qword ptr [rax + 0x38]
    test rax, rax
    je .Lreturn_zero
    lea rcx, [rip + msg_host_failed]
    mov rdx, qword ptr [rsp + 0x68]
    call rax
    jmp .Lreturn_zero

.Lrefuse:
    mov rax, qword ptr [rip + original_api]
    test rax, rax
    je .Lreturn_zero
    mov rax, qword ptr [rax + 0x38]
    test rax, rax
    je .Lreturn_zero
    lea rcx, [rip + msg_refuse]
    mov rdx, qword ptr [rsp + 0x68]
    mov r8, qword ptr [rsp + 0x40]
    call rax
.Lreturn_zero:
    xor eax, eax
.Lreturn:
    add rsp, 0x78
    ret
.global adaptive_hook_end
adaptive_hook_end:
.size adaptive_hook, .-adaptive_hook

.p2align 4
.global validate_resource_get
.type validate_resource_get, @function
validate_resource_get:
    sub rsp, 0x38
    mov qword ptr [rsp + 0x20], rcx
    test rcx, rcx
    je .Lrg_fail

    mov rax, qword ptr [rip + original_api]
    test rax, rax
    je .Lrg_fail
    mov rax, qword ptr [rax + 0x60]
    test rax, rax
    je .Lrg_fail
    mov edx, 20
    call rax
    test eax, eax
    je .Lrg_fail

    mov r10, qword ptr [rsp + 0x20]
    movabs rax, 0xec8b485641575540
    cmp qword ptr [r10], rax
    jne .Lrg_classify
    movabs rax, 0xe045c74840ec8348
    cmp qword ptr [r10 + 8], rax
    jne .Lrg_classify
    cmp dword ptr [r10 + 16], 0xfffffffe
    jne .Lrg_classify
    mov eax, 1
    jmp .Lrg_return

.Lrg_classify:
    cmp word ptr [r10], 0x25ff
    jne .Lrg_e9
    movsxd r11, dword ptr [r10 + 2]
    test r11, r11
    jne .Lrg_ff25_slot
    mov rax, qword ptr [r10 + 6]
    jmp .Lrg_validate_old

.Lrg_ff25_slot:
    add r11, r10
    add r11, 6
    cmp r11, 0x10000
    jb .Lrg_fail
    movabs rax, 0x00007fffffffffff
    cmp r11, rax
    ja .Lrg_fail
    mov qword ptr [rsp + 0x28], r11
    mov rax, qword ptr [rip + original_api]
    mov rax, qword ptr [rax + 0x60]
    mov rcx, r11
    mov edx, 8
    call rax
    test eax, eax
    je .Lrg_fail
    mov r11, qword ptr [rsp + 0x28]
    mov rax, qword ptr [r11]
    jmp .Lrg_validate_old

.Lrg_e9:
    cmp byte ptr [r10], 0xe9
    jne .Lrg_eb
    movsxd rax, dword ptr [r10 + 1]
    add rax, r10
    add rax, 5
    jmp .Lrg_validate_old

.Lrg_eb:
    cmp byte ptr [r10], 0xeb
    jne .Lrg_rax
    movsx rax, byte ptr [r10 + 1]
    add rax, r10
    add rax, 2
    jmp .Lrg_validate_old

.Lrg_rax:
    cmp word ptr [r10], 0xb848
    jne .Lrg_r10
    cmp word ptr [r10 + 10], 0xe0ff
    je .Lrg_rax_ready
    cmp word ptr [r10 + 10], 0xc350
    jne .Lrg_r10
.Lrg_rax_ready:
    mov rax, qword ptr [r10 + 2]
    jmp .Lrg_validate_old

.Lrg_r10:
    cmp word ptr [r10], 0xba49
    jne .Lrg_r11
    cmp word ptr [r10 + 10], 0xff41
    jne .Lrg_r11
    cmp byte ptr [r10 + 12], 0xe2
    jne .Lrg_r11
    mov rax, qword ptr [r10 + 2]
    jmp .Lrg_validate_old

.Lrg_r11:
    cmp word ptr [r10], 0xbb49
    jne .Lrg_fail
    cmp word ptr [r10 + 10], 0xff41
    jne .Lrg_fail
    cmp byte ptr [r10 + 12], 0xe3
    jne .Lrg_fail
    mov rax, qword ptr [r10 + 2]

.Lrg_validate_old:
    cmp rax, 0x10000
    jb .Lrg_fail
    movabs r11, 0x00007fffffffffff
    cmp rax, r11
    ja .Lrg_fail
    mov r10, qword ptr [rsp + 0x20]
    cmp rax, r10
    jb .Lrg_old_outside
    add r10, 20
    cmp rax, r10
    jb .Lrg_fail
.Lrg_old_outside:
    mov qword ptr [rsp + 0x28], rax
    mov r11, qword ptr [rip + original_api]
    mov r11, qword ptr [r11 + 0x60]
    mov rcx, rax
    mov edx, 1
    call r11
    test eax, eax
    setne al
    movzx eax, al
    jmp .Lrg_return

.Lrg_fail:
    xor eax, eax
.Lrg_return:
    add rsp, 0x38
    ret
.global validate_resource_get_end
validate_resource_get_end:
.size validate_resource_get, .-validate_resource_get

.p2align 2
.global adaptive_unwind
adaptive_unwind:
    .byte 0x01, 0x04, 0x01, 0x00
    .byte 0x04, 0xe2, 0x00, 0x00

.global resource_get_unwind
resource_get_unwind:
    .byte 0x01, 0x04, 0x01, 0x00
    .byte 0x04, 0x62, 0x00, 0x00

msg_active:
    .asciz "temporary_track  v1.1.1 adaptive HookCode proxy active: exact native signatures plus recognised pre-existing detour chaining"
msg_chain:
    .asciz "temporary_track  adaptive hook chained: %s via %s -> %p"
msg_refuse:
    .asciz "temporary_track  adaptive hook refused: %s target=%p has an unknown or unsafe entry layout"
msg_host_failed:
    .asciz "temporary_track  adaptive hook host installation failed: %s"
name_unknown:
    .asciz "unnamed hook"
kind_ff25_inline:
    .asciz "FF25 inline absolute"
kind_ff25_slot:
    .asciz "FF25 RIP-slot direct"
kind_e9:
    .asciz "E9 direct"
kind_eb:
    .asciz "EB direct"
kind_rax:
    .asciz "RAX absolute"
kind_r10:
    .asciz "R10 absolute"
kind_r11:
    .asciz "R11 absolute"

.section .data
.p2align 4
.global proxy_api
proxy_api:
    .zero 0x80
.global original_api
original_api:
    .quad 0
.global original_hook_code
original_hook_code:
    .quad 0
.global resolver_announced
resolver_announced:
    .byte 0
    .zero 15

.section .note.GNU-stack,"",@progbits
