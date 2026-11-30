; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.theme

class NewThemeValidationView extends CssCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewThemeValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewThemeValidationView_1(l_transformInfoInterface) {
        this.jinit_CssCustomizerView_1(l_transformInfoInterface)
        this.initFields_NewThemeValidationView()
        this.f_styleValidationInterface := CssStyleValidation().jinit_CssStyleValidation_0()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_styleValidationInterface)
            return true
        } catch Any as jcaughtN70670e {
            jcaughtN70670 := JR.caught(jcaughtN70670e)
            if (JR.instanceOf(jcaughtN70670, "Exception")) {
                l_e := jcaughtN70670
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70670
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_styleValidationInterface.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70978e {
            jcaughtN70978 := JR.caught(jcaughtN70978e)
            if (JR.instanceOf(jcaughtN70978, "Exception")) {
                l_e := jcaughtN70978
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70978
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    view_0() {
        return ValidationOnlyTempUtil.getInstance_0().view_1(this)
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


