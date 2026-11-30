; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class TransformFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformFactory")
            return
        TransformFactory.f_instance := TransformFactory().jinit_TransformFactory_0()
    }

    initFields_TransformFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        return TransformFactory.f_instance
    }
    jinit_TransformFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformFactory()
        return this
    }
    getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface(l_abeClientInformation, l_viewName, l_ownerTransformInfoInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Creating Transform: " . l_viewName), this, this.f_commonStrings.f_GET_INSTANCE)
            }
            l_ownerTransformInfoHttpInterface := l_ownerTransformInfoInterface
            l_transformInfoEntity := TransformInfoEntityBuilder.getInstance_0()
            l_transformInfoInterface := l_transformInfoEntity.get_3(l_viewName, l_ownerTransformInfoHttpInterface.getPropertiesHashMap_0(), l_ownerTransformInfoHttpInterface.getPageContext_0())
            if ((l_transformInfoInterface == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1(("No Such View In DB: " . l_viewName)))
            }
            l_transformInfoInterface.setChild_0()
            l_anyType := TransformInfoObjectFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_transformInfoInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Created Transform: " . l_viewName), this, this.f_commonStrings.f_GET_INSTANCE)
            }
            return l_anyType
        } catch Any as jcaughtN73369e {
            jcaughtN73369 := JR.caught(jcaughtN73369e)
            if (JR.instanceOf(jcaughtN73369, "Exception")) {
                l_e := jcaughtN73369
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73369
            }
        }
    }
    getInstance_3_AbeClientInformationInterface_HashMap_PageContext(l_abeClientInformation, l_propertiesHashMap, l_pageContext) {
        try {
            l_transformInfoData := TransformInfoData.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Creating Transform: " . JR.str(l_propertiesHashMap.get_1(l_transformInfoData.f_NAME))), this, this.f_commonStrings.f_GET_INSTANCE)
            }
            l_transformInfoEntity := TransformInfoEntityBuilder.getInstance_0()
            l_transformInfoInterface := l_transformInfoEntity.get_3(l_propertiesHashMap.get_1(l_transformInfoData.f_NAME), l_propertiesHashMap, l_pageContext)
            if ((l_transformInfoInterface != JNull)) {
                l_transformInfoInterface.override_1(l_propertiesHashMap)
            } else {
                l_transformInfoInterface := TransformInfoHttpFactory.getInstance_2(l_propertiesHashMap, l_pageContext)
            }
            l_anyType := TransformInfoObjectFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_transformInfoInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Created Transform: " . JR.str(l_propertiesHashMap.get_1(l_transformInfoData.f_NAME))), this, this.f_commonStrings.f_GET_INSTANCE)
            }
            return l_anyType
        } catch Any as jcaughtN74300e {
            jcaughtN74300 := JR.caught(jcaughtN74300e)
            if (JR.instanceOf(jcaughtN74300, "Exception")) {
                l_e := jcaughtN74300
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failed To Get Instance: ")
                l_stringBuffer.append_1(l_propertiesHashMap.get_1(TransformInfoData.getInstance_0().f_NAME))
                l_stringBuffer.append_1("->TransformFactory")
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74300
            }
        }
    }
    getInstance_2(l_abeClientInformation, l_transformInfoInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Creating Transform: " . l_transformInfoInterface.getName_0()), this, "getInstance(TransformInfoInterface)")
            }
            l_anyType := TransformInfoObjectFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_transformInfoInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                this.f_logUtil.putF_3(("Created Transform: " . l_transformInfoInterface.getName_0()), this, "getInstance(TransformInfoInterface)")
            }
            return l_anyType
        } catch Any as jcaughtN75531e {
            jcaughtN75531 := JR.caught(jcaughtN75531e)
            if (JR.instanceOf(jcaughtN75531, "Exception")) {
                l_e := jcaughtN75531
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(TransformInfoInterface)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75531
            }
        }
    }
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isStr(a2) && JR.isA(a3, "TransformInfoInterface"))
            return this.getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface(a1, a2, a3)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "HashMap") && JR.isA(a3, "PageContext"))
            return this.getInstance_3_AbeClientInformationInterface_HashMap_PageContext(a1, a2, a3)
        return this.getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface(a1, a2, a3)
    }
}


