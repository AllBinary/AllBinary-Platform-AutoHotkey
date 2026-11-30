; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic.title

class InsertTitleBodyValidationView extends TitleBodyCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_InsertTitleBodyValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertTitleBodyValidationView_1(l_transformInfoInterface) {
        this.jinit_TitleBodyCustomizerView_1(l_transformInfoInterface)
        this.initFields_InsertTitleBodyValidationView()
        l_requestHashMap := RequestParams().jinit_RequestParams_1(this.getPageContext_0()).toHashMap_0()
        this.f_titleBody := TitleBodyValidation().jinit_TitleBodyValidation_1(l_requestHashMap)
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Started Validation", this, this.f_commonStrings.f_IS_VALID)
            }
            l_isValid := this.f_titleBody.isValid_0()
            if ((JR.eq(l_isValid, true))) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_titleBody)
            }
            return l_isValid
        } catch Any as jcaughtN71050e {
            jcaughtN71050 := JR.caught(jcaughtN71050e)
            if (JR.instanceOf(jcaughtN71050, "Exception")) {
                l_e := jcaughtN71050
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71050
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_titleBody.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71546e {
            jcaughtN71546 := JR.caught(jcaughtN71546e)
            if (JR.instanceOf(jcaughtN71546, "Exception")) {
                l_e := jcaughtN71546
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71546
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
        try {
            return StoreCustomizerComponentUtil.getInstance_0().generate_2(this.f_abeClientInformation, this.getTransformInfoInterface_0())
        } catch Any as jcaughtN71931e {
            jcaughtN71931 := JR.caught(jcaughtN71931e)
            if (JR.instanceOf(jcaughtN71931, "Exception")) {
                l_e := jcaughtN71931
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71931
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


