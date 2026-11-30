; Generated Code Do Not Modify
; package views.admin.workflow

class EditValidationView extends WorkFlowView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_workFlowName := JNull

    initFields_EditValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditValidationView_1(l_transformInfoInterface) {
        this.jinit_WorkFlowView_1(l_transformInfoInterface)
        this.initFields_EditValidationView()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        this.f_workFlowName := l_httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(WorkFlowData.getInstance_0().f_NAME)
        return this
    }
    isValid_0() {
        try {
            if ((this.f_workFlowName == JNull)) {
                return false
            }
            if ((WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.f_workFlowName, this.getTransformInfoInterface_0().getStoreName_0()) == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("WorkFlow does not exist.", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            return true
        } catch Any as jcaughtN71962e {
            jcaughtN71962 := JR.caught(jcaughtN71962e)
            if (JR.instanceOf(jcaughtN71962, "Exception")) {
                l_e := jcaughtN71962
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71962
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((this.f_workFlowName == JNull)) {
                l_stringBuffer.append_1("WorkFlow name is invalid<br />")
            }
            if ((WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.f_workFlowName, this.getTransformInfoInterface_0().getStoreName_0()) == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("WorkFlow does not exist.", this, "validationInfo()")
                }
                l_stringBuffer.append_1("WorkFlow does not exist<br />")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72465e {
            jcaughtN72465 := JR.caught(jcaughtN72465e)
            if (JR.instanceOf(jcaughtN72465, "Exception")) {
                l_e := jcaughtN72465
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN72465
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


