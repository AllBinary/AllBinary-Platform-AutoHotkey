; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom.document

class DomDocumentFileHelper extends JObject {

    initFields_DomDocumentFileHelper() {
    }
    jinit_DomDocumentFileHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DomDocumentFileHelper()
        return this
    }
    static createDocument_1(l_xmlFile) {
        try {
            return DomDocumentHelper.create_1(AbFileInputStream.createFromAbFile_1(l_xmlFile))
        } catch Any as jcaughtN69970e {
            jcaughtN69970 := JR.caught(jcaughtN69970e)
            if (JR.instanceOf(jcaughtN69970, "Exception")) {
                l_e := jcaughtN69970
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69970
            }
        }
    }
    static save_2(l_file, l_document) {
        l_dataOutputStream := JNull
        try {
            l_copyTransformerFactory := TransformerFactory.newInstance_0()
            l_copyTransformer := l_copyTransformerFactory.newTransformer_0()
            l_domSource := DOMSource().jinit_DOMSource_1(l_document)
            if (l_file.isFile_0()) {
                l_file.delete_0()
            }
            l_file.createNewFile_0()
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_file)
            l_streamResult := StreamResult().jinit_StreamResult_1(l_dataOutputStream)
            l_copyTransformer.transform_2(l_domSource, l_streamResult)
            l_dataOutputStream.flush_0()
        } catch Any as jcaughtN70178e {
            jcaughtN70178 := JR.caught(jcaughtN70178e)
            if (JR.instanceOf(jcaughtN70178, "Exception")) {
                l_e := jcaughtN70178
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70178
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_dataOutputStream)
        }
    }
}


