#ifndef TERADESK_PTOS_COMPAT_H
#define TERADESK_PTOS_COMPAT_H

#include "vdi.h"

#define AES_LARGEFONT 0
#define AES_SYSTEM 2
#define AES_WINDOW 11
#define AES_NAES 65
#define SH_WDRAW 72
#define SMALLER 0x4000
#define WM_BOTTOM 33
#define AP_DRAGDROP 63
#define ICONIFIER SMALLER
#define WF_ICONIFY 26
#define WF_UNICONIFY 27
#define WM_BOTTOMED WM_BOTTOM
#define WM_ICONIFY 34
#define WM_NEWTOP 29
#define WM_ONTOP 31
#define WM_UNICONIFY 35
#define WM_UNTOPPED 30
#define G_WHITE WHITE
#define G_BLACK BLACK
#define G_RED RED
#define G_GREEN GREEN
#define G_LWHITE LWHITE
#define G_LBLACK LBLACK
#define G_LBLUE LBLUE
#define OF_NONE NONE
#define OS_NORMAL NORMAL

static inline short objc_draw_grect(OBJECT *tree, short start, short depth, const GRECT *rect)
{
    return objc_draw(tree, start, depth, rect->g_x, rect->g_y, rect->g_w, rect->g_h);
}

#endif
