; Generated Code Do Not Modify
; package org.allbinary.graphics

class OpenGLBitmap extends PlatformBitmapBase {
    f_bitmap := JNull

    initFields_OpenGLBitmap() {
    }
    jinit_OpenGLBitmap_1(l_bitmap) {
        this.jinit_PlatformBitmapBase_0()
        this.initFields_OpenGLBitmap()
        this.f_bitmap := l_bitmap
        return this
    }
    getPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) {
        this.f_bitmap.getPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height)
    }
    setPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) {
        this.f_bitmap.setPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height)
    }
    getWidth_0() {
        return this.f_bitmap.getWidth_0()
    }
    getHeight_0() {
        return this.f_bitmap.getHeight_0()
    }
    recycle_0() {
        this.f_bitmap.recycle_0()
    }
}


