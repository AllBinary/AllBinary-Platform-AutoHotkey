; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class TransformInfoCustomUriTransformer extends BasicTransformer {

    initFields_TransformInfoCustomUriTransformer() {
    }
    jinit_TransformInfoCustomUriTransformer_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_BasicTransformer_2(l_abeClientInformation, l_transformInfoInterface)
        this.initFields_TransformInfoCustomUriTransformer()
        l_transformInfoObjectConfigInterface := TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_transformInfoInterface)
        this.setURIResolver_1(CustomUriResolver().jinit_CustomUriResolver_2(l_transformInfoObjectConfigInterface.getImportUriPath_0(), this.getURIResolver_0()))
        return this
    }
}


