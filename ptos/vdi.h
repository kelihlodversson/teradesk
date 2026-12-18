/* VDI bindings used by TeraDesk, with GEMlib's native C calling convention. */
#ifndef TERADESK_PTOS_VDI_H
#define TERADESK_PTOS_VDI_H

typedef struct memory_form
{
    void *fd_addr;
    short  fd_w;
    short  fd_h;
    short  fd_wdwidth;
    short  fd_stand;
    short  fd_nplanes;
    short  fd_r1;
    short  fd_r2;
    short  fd_r3;
} MFDB;

typedef short VdiHdl;

void v_bar(VdiHdl handle, short pxy[]);
void v_clsvwk(VdiHdl handle);
void v_curtext(VdiHdl handle, const char *str);
void v_enter_cur(VdiHdl handle);
void v_exit_cur(VdiHdl handle);
void v_gtext(VdiHdl handle, short x, short y, const char *str);
void v_hide_c(VdiHdl handle);
void v_opnvwk(short work_in[], VdiHdl *handle, short work_out[]);
void v_pline(VdiHdl handle, short count, short pxy[]);
void v_show_c(VdiHdl handle, short reset);
short vq_color(VdiHdl handle, short color_idx, short flag, short rgb[]);
void vq_extnd(VdiHdl handle, short flag, short work_out[]);
short vq_gdos(void);
void vq_mouse(VdiHdl handle, short *pstatus, short *x, short *y);
void vqt_attributes(VdiHdl handle, short atrib[]);
void vqt_extent(VdiHdl handle, const char *str, short extent[]);
void vqt_fontinfo(VdiHdl handle, short *minade, short *maxade, short distances[], short *maxwidth, short effects[]);
short vqt_name(VdiHdl handle, short element, char *name);
short vqt_width(VdiHdl handle, short chr, short *cw, short *ldelta, short *rdelta);
void vr_recfl(VdiHdl handle, short pxy[]);
void vro_cpyfm(VdiHdl handle, short mode, short pxy[], MFDB *src, MFDB *dst);
void vs_clip(VdiHdl handle, short clip_flag, short pxy[]);
void vs_color(VdiHdl handle, short color_idx, const short rgb[]);
short vsf_color(VdiHdl handle, short color_idx);
short vsf_interior(VdiHdl handle, short style);
short vsf_perimeter(VdiHdl handle, short vis);
short vsf_style(VdiHdl handle, short style);
short vsl_color(VdiHdl handle, short color_idx);
void vsl_ends(VdiHdl handle, short begstyle, short endstyle);
short vsl_type(VdiHdl handle, short style);
void vsl_udsty(VdiHdl handle, short pat);
short vsl_width(VdiHdl handle, short width);
void vst_alignment(VdiHdl handle, short hin, short vin, short *hout, short *vout);
short vst_color(VdiHdl handle, short color_idx);
short vst_effects(VdiHdl handle, short effects);
short vst_font(VdiHdl handle, short font);
short vst_load_fonts(VdiHdl handle, short select);
short vst_point(VdiHdl handle, short point, short *charw, short *charh, short *cellw, short *cellh);
short vst_rotation(VdiHdl handle, short ang);
void vst_unload_fonts(VdiHdl handle, short select);
void vrt_cpyfm(VdiHdl handle, short mode, short pxy[], MFDB *src, MFDB *dst, short colors[]);
short vswr_mode(VdiHdl handle, short mode);

#define udef_v_bar v_bar
#define udef_v_gtext v_gtext
#define udef_v_pline v_pline
#define udef_vqt_extent vqt_extent
#define udef_vro_cpyfm vro_cpyfm
#define udef_vrt_cpyfm vrt_cpyfm
#define udef_vs_clip vs_clip
#define udef_vsf_color vsf_color
#define udef_vsf_interior vsf_interior
#define udef_vsf_style vsf_style
#define udef_vsl_color vsl_color
#define udef_vsl_ends vsl_ends
#define udef_vsl_type vsl_type
#define udef_vsl_width vsl_width
#define udef_vst_alignment vst_alignment
#define udef_vst_color vst_color
#define udef_vst_effects vst_effects
#define udef_vst_font vst_font
#define udef_vst_rotation vst_rotation
#define udef_vswr_mode vswr_mode

#endif
