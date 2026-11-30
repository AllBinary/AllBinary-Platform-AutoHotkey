; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImageProperties extends JObject {
    f_textureID := 0
    f_scaleX := 0.0
    f_scaleY := 0.0
    f_scaleX2 := 0.0
    f_scaleY2 := 0.0
    f_angle := 0
    f_redf := 0.0
    f_greenf := 0.0
    f_bluef := 0.0
    f_alphaf := 0.0

    initFields_OpenGLESImageProperties() {
        this.f_textureID := JR.i32(-(1))
        this.f_scaleX := JR.f32(1.0)
        this.f_scaleY := JR.f32(1.0)
        this.f_scaleX2 := JR.f32(1.0)
        this.f_scaleY2 := JR.f32(1.0)
        this.f_redf := JR.f32(1.0)
        this.f_greenf := JR.f32(1.0)
        this.f_bluef := JR.f32(1.0)
        this.f_alphaf := JR.f32(1.0)
    }

    jinit_OpenGLESImageProperties_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESImageProperties()
        return this
    }
}


