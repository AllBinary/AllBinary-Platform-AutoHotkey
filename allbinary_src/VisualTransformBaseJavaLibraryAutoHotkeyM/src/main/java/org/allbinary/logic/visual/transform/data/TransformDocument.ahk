; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.data

class TransformDocument extends JObject {
    static jinterfaces := " TransformDocumentInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_baseNode := JNull
    f_document := JNull

    initFields_TransformDocument() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TransformDocument_0() {
        this.jinit_JObject_0()
        this.initFields_TransformDocument()
        try {
            this.f_document := DomDocumentHelper.create_0()
            l_allbinaryNode := this.f_document.createElement_1("allbinary")
            this.f_baseNode := l_allbinaryNode
            this.f_document.appendChild_1(this.f_baseNode)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.putF_3(this.log_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
            }
        } catch Any as jcaughtN69247e {
            jcaughtN69247 := JR.caught(jcaughtN69247e)
            if (JR.instanceOf(jcaughtN69247, "Exception")) {
                l_e := jcaughtN69247
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69247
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


