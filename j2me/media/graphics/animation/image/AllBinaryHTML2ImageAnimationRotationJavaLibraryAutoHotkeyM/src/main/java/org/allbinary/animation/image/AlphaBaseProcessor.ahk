; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AlphaBaseProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AlphaBaseProcessor")
            return
        AlphaBaseProcessor.f_instance := AlphaBaseProcessor().jinit_AlphaBaseProcessor_0()
    }

    initFields_AlphaBaseProcessor() {
    }

    jinit_AlphaBaseProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_AlphaBaseProcessor()
        return this
    }
    static getInstance_0() {
        return AlphaBaseProcessor.f_instance
    }
    setAlpha_4(l_imageModifierUtil, l_originalImage, l_imageToShow, l_alpha) {
    }
}


