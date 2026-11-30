; Generated Code Do Not Modify
; package org.allbinary.animation.image

class SetColorProcessor extends ModifierBaseProcessor {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "SetColorProcessor")
            return
        SetColorProcessor.f_instanceC := SetColorProcessor().jinit_SetColorProcessor_0()
    }

    initFields_SetColorProcessor() {
    }

    jinit_SetColorProcessor_0() {
        this.jinit_ModifierBaseProcessor_0()
        this.initFields_SetColorProcessor()
        return this
    }
    static getInstance_0() {
        return SetColorProcessor.f_instanceC
    }
    updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor) {
        l_imageModifierUtil.setColor_4(l_originalImage, l_imageToShow, l_index, l_basicColor)
    }
}


