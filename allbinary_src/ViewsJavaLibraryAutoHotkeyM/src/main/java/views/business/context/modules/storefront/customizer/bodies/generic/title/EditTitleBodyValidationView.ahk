; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic.title

class EditTitleBodyValidationView extends TitleBodyCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditTitleBodyValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditTitleBodyValidationView_1(l_transformInfoInterface) {
        this.jinit_TitleBodyCustomizerView_1(l_transformInfoInterface)
        this.initFields_EditTitleBodyValidationView()
        return this
    }
    isValid_0() {
        try {
            l_document := CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(this.getTransformInfoInterface_0())
            this.f_titleBody := TitleBodyValidation().jinit_TitleBodyValidation_1(l_document)
            l_isValid := this.f_titleBody.isValid_0()
            return l_isValid
        } catch Any as jcaughtN70553e {
            jcaughtN70553 := JR.caught(jcaughtN70553e)
            if (JR.instanceOf(jcaughtN70553, "Exception")) {
                l_e := jcaughtN70553
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70553
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_titleBody.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70934e {
            jcaughtN70934 := JR.caught(jcaughtN70934e)
            if (JR.instanceOf(jcaughtN70934, "Exception")) {
                l_e := jcaughtN70934
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70934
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


