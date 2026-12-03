; Generated Code Do Not Modify
; package org.allbinary.graphics

class OpenGLBitmapFactory extends PlatformBitmapBaseFactory {
    f_ARGB_8888 := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLBitmapFactory")
            return
        OpenGLBitmapFactory.f_instance := OpenGLBitmapFactory().jinit_OpenGLBitmapFactory_0()
    }

    initFields_OpenGLBitmapFactory() {
        this.f_ARGB_8888 := OpenGLBitmapConfig().jinit_OpenGLBitmapConfig_1(JNull)
    }

    jinit_OpenGLBitmapFactory_0() {
        this.jinit_PlatformBitmapBaseFactory_0()
        this.initFields_OpenGLBitmapFactory()
        return this
    }
    static getInstance_0() {
        return OpenGLBitmapFactory.f_instance
    }
    createBitmap_3(l_width, l_height, l_config) {
        return OpenGLBitmap().jinit_OpenGLBitmap_1(Image.createImageWH_2(l_width, l_height))
    }
    decodeStream_1(l_inputStream) {
        return OpenGLBitmap().jinit_OpenGLBitmap_1(ImageFactory.getInstance_0().createImageFromInputStream_1(l_inputStream))
    }
    createBitmap_1(l_image) {
        return OpenGLBitmap().jinit_OpenGLBitmap_1(l_image)
    }
}


