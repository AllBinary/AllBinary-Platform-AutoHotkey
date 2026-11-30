; Generated Code Do Not Modify
; package taghelpers

class ValidationViewHelper extends ViewHelper {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_viewInterface := JNull

    initFields_ValidationViewHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ValidationViewHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ViewHelper_2(l_hashMap, l_pageContext)
        this.initFields_ValidationViewHelper()
        this.f_viewInterface := this.getViewObject_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3("Started", this, this.f_commonStrings.f_IS_VALID)
            }
            return this.f_viewInterface.isValid_0()
        } catch Any as jcaughtN69631e {
            jcaughtN69631 := JR.caught(jcaughtN69631e)
            if (JR.instanceOf(jcaughtN69631, "Exception")) {
                l_e := jcaughtN69631
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69631
            }
        }
    }
    validationInfo_0() {
        try {
            return this.f_viewInterface.validationInfo_0()
        } catch Any as jcaughtN70002e {
            jcaughtN70002 := JR.caught(jcaughtN70002e)
            if (JR.instanceOf(jcaughtN70002, "Exception")) {
                l_e := jcaughtN70002
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "validationInfo()", l_e)
            }
            return "Unknown Validation Error"
            } else {
                throw jcaughtN70002
            }
        }
    }
    toValidationInfoDoc_0() {
        try {
            return this.f_viewInterface.toValidationInfoDoc_0()
        } catch Any as jcaughtN70232e {
            jcaughtN70232 := JR.caught(jcaughtN70232e)
            if (JR.instanceOf(jcaughtN70232, "Exception")) {
                l_e := jcaughtN70232
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toValidationInfoDoc()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70232
            }
        }
    }
    toValidationInfoNode_1(l_document) {
        try {
            return this.f_viewInterface.toValidationInfoNode_1(l_document)
        } catch Any as jcaughtN70461e {
            jcaughtN70461 := JR.caught(jcaughtN70461e)
            if (JR.instanceOf(jcaughtN70461, "Exception")) {
                l_e := jcaughtN70461
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toValidationInfoNode()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70461
            }
        }
    }
}


