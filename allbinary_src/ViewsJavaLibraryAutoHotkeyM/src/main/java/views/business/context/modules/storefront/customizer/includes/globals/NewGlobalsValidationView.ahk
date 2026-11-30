; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.globals

class NewGlobalsValidationView extends GlobalsView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewGlobalsValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewGlobalsValidationView_1(l_transformInfoInterface) {
        this.jinit_GlobalsView_1(l_transformInfoInterface)
        this.initFields_NewGlobalsValidationView()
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
        } catch Any as jcaughtN70511e {
            jcaughtN70511 := JR.caught(jcaughtN70511e)
            if (JR.instanceOf(jcaughtN70511, "Exception")) {
                l_e := jcaughtN70511
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70511
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70822e {
            jcaughtN70822 := JR.caught(jcaughtN70822e)
            if (JR.instanceOf(jcaughtN70822, "Exception")) {
                l_e := jcaughtN70822
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70822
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


