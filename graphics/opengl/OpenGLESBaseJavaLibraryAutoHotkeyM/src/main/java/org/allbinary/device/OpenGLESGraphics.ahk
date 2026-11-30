; Generated Code Do Not Modify
; package org.allbinary.device

class OpenGLESGraphics extends Graphics {
    static jinterfaces := " OpenGLSurfaceChangedInterface GraphicsInterface "
    f_commonStrings := JNull
    f_gl := JNull

    initFields_OpenGLESGraphics() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_gl := NullGL10.f_NULL_GL10
    }
    jinit_OpenGLESGraphics_0() {
        this.jinit_Graphics_0()
        this.initFields_OpenGLESGraphics()
        return this
    }
    updateGL_1(l_gl) {
    }
    set_1(l_gl) {
    }
    init_0() {
    }
    update_0() {
    }
    setOrthoginalMode_0() {
    }
    setCameraMode_0() {
    }
    getGl10_0() {
        return this.f_gl
    }
    setFontDebug_2(l_font, l_fontDebug) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


