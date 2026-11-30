; Generated Code Do Not Modify
; package views

class ValidationOnlyTempUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ValidationOnlyTempUtil")
            return
        ValidationOnlyTempUtil.f_instance := ValidationOnlyTempUtil().jinit_ValidationOnlyTempUtil_0()
    }

    initFields_ValidationOnlyTempUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return ValidationOnlyTempUtil.f_instance
    }
    jinit_ValidationOnlyTempUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ValidationOnlyTempUtil()
        return this
    }
    view_1(l_validationComponentInterface) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("View Name: " . l_validationComponentInterface.getTransformInfoInterface_0().getName_0()), this, "view()")
            }
            return StringUtil.getInstance_0().f_EMPTY_STRING
        } catch Any as jcaughtN69007e {
            jcaughtN69007 := JR.caught(jcaughtN69007e)
            if (JR.instanceOf(jcaughtN69007, "Exception")) {
                l_e := jcaughtN69007
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69007
            }
        }
    }
}


