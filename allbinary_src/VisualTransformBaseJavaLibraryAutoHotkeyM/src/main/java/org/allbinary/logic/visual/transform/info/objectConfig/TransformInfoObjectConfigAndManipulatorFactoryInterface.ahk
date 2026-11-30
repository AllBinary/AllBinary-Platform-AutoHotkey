; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigAndManipulatorFactoryInterface extends JObject {

    jinit_TransformInfoObjectConfigAndManipulatorFactoryInterface_0() {
        return this
    }
    
    
    
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "AbPath"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "Document"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(a1, a2, a3)
        return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
    }
}


