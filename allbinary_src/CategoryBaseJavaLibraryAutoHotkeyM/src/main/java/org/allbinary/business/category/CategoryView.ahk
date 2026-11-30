; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoryView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_categoryInterface := JNull

    initFields_CategoryView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryView_1(l_categoryInterface) {
        this.jinit_JObject_0()
        this.initFields_CategoryView()
        this.f_categoryInterface := l_categoryInterface
        return this
    }
    getCategoryInterface_0() {
        return this.f_categoryInterface
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(CategoryData.getInstance_0().f_NAME)
        l_childCategoryVector := this.f_categoryInterface.getChildNodes_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(("Number Of Children: " . JR.str(l_childCategoryVector.size_0())), this, "toXmlNode")
        }
        l_size := l_childCategoryVector.size_0()
        l_i := 0
        jforN69983 := true
        while ((jforN69983 ? (jforN69983 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_anyType := l_childCategoryVector.get_1(l_i)
            l_categoryPropertiesInterface := JNull
            if (InterfaceUtil.isImplemented_2("CategoryPropertiesInterface", l_anyType)) {
                l_categoryPropertiesInterface := l_anyType
            } else if (InterfaceUtil.isImplemented_2("CategoryInterface", l_anyType)) {
                l_categoryInterface := l_anyType
                l_categoryPropertiesInterface := l_categoryInterface.getProperties_0()
            } else {
                l_isImpl := InterfaceUtil.viewAll_2(JR.getClass(l_anyType), CommonSeps.getInstance_0().f_NEW_LINE)
                throw JR.throwable(Exception().jinit_Exception_1((("CategoryView found unknown object.`n" . "Show Testing:") . l_isImpl)))
            }
            l_childCategoryNode := CategoryPropertiesView().jinit_CategoryPropertiesView_1(l_categoryPropertiesInterface).toXmlNode_1(l_document)
            l_node.appendChild_1(l_childCategoryNode)
        }
        return l_node
    }
}


