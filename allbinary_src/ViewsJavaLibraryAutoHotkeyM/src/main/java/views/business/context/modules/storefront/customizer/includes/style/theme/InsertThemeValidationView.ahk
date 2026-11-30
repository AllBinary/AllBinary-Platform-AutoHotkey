; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.theme

class InsertThemeValidationView extends ThemeCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_requestHashMap := JNull

    initFields_InsertThemeValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertThemeValidationView_1(l_transformInfoInterface) {
        this.jinit_ThemeCustomizerView_1(l_transformInfoInterface)
        this.initFields_InsertThemeValidationView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, "started")
        }
        this.f_requestHashMap := NameSpaceRequestParams().jinit_NameSpaceRequestParams_1(this.getPageContext_0()).toHashMap_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, "begin loading theme")
        }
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
            l_themeValidation := ThemeValidation().jinit_ThemeValidation_2(this.getTransformInfoInterface_0(), this.f_requestHashMap)
            if ((JR.eq(l_themeValidation.isValid_0(), false))) {
                l_isValid := false
            }
            this.f_validationInterface := l_themeValidation.getCssStyleValidation_0()
            l_isValid := this.f_validationInterface.isValid_0()
            if ((JR.eq(l_isValid, true))) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.f_validationInterface)
            }
            return l_isValid
        } catch Any as jcaughtN71380e {
            jcaughtN71380 := JR.caught(jcaughtN71380e)
            if (JR.instanceOf(jcaughtN71380, "Exception")) {
                l_e := jcaughtN71380
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71380
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72090e {
            jcaughtN72090 := JR.caught(jcaughtN72090e)
            if (JR.instanceOf(jcaughtN72090, "Exception")) {
                l_e := jcaughtN72090
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN72090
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
        } catch Any as jcaughtN72437e {
            jcaughtN72437 := JR.caught(jcaughtN72437e)
            if (JR.instanceOf(jcaughtN72437, "Exception")) {
                l_e := jcaughtN72437
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72437
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


