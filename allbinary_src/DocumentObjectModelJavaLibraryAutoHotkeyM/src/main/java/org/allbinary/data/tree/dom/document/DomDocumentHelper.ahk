; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom.document

class DomDocumentHelper extends JObject {

    initFields_DomDocumentHelper() {
    }
    jinit_DomDocumentHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DomDocumentHelper()
        return this
    }
    static init_0() {
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        System.setProperty_2("jdk.xml.maxElementDepth", l_commonPhoneStrings.f_ZERO)
        System.setProperty_2("jdk.xml.xpathExprOpLimit", l_commonPhoneStrings.f_ZERO)
        System.setProperty_2("jdk.xml.xpathTotalOpLimit", l_commonPhoneStrings.f_ZERO)
        l_LIMIT := "500000"
        System.setProperty_2("jdk.xml.maxGeneralEntitySizeLimit", l_LIMIT)
        System.setProperty_2("jdk.xml.totalEntitySizeLimit", l_LIMIT)
    }
    static create_0() {
        try {
            l_factory := DocumentBuilderFactory.newInstance_0()
            l_builder := l_factory.newDocumentBuilder_0()
            l_document := l_builder.newDocument_0()
            return l_document
        } catch Any as jcaughtN68840e {
            jcaughtN68840 := JR.caught(jcaughtN68840e)
            if (JR.instanceOf(jcaughtN68840, "Exception")) {
                l_e := jcaughtN68840
            return JNull
            } else {
                throw jcaughtN68840
            }
        }
    }
    static create_1_InputStream(l_inputStream) {
        try {
            l_factory := DocumentBuilderFactory.newInstance_0()
            l_builder := l_factory.newDocumentBuilder_0()
            l_document := l_builder.parse_1(l_inputStream)
            return l_document
        } catch Any as jcaughtN69065e {
            jcaughtN69065 := JR.caught(jcaughtN69065e)
            if (JR.instanceOf(jcaughtN69065, "Exception")) {
                l_e := jcaughtN69065
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69065
            }
        }
    }
    static create_1_String(l_xmlString) {
        try {
            l_factory := DocumentBuilderFactory.newInstance_0()
            l_builder := l_factory.newDocumentBuilder_0()
            l_document := l_builder.parse_1(StringBufferInputStream().jinit_StringBufferInputStream_1(l_xmlString))
            return l_document
        } catch Any as jcaughtN69341e {
            jcaughtN69341 := JR.caught(jcaughtN69341e)
            if (JR.instanceOf(jcaughtN69341, "Exception")) {
                l_e := jcaughtN69341
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69341
            }
        }
    }
    static create_1(a1) {
        if (JR.isStr(a1))
            return this.create_1_String(a1)
        if (JR.isA(a1, "InputStream"))
            return this.create_1_InputStream(a1)
        return this.create_1_String(a1)
    }
}


