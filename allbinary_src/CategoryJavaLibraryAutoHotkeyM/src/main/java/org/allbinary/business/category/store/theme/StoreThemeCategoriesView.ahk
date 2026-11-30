; Generated Code Do Not Modify
; package org.allbinary.business.category.store.theme

class StoreThemeCategoriesView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_categoryInterface := JNull

    initFields_StoreThemeCategoriesView() {
    }
    jinit_StoreThemeCategoriesView_1(l_categoryInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreThemeCategoriesView()
        this.f_categoryInterface := l_categoryInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_node := StoreThemeCategoryView().jinit_StoreThemeCategoryView_1(this.f_categoryInterface).toXmlNode_1(l_document)
        l_childArray := this.f_categoryInterface.getChildNodes_0().toArray_0()
        l_size := l_childArray.Length
        l_i := 0
        jforN68113 := true
        while ((jforN68113 ? (jforN68113 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_childCategoryInterface := l_childArray[l_i + 1]
            l_childCategoryNode := StoreThemeCategoriesView().jinit_StoreThemeCategoriesView_1(l_childCategoryInterface).toXmlNode_1(l_document)
            l_node.appendChild_1(l_childCategoryNode)
        }
        return l_node
    }
}


