; Generated Code Do Not Modify
; package views.admin.storefront

class DeleteValidationStoreFrontView extends StoreFrontComponent {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_DeleteValidationStoreFrontView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DeleteValidationStoreFrontView_1(l_transformInfoInterface) {
        this.jinit_StoreFrontComponent_1(l_transformInfoInterface)
        this.initFields_DeleteValidationStoreFrontView()
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            if ((JR.eq(this.f_newStoreFrontInterface.isNameValid_0(), false))) {
                l_valid := false
            }
            if ((StoreFrontFactory.getInstance_1(this.f_newStoreFrontInterface.getName_0()) == JNull)) {
                l_valid := false
            }
            this.f_newStoreFrontInterface := StoreFrontFactory.getInstance_1(this.f_newStoreFrontInterface.getName_0())
            return l_valid
        } catch Any as jcaughtN71245e {
            jcaughtN71245 := JR.caught(jcaughtN71245e)
            if (JR.instanceOf(jcaughtN71245, "Exception")) {
                l_e := jcaughtN71245
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71245
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((JR.eq(this.f_newStoreFrontInterface.isNameValid_0(), false))) {
                l_stringBuffer.append_1(this.f_newStoreFrontInterface.nameValidationInfo_0())
            }
            if ((StoreFrontFactory.getInstance_1(this.f_newStoreFrontInterface.getName_0()) == JNull)) {
                l_stringBuffer.append_1((JR.str(this.f_newStoreFrontInterface) . " does not exist.<br>"))
            }
            return "Unkown Error"
        } catch Any as jcaughtN71747e {
            jcaughtN71747 := JR.caught(jcaughtN71747e)
            if (JR.instanceOf(jcaughtN71747, "Exception")) {
                l_e := jcaughtN71747
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71747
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


