; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

class NewCssValidationView extends CssCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewCssValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewCssValidationView_1(l_transformInfoInterface) {
        this.jinit_CssCustomizerView_1(l_transformInfoInterface)
        this.initFields_NewCssValidationView()
        this.f_styleValidationInterface := CssStyleValidation().jinit_CssStyleValidation_0()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            if (true) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_styleValidationInterface)
            }
            return true
        } catch Any as jcaughtN70680e {
            jcaughtN70680 := JR.caught(jcaughtN70680e)
            if (JR.instanceOf(jcaughtN70680, "Exception")) {
                l_e := jcaughtN70680
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70680
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_styleValidationInterface.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70999e {
            jcaughtN70999 := JR.caught(jcaughtN70999e)
            if (JR.instanceOf(jcaughtN70999, "Exception")) {
                l_e := jcaughtN70999
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70999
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


