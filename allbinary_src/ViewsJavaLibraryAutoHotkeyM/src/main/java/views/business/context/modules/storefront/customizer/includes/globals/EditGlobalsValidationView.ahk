; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.globals

class EditGlobalsValidationView extends GlobalsView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditGlobalsValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditGlobalsValidationView_1(l_transformInfoInterface) {
        this.jinit_GlobalsView_1(l_transformInfoInterface)
        this.initFields_EditGlobalsValidationView()
        return this
    }
    isValid_0() {
        try {
            l_isValid := true
            return l_isValid
        } catch Any as jcaughtN70258e {
            jcaughtN70258 := JR.caught(jcaughtN70258e)
            if (JR.instanceOf(jcaughtN70258, "Exception")) {
                l_e := jcaughtN70258
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70258
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70532e {
            jcaughtN70532 := JR.caught(jcaughtN70532e)
            if (JR.instanceOf(jcaughtN70532, "Exception")) {
                l_e := jcaughtN70532
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70532
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


