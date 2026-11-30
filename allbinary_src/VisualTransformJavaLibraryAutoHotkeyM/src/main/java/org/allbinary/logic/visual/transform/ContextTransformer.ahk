; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class ContextTransformer extends BasicTransformer {

    initFields_ContextTransformer() {
    }
    jinit_ContextTransformer_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_BasicTransformer_2(l_abeClientInformation, l_transformInfoInterface)
        this.initFields_ContextTransformer()
        this.setURIResolver_1(ContextUriResolver().jinit_ContextUriResolver_1(this.getURIResolver_0()))
        return this
    }
}


