; Generated Code Do Not Modify
; package org.allbinary.graphics.threed

class SWTJOGLProcessor extends JObject {
    static jinterfaces := " Runnable "
    f_glHolder := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SWTJOGLProcessor")
            return
        SWTJOGLProcessor.f_instance := SWTJOGLProcessor().jinit_SWTJOGLProcessor_0()
    }

    initFields_SWTJOGLProcessor() {
        this.f_glHolder := SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1().jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0()
    }

    jinit_SWTJOGLProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_SWTJOGLProcessor()
        return this
    }
    static getInstance_0() {
        return SWTJOGLProcessor.f_instance
    }
    init_2(l_display, l_comp) {
    }
    isHolderCreated_0() {
        return this.f_glHolder.f_isCreated
    }
    setRenderer_1(l_renderer) {
    }
    isJOGL_0() {
        return false
    }
    createSurface_0() {
    }
    onSurfaceCreated_0() {
    }
    onSurfaceChangedForEvent_1(l_event) {
    }
    onSurfaceChanged_0() {
    }
    onSurfaceChangedWH_2(l_width, l_height) {
    }
    addListener_0() {
    }
    addListeners_1(l_midlet) {
    }
    run_0() {
    }
    clear_0() {
    }
    setCustom_3(l_width, l_height, l_ratio) {
    }
    setRatioProcessor_1(l_ratioProcessor) {
    }
    charWidth_2(l_font, l_ch) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    charsWidth_4(l_font, l_ch, l_offset, l_length) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    stringWidth_2(l_font, l_str) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    substringWidth_4(l_font, l_str, l_offset, l_len) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}

class SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 extends GLHolder {

    initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1() {
    }
        jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0() {
            this.jinit_GLHolder_0()
            this.initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1()
            return this
        }
        run_1_Any(l_renderer) {
        }
    run_1_AllBinaryRendererBase2(a1) {
        return JR.superCall(GLHolder, this, "run_1_AllBinaryRendererBase2", "run_1", a1)
    }
    run_1(a1) {
        if (JR.isA(a1, "AllBinaryRendererBase2"))
            return this.run_1_AllBinaryRendererBase2(a1)
        return this.run_1_Any(a1)
    }
}


