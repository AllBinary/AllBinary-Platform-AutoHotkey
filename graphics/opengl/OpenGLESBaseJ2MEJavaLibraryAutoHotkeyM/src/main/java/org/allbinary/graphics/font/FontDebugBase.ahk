; Generated Code Do Not Modify
; package org.allbinary.graphics.font

class FontDebugBase extends JObject {
    f_SET_FONT := JNull
    static f_instanceBase := JNull

    static __New() {
        if (this.Prototype.__Class != "FontDebugBase")
            return
        FontDebugBase.f_instanceBase := FontDebugBase().jinit_FontDebugBase_0()
    }

    initFields_FontDebugBase() {
        this.f_SET_FONT := "setFont"
    }

    jinit_FontDebugBase_0() {
        this.jinit_JObject_0()
        this.initFields_FontDebugBase()
        return this
    }
    static getInstance_0() {
        return FontDebugBase.f_instanceBase
    }
    debugMetrics_4(l_currentFont, l_convertedTextSize, l_displayMetrics, l_stringBuffer) {
    }
    debugDpi_2(l_densityDpi, l_stringBuffer) {
    }
    debugDimension_4(l_currentFont, l_convertedTextSize, l_longestDimensionTotalPixels, l_stringBuffer) {
    }
}


