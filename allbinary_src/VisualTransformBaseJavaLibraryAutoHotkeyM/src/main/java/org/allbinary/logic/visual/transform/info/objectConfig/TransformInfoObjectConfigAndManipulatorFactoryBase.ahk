; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigAndManipulatorFactoryBase extends JObject {
    static jinterfaces := " TransformInfoObjectConfigAndManipulatorFactoryInterface "
    f_commonStrings := JNull

    initFields_TransformInfoObjectConfigAndManipulatorFactoryBase() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfigAndManipulatorFactoryBase()
        return this
    }
    getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getInstance_2(l_abeClientInformation, l_transformInfoInterface) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(l_abeClientInformation, l_transformInfoInterface, l_document) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "AbPath"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "Document"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(a1, a2, a3)
        return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
    }
}


