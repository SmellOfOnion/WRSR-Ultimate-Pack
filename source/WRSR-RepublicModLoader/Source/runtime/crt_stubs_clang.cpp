// Link-time stubs for building rml_runtime.dll with clang-cl + lld-link under /NODEFAULTLIB.
// libvcruntime.lib is linked only to obtain __C_specific_handler (SEH for __try/__except).
// Its object also references the symbols below; none is reached on the SEH dispatch path.
extern "C" {
void __cdecl abort() { for (;;) {} }
void* __cdecl calloc(unsigned long long, unsigned long long) { return 0; }
void __cdecl free(void*) {}
void __cdecl terminate() { for (;;) {} }
int __cdecl _IsNonwritableInCurrentImage(unsigned char*) { return 0; }
static void __cdecl guard_nop() {}
void* __guard_check_icall_fptr = (void*)guard_nop;
void* __guard_dispatch_icall_fptr = (void*)guard_nop;
}
extern "C" { char rml_type_info_vftable[16] __asm__("??_7type_info@@6B@") = {0}; }
