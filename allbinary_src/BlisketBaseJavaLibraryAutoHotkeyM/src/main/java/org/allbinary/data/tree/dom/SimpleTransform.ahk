; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class SimpleTransform extends JObject {
    f_xsltFilePath := JNull
    f_dataFilePath := JNull

    initFields_SimpleTransform() {
    }
    jinit_SimpleTransform_2(l_xsltFilePath, l_dataFilePath) {
        this.jinit_JObject_0()
        this.initFields_SimpleTransform()
        this.f_xsltFilePath := l_xsltFilePath
        this.f_dataFilePath := l_dataFilePath
        return this
    }
    transform_0() {
        l_inputStream := AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(AbFile.createAbFileFromAbPath_1(this.f_xsltFilePath))
        l_document := DomDocumentHelper.create_1(AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(AbFile.createAbFileFromAbPath_1(this.f_dataFilePath)))
        l_result := XslHelper.getInstance_0().translate_2(StreamSource().jinit_StreamSource_1(l_inputStream), StreamSource().jinit_StreamSource_1(StringBufferInputStream().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(l_document))))
        return l_result
    }
}


