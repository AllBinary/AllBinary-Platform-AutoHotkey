; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ModifierBaseProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ModifierBaseProcessor")
            return
        ModifierBaseProcessor.f_instance := ModifierBaseProcessor().jinit_ModifierBaseProcessor_0()
    }

    initFields_ModifierBaseProcessor() {
    }

    jinit_ModifierBaseProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_ModifierBaseProcessor()
        return this
    }
    static getInstance_0() {
        return ModifierBaseProcessor.f_instance
    }
    updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor) {
    }
    updateAlpha_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha) {
    }
}


