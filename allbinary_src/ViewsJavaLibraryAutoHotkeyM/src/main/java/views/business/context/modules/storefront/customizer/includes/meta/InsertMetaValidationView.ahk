; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.meta

class InsertMetaValidationView extends MetaView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_InsertMetaValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertMetaValidationView_1(l_transformInfoInterface) {
        this.jinit_MetaView_1(l_transformInfoInterface)
        this.initFields_InsertMetaValidationView()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            l_isValid := true
            CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this)
            return l_isValid
        } catch Any as jcaughtN70462e {
            jcaughtN70462 := JR.caught(jcaughtN70462e)
            if (JR.instanceOf(jcaughtN70462, "Exception")) {
                l_e := jcaughtN70462
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70462
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70793e {
            jcaughtN70793 := JR.caught(jcaughtN70793e)
            if (JR.instanceOf(jcaughtN70793, "Exception")) {
                l_e := jcaughtN70793
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70793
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


