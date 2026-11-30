; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom.document

class XmlDocumentHelper extends JObject {
    f_logUtil := JNull
    f_INDENT_NUMBER := JNull
    f_indent := 0
    f_ignoreDeclaration := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "XmlDocumentHelper")
            return
        XmlDocumentHelper.f_instance := XmlDocumentHelper().jinit_XmlDocumentHelper_0()
    }

    initFields_XmlDocumentHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_INDENT_NUMBER := "indent-number"
    }
    static getInstance_0() {
        return XmlDocumentHelper.f_instance
    }
    jinit_XmlDocumentHelper_0() {
        this.jinit_JObject_0()
        this.initFields_XmlDocumentHelper()
        this.init_2(4, true)
        return this
    }
    init_2(l_indent, l_ignoreDeclaration) {
        this.f_indent := l_indent
        this.f_ignoreDeclaration := l_ignoreDeclaration
    }
    createTransformer_2(l_indent, l_ignoreDeclaration) {
        l_booleanFactory := BooleanFactory.getInstance_0()
        l_transformerFactory := TransformerFactory.newInstance_0()
        l_transformerFactory.setAttribute_2(this.f_INDENT_NUMBER, l_indent)
        l_transformer := l_transformerFactory.newTransformer_0()
        l_transformer.setOutputProperty_2(OutputKeys.f_ENCODING, CharacterSetData.getInstance_0().f_UTF_8)
        l_transformer.setOutputProperty_2(OutputKeys.f_OMIT_XML_DECLARATION, (l_ignoreDeclaration ? l_booleanFactory.f_YES : l_booleanFactory.f_NO))
        l_transformer.setOutputProperty_2(OutputKeys.f_INDENT, l_booleanFactory.f_YES)
        return l_transformer
    }
    createTransformer_0() {
        l_currentIndent := 0
        l_currentIgnoreDeclaration := false
        if (true) {
            l_currentIndent := this.f_indent
            l_currentIgnoreDeclaration := this.f_ignoreDeclaration
        }
        return this.createTransformer_2(l_currentIndent, l_currentIgnoreDeclaration)
    }
    format_1(l_xmlString) {
        return this.formatWithTransformer_2(l_xmlString, this.createTransformer_0())
    }
    formatWithTransformer_2(l_xmlString, l_transformer) {
        l_src := InputSource().jinit_InputSource_1(StringReader().jinit_StringReader_1(l_xmlString))
        l_document := DocumentBuilderFactory.newInstance_0().newDocumentBuilder_0().parse_1(l_src)
        l_out := StringWriter().jinit_StringWriter_0()
        l_transformer.transform_2(DOMSource().jinit_DOMSource_1(l_document), StreamResult().jinit_StreamResult_1(l_out))
        return l_out.toString_0()
    }
    static toString_1(l_document) {
        try {
            l_domSource := DOMSource().jinit_DOMSource_1(l_document)
            l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_streamResult := StreamResult().jinit_StreamResult_1(l_byteArrayOutputStream)
            l_copyTransformerFactory := TransformerFactory.newInstance_0()
            l_copyTransformer := l_copyTransformerFactory.newTransformer_0()
            l_copyTransformer.transform_2(l_domSource, l_streamResult)
            return l_byteArrayOutputStream.toString_0()
        } catch Any as jcaughtN70086e {
            jcaughtN70086 := JR.caught(jcaughtN70086e)
            if (JR.instanceOf(jcaughtN70086, "Exception")) {
                l_e := jcaughtN70086
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70086
            }
        }
    }
}


