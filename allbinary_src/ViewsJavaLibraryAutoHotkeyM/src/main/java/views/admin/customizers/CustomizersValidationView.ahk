; Generated Code Do Not Modify
; package views.admin.customizers

class CustomizersValidationView extends CustomizersView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_CustomizersValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CustomizersValidationView_1(l_transformInfoInterface) {
        this.jinit_CustomizersView_1(l_transformInfoInterface)
        this.initFields_CustomizersValidationView()
        return this
    }
    isValid_0() {
        try {
            if ((this.f_customizersVector.size_0() > 0)) {
                return true
            } else {
                return false
            }
        } catch Any as jcaughtN70099e {
            jcaughtN70099 := JR.caught(jcaughtN70099e)
            if (JR.instanceOf(jcaughtN70099, "Exception")) {
                l_e := jcaughtN70099
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70099
            }
        }
    }
    validationInfo_0() {
        try {
            return "No Customizers"
        } catch Any as jcaughtN70393e {
            jcaughtN70393 := JR.caught(jcaughtN70393e)
            if (JR.instanceOf(jcaughtN70393, "Exception")) {
                l_e := jcaughtN70393
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70393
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


