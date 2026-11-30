; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class StoreTransformer extends BasicTransformer {

    initFields_StoreTransformer() {
    }
    jinit_StoreTransformer_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_BasicTransformer_2(l_abeClientInformation, l_transformInfoInterface)
        this.initFields_StoreTransformer()
        this.setURIResolver_1(StoreUriResolver().jinit_StoreUriResolver_2(this.getTransformInfoInterface_0(), this.getURIResolver_0()))
        return this
    }
}


