; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.hedges.header

class NewHeaderValidationView extends TopBarView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewHeaderValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewHeaderValidationView_1(l_transformInfoInterface) {
        this.jinit_TopBarView_1(l_transformInfoInterface)
        this.initFields_NewHeaderValidationView()
        this.f_heading := HeadingValidation().jinit_HeadingValidation_0()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this)
            return true
        } catch Any as jcaughtN70755e {
            jcaughtN70755 := JR.caught(jcaughtN70755e)
            if (JR.instanceOf(jcaughtN70755, "Exception")) {
                l_e := jcaughtN70755
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70755
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_heading.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71055e {
            jcaughtN71055 := JR.caught(jcaughtN71055e)
            if (JR.instanceOf(jcaughtN71055, "Exception")) {
                l_e := jcaughtN71055
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71055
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


