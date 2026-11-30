; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic

class EditGenericBodyValidationView extends GenericBodyCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditGenericBodyValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditGenericBodyValidationView_1(l_transformInfoInterface) {
        this.jinit_GenericBodyCustomizerView_1(l_transformInfoInterface)
        this.initFields_EditGenericBodyValidationView()
        return this
    }
    isValid_0() {
        try {
            l_document := CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(this.getTransformInfoInterface_0())
            this.f_body := GenericBodyValidation().jinit_GenericBodyValidation_1(l_document)
            l_isValid := this.f_body.isValid_0()
            return l_isValid
        } catch Any as jcaughtN70431e {
            jcaughtN70431 := JR.caught(jcaughtN70431e)
            if (JR.instanceOf(jcaughtN70431, "Exception")) {
                l_e := jcaughtN70431
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70431
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_body.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70812e {
            jcaughtN70812 := JR.caught(jcaughtN70812e)
            if (JR.instanceOf(jcaughtN70812, "Exception")) {
                l_e := jcaughtN70812
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70812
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


