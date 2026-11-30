; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

class LogoValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_logoFileItem := JNull
    f_logoAbPath := JNull
    f_logoFile := JNull
    f_isFile := false

    initFields_LogoValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_LogoValidation_0() {
        this.jinit_Validation_0()
        this.initFields_LogoValidation()
        this.f_isFile := false
        this.f_logoAbPath := JNull
        this.f_logoFile := JNull
        return this
    }
    jinit_LogoValidation_1_Node(l_node) {
        this.jinit_Validation_0()
        this.initFields_LogoValidation()
        this.f_isFile := false
        this.f_logoAbPath := AbPath().jinit_AbPath_2(DomSearchHelper.getNode_2(LogoData.getInstance_0().f_IMAGEPATH, l_node.getChildNodes_0()).getNodeValue_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_logoFile := DomSearchHelper.getNode_2(LogoData.getInstance_0().f_IMAGEFILENAME, l_node.getChildNodes_0()).getNodeValue_0()
        return this
    }
    jinit_LogoValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_LogoValidation()
        this.f_isFile := true
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        this.f_logoFileItem := l_hashMap.get_1(LogoData.getInstance_0().f_IMAGE)
        this.f_logoAbPath := AbPath().jinit_AbPath_2(l_hashMap.get_1(LogoData.getInstance_0().f_IMAGEPATH), StringUtil.getInstance_0().f_EMPTY_STRING)
        if ((this.f_logoFileItem != JNull)) {
            this.f_logoFile := HttpRequestUtil.getInstance_0().generateFileName_1(this.f_logoFileItem.getName_0())
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("HashMap: ")
            l_stringBuffer.append_1(l_hashMap.toString_0())
            l_stringBuffer.append_1("`nLogoFileName: ")
            l_stringBuffer.append_1(this.f_logoFile)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "getFormData()")
        }
    }
    isValid_0() {
        try {
            l_valid := true
            l_fileData := FileData.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("LogoValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_logoAbPath.toString_0(), 0, 512))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("logoPath is invalid: " . this.f_logoAbPath.toString_0()), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_logoFile, l_fileData.f_MINLEN, l_fileData.f_MAXLEN))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("logoFile is invalid: " . this.f_logoFile), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            if (this.f_isFile) {
                if ((this.f_logoFileItem == JNull)) {
                    return false
                }
                if (((this.f_logoFileItem.getSize_0() > l_fileData.f_MAXIMAGEFILESIZE) || (this.f_logoFileItem.getSize_0() < l_fileData.f_MINIMAGEFILESIZE))) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        this.f_logUtil.putF_3(((("Image File Is Not The Right Size. " . JR.str(l_fileData.f_MINIMAGEFILESIZE)) . "< > ") . JR.str(l_fileData.f_MAXIMAGEFILESIZE)), this, this.f_commonStrings.f_IS_VALID)
                    }
                    return false
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Logo Validation: " . JR.str(l_valid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_valid
        } catch Any as jcaughtN72464e {
            jcaughtN72464 := JR.caught(jcaughtN72464e)
            if (JR.instanceOf(jcaughtN72464, "Exception")) {
                l_e := jcaughtN72464
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN72464
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Logo is not valid.")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN73839e {
            jcaughtN73839 := JR.caught(jcaughtN73839e)
            if (JR.instanceOf(jcaughtN73839, "Exception")) {
                l_e := jcaughtN73839
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN73839
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    toHashMap_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(LogoData.getInstance_0().f_IMAGE, l_stringUtil.f_EMPTY_STRING)
        if ((this.f_logoFile != JNull)) {
            l_hashMap.put_2(LogoData.getInstance_0().f_IMAGEPATH, this.f_logoAbPath.toString_0())
            l_hashMap.put_2(LogoData.getInstance_0().f_IMAGEFILENAME, this.f_logoFile)
        } else {
            l_hashMap.put_2(LogoData.getInstance_0().f_IMAGEPATH, JNull)
            l_hashMap.put_2(LogoData.getInstance_0().f_IMAGEFILENAME, this.f_logoFile)
        }
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        return ModDomHelper.createNameValueNodes_3(l_document, LogoData.getInstance_0().f_NAME, l_hashMap)
    }
    processLogoFile_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Processing logoFile: ")
            l_stringBuffer.append_1(this.f_logoAbPath.toString_0())
            l_stringBuffer.append_1(this.f_logoFile)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "processLogoFile()")
        }
        LogoImageFileUtil().jinit_LogoImageFileUtil_2(this.f_logoAbPath, this.f_logoFile).saveFiles_1(this.f_logoFileItem)
    }
    jinit_LogoValidation_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_LogoValidation_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_LogoValidation_1_HashMap(a1)
        return this.jinit_LogoValidation_1_Node(a1)
    }
}


