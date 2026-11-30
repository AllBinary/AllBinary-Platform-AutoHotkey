; Generated Code Do Not Modify
; package org.allbinary.graphics

class OpenGLBitmap extends PlatformBitmapBase {
    f_image := JNull

    initFields_OpenGLBitmap() {
    }
    jinit_OpenGLBitmap_1(l_bitmap) {
        this.jinit_PlatformBitmapBase_0()
        this.initFields_OpenGLBitmap()
        this.f_image := l_bitmap
        return this
    }
    getImage_0() {
        return this.f_image
    }
    getDepth_0() {
        if (this.f_image.isMutable_0()) {
            l_mutableImage := this.f_image
            return l_mutableImage.getDepth_0()
        } else {
            l_immutableImage := this.f_image
            return l_immutableImage.getDepth_0()
        }
    }
    getPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) {
        if (this.f_image.isMutable_0()) {
            l_mutableImage := this.f_image
            l_mutableImage.getRGB_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height)
        } else {
            l_immutableImage := this.f_image
            l_immutableImage.getRGB_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height)
        }
    }
    setPixels_7(l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height) {
        this.f_image.setRGB2_7(l_pixels, l_offset, l_height, l_x, l_y, l_width, l_height)
    }
    getWidth_0() {
        return this.f_image.getWidth_0()
    }
    getHeight_0() {
        return this.f_image.getHeight_0()
    }
    recycle_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
}


