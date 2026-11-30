; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

class EditCssValidationView extends CssCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditCssValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditCssValidationView_1(l_transformInfoInterface) {
        this.jinit_CssCustomizerView_1(l_transformInfoInterface)
        this.initFields_EditCssValidationView()
        return this
    }
    isValid_0() {
        try {
            l_document := CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(this.getTransformInfoInterface_0())
            this.f_styleValidationInterface := EditCssStyleValidation().jinit_EditCssStyleValidation_1(l_document)
            l_isValid := this.f_styleValidationInterface.isValid_0()
            return l_isValid
        } catch Any as jcaughtN70551e {
            jcaughtN70551 := JR.caught(jcaughtN70551e)
            if (JR.instanceOf(jcaughtN70551, "Exception")) {
                l_e := jcaughtN70551
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70551
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_styleValidationInterface.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70932e {
            jcaughtN70932 := JR.caught(jcaughtN70932e)
            if (JR.instanceOf(jcaughtN70932, "Exception")) {
                l_e := jcaughtN70932
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70932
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


