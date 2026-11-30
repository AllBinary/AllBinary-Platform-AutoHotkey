; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic.title

class NewTitleBodyValidationView extends TitleBodyCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewTitleBodyValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewTitleBodyValidationView_1(l_transformInfoInterface) {
        this.jinit_TitleBodyCustomizerView_1(l_transformInfoInterface)
        this.initFields_NewTitleBodyValidationView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "NewTitleBodyValidationView()")
        }
        this.f_titleBody := TitleBodyValidation().jinit_TitleBodyValidation_0()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("View Name: " . this.getTransformInfoInterface_0().getName_0()), this, this.f_commonStrings.f_IS_VALID)
            }
            if (true) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_titleBody)
            }
            return true
        } catch Any as jcaughtN70849e {
            jcaughtN70849 := JR.caught(jcaughtN70849e)
            if (JR.instanceOf(jcaughtN70849, "Exception")) {
                l_e := jcaughtN70849
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70849
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_titleBody.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71306e {
            jcaughtN71306 := JR.caught(jcaughtN71306e)
            if (JR.instanceOf(jcaughtN71306, "Exception")) {
                l_e := jcaughtN71306
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71306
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


