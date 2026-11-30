; Generated Code Do Not Modify
; package org.allbinary.business.category.hierarchy

class CategoryHierarchy extends JObject {
    static jinterfaces := " CategoryHierarchyInterface "
    f_rootCategoryInterface := JNull
    f_parentCategoryInterface := JNull
    f_level := 0

    initFields_CategoryHierarchy() {
    }
    jinit_CategoryHierarchy_2(l_rootCategoryInterface, l_parentCategoryInterface) {
        this.jinit_JObject_0()
        this.initFields_CategoryHierarchy()
        this.f_level := 0
        this.setRoot_1(l_rootCategoryInterface)
        this.setParent_1(l_parentCategoryInterface)
        return this
    }
    jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int(l_rootCategoryInterface, l_parentCategoryInterface, l_level) {
        this.jinit_JObject_0()
        this.initFields_CategoryHierarchy()
        this.f_level := l_level
        this.setRoot_1(l_rootCategoryInterface)
        this.setParent_1(l_parentCategoryInterface)
        return this
    }
    jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_HashMap(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) {
        this.jinit_JObject_0()
        this.initFields_CategoryHierarchy()
        l_levelString := StringUtil.getInstance_0().getNonNull_1(l_categoryPropertiesHashMap.get_1(CategoryData.getInstance_0().f_LEVEL))
        this.f_level := JInteger.valueOf_1(l_levelString).intValue_0()
        this.setRoot_1(l_rootCategoryInterface)
        this.setParent_1(l_parentCategoryInterface)
        return this
    }
    getLevel_0() {
        return this.f_level
    }
    getLevelString_0() {
        return JInteger.toString_1(this.f_level)
    }
    setLevel_1(l_level) {
        this.f_level := l_level
    }
    setParent_1(l_categoryInterface) {
        this.f_parentCategoryInterface := l_categoryInterface
    }
    setRoot_1(l_categoryInterface) {
        this.f_rootCategoryInterface := l_categoryInterface
    }
    getRoot_0() {
        return this.f_rootCategoryInterface
    }
    getParent_0() {
        return this.f_parentCategoryInterface
    }
    jinit_CategoryHierarchy_3(a1, a2, a3) {
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isInt(a3))
            return this.jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int(a1, a2, a3)
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isA(a3, "HashMap"))
            return this.jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_HashMap(a1, a2, a3)
        return this.jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int(a1, a2, a3)
    }
}


