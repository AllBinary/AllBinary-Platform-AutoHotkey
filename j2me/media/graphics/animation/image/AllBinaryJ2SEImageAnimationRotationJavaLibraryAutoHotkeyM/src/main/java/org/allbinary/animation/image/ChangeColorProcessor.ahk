; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ChangeColorProcessor extends ModifierBaseProcessor {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "ChangeColorProcessor")
            return
        ChangeColorProcessor.f_instanceC := ChangeColorProcessor().jinit_ChangeColorProcessor_0()
    }

    initFields_ChangeColorProcessor() {
    }

    jinit_ChangeColorProcessor_0() {
        this.jinit_ModifierBaseProcessor_0()
        this.initFields_ChangeColorProcessor()
        return this
    }
    static getInstance_0() {
        return ChangeColorProcessor.f_instanceC
    }
    updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor) {
        l_imageModifierUtil.changeColor_4(l_originalImage, l_imageToShow, l_index, l_basicColor)
    }
}


