; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class XslHelper extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "XslHelper")
            return
        XslHelper.f_instance := XslHelper().jinit_XslHelper_0()
    }

    initFields_XslHelper() {
    }
    static getInstance_0() {
        return XslHelper.f_instance
    }
    jinit_XslHelper_0() {
        this.jinit_JObject_0()
        this.initFields_XslHelper()
        return this
    }
    translate_3_StreamSource_StreamSource_StreamResult(l_xsltStreamSource, l_xmlStreamSource, l_streamResult) {
        try {
            l_transformerFactory := TransformerFactory.newInstance_0()
            l_transformer := l_transformerFactory.newTransformer_1(l_xsltStreamSource)
            l_transformer.transform_2(l_xmlStreamSource, l_streamResult)
            return l_streamResult.getOutputStream_0()
        } catch Any as jcaughtN67906e {
            jcaughtN67906 := JR.caught(jcaughtN67906e)
            if (JR.instanceOf(jcaughtN67906, "Exception")) {
                l_e := jcaughtN67906
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN67906
            }
        }
    }
    translate_4(l_resolver, l_xsltStreamSource, l_xmlStreamSource, l_streamResult) {
        try {
            l_tFactory := TransformerFactory.newInstance_0()
            l_tFactory.setURIResolver_1(l_resolver)
            l_transformer := l_tFactory.newTransformer_1(l_xsltStreamSource)
            l_transformer.transform_2(l_xmlStreamSource, l_streamResult)
            return l_streamResult.getOutputStream_0()
        } catch Any as jcaughtN68260e {
            jcaughtN68260 := JR.caught(jcaughtN68260e)
            if (JR.instanceOf(jcaughtN68260, "Exception")) {
                l_e := jcaughtN68260
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68260
            }
        }
    }
    translateTemplate_2(l_templates, l_xmlStreamSource) {
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_streamResult := StreamResult().jinit_StreamResult_1(l_outputStream)
            l_templates.newTransformer_0().transform_2(l_xmlStreamSource, l_streamResult)
            return l_streamResult.getOutputStream_0().toString_0()
        } catch Any as jcaughtN68673e {
            jcaughtN68673 := JR.caught(jcaughtN68673e)
            if (JR.instanceOf(jcaughtN68673, "Exception")) {
                l_e := jcaughtN68673
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68673
            }
        }
    }
    translate_2_StreamSource_Document(l_xsltStreamSource, l_xmlDocument) {
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            return this.translate_3(l_xsltStreamSource, StreamSource().jinit_StreamSource_1(StringBufferInputStream().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(l_xmlDocument))), StreamResult().jinit_StreamResult_1(l_outputStream)).toString_0()
        } catch Any as jcaughtN68998e {
            jcaughtN68998 := JR.caught(jcaughtN68998e)
            if (JR.instanceOf(jcaughtN68998, "Exception")) {
                l_e := jcaughtN68998
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68998
            }
        }
    }
    translate_2_StreamSource_StreamSource(l_xsltStreamSource, l_xmlStreamSource) {
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            return this.translate_3(l_xsltStreamSource, l_xmlStreamSource, StreamResult().jinit_StreamResult_1(l_outputStream)).toString_0()
        } catch Any as jcaughtN69305e {
            jcaughtN69305 := JR.caught(jcaughtN69305e)
            if (JR.instanceOf(jcaughtN69305, "Exception")) {
                l_e := jcaughtN69305
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69305
            }
        }
    }
    translate_3_URIResolver_StreamSource_StreamSource(l_resolver, l_xsltStreamSource, l_xmlStreamSource) {
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            return this.translate_4(l_resolver, l_xsltStreamSource, l_xmlStreamSource, StreamResult().jinit_StreamResult_1(l_outputStream)).toString_0()
        } catch Any as jcaughtN69563e {
            jcaughtN69563 := JR.caught(jcaughtN69563e)
            if (JR.instanceOf(jcaughtN69563, "Exception")) {
                l_e := jcaughtN69563
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69563
            }
        }
    }
    export_3(l_outputFile, l_xsltFilePath, l_xmlDocument) {
        try {
            l_outputFile.createNewFile_0()
            this.translate_3(StreamSource().jinit_StreamSource_1(l_xsltFilePath), StreamSource().jinit_StreamSource_1(StringBufferInputStream().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(l_xmlDocument))), StreamResult().jinit_StreamResult_1(l_outputFile))
        } catch Any as jcaughtN69853e {
            jcaughtN69853 := JR.caught(jcaughtN69853e)
            if (JR.instanceOf(jcaughtN69853, "Exception")) {
                l_e := jcaughtN69853
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69853
            }
        }
    }
    translate_3(a1, a2, a3) {
        if (JR.isA(a1, "StreamSource") && JR.isA(a2, "StreamSource") && JR.isA(a3, "StreamResult"))
            return this.translate_3_StreamSource_StreamSource_StreamResult(a1, a2, a3)
        if (JR.isA(a1, "URIResolver") && JR.isA(a2, "StreamSource") && JR.isA(a3, "StreamSource"))
            return this.translate_3_URIResolver_StreamSource_StreamSource(a1, a2, a3)
        return this.translate_3_StreamSource_StreamSource_StreamResult(a1, a2, a3)
    }
    translate_2(a1, a2) {
        if (JR.isA(a1, "StreamSource") && JR.isA(a2, "Document"))
            return this.translate_2_StreamSource_Document(a1, a2)
        if (JR.isA(a1, "StreamSource") && JR.isA(a2, "StreamSource"))
            return this.translate_2_StreamSource_StreamSource(a1, a2)
        return this.translate_2_StreamSource_Document(a1, a2)
    }
}


