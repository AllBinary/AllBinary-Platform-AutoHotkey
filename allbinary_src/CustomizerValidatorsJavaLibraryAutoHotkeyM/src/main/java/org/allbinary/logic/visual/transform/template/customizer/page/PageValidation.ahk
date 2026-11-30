; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.page

class PageValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_title := JNull

    initFields_PageValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PageValidation_0() {
        this.jinit_Validation_0()
        this.initFields_PageValidation()
        this.f_title := TitleValidation().jinit_TitleValidation_0()
        return this
    }
    jinit_PageValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_PageValidation()
        l_node := DomSearchHelper.getNode_2(TitleData.getInstance_0().f_NAME, l_document.getElementsByTagName_1(PageData.getInstance_0().f_NAME))
        this.f_title := TitleValidation().jinit_TitleValidation_1(l_node)
        return this
    }
    jinit_PageValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_PageValidation()
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        this.f_title := TitleValidation().jinit_TitleValidation_1(l_hashMap)
    }
    isValid_0() {
        try {
            l_valid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("PageValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            if ((!this.f_title.isValid_0().booleanValue_0())) {
                l_valid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("PageValidation: " . JR.str(l_valid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_valid
        } catch Any as jcaughtN69997e {
            jcaughtN69997 := JR.caught(jcaughtN69997e)
            if (JR.instanceOf(jcaughtN69997, "Exception")) {
                l_e := jcaughtN69997
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69997
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((!this.f_title.isValid_0().booleanValue_0())) {
                l_stringBuffer.append_1(this.f_title.validationInfo_0())
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70584e {
            jcaughtN70584 := JR.caught(jcaughtN70584e)
            if (JR.instanceOf(jcaughtN70584, "Exception")) {
                l_e := jcaughtN70584
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN70584
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(PageData.getInstance_0().f_NAME)
        l_node.appendChild_1(this.f_title.toXmlNode_1(l_document))
        return l_node
    }
    jinit_PageValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_PageValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_PageValidation_1_HashMap(a1)
        return this.jinit_PageValidation_1_Document(a1)
    }
}


