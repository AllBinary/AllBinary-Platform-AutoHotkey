; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigAndManipulatorFactoryInterface extends JObject {

    jinit_TransformInfoObjectConfigAndManipulatorFactoryInterface_0() {
        return this
    }
    getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath) {
        throw JR.abstractMethod("getInstance")
    }
    getInstance_2(l_abeClientInformation, l_transformInfoInterface) {
        throw JR.abstractMethod("getInstance")
    }
    getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(l_abeClientInformation, l_transformInfoInterface, l_document) {
        throw JR.abstractMethod("getInstance")
    }
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "AbPath"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "Document"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(a1, a2, a3)
        return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
    }
}


