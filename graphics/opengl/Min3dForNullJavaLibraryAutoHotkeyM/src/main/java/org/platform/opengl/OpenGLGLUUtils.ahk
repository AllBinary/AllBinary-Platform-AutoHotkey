; Generated Code Do Not Modify
; package org.platform.opengl

class OpenGLGLUUtils extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLGLUUtils")
            return
        OpenGLGLUUtils.f_instance := OpenGLGLUUtils().jinit_OpenGLGLUUtils_0()
    }

    initFields_OpenGLGLUUtils() {
    }

    jinit_OpenGLGLUUtils_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLGLUUtils()
        return this
    }
    static getInstance_0() {
        return OpenGLGLUUtils.f_instance
    }
    makeByteBuffer_2(l_bmp, l_flip) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_openGLESImage, l_border, l_flip) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean(l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_bitmap, l_border, l_flip) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    texImage2D_8(a1, a2, a3, a4, a5, a6, a7, a8) {
        if (JR.isA(a1, "GL10") && JR.isStr(a2) && JR.isInt(a3) && JR.isInt(a4) && JR.isBool(a5) && JR.isA(a6, "OpenGLESImage") && JR.isInt(a7) && JR.isBool(a8))
            return this.texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(a1, a2, a3, a4, a5, a6, a7, a8)
        if (JR.isA(a1, "GL10") && JR.isStr(a2) && JR.isInt(a3) && JR.isInt(a4) && JR.isBool(a5) && JR.isA(a6, "OpenGLBitmap") && JR.isInt(a7) && JR.isBool(a8))
            return this.texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean(a1, a2, a3, a4, a5, a6, a7, a8)
        return this.texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(a1, a2, a3, a4, a5, a6, a7, a8)
    }
}


