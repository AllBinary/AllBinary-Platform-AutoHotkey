; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImage extends Image {
    static jinterfaces := " OpenGLSurfaceChangedInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_textureFactory := JNull
    f_openGLBitmap := JNull
    f_imageProcessor := JNull
    f_openGLESImageTranslate := JNull
    f_openGLESImageProperties := JNull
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
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageProcessor := OpenGLESImageProcessor.getInstance_0()
        this.f_openGLESImageTranslate := OpenGLESImageTranslate.getInstance_0()
        this.f_openGLESImageProperties := OpenGLESImageProperties().jinit_OpenGLESImageProperties_0()
    }
    jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory) {
        this.jinit_Image_2(l_image.getName_0(), PostLoadImageProcessor.f_NULL_POST_LOAD_IMAGE_PROCESSOR)
        this.initFields_OpenGLESImage()
        this.f_openGLBitmap := l_bitmapFactory.createBitmap_1(l_image)
        this.f_textureFactory := l_textureFactory
        OpenGLImageCacheFactory.getInstance_0().init_1(this)
        this.f_platformImage := OpenGLESPostLoadPlatformImage.getInstance_0()
        return this
    }
    getHeight_0() {
        return JR.d2i(((this.f_openGLBitmap.getHeight_0() * this.f_openGLESImageProperties.f_scaleY2)))
    }
    getWidth_0() {
        return JR.d2i(((this.f_openGLBitmap.getWidth_0() * this.f_openGLESImageProperties.f_scaleX2)))
    }
    set_1(l_gl) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    initTexture_1(l_gl) {
        if ((!OpenGLESImage.f_texture2dList.contains_1(this))) {
            OpenGLESImage.f_texture2dList.add_1(this)
            l_textures := JR.newArray(1, 0)
            l_gl.glEnable_1(GL10.f_GL_TEXTURE_2D)
            if ((this.f_openGLESImageProperties.f_textureID != JR.i32(-(1)))) {
                l_textures[1] := this.f_openGLESImageProperties.f_textureID
                l_gl.glDeleteTextures_3(1, l_textures, 0)
            }
            l_gl.glGenTextures_3(1, l_textures, 0)
            this.f_openGLESImageProperties.f_textureID := l_textures[1]
            l_gl.glBindTexture_2(GL10.f_GL_TEXTURE_2D, this.f_openGLESImageProperties.f_textureID)
            l_gl.glTexParameterf_3(GL10.f_GL_TEXTURE_2D, GL10.f_GL_TEXTURE_MIN_FILTER, GL10.f_GL_NEAREST)
            l_gl.glTexParameterf_3(GL10.f_GL_TEXTURE_2D, GL10.f_GL_TEXTURE_WRAP_S, GL10.f_GL_CLAMP_TO_EDGE)
            l_gl.glTexParameterf_3(GL10.f_GL_TEXTURE_2D, GL10.f_GL_TEXTURE_WRAP_T, GL10.f_GL_CLAMP_TO_EDGE)
            return true
        }
        return false
    }
    drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) {
    }
    draw_4(l_gl, l_x, l_y, l_z) {
    }
    getType_0() {
        return OpenGLESImage.f_TYPE
    }
    toString_0() {
        l_graphicsStrings := GraphicsStrings.getInstance_0()
        return StringMaker().jinit_StringMaker_0().append_1(this.getName_0()).append_1(super.toString_0()).append_1(l_graphicsStrings.f_OPACITY).appendfloat_1(this.f_openGLESImageProperties.f_alphaf).toString_0()
    }
}


