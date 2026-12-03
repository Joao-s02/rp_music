#pragma once
#include <windows.h>
#include <cstdint>
#include <vector>

bool ShareRewind(HWND window, const std::vector<uint8_t>& png);
