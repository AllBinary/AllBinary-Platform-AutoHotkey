; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class OverrideStoreTransformInfoObjectConfig extends GenericStoreTransformInfoObjectConfig {

    initFields_OverrideStoreTransformInfoObjectConfig() {
    }
    jinit_OverrideStoreTransformInfoObjectConfig_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_GenericStoreTransformInfoObjectConfig_2(l_abeClientInformation, l_transformInfoInterface)
        this.initFields_OverrideStoreTransformInfoObjectConfig()
        return this
    }
    jinit_OverrideStoreTransformInfoObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_document) {
        this.jinit_GenericStoreTransformInfoObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_document)
        this.initFields_OverrideStoreTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    jinit_OverrideStoreTransformInfoObjectConfig_4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type) {
        this.jinit_GenericStoreTransformInfoObjectConfig_4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type)
        this.initFields_OverrideStoreTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    generate_1(l_objectConfigDocument) {
        l_newObjectConfigDocument := super.generate_1(l_objectConfigDocument)
        return l_newObjectConfigDocument
    }
}


