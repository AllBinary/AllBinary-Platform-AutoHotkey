; Generated Code Do Not Modify
; package views.admin.workflow

class DeleteValidationView extends WorkFlowView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_workFlowName := JNull

    initFields_DeleteValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DeleteValidationView_1(l_transformInfoInterface) {
        this.jinit_WorkFlowView_1(l_transformInfoInterface)
        this.initFields_DeleteValidationView()
        this.f_workFlowName := this.getPageContext_0().getRequest_0().getParameter_1(WorkFlowData.getInstance_0().f_NAME)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Name: " . this.f_workFlowName), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    isValid_0() {
        try {
            if ((this.f_workFlowName == JNull)) {
                return false
            }
            if ((WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.f_workFlowName, this.getWeblisketSession_0().getStoreName_0()) == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("WorkFlow does not exist.", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            return true
        } catch Any as jcaughtN71186e {
            jcaughtN71186 := JR.caught(jcaughtN71186e)
            if (JR.instanceOf(jcaughtN71186, "Exception")) {
                l_e := jcaughtN71186
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71186
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((this.f_workFlowName == JNull)) {
                l_stringBuffer.append_1("WorkFlow name is invalid<br />")
            }
            if ((WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.f_workFlowName, this.getWeblisketSession_0().getStoreName_0()) == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("WorkFlow does not exist.", this, "validationInfo()")
                }
                l_stringBuffer.append_1("WorkFlow does not exist<br />")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71689e {
            jcaughtN71689 := JR.caught(jcaughtN71689e)
            if (JR.instanceOf(jcaughtN71689, "Exception")) {
                l_e := jcaughtN71689
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71689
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


