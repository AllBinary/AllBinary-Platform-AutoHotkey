; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.hedges.header

class InsertHeaderValidationView extends TopBarView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_LOGOPATH := JNull

    initFields_InsertHeaderValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_LOGOPATH := "logo/"
    }
    jinit_InsertHeaderValidationView_1(l_transformInfoInterface) {
        this.jinit_TopBarView_1(l_transformInfoInterface)
        this.initFields_InsertHeaderValidationView()
        l_multipartRequestHashMap := MultipartRequestParams().jinit_MultipartRequestParams_1(this.getPageContext_0()).toHashMap_0()
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
        l_fullPath := ((URLGLOBALS.getWebappPath_0() . l_storeFrontInterface.getCurrentHostNamePath_0()) . this.f_LOGOPATH)
        l_multipartRequestHashMap.put_2(LogoData.getInstance_0().f_IMAGEPATH, l_fullPath)
        this.f_heading := HeadingValidation().jinit_HeadingValidation_1(l_multipartRequestHashMap)
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("topbarValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            l_isValid := this.f_heading.isValid_0()
            if ((JR.eq(l_isValid, true))) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this)
            }
            return l_isValid
        } catch Any as jcaughtN72720e {
            jcaughtN72720 := JR.caught(jcaughtN72720e)
            if (JR.instanceOf(jcaughtN72720, "Exception")) {
                l_e := jcaughtN72720
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN72720
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_heading.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN73208e {
            jcaughtN73208 := JR.caught(jcaughtN73208e)
            if (JR.instanceOf(jcaughtN73208, "Exception")) {
                l_e := jcaughtN73208
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN73208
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


