; Generated Code Do Not Modify
; package views.admin.workflow

class NewView extends WorkFlowView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_abeClientInformation := JNull

    initFields_NewView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_NewView_1(l_transformInfoInterface) {
        this.jinit_WorkFlowView_1(l_transformInfoInterface)
        this.initFields_NewView()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        this.f_workFlowInterface := NewWorkFlowFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, l_httpTransformInfoInterface.getPropertiesHashMap_0().get_1(DynamicObjectData.f_NAME))
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN71350e {
            jcaughtN71350 := JR.caught(jcaughtN71350e)
            if (JR.instanceOf(jcaughtN71350, "Exception")) {
                l_e := jcaughtN71350
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71350
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Please Contact Administrator")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71585e {
            jcaughtN71585 := JR.caught(jcaughtN71585e)
            if (JR.instanceOf(jcaughtN71585, "Exception")) {
                l_e := jcaughtN71585
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71585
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


