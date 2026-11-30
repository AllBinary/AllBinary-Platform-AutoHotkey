; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class TagWorkFlowFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TagWorkFlowFactory")
            return
        TagWorkFlowFactory.f_instance := TagWorkFlowFactory().jinit_TagWorkFlowFactory_0()
    }

    initFields_TagWorkFlowFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TagWorkFlowFactory.f_instance
    }
    jinit_TagWorkFlowFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TagWorkFlowFactory()
        return this
    }
    getInstance_3(l_abeClientInformation, l_propertiesHashMap, l_pageContext) {
        try {
            l_workFlowClassName := l_propertiesHashMap.get_1(DynamicObjectData.f_NAME)
            l_params := JR.newArray(2, JNull)
            l_classes := JR.newArray(2, JNull)
            l_classes[1] := JR.getClass(l_propertiesHashMap)
            l_classes[2] := AbeFactory.getInstance_0().getClass_2(l_abeClientInformation, "javax.servlet.jsp.PageContext")
            l_params[1] := l_propertiesHashMap
            l_params[2] := l_pageContext
            return AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_workFlowClassName, l_classes, l_params)
        } catch Any as jcaughtN69680e {
            jcaughtN69680 := JR.caught(jcaughtN69680e)
            if (JR.instanceOf(jcaughtN69680, "LicensingException")) {
                l_e := jcaughtN69680
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_workFlowClassName := l_propertiesHashMap.get_1(DynamicObjectData.f_NAME)
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failed To Get Instance: ")
                l_stringBuffer.append_1(l_workFlowClassName)
                l_stringBuffer.append_1("->")
                l_stringBuffer.append_1(JR.getClass(TagWorkFlowFactory.f_instance).getName_0())
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69680, "Exception")) {
                l_e := jcaughtN69680
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_workFlowClassName := l_propertiesHashMap.get_1(DynamicObjectData.f_NAME)
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failed To Get Instance: ")
                l_stringBuffer.append_1(l_workFlowClassName)
                l_stringBuffer.append_1("->")
                l_stringBuffer.append_1(JR.getClass(TagWorkFlowFactory.f_instance).getName_0())
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69680
            }
        }
    }
}


