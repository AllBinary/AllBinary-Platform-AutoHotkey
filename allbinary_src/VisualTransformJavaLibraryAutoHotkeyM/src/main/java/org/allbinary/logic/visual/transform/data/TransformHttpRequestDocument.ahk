; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.data

class TransformHttpRequestDocument extends JObject {
    static jinterfaces := " TransformDocumentInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_baseNode := JNull
    f_document := JNull
    static f_language := "en"
    static f_local := "US"

    initFields_TransformHttpRequestDocument() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TransformHttpRequestDocument_2(l_pageContext, l_weblisketSession) {
        this.jinit_JObject_0()
        this.initFields_TransformHttpRequestDocument()
        try {
            l_contentType := AcceptableResponseGenerator.getInstance_0().get_1(l_pageContext.getRequest_0())
            this.f_document := DomDocumentHelper.create_0()
            l_contentTypeNode := this.f_document.createElement_1(l_contentType)
            l_languageTypeNode := this.f_document.createElement_1(TransformHttpRequestDocument.f_language)
            l_localTypeNode := this.f_document.createElement_1(TransformHttpRequestDocument.f_local)
            this.f_baseNode := l_localTypeNode
            l_languageTypeNode.appendChild_1(l_localTypeNode)
            l_contentTypeNode.appendChild_1(l_languageTypeNode)
            this.f_document.appendChild_1(l_contentTypeNode)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.putF_3(this.log_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
            }
        } catch Any as jcaughtN70889e {
            jcaughtN70889 := JR.caught(jcaughtN70889e)
            if (JR.instanceOf(jcaughtN70889, "Exception")) {
                l_e := jcaughtN70889
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70889
            }
        }
        return this
    }
    jinit_TransformHttpRequestDocument_1(l_searchRequest) {
        this.jinit_JObject_0()
        this.initFields_TransformHttpRequestDocument()
        try {
            l_contentType := l_searchRequest.getContentType_0()
            this.f_document := DomDocumentHelper.create_0()
            l_contentTypeNode := this.f_document.createElement_1(l_contentType)
            l_languageTypeNode := this.f_document.createElement_1(TransformHttpRequestDocument.f_language)
            l_localTypeNode := this.f_document.createElement_1(TransformHttpRequestDocument.f_local)
            this.f_baseNode := l_localTypeNode
            l_languageTypeNode.appendChild_1(l_localTypeNode)
            l_contentTypeNode.appendChild_1(l_languageTypeNode)
            this.f_document.appendChild_1(l_contentTypeNode)
        } catch Any as jcaughtN71685e {
            jcaughtN71685 := JR.caught(jcaughtN71685e)
            if (JR.instanceOf(jcaughtN71685, "Exception")) {
                l_e := jcaughtN71685
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71685
            }
        }
        return this
    }
    getBaseNode_0() {
        return this.f_baseNode
    }
    getDoc_0() {
        return this.f_document
    }
    log_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if ((this.f_baseNode != JNull)) {
            l_stringBuffer.append_1("BaseNode: ")
            l_stringBuffer.append_1(this.f_baseNode.getNodeName_0())
        } else {
            l_stringBuffer.append_1("Log-Error: BaseNode is Null")
        }
        l_stringBuffer.append_1("`nDocument: ")
        l_stringBuffer.append_1(XmlDocumentHelper.toString_1(this.f_document))
        return l_stringBuffer.toString_0()
    }
}


