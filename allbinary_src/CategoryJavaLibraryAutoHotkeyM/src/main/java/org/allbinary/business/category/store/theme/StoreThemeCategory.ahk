; Generated Code Do Not Modify
; package org.allbinary.business.category.store.theme

class StoreThemeCategory extends Category {
    static jinterfaces := " StoreThemeCategoryInterface "
    f_transformInfoInterface := JNull
    f_themeVector := JNull

    initFields_StoreThemeCategory() {
    }
    jinit_StoreThemeCategory_3(l_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level) {
        this.jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level)
        this.initFields_StoreThemeCategory()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_themeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    jinit_StoreThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface) {
        this.jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        this.initFields_StoreThemeCategory()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_themeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(l_transformInfoInterface, l_node, l_categoryPropertiesFactoryInterface, l_level) {
        this.jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level)
        this.initFields_StoreThemeCategory()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_themeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.addThemes_1(l_node)
        return this
    }
    jinit_StoreThemeCategory_5(l_transformInfoInterface, l_node, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface) {
        this.jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        this.initFields_StoreThemeCategory()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_themeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.addThemes_1(l_node)
        return this
    }
    getTransformInfoInterface_0() {
        return this.f_transformInfoInterface
    }
    addThemes_1(l_node) {
        l_themesNode := DomSearchHelper.getNode_2(ThemesData.getInstance_0().f_NAME, l_node.getChildNodes_0())
        l_nodeList := l_themesNode.getChildNodes_0()
        l_index := 0
        jforN71287 := true
        while ((jforN71287 ? (jforN71287 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_themeNode := l_nodeList.item_1(l_index)
            if ((l_themeNode.getNodeName_0().compareTo_1(ThemeData.getInstance_0().f_NAME) == 0)) {
                this.f_themeVector.add_1(ThemeValidation().jinit_ThemeValidation_2(this, l_themeNode))
            }
        }
    }
    addTheme_1(l_themeValidation) {
        this.f_themeVector.add_1(l_themeValidation)
    }
    getThemes_0() {
        return this.f_themeVector
    }
    isValid_0() {
        if ((!super.isValid_0().booleanValue_0())) {
            return false
        }
        return true
    }
    toHashMap_0() {
        l_categoryHashMap := super.toHashMap_0()
        l_categoryHashMap.put_2(ThemesData.getInstance_0().f_NAME, this.f_themeVector)
        return l_categoryHashMap
    }
    toVector_0() {
        l_categoryVector := super.toVector_0()
        return l_categoryVector
    }
    jinit_StoreThemeCategory_4(a1, a2, a3, a4) {
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "Node") && JR.isA(a3, "CategoryPropertiesFactoryInterface") && JR.isInt(a4))
            return this.jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(a1, a2, a3, a4)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "CategoryInterface") && JR.isA(a3, "CategoryInterface") && JR.isA(a4, "CategoryPropertiesFactoryInterface"))
            return this.jinit_StoreThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(a1, a2, a3, a4)
        return this.jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(a1, a2, a3, a4)
    }
}


