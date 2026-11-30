; Generated Code Do Not Modify
; package org.allbinary.business.category.store.theme

class StoreThemeCategoryPathView extends CategoryView {
    static jinterfaces := " DomNodeInterface "

    initFields_StoreThemeCategoryPathView() {
    }
    jinit_StoreThemeCategoryPathView_1(l_categoryInterface) {
        this.jinit_CategoryView_1(l_categoryInterface)
        this.initFields_StoreThemeCategoryPathView()
        return this
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_storeThemeCategoryInterface := this.getCategoryInterface_0()
        l_themeArray := l_storeThemeCategoryInterface.getThemes_0().toArray_0()
        l_size := l_themeArray.Length
        l_i := 0
        jforN68786 := true
        while ((jforN68786 ? (jforN68786 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_themeValidation := l_themeArray[l_i + 1]
            l_domNodeInterface := ThemePropertiesView().jinit_ThemePropertiesView_1(l_themeValidation)
            l_node.appendChild_1(l_domNodeInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
}


