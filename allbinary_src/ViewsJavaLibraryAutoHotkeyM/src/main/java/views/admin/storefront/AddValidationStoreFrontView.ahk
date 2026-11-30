; Generated Code Do Not Modify
; package views.admin.storefront

class AddValidationStoreFrontView extends HttpContextView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_newStoreFrontInterface := JNull

    initFields_AddValidationStoreFrontView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AddValidationStoreFrontView_1(l_transformInfoInterface) {
        this.jinit_HttpContextView_1(l_transformInfoInterface)
        this.initFields_AddValidationStoreFrontView()
        this.f_newStoreFrontInterface := StoreFront().jinit_StoreFront_1(this.getPageContext_0().getRequest_0())
        if ((this.f_newStoreFrontInterface.getName_0() == JNull)) {
            this.f_newStoreFrontInterface.setName_1(this.getWeblisketSession_0().getStoreName_0())
        }
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            if ((JR.eq(this.f_newStoreFrontInterface.isValid_0(), false))) {
                l_valid := false
            }
            if ((StoreFrontFactory.getInstance_1(this.f_newStoreFrontInterface.getName_0()) != JNull)) {
                l_valid := false
            }
            if (AbFile.createAbFileFromAbPath_1(AbPath().jinit_AbPath_2(this.getStoreViewsPath_0(), StringUtil.getInstance_0().f_EMPTY_STRING)).isFile_0()) {
                l_valid := false
            }
            return l_valid
        } catch Any as jcaughtN73178e {
            jcaughtN73178 := JR.caught(jcaughtN73178e)
            if (JR.instanceOf(jcaughtN73178, "Exception")) {
                l_e := jcaughtN73178
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN73178
            }
        }
    }
    getStoreViewsPath_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(this.f_newStoreFrontInterface.getName_0())
        return l_stringBuffer.toString_0()
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((JR.eq(this.f_newStoreFrontInterface.isValid_0(), false))) {
                l_stringBuffer.append_1(this.f_newStoreFrontInterface.validationInfo_0())
            }
            if ((StoreFrontFactory.getInstance_1(this.f_newStoreFrontInterface.getName_0()) != JNull)) {
                l_stringBuffer.append_1("Store name already used<br/>")
            }
            if (AbFile.createAbFileFromAbPath_1(AbPath().jinit_AbPath_2(this.getStoreViewsPath_0(), StringUtil.getInstance_0().f_EMPTY_STRING)).isFile_0()) {
                l_stringBuffer.append_1("Store name clashes with template name<br/>")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN73972e {
            jcaughtN73972 := JR.caught(jcaughtN73972e)
            if (JR.instanceOf(jcaughtN73972, "Exception")) {
                l_e := jcaughtN73972
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN73972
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


