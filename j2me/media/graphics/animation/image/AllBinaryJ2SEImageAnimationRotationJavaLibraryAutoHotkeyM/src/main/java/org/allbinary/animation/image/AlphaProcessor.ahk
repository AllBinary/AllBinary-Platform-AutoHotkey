; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AlphaProcessor extends ModifierBaseProcessor {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "AlphaProcessor")
            return
        AlphaProcessor.f_instanceC := AlphaProcessor().jinit_AlphaProcessor_0()
    }

    initFields_AlphaProcessor() {
    }

    jinit_AlphaProcessor_0() {
        this.jinit_ModifierBaseProcessor_0()
        this.initFields_AlphaProcessor()
        return this
    }
    static getInstance_0() {
        return AlphaProcessor.f_instanceC
    }
    updateAlpha_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha) {
        l_imageModifierUtil.setAlpha_4(l_originalImage, l_imageToShow, l_index, l_alpha)
    }
}


