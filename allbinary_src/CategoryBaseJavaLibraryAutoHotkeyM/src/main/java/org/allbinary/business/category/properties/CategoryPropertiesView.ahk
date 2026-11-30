; Generated Code Do Not Modify
; package org.allbinary.business.category.properties

class CategoryPropertiesView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_categoryPropertiesInterface := JNull

    initFields_CategoryPropertiesView() {
    }
    jinit_CategoryPropertiesView_1(l_categoryPropertiesInterface) {
        this.jinit_JObject_0()
        this.initFields_CategoryPropertiesView()
        this.f_categoryPropertiesInterface := l_categoryPropertiesInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_categoryNode := l_document.createElement_1(CategoryData.getInstance_0().f_NAME)
        l_newCategoryNode := l_categoryNode
        l_newCategoryNode.setAttribute_2(CategoryData.getInstance_0().f_LABEL, this.f_categoryPropertiesInterface.getValue_0())
        return l_categoryNode
    }
}


