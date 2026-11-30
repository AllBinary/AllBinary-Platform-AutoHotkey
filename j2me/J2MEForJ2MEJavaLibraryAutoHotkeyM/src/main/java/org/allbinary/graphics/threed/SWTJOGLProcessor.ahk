; Generated Code Do Not Modify
; package org.allbinary.graphics.threed

class SWTJOGLProcessor extends JObject {
    static jinterfaces := " Runnable "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SWTJOGLProcessor")
            return
        SWTJOGLProcessor.f_instance := SWTJOGLProcessor().jinit_SWTJOGLProcessor_0()
    }

    initFields_SWTJOGLProcessor() {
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
        return true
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
    isPortraitRatioProcessor_0() {
        return true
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


