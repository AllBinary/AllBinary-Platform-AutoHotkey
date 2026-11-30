; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoryComponent extends CategoryView {
    static jinterfaces := " TransformInterface "
    f_NO_TYPE := 0

    initFields_CategoryComponent() {
        this.f_NO_TYPE := 0
    }
    jinit_CategoryComponent_1(l_categoryInterface) {
        this.jinit_CategoryView_1(l_categoryInterface)
        this.initFields_CategoryComponent()
        return this
    }
    getTypeId_0() {
        return this.f_NO_TYPE
    }
    getTransformDocumentInterface_0() {
        return JNull
    }
    getTransformInfoInterface_0() {
        return JNull
    }
    setTransformDocumentInterface_1(l_viewDocumentInterface) {
    }
    toXmlDoc_0() {
        l_document := DomDocumentHelper.create_0()
        l_document.appendChild_1(CategoryView().jinit_CategoryView_1(this.getCategoryInterface_0()).toXmlNode_1(l_document))
        return l_document
    }
    view_0() {
        return JNull
    }
}


