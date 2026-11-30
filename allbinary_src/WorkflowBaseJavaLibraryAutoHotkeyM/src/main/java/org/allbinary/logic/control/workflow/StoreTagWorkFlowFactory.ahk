; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class StoreTagWorkFlowFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreTagWorkFlowFactory")
            return
        StoreTagWorkFlowFactory.f_instance := StoreTagWorkFlowFactory().jinit_StoreTagWorkFlowFactory_0()
    }

    initFields_StoreTagWorkFlowFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return StoreTagWorkFlowFactory.f_instance
    }
    jinit_StoreTagWorkFlowFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StoreTagWorkFlowFactory()
        return this
    }
    getInstance_3(l_abeClientInformation, l_propertiesHashMap, l_pageContext) {
        try {
            l_workFlowClassName := l_propertiesHashMap.get_1(DynamicObjectData.f_NAME)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Creating WorkFlow: ")
                l_stringBuffer.append_1(l_workFlowClassName)
                l_stringBuffer.append_1("->")
                l_stringBuffer.append_1(JR.getClass(StoreTagWorkFlowFactory.f_instance).getName_0())
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE)
            }
            l_params := JR.newArray(2, JNull)
            l_classes := JR.newArray(2, JNull)
            l_classes[1] := JR.getClass(l_propertiesHashMap)
            l_classes[2] := AbeFactory.getInstance_0().getClass_2(l_abeClientInformation, "javax.servlet.jsp.PageContext")
            l_params[1] := l_propertiesHashMap
            l_params[2] := l_pageContext
            return AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_workFlowClassName, l_classes, l_params)
        } catch Any as jcaughtN69694e {
            jcaughtN69694 := JR.caught(jcaughtN69694e)
            if (JR.instanceOf(jcaughtN69694, "LicensingException")) {
                l_e := jcaughtN69694
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_workFlowClassName := l_propertiesHashMap.get_1(DynamicObjectData.f_NAME)
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Creating WorkFlow: ")
                l_stringBuffer.append_1(l_workFlowClassName)
                l_stringBuffer.append_1("->")
                l_stringBuffer.append_1(JR.getClass(StoreTagWorkFlowFactory.f_instance).getName_0())
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69694, "Exception")) {
                l_e := jcaughtN69694
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_workFlowClassName := l_propertiesHashMap.get_1(DynamicObjectData.f_NAME)
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Error Creating WorkFlow: ")
                l_stringBuffer.append_1(l_workFlowClassName)
                l_stringBuffer.append_1("->")
                l_stringBuffer.append_1(JR.getClass(StoreTagWorkFlowFactory.f_instance).getName_0())
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69694
            }
        }
    }
}


