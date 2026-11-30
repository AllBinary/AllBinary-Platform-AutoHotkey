; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.generator

class TransformGeneratorUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformGeneratorUtil")
            return
        TransformGeneratorUtil.f_instance := TransformGeneratorUtil().jinit_TransformGeneratorUtil_0()
    }

    initFields_TransformGeneratorUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformGeneratorUtil.f_instance
    }
    jinit_TransformGeneratorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TransformGeneratorUtil()
        return this
    }
    generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(l_abeClientInformation, l_transformInfoInterface, l_ownerTransformInfoInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Generating View: " . l_transformInfoInterface.getName_0()), this, "generate()")
            }
            l_componentInterface := TransformFactory.getInstance_0().getInstance_3(l_abeClientInformation, l_transformInfoInterface.getName_0(), l_ownerTransformInfoInterface)
            l_result := l_componentInterface.view_0()
            l_httpTransformInfoInterface := l_componentInterface.getTransformInfoInterface_0()
            l_inputOutputTypeData := InputOutputTypeData.getInstance_0()
            if ((l_result.indexOf_1("<HTML>") >= 0)) {
                l_httpTransformInfoInterface.getPropertiesHashMap_0().put_2(l_inputOutputTypeData.f_NAME, l_inputOutputTypeData.f_DEFAULT)
            } else {
                l_httpTransformInfoInterface.getPropertiesHashMap_0().put_2(l_inputOutputTypeData.f_NAME, l_inputOutputTypeData.f_DEFAULT_FRAGMENT)
            }
            StoreFileGenerator().jinit_StoreFileGenerator_1(l_componentInterface.getTransformInfoInterface_0()).process_1(l_result)
        } catch Any as jcaughtN70874e {
            jcaughtN70874 := JR.caught(jcaughtN70874e)
            if (JR.instanceOf(jcaughtN70874, "Exception")) {
                l_e := jcaughtN70874
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate a view", this, "generate()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70874
            }
        }
    }
    generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(l_abeClientInformation, l_transformInfoDomNode, l_ownerTransformInfoInterface) {
        this.generate_3(l_abeClientInformation, l_transformInfoDomNode.getTransformInfoInterface_0(), l_ownerTransformInfoInterface)
    }
    generate_3(a1, a2, a3) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "TransformInfoInterface"))
            return this.generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(a1, a2, a3)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoDomNode") && JR.isA(a3, "TransformInfoInterface"))
            return this.generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(a1, a2, a3)
        return this.generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(a1, a2, a3)
    }
}


