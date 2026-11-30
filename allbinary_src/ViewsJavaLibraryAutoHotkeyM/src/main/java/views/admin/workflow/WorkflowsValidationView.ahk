; Generated Code Do Not Modify
; package views.admin.workflow

class WorkflowsValidationView extends WorkFlowsView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_WorkflowsValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_WorkflowsValidationView_1(l_transformInfoInterface) {
        this.jinit_WorkFlowsView_1(l_transformInfoInterface)
        this.initFields_WorkflowsValidationView()
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN70142e {
            jcaughtN70142 := JR.caught(jcaughtN70142e)
            if (JR.instanceOf(jcaughtN70142, "Exception")) {
                l_e := jcaughtN70142
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70142
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Please Contact Administrator")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70377e {
            jcaughtN70377 := JR.caught(jcaughtN70377e)
            if (JR.instanceOf(jcaughtN70377, "Exception")) {
                l_e := jcaughtN70377
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70377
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


