; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class FileDomDataModel extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_file := JNull

    initFields_FileDomDataModel() {
    }
    jinit_FileDomDataModel_1(l_file) {
        this.jinit_JObject_0()
        this.initFields_FileDomDataModel()
        this.f_file := l_file
        return this
    }
    toXmlNode_1(l_document) {
        l_tableMappingInterface := FileTableMapping().jinit_FileTableMapping_1(this.f_file)
        l_hashMap := l_tableMappingInterface.toHashMap_0()
        return ModDomHelper.createNodeWithValueNodes_3(l_document, "file", l_hashMap)
    }
}


