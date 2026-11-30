; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class AbXslHelper extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbXslHelper")
            return
        AbXslHelper.f_instance := AbXslHelper().jinit_AbXslHelper_0()
    }

    initFields_AbXslHelper() {
    }

    jinit_AbXslHelper_0() {
        this.jinit_JObject_0()
        this.initFields_AbXslHelper()
        return this
    }
    static getInstance_0() {
        return AbXslHelper.f_instance
    }
    translate_2_AbFile_AbFile(l_xslFile, l_xmlFile) {
        return this.translate_2(l_xslFile.getAbsolutePath_0(), l_xmlFile.getAbsolutePath_0())
    }
    translate_2_AbPath_AbPath(l_xslPath, l_xmlPath) {
        return this.translate_2(l_xslPath.getPath_0(), l_xmlPath.getPath_0())
    }
    translate_2_String_String(l_xsltFilePath, l_xmlFilePath) {
        try {
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            return XslHelper.getInstance_0().translate_3(StreamSource().jinit_StreamSource_1(l_xsltFilePath), StreamSource().jinit_StreamSource_1(l_xmlFilePath), StreamResult().jinit_StreamResult_1(l_outputStream)).toString_0()
        } catch Any as jcaughtN68368e {
            jcaughtN68368 := JR.caught(jcaughtN68368e)
            if (JR.instanceOf(jcaughtN68368, "Exception")) {
                l_e := jcaughtN68368
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68368
            }
        }
    }
    translate_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.translate_2_String_String(a1, a2)
        if (JR.isA(a1, "AbFile") && JR.isA(a2, "AbFile"))
            return this.translate_2_AbFile_AbFile(a1, a2)
        if (JR.isA(a1, "AbPath") && JR.isA(a2, "AbPath"))
            return this.translate_2_AbPath_AbPath(a1, a2)
        return this.translate_2_String_String(a1, a2)
    }
}


