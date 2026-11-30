; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImage extends Image {
    static jinterfaces := " OpenGLSurfaceChangedInterface "
    f_commonStrings := JNull
    f_textureFactory := JNull
    f_openGLBitmap := JNull
    f_openGLESImageProperties := JNull
    f_imageProcessor := JNull
    f_openGLESImageTranslate := JNull
    static f_NULL_OPENGL_IMAGE := JNull
    static f_texture2dList := JNull
    static f_TYPE := 4

    static __New() {
        if (this.Prototype.__Class != "OpenGLESImage")
            return
        OpenGLESImage.f_NULL_OPENGL_IMAGE := OpenGLESImage().jinit_OpenGLESImage_3(NullImage.f_NULL_IMAGE, PlatformBitmapBaseFactory.f_NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.f_NULL_PLATFORM_TEXTURE_BASE_FACTORY)
        OpenGLESImage.f_texture2dList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    initFields_OpenGLESImage() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_openGLESImageProperties := OpenGLESImageProperties().jinit_OpenGLESImageProperties_0()
        this.f_imageProcessor := OpenGLESImageProcessor.getInstance_0()
        this.f_openGLESImageTranslate := OpenGLESImageTranslate.getInstance_0()
    }
    jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory) {
        this.jinit_Image_0()
        this.initFields_OpenGLESImage()
        this.f_openGLBitmap := l_bitmapFactory.createBitmap_1(l_image)
        this.f_textureFactory := l_textureFactory
        return this
    }
    set_1(l_gl) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    initTexture_1(l_gl) {
        return false
    }
    drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) {
    }
    draw_4(l_gl, l_x, l_y, l_z) {
    }
    getType_0() {
        return OpenGLESImage.f_TYPE
    }
}


