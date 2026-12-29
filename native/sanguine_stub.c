// Stands in for the Mac on Linux, where Sanguine is only checked, tested and drawn.
#include "sanguine_native.h"

int64_t sg_clip_count(void) { return 0; }
int32_t sg_clip_private(void) { return 0; }
int32_t sg_menu_bar(uint64_t host, const uint8_t *titles, size_t len) { (void)host; (void)titles; (void)len; return 0; }
int32_t sg_insert(int32_t erase, const uint8_t *text, size_t len) { (void)erase; (void)text; (void)len; return 0; }
size_t sg_front_apps(uint8_t *out, size_t room) { (void)out; (void)room; return 0; }
int32_t sg_grab(uint64_t host) { (void)host; return 0; }
int64_t sg_grabbed(uint8_t *out, size_t room) { (void)out; (void)room; return 0; }
int32_t sg_watch(uint64_t host, const uint8_t *triggers, size_t len) { (void)host; (void)triggers; (void)len; return 0; }
int32_t sg_login_state(void) { return 0; }
int32_t sg_login(int32_t on) { (void)on; return 0; }
