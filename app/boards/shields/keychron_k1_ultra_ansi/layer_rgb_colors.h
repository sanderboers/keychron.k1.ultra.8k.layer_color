#pragma once

#include "rgb_matrix_types.h"

/*
 * Whole-keyboard color per active (highest) layer, as {hue, saturation}.
 * Brightness follows the current backlight brightness.
 * Layers past the end of the table keep the normal effect.
 */
#define LAYER_RGB_RED   {0, 255}
#define LAYER_RGB_GREEN {85, 255}
#define LAYER_RGB_BLUE  {170, 255}
#define LAYER_RGB_WHITE {0, 0}

static const struct {
    uint8_t h;
    uint8_t s;
} layer_rgb_colors[] = {
    LAYER_RGB_RED,   // layer 0: mac
    LAYER_RGB_GREEN, // layer 1: mac fn
    LAYER_RGB_WHITE, // layer 2: win
    LAYER_RGB_BLUE,  // layer 3: win fn
};
