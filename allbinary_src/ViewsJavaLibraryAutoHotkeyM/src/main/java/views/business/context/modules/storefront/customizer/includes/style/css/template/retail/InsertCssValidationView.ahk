; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

class InsertCssValidationView extends CssCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_InsertCssValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertCssValidationView_1(l_transformInfoInterface) {
        this.jinit_CssCustomizerView_1(l_transformInfoInterface)
        this.initFields_InsertCssValidationView()
        l_requestHashMap := NameSpaceRequestParams().jinit_NameSpaceRequestParams_1(this.getPageContext_0()).toHashMap_0()
        this.f_styleValidationInterface := CssStyleValidation().jinit_CssStyleValidation_1(l_requestHashMap)
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Started Validation", this, this.f_commonStrings.f_IS_VALID)
            }
            if ((JR.eq(l_isValid, true))) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_styleValidationInterface)
            }
            return l_isValid
        } catch Any as jcaughtN71077e {
            jcaughtN71077 := JR.caught(jcaughtN71077e)
            if (JR.instanceOf(jcaughtN71077, "Exception")) {
                l_e := jcaughtN71077
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71077
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71574e {
            jcaughtN71574 := JR.caught(jcaughtN71574e)
            if (JR.instanceOf(jcaughtN71574, "Exception")) {
                l_e := jcaughtN71574
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71574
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
        } catch Any as jcaughtN71921e {
            jcaughtN71921 := JR.caught(jcaughtN71921e)
            if (JR.instanceOf(jcaughtN71921, "Exception")) {
                l_e := jcaughtN71921
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71921
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


