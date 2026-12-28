#pragma once
#include <stddef.h>
#include <stdint.h>

int64_t sg_clip_count(void);
int32_t sg_clip_private(void);
int32_t sg_menu_bar(uint64_t host, int32_t on);
int32_t sg_insert(int32_t erase, const uint8_t *text, size_t len);
int32_t sg_watch(uint64_t host, const uint8_t *triggers, size_t len);
int32_t sg_login_state(void);
int32_t sg_login(int32_t on);
