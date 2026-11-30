; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.meta

class EditMetaValidationView extends MetaView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditMetaValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditMetaValidationView_1(l_transformInfoInterface) {
        this.jinit_MetaView_1(l_transformInfoInterface)
        this.initFields_EditMetaValidationView()
        return this
    }
    isValid_0() {
        try {
            l_isValid := true
            return l_isValid
        } catch Any as jcaughtN70263e {
            jcaughtN70263 := JR.caught(jcaughtN70263e)
            if (JR.instanceOf(jcaughtN70263, "Exception")) {
                l_e := jcaughtN70263
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70263
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70537e {
            jcaughtN70537 := JR.caught(jcaughtN70537e)
            if (JR.instanceOf(jcaughtN70537, "Exception")) {
                l_e := jcaughtN70537
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70537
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


