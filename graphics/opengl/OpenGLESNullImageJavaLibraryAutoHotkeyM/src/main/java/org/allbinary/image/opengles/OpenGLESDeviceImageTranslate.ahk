; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESDeviceImageTranslate extends OpenGLESImageTranslate {
    f_translateX := 0.0
    f_translateY := 0.0
    f_translateX2 := 0.0
    f_translateY2 := 0.0

    initFields_OpenGLESDeviceImageTranslate() {
        this.f_translateX := JR.f32(0.0)
        this.f_translateY := JR.f32(0.0)
        this.f_translateX2 := JR.f32(0.0)
        this.f_translateY2 := JR.f32(0.0)
    }

    jinit_OpenGLESDeviceImageTranslate_0() {
        this.jinit_OpenGLESImageTranslate_0()
        this.initFields_OpenGLESDeviceImageTranslate()
        return this
    }
    translate_4(l_gl, l_openGLESImage, l_x, l_y) {
        l_openGLESImage.f_imageProcessor.translate_3(l_gl, JR.f32(this.f_translateX + (JR.f32(l_openGLESImage.f_openGLESImageProperties.f_scaleX * l_x))), JR.f32(this.f_translateY + (JR.f32(l_openGLESImage.f_openGLESImageProperties.f_scaleY * l_y))))
    }
    translate2_2(l_gl, l_openGLESImage) {
        l_openGLESImage.f_imageProcessor.translate_3(l_gl, this.f_translateX2, this.f_translateY2)
    }
}


