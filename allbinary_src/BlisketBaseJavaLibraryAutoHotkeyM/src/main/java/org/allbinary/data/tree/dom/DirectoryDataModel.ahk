; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class DirectoryDataModel extends JObject {
    static jinterfaces := " DomNodeInterface TransformInterface "
    f_fileBasicArrayList := JNull
    f_transformDocumentInterface := JNull
    f_NO_TYPE := 0

    initFields_DirectoryDataModel() {
        this.f_NO_TYPE := 0
    }
    jinit_DirectoryDataModel_1(l_file) {
        this.jinit_JObject_0()
        this.initFields_DirectoryDataModel()
        this.f_fileBasicArrayList := Directory.getInstance_0().search_1(l_file)
        this.f_transformDocumentInterface := TransformDocumentFactory.getInstance_0()
        return this
    }
    getTypeId_0() {
        return this.f_NO_TYPE
    }
    getTransformInfoInterface_0() {
        return JNull
    }
    setTransformDocumentInterface_1(l_transformDocumentInterface) {
        this.f_transformDocumentInterface := l_transformDocumentInterface
    }
    getTransformDocumentInterface_0() {
        return this.f_transformDocumentInterface
    }
    toXmlNode_1(l_document) {
        l_dirNode := l_document.createElement_1("dir")
        l_size := this.f_fileBasicArrayList.size_0()
        l_nextFile := JNull
        l_fileNode := JNull
        l_index := 0
        jforN69696 := true
        while ((jforN69696 ? (jforN69696 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextFile := this.f_fileBasicArrayList.get_1(l_index)
            l_fileNode := FileDomDataModel().jinit_FileDomDataModel_1(l_nextFile).toXmlNode_1(l_document)
            l_dirNode.appendChild_1(l_fileNode)
        }
        return l_dirNode
    }
    toXmlDoc_0() {
        return this.getTransformDocumentInterface_0().getDoc_0()
    }
    view_0() {
        l_node := this.toXmlNode_1(this.getTransformDocumentInterface_0().getDoc_0())
        this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(l_node)
        return XmlDocumentHelper.toString_1(this.getTransformDocumentInterface_0().getDoc_0())
    }
}


