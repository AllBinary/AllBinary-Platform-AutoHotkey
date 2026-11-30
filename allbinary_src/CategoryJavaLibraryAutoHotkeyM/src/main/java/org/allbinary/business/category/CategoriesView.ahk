; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoriesView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_categoryInterface := JNull

    initFields_CategoriesView() {
    }
    jinit_CategoriesView_1(l_categoryInterface) {
        this.jinit_JObject_0()
        this.initFields_CategoriesView()
        this.f_categoryInterface := l_categoryInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_node := CategoryView().jinit_CategoryView_1(this.f_categoryInterface).toXmlNode_1(l_document)
        l_childArray := this.f_categoryInterface.getChildNodes_0().toArray_0()
        l_size := l_childArray.Length
        l_i := 0
        jforN67870 := true
        while ((jforN67870 ? (jforN67870 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_childCategoryInterface := l_childArray[l_i + 1]
            l_childCategoryNode := CategoriesView().jinit_CategoriesView_1(l_childCategoryInterface).toXmlNode_1(l_document)
            l_node.appendChild_1(l_childCategoryNode)
        }
        return l_node
    }
}


