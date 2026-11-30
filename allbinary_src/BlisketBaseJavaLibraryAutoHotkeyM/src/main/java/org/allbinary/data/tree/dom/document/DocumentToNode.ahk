; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom.document

class DocumentToNode extends JObject {
    static f_XMLROOT := "<?xml version=`"1.0`" encoding=`"UTF-8`"?>"
    static f_XMLROOTSTART := "<?xml"
    static f_XMLROOTEND := "?>"
    static f_XMLJSPROOTSTART := "<jsp:root"
    static f_XMLEND := ">"
    static f_XMLJSPROOTENDSTART := "</jsp:root"

    initFields_DocumentToNode() {
    }
    jinit_DocumentToNode_0() {
        this.jinit_JObject_0()
        this.initFields_DocumentToNode()
        return this
    }
    static convertDocumentToNodeString_1(l_documentString) {
        l_documentString := DocumentToNode.remove_3(l_documentString, DocumentToNode.f_XMLJSPROOTSTART, DocumentToNode.f_XMLEND)
        l_documentString := DocumentToNode.remove_3(l_documentString, DocumentToNode.f_XMLJSPROOTENDSTART, DocumentToNode.f_XMLEND)
        l_replaceXmlRoot := Replace().jinit_Replace_2(DocumentToNode.f_XMLROOT, StringUtil.getInstance_0().f_EMPTY_STRING)
        return l_replaceXmlRoot.all_1(l_documentString)
    }
    static removeXmlDefinitionFromDocumentString_1(l_documentString) {
        return DocumentToNode.remove_3(l_documentString, DocumentToNode.f_XMLROOTSTART, DocumentToNode.f_XMLROOTEND)
    }
    static remove_3(l_documentString, l_start, l_end) {
        l_startIndex := 0
        while ((!JR.eq(((l_startIndex := l_documentString.indexOf_1(l_start))), JR.i32(-(1))))) {
            if ((l_startIndex >= 0)) {
                l_endIndex := l_documentString.indexOf_2(l_end, l_startIndex)
                if ((l_endIndex >= 0)) {
                    l_startString := l_documentString.substring_2(0, l_startIndex)
                    l_resultString := l_documentString.substring_1(JR.i32(l_endIndex + 1))
                    return (l_startString . l_resultString)
                }
            }
        }
        return l_documentString
    }
}


