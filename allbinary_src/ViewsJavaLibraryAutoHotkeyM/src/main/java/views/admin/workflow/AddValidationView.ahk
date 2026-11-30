; Generated Code Do Not Modify
; package views.admin.workflow

class AddValidationView extends WorkFlowView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_abeClientInformation := JNull

    initFields_AddValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_AddValidationView_1(l_transformInfoInterface) {
        this.jinit_WorkFlowView_1(l_transformInfoInterface)
        this.initFields_AddValidationView()
        this.f_workFlowInterface := NewWorkFlowFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, this.getPropertiesHashMap_0(), this.getPageContext_0())
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN71887e {
            jcaughtN71887 := JR.caught(jcaughtN71887e)
            if (JR.instanceOf(jcaughtN71887, "Exception")) {
                l_e := jcaughtN71887
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71887
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.f_workFlowInterface.getName_0(), this.getTransformInfoInterface_0().getStoreName_0()) != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Workflow already exist", this, "validationInfo()")
                }
                l_stringBuffer.append_1("The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72126e {
            jcaughtN72126 := JR.caught(jcaughtN72126e)
            if (JR.instanceOf(jcaughtN72126, "Exception")) {
                l_e := jcaughtN72126
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN72126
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


