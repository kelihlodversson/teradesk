#include <library.h>

extern int32_t vdi_gdos(void);

short vq_gdos(void)
{
	return vdi_gdos() != -2;
}
