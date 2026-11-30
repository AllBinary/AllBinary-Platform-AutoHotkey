; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic

class InsertGenericBodyValidationView extends GenericBodyCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_InsertGenericBodyValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertGenericBodyValidationView_1(l_transformInfoInterface) {
        this.jinit_GenericBodyCustomizerView_1(l_transformInfoInterface)
        this.initFields_InsertGenericBodyValidationView()
        l_requestHashMap := RequestParams().jinit_RequestParams_1(this.getPageContext_0()).toHashMap_0()
        this.f_body := GenericBodyValidation().jinit_GenericBodyValidation_1(l_requestHashMap)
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
            l_isValid := this.f_body.isValid_0()
            if ((JR.eq(l_isValid, true))) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_body)
            }
            return l_isValid
        } catch Any as jcaughtN70928e {
            jcaughtN70928 := JR.caught(jcaughtN70928e)
            if (JR.instanceOf(jcaughtN70928, "Exception")) {
                l_e := jcaughtN70928
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70928
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_body.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71424e {
            jcaughtN71424 := JR.caught(jcaughtN71424e)
            if (JR.instanceOf(jcaughtN71424, "Exception")) {
                l_e := jcaughtN71424
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71424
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
        } catch Any as jcaughtN71809e {
            jcaughtN71809 := JR.caught(jcaughtN71809e)
            if (JR.instanceOf(jcaughtN71809, "Exception")) {
                l_e := jcaughtN71809
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71809
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


