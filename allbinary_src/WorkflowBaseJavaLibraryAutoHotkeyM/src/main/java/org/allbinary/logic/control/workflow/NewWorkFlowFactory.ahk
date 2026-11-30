; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class NewWorkFlowFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NewWorkFlowFactory")
            return
        NewWorkFlowFactory.f_instance := NewWorkFlowFactory().jinit_NewWorkFlowFactory_0()
    }

    initFields_NewWorkFlowFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return NewWorkFlowFactory.f_instance
    }
    jinit_NewWorkFlowFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NewWorkFlowFactory()
        return this
    }
    getInstance_3(l_abeClientInformation, l_hashMap, l_pageContext) {
        try {
            l_className := l_hashMap.get_1(DynamicObjectData.f_NAME)
            l_params := JR.newArray(2, JNull)
            l_classes := JR.newArray(2, JNull)
            l_classes[1] := JR.getClass(l_hashMap)
            l_classes[2] := AbeFactory.getInstance_0().getClass_2(l_abeClientInformation, "javax.servlet.jsp.PageContext")
            l_params[1] := l_hashMap
            l_params[2] := l_pageContext
            l_anyType := AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_className, l_classes, l_params)
            return WorkFlowWrapper().jinit_WorkFlowWrapper_1(l_anyType)
        } catch Any as jcaughtN69812e {
            jcaughtN69812 := JR.caught(jcaughtN69812e)
            if (JR.instanceOf(jcaughtN69812, "LicensingException")) {
                l_e := jcaughtN69812
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getInstance(HashMap)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69812, "Exception")) {
                l_e := jcaughtN69812
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getInstance(HashMap)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69812
            }
        }
    }
    getInstance_2(l_abeClientInformation, l_className) {
        try {
            l_stringUtil := StringUtil.getInstance_0()
            if (((l_className != JNull) && (l_className.compareTo_1(l_stringUtil.f_EMPTY_STRING) != 0))) {
                l_anyType := AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_className, JNull, JNull)
                return WorkFlowWrapper().jinit_WorkFlowWrapper_1(l_anyType)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("No WorkFlow ClassName"))
            }
        } catch Any as jcaughtN70921e {
            jcaughtN70921 := JR.caught(jcaughtN70921e)
            if (JR.instanceOf(jcaughtN70921, "LicensingException")) {
                l_e := jcaughtN70921
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70921, "Exception")) {
                l_e := jcaughtN70921
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70921
            }
        }
    }
}


