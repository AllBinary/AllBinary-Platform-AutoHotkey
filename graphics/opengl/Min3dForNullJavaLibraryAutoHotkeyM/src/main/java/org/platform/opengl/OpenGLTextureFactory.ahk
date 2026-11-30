; Generated Code Do Not Modify
; package org.platform.opengl

class OpenGLTextureFactory extends PlatformTextureBaseFactory {
    f_gluUtils := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLTextureFactory")
            return
        OpenGLTextureFactory.f_instance := OpenGLTextureFactory().jinit_OpenGLTextureFactory_0()
    }

    initFields_OpenGLTextureFactory() {
        this.f_gluUtils := OpenGLGLUUtils.getInstance_0()
    }
    static getInstance_0() {
        return OpenGLTextureFactory.f_instance
    }
    jinit_OpenGLTextureFactory_0() {
        this.jinit_PlatformTextureBaseFactory_0()
        this.initFields_OpenGLTextureFactory()
        return this
    }
    load_6(l_gl, l_target, l_level, l_image, l_border, l_flip) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


