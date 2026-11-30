; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic

class NewGenericBodyValidationView extends GenericBodyCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewGenericBodyValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewGenericBodyValidationView_1(l_transformInfoInterface) {
        this.jinit_GenericBodyCustomizerView_1(l_transformInfoInterface)
        this.initFields_NewGenericBodyValidationView()
        this.f_body := GenericBodyValidation().jinit_GenericBodyValidation_0()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            if (true) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_body)
            }
            return true
        } catch Any as jcaughtN70607e {
            jcaughtN70607 := JR.caught(jcaughtN70607e)
            if (JR.instanceOf(jcaughtN70607, "Exception")) {
                l_e := jcaughtN70607
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70607
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_body.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70926e {
            jcaughtN70926 := JR.caught(jcaughtN70926e)
            if (JR.instanceOf(jcaughtN70926, "Exception")) {
                l_e := jcaughtN70926
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70926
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


