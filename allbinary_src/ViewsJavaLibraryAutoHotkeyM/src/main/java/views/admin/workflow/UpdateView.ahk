; Generated Code Do Not Modify
; package views.admin.workflow

class UpdateView extends WorkFlowView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_UpdateView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UpdateView_1(l_transformInfoInterface) {
        this.jinit_WorkFlowView_1(l_transformInfoInterface)
        this.initFields_UpdateView()
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN70162e {
            jcaughtN70162 := JR.caught(jcaughtN70162e)
            if (JR.instanceOf(jcaughtN70162, "Exception")) {
                l_e := jcaughtN70162
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70162
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70401e {
            jcaughtN70401 := JR.caught(jcaughtN70401e)
            if (JR.instanceOf(jcaughtN70401, "Exception")) {
                l_e := jcaughtN70401
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70401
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


