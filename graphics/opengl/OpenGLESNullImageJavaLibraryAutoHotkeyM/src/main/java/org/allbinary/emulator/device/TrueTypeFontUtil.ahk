; Generated Code Do Not Modify
; package org.allbinary.emulator.device

class TrueTypeFontUtil extends TrueTypeFontUtilBase {
    f_fontImage := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrueTypeFontUtil")
            return
        TrueTypeFontUtil.f_instance := TrueTypeFontUtil().jinit_TrueTypeFontUtil_0()
    }

    initFields_TrueTypeFontUtil() {
        this.f_fontImage := OpenGLESImage.f_NULL_OPENGL_IMAGE
    }
    static getInstance_0() {
        return TrueTypeFontUtil.f_instance
    }
    jinit_TrueTypeFontUtil_0() {
        this.jinit_TrueTypeFontUtilBase_1(1)
        this.initFields_TrueTypeFontUtil()
        return this
    }
    getAsTextureSize_1(l_textureSize) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCellSize_1(l_cellSize) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getFontBitmap_4(l_filename, l_fontSize, l_cellSize, l_basicColor) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    saveFontAtlasAsFile_0() {
    }
    getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getFontWidths_2(l_filename, l_fontSize) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


