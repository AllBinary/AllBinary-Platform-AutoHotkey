; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.globals

class InsertGlobalsValidationView extends GlobalsView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_InsertGlobalsValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertGlobalsValidationView_1(l_transformInfoInterface) {
        this.jinit_GlobalsView_1(l_transformInfoInterface)
        this.initFields_InsertGlobalsValidationView()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            l_isValid := true
            CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this)
            return l_isValid
        } catch Any as jcaughtN70457e {
            jcaughtN70457 := JR.caught(jcaughtN70457e)
            if (JR.instanceOf(jcaughtN70457, "Exception")) {
                l_e := jcaughtN70457
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70457
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70788e {
            jcaughtN70788 := JR.caught(jcaughtN70788e)
            if (JR.instanceOf(jcaughtN70788, "Exception")) {
                l_e := jcaughtN70788
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70788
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


