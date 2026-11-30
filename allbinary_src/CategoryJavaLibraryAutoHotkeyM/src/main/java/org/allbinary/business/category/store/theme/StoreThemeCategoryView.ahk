; Generated Code Do Not Modify
; package org.allbinary.business.category.store.theme

class StoreThemeCategoryView extends CategoryView {
    static jinterfaces := " DomNodeInterface "

    initFields_StoreThemeCategoryView() {
    }
    jinit_StoreThemeCategoryView_1(l_categoryInterface) {
        this.jinit_CategoryView_1(l_categoryInterface)
        this.initFields_StoreThemeCategoryView()
        return this
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_storeThemeCategoryInterface := this.getCategoryInterface_0()
        l_themeValidationArray := l_storeThemeCategoryInterface.getThemes_0().toArray_0()
        Arrays.sort_2(l_themeValidationArray, ThemeComparator().jinit_ThemeComparator_0())
        l_size := l_themeValidationArray.Length
        l_index := 0
        jforN68748 := true
        while ((jforN68748 ? (jforN68748 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_themeValidation := l_themeValidationArray[l_index + 1]
            l_node.appendChild_1(l_themeValidation.toXmlNode_1(l_document))
        }
        return l_node
    }
}


