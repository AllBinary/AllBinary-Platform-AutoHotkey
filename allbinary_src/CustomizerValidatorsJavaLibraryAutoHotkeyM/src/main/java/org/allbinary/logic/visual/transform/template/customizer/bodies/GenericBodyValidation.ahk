; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.bodies

class GenericBodyValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_body := JNull

    initFields_GenericBodyValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericBodyValidation_0() {
        this.jinit_Validation_0()
        this.initFields_GenericBodyValidation()
        this.f_body := StringUtil.getInstance_0().f_EMPTY_STRING
        return this
    }
    jinit_GenericBodyValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_GenericBodyValidation()
        l_nodeList := l_document.getElementsByTagName_1(BodyData.getInstance_0().f_NAME)
        l_index := 0
        jforN70129 := true
        while ((jforN70129 ? (jforN70129 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_aBodyNode := l_nodeList.item_1(l_index)
            l_aBodyValueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_aBodyNode.getChildNodes_0())
            this.f_body := DomNodeHelper.getTextNodeValue_1(l_aBodyValueNode)
        }
        return this
    }
    jinit_GenericBodyValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_GenericBodyValidation()
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        this.f_body := l_hashMap.get_1(BodyData.getInstance_0().f_NAME)
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            if ((!StringValidationUtil.getInstance_0().isValidNotRequired_3(this.f_body, BodyData.getInstance_0().f_MIN, AbSqlData.f_MAXBLOB))) {
                l_isValid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("BodyValidation: " . JR.str(l_isValid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_isValid
        } catch Any as jcaughtN70656e {
            jcaughtN70656 := JR.caught(jcaughtN70656e)
            if (JR.instanceOf(jcaughtN70656, "Exception")) {
                l_e := jcaughtN70656
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70656
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if (true) {
                l_stringBuffer.append_1("Error: Data submitted is < ")
                l_stringBuffer.appendint_1(BodyData.getInstance_0().f_MIN)
                l_stringBuffer.append_1(" or > ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXBLOB)
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71309e {
            jcaughtN71309 := JR.caught(jcaughtN71309e)
            if (JR.instanceOf(jcaughtN71309, "Exception")) {
                l_e := jcaughtN71309
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71309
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
        l_node := ModDomHelper.createNameValueNodes_3(l_document, BodyData.getInstance_0().f_NAME, this.f_body)
        return l_node
    }
    jinit_GenericBodyValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_GenericBodyValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_GenericBodyValidation_1_HashMap(a1)
        return this.jinit_GenericBodyValidation_1_Document(a1)
    }
}


