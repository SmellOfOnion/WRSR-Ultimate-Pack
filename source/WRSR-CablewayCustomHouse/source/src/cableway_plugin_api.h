// Minimal TesmioLoader binding used by CablewayCustomsHouse.dll.

#ifndef CABLEWAY_PLUGIN_API_H
#define CABLEWAY_PLUGIN_API_H

#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

#include "tesmioloader_api.h"

static const TsmHost* H;
static BYTE* g_exeBase;
static SIZE_T g_exeSize;

#define Logf (H->log)

static void TsmBind(const TsmHost* host)
{
    H = host;
    g_exeBase = host->exeBase;
    g_exeSize = host->exeSize;
}

static BYTE* AllocNear(BYTE* anchor, SIZE_T size)
{
    return H->allocNear(anchor, size);
}

static bool ReadablePtr(const void* pointer, size_t size)
{
    return H->readablePtr(pointer, size) != 0;
}

#endif
