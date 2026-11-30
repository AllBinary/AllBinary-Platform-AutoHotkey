; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.meta

class NewMetaValidationView extends MetaView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewMetaValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewMetaValidationView_1(l_transformInfoInterface) {
        this.jinit_MetaView_1(l_transformInfoInterface)
        this.initFields_NewMetaValidationView()
        return this
    }
    toXmlDoc_0() {
        return JNull
    }
    isValid_0() {
        try {
            if (true) {
                CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this)
            }
            return true
        } catch Any as jcaughtN70516e {
            jcaughtN70516 := JR.caught(jcaughtN70516e)
            if (JR.instanceOf(jcaughtN70516, "Exception")) {
                l_e := jcaughtN70516
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70516
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70827e {
            jcaughtN70827 := JR.caught(jcaughtN70827e)
            if (JR.instanceOf(jcaughtN70827, "Exception")) {
                l_e := jcaughtN70827
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70827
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


