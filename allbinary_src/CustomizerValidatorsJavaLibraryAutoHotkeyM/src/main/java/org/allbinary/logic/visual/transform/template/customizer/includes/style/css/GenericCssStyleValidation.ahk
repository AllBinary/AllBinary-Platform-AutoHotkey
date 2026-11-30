; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css

class GenericCssStyleValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull

    initFields_GenericCssStyleValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericCssStyleValidation_0() {
        this.jinit_Validation_0()
        this.initFields_GenericCssStyleValidation()
        return this
    }
    jinit_GenericCssStyleValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_GenericCssStyleValidation()
        l_nodeList := l_document.getElementsByTagName_1(StylesData.getInstance_0().f_NAME)
        return this
    }
    jinit_GenericCssStyleValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_GenericCssStyleValidation()
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("End: " . JR.str(l_isValid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_isValid
        } catch Any as jcaughtN69846e {
            jcaughtN69846 := JR.caught(jcaughtN69846e)
            if (JR.instanceOf(jcaughtN69846, "Exception")) {
                l_e := jcaughtN69846
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69846
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70376e {
            jcaughtN70376 := JR.caught(jcaughtN70376e)
            if (JR.instanceOf(jcaughtN70376, "Exception")) {
                l_e := jcaughtN70376
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN70376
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
        l_node := ModDomHelper.createNameValueNodes_3(l_document, BodyData.getInstance_0().f_NAME, StringUtil.getInstance_0().f_EMPTY_STRING)
        return l_node
    }
    jinit_GenericCssStyleValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_GenericCssStyleValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_GenericCssStyleValidation_1_HashMap(a1)
        return this.jinit_GenericCssStyleValidation_1_Document(a1)
    }
}


