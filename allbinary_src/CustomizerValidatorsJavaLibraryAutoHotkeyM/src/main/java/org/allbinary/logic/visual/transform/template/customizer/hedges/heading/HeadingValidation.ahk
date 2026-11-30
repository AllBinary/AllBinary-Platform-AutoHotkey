; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

class HeadingValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_title := JNull
    f_logo := JNull

    initFields_HeadingValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_HeadingValidation_0() {
        this.jinit_Validation_0()
        this.initFields_HeadingValidation()
        this.f_title := TitleValidation().jinit_TitleValidation_0()
        this.f_logo := LogoValidation().jinit_LogoValidation_0()
        return this
    }
    jinit_HeadingValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_HeadingValidation()
        l_headingNodeList := l_document.getElementsByTagName_1(HeadingData.f_NAME)
        l_titleNode := DomSearchHelper.getNode_2(TitleData.getInstance_0().f_NAME, l_headingNodeList.item_1(0).getChildNodes_0())
        l_logoNode := DomSearchHelper.getNode_2(LogoData.getInstance_0().f_NAME, l_headingNodeList.item_1(0).getChildNodes_0())
        this.f_title := TitleValidation().jinit_TitleValidation_1(l_titleNode)
        this.f_logo := LogoValidation().jinit_LogoValidation_1(l_logoNode)
        return this
    }
    jinit_HeadingValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_HeadingValidation()
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        this.f_title := TitleValidation().jinit_TitleValidation_1(l_hashMap)
        this.f_logo := LogoValidation().jinit_LogoValidation_1(l_hashMap)
    }
    isValid_0() {
        try {
            l_valid := true
            l_titleValid := true
            l_logoValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            if ((!this.f_title.isValid_0().booleanValue_0())) {
                l_titleValid := false
            }
            if ((!this.f_logo.isValid_0().booleanValue_0())) {
                l_logoValid := false
            } else {
                this.f_logo.processLogoFile_0()
            }
            if (((!l_titleValid.booleanValue_0()) && (!l_logoValid.booleanValue_0()))) {
                l_valid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("HeadingValidation: " . JR.str(l_valid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_valid
        } catch Any as jcaughtN70681e {
            jcaughtN70681 := JR.caught(jcaughtN70681e)
            if (JR.instanceOf(jcaughtN70681, "Exception")) {
                l_e := jcaughtN70681
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70681
            }
        }
    }
    validationInfo_0() {
        try {
            l_valid := true
            l_titleValid := true
            l_logoValid := true
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((!this.f_title.isValid_0().booleanValue_0())) {
                l_titleValid := false
            }
            if ((!this.f_logo.isValid_0().booleanValue_0())) {
                l_logoValid := false
            }
            if (((!l_titleValid.booleanValue_0()) && (!l_logoValid.booleanValue_0()))) {
                l_valid := false
            }
            if ((!l_valid.booleanValue_0())) {
                l_stringBuffer.append_1("Include a title and/or logo for the header.")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71566e {
            jcaughtN71566 := JR.caught(jcaughtN71566e)
            if (JR.instanceOf(jcaughtN71566, "Exception")) {
                l_e := jcaughtN71566
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71566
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
        l_node := l_document.createElement_1(HeadingData.f_NAME)
        l_node.appendChild_1(this.f_logo.toXmlNode_1(l_document))
        l_node.appendChild_1(this.f_title.toXmlNode_1(l_document))
        return l_node
    }
    jinit_HeadingValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_HeadingValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_HeadingValidation_1_HashMap(a1)
        return this.jinit_HeadingValidation_1_Document(a1)
    }
}


