; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.meta

class MetasValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_storeFrontInterface := JNull
    f_metaValidationVector := JNull

    initFields_MetasValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MetasValidation_1_String(l_storeName) {
        this.jinit_Validation_0()
        this.initFields_MetasValidation()
        this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        this.f_metaValidationVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_contentValue := (this.f_storeFrontInterface.getName_0() . " E-Commerce Site")
        l_keywordsMetaValidation := MetaValidation().jinit_MetaValidation_4(HtmlMetaAttributeDataFactory.getInstance_0().f_NAME, "Keywords", HtmlMetaAttributeValuesData.getInstance_0().f_KEYWORDS, l_contentValue)
        l_abstractMetaValidation := MetaValidation().jinit_MetaValidation_4(HtmlMetaAttributeDataFactory.getInstance_0().f_NAME, "Abstract", HtmlMetaAttributeValuesData.getInstance_0().f_ABSTRACT, l_contentValue)
        l_descriptionMetaValidation := MetaValidation().jinit_MetaValidation_4(HtmlMetaAttributeDataFactory.getInstance_0().f_NAME, "Description", HtmlMetaAttributeValuesData.getInstance_0().f_DESCRIPTION, l_contentValue)
        this.f_metaValidationVector.add_1(l_keywordsMetaValidation)
        this.f_metaValidationVector.add_1(l_abstractMetaValidation)
        this.f_metaValidationVector.add_1(l_descriptionMetaValidation)
        return this
    }
    jinit_MetasValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_MetasValidation()
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    isValid_0() {
        try {
            l_valid := true
            return l_valid
        } catch Any as jcaughtN72452e {
            jcaughtN72452 := JR.caught(jcaughtN72452e)
            if (JR.instanceOf(jcaughtN72452, "Exception")) {
                l_e := jcaughtN72452
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN72452
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72730e {
            jcaughtN72730 := JR.caught(jcaughtN72730e)
            if (JR.instanceOf(jcaughtN72730, "Exception")) {
                l_e := jcaughtN72730
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN72730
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
        l_node := l_document.createElement_1(HtmlMetasData.getInstance_0().f_NAME)
        l_metaArray := this.f_metaValidationVector.toArrayType_1(JR.newArray(this.f_metaValidationVector.size_0(), JNull))
        l_size := l_metaArray.Length
        l_i := 0
        jforN73295 := true
        while ((jforN73295 ? (jforN73295 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_metaValidation := l_metaArray[l_i + 1]
            l_node.appendChild_1(l_metaValidation.toXmlNode_1(l_document))
        }
        return l_node
    }
    jinit_MetasValidation_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_MetasValidation_1_String(a1)
        if (JR.isA(a1, "Document"))
            return this.jinit_MetasValidation_1_Document(a1)
        return this.jinit_MetasValidation_1_String(a1)
    }
}


