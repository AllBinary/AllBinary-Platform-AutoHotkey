; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpStoreNoManipulation extends TransformInfoHttpStore {

    initFields_TransformInfoHttpStoreNoManipulation() {
    }
    jinit_TransformInfoHttpStoreNoManipulation_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TransformInfoHttpStore_2(l_propertiesHashMap, l_pageContext)
        this.initFields_TransformInfoHttpStoreNoManipulation()
        return this
    }
    setObjectConfigFile_1(l_value) {
        this.setObjectConfigFileName_1(l_value)
        this.setObjectConfigInterface_1(TransformInfoObjectConfigNoManipulationFactory.getInstance_0().getInstance_2(this, this.getObjectConfigFilePath_0()))
    }
    setObjectConfig_1(l_value) {
        throw JR.throwable(Exception().jinit_Exception_1("Should not set from config"))
    }
}


