; Generated Code Do Not Modify
; package admin.taghelpers

class HelperFactory extends JObject {
    f_logUtil := JNull

    initFields_HelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_HelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HelperFactory()
        return this
    }
    static getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_httpServletRequest) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_params := JR.newArray(2, JNull)
            l_classes := JR.newArray(2, JNull)
            l_abeFactory := AbeFactory.getInstance_0()
            l_classes[1] := JR.getClass(l_hashMap)
            l_classes[2] := l_abeFactory.getClass_2(l_abeClientInformation, "javax.servlet.http.HttpServletRequest")
            l_params[1] := l_hashMap
            l_params[2] := l_httpServletRequest
            l_anyType := l_abeFactory.getInstance_4(l_abeClientInformation, l_className, l_classes, l_params)
            return l_anyType
        } catch Any as jcaughtN69422e {
            jcaughtN69422 := JR.caught(jcaughtN69422e)
            if (JR.instanceOf(jcaughtN69422, "LicensingException")) {
                l_e := jcaughtN69422
            l_error := ((("Failed To Get Instance Args: HashMap=" . l_hashMap.toString_0()) . " HttpServletRequest=") . JR.str(l_httpServletRequest))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_logUtil.put_4(l_error, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69422, "Exception")) {
                l_e := jcaughtN69422
            l_error := "Failed To Get Instance"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_logUtil.put_4(l_error, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN69422
            }
        }
    }
    static getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_pageContext) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_params := JR.newArray(2, JNull)
            l_classes := JR.newArray(2, JNull)
            l_abeFactory := AbeFactory.getInstance_0()
            l_classes[1] := JR.getClass(l_hashMap)
            l_classes[2] := l_abeFactory.getClass_2(l_abeClientInformation, "javax.servlet.jsp.PageContext")
            l_params[1] := l_hashMap
            l_params[2] := l_pageContext
            l_anyType := l_abeFactory.getInstance_4(l_abeClientInformation, l_className, l_classes, l_params)
            return l_anyType
        } catch Any as jcaughtN70524e {
            jcaughtN70524 := JR.caught(jcaughtN70524e)
            if (JR.instanceOf(jcaughtN70524, "LicensingException")) {
                l_e := jcaughtN70524
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_error := ((("Failed To Get Instance Args: HashMap=" . l_hashMap.toString_0()) . " PageContext=") . JR.str(l_pageContext))
                l_logUtil.put_4(l_error, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70524, "Exception")) {
                l_e := jcaughtN70524
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70524
            }
        }
    }
    static getInstance_6(l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_specialhashMap, l_pageContext) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_params := JR.newArray(3, JNull)
            l_classes := JR.newArray(3, JNull)
            l_abeFactory := AbeFactory.getInstance_0()
            l_classes[1] := JR.getClass(l_hashMap)
            l_classes[2] := JR.getClass(l_specialhashMap)
            l_classes[3] := l_abeFactory.getClass_2(l_abeClientInformation, "javax.servlet.jsp.PageContext")
            l_params[1] := l_hashMap
            l_params[2] := l_specialhashMap
            l_params[3] := l_pageContext
            l_anyType := l_abeFactory.getInstance_4(l_abeClientInformation, l_className, l_classes, l_params)
            return l_anyType
        } catch Any as jcaughtN71653e {
            jcaughtN71653 := JR.caught(jcaughtN71653e)
            if (JR.instanceOf(jcaughtN71653, "LicensingException")) {
                l_e := jcaughtN71653
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_error := ((("Failed To Get Instance Args: HashMap=" . l_hashMap.toString_0()) . " PageContext=") . JR.str(l_pageContext))
                l_logUtil.put_4(l_error, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71653, "Exception")) {
                l_e := jcaughtN71653
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71653
            }
        }
    }
    static getInstance_3(l_abeClientInformation, l_factoryName, l_className) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_anyType := AbeFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_className)
            return l_anyType
        } catch Any as jcaughtN72892e {
            jcaughtN72892 := JR.caught(jcaughtN72892e)
            if (JR.instanceOf(jcaughtN72892, "LicensingException")) {
                l_e := jcaughtN72892
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN72892, "Exception")) {
                l_e := jcaughtN72892
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, (l_factoryName . "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72892
            }
        }
    }
    static getInstance_5(a1, a2, a3, a4, a5) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isStr(a2) && JR.isStr(a3) && JR.isA(a4, "HashMap") && JR.isA(a5, "HttpServletRequest"))
            return this.getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(a1, a2, a3, a4, a5)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isStr(a2) && JR.isStr(a3) && JR.isA(a4, "HashMap") && JR.isA(a5, "PageContext"))
            return this.getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext(a1, a2, a3, a4, a5)
        return this.getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(a1, a2, a3, a4, a5)
    }
}


