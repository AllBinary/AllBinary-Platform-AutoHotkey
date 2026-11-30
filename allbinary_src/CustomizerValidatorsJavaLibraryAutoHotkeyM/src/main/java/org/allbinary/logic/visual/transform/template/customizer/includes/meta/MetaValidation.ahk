; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.meta

class MetaValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_label := JNull
    f_name := JNull
    f_httpEquiv := JNull
    f_content := JNull

    initFields_MetaValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MetaValidation_4(l_htmlMetaAttributeData, l_label, l_attributeValue, l_contentValue) {
        this.jinit_Validation_0()
        this.initFields_MetaValidation()
        this.f_label := l_label
        if (l_htmlMetaAttributeData.equals_1(HtmlMetaAttributeDataFactory.getInstance_0().f_HTTP_EQUIV)) {
            this.f_httpEquiv := l_attributeValue
        } else if (l_htmlMetaAttributeData.equals_1(HtmlMetaAttributeDataFactory.getInstance_0().f_NAME)) {
            this.f_name := l_attributeValue
        }
        this.f_content := l_contentValue
        return this
    }
    jinit_MetaValidation_1(l_document) {
        this.jinit_Validation_0()
        this.initFields_MetaValidation()
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    isValid_0() {
        try {
            l_valid := true
            return l_valid
        } catch Any as jcaughtN70898e {
            jcaughtN70898 := JR.caught(jcaughtN70898e)
            if (JR.instanceOf(jcaughtN70898, "Exception")) {
                l_e := jcaughtN70898
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70898
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71176e {
            jcaughtN71176 := JR.caught(jcaughtN71176e)
            if (JR.instanceOf(jcaughtN71176, "Exception")) {
                l_e := jcaughtN71176
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71176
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
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_htmlMetaAttributeDataFactory := HtmlMetaAttributeDataFactory.getInstance_0()
        l_hashMap.put_2(HtmlMetaData.getInstance_0().f_LABEL.toString_0(), this.f_label)
        l_hashMap.put_2(l_htmlMetaAttributeDataFactory.f_NAME.toString_0(), this.f_name)
        l_hashMap.put_2(l_htmlMetaAttributeDataFactory.f_HTTP_EQUIV.toString_0(), this.f_httpEquiv)
        l_hashMap.put_2(l_htmlMetaAttributeDataFactory.f_CONTENT.toString_0(), this.f_content)
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNameValueNodes_3(l_document, HtmlMetaData.getInstance_0().f_NAME.toString_0(), this.toHashMap_0())
        return l_node
    }
}


