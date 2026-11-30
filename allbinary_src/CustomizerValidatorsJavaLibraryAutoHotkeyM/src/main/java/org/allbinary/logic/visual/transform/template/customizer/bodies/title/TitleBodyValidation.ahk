; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.bodies.title

class TitleBodyValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_body := JNull
    f_titleValidation := JNull

    initFields_TitleBodyValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TitleBodyValidation_0() {
        this.jinit_Validation_0()
        this.initFields_TitleBodyValidation()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        l_stringUtil := StringUtil.getInstance_0()
        this.f_body := l_stringUtil.f_EMPTY_STRING
        this.f_titleValidation := TitleNotRequiredValidation().jinit_TitleNotRequiredValidation_0()
        return this
    }
    jinit_TitleBodyValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_TitleBodyValidation()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, "Constructor(document)")
        }
        l_nodeList := l_document.getElementsByTagName_1(BodyData.getInstance_0().f_NAME)
        l_index := 0
        jforN70795 := true
        while ((jforN70795 ? (jforN70795 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_aBodyNode := l_nodeList.item_1(l_index)
            l_aBodyValueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_aBodyNode.getChildNodes_0())
            this.f_body := DomNodeHelper.getTextNodeValue_1(l_aBodyValueNode)
            l_titleNode := DomSearchHelper.getNode_2(TitleData.getInstance_0().f_NAME, l_aBodyNode.getChildNodes_0())
            this.f_titleValidation := TitleNotRequiredValidation().jinit_TitleNotRequiredValidation_1(l_titleNode)
            if ((l_index > 1)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("To Many Body Nodes", this, this.f_commonStrings.f_CONSTRUCTOR)
                }
            }
        }
        return this
    }
    jinit_TitleBodyValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_TitleBodyValidation()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "Constructor(hashmap)")
        }
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        this.f_body := l_hashMap.get_1(BodyData.getInstance_0().f_NAME)
        this.f_titleValidation := TitleNotRequiredValidation().jinit_TitleNotRequiredValidation_1(l_hashMap)
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("TitleBodyValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            if ((!StringValidationUtil.getInstance_0().isValidNotRequired_3(this.f_body, BodyData.getInstance_0().f_MIN, AbSqlData.f_MAXBLOB))) {
                l_isValid := false
            }
            if ((!this.f_titleValidation.isValid_0().booleanValue_0())) {
                l_isValid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TitleBodyValidation: " . JR.str(l_isValid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_isValid
        } catch Any as jcaughtN71750e {
            jcaughtN71750 := JR.caught(jcaughtN71750e)
            if (JR.instanceOf(jcaughtN71750, "Exception")) {
                l_e := jcaughtN71750
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71750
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
        } catch Any as jcaughtN72464e {
            jcaughtN72464 := JR.caught(jcaughtN72464e)
            if (JR.instanceOf(jcaughtN72464, "Exception")) {
                l_e := jcaughtN72464
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN72464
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
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Title Body: " . this.f_body), this, "toXmlNode(document)")
        }
        l_node := ModDomHelper.createNameValueNodes_3(l_document, BodyData.getInstance_0().f_NAME, this.f_body)
        l_node.appendChild_1(this.f_titleValidation.toXmlNode_1(l_document))
        return l_node
    }
    jinit_TitleBodyValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_TitleBodyValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_TitleBodyValidation_1_HashMap(a1)
        return this.jinit_TitleBodyValidation_1_Document(a1)
    }
}


