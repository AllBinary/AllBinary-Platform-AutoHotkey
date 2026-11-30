; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.hedges.header

class EditHeaderValidationView extends TopBarView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditHeaderValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditHeaderValidationView_1(l_transformInfoInterface) {
        this.jinit_TopBarView_1(l_transformInfoInterface)
        this.initFields_EditHeaderValidationView()
        return this
    }
    isValid_0() {
        try {
            this.f_heading := HeadingValidation().jinit_HeadingValidation_1(CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(this.getTransformInfoInterface_0()))
            l_isValid := this.f_heading.isValid_0()
            return l_isValid
        } catch Any as jcaughtN70633e {
            jcaughtN70633 := JR.caught(jcaughtN70633e)
            if (JR.instanceOf(jcaughtN70633, "Exception")) {
                l_e := jcaughtN70633
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70633
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_heading.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70979e {
            jcaughtN70979 := JR.caught(jcaughtN70979e)
            if (JR.instanceOf(jcaughtN70979, "Exception")) {
                l_e := jcaughtN70979
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70979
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


