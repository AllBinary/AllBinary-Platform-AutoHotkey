; Generated Code Do Not Modify
; package org.allbinary.business.category

class Category extends JObject {
    static jinterfaces := " CategoryInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_categoryHierarchyInterface := JNull
    f_categoryPropertiesInterface := JNull
    f_childCategoryVector := JNull
    f_typeVector := JNull
    f_PROPERTIES := JNull
    f_CATEGORY := JNull
    static f_NOT_ROOT := "This is not the root so it has no file path."

    initFields_Category() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_childCategoryVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_typeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_PROPERTIES := 1
        this.f_CATEGORY := 0
    }
    jinit_Category_1(l_categoryPropertiesFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_Category()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, "Category(CategoryPropertiesFactoryInterface)")
        }
        this.f_categoryPropertiesInterface := l_categoryPropertiesFactoryInterface.getInstance_0()
        this.f_categoryHierarchyInterface := CategoryHierarchy().jinit_CategoryHierarchy_2(this, this)
        this.log_0()
        return this
    }
    jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level) {
        this.jinit_JObject_0()
        this.initFields_Category()
        this.f_categoryPropertiesInterface := l_categoryPropertiesFactoryInterface.getInstance_0()
        this.f_categoryHierarchyInterface := CategoryHierarchy().jinit_CategoryHierarchy_3(this, this, l_level)
        this.log_0()
        return this
    }
    jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_Category()
        this.f_categoryPropertiesInterface := l_categoryPropertiesFactoryInterface.getInstance_0()
        this.f_categoryHierarchyInterface := CategoryHierarchy().jinit_CategoryHierarchy_2(l_rootCategoryInterface, l_parentCategoryInterface)
        this.log_0()
        return this
    }
    getKey_0() {
        return this.f_categoryPropertiesInterface.getKey_0()
    }
    getRootFilePath_0() {
        l_rootAbPath := AbPath().jinit_AbPath_2(Category.f_NOT_ROOT, StringUtil.getInstance_0().f_EMPTY_STRING)
        l_categoryInterface := this.f_categoryHierarchyInterface.getRoot_0()
        if (l_categoryInterface.getProperties_0().isRoot_0()) {
            l_rootCategoryPropertiesInterface := l_categoryInterface.getProperties_0()
            l_rootAbPath := l_rootCategoryPropertiesInterface.getRootFilePath_0()
        }
        return l_rootAbPath
    }
    getFilePath_0() {
        return AbPath().jinit_AbPath_2((this.getRootFilePath_0().toString_0() . this.getProperties_0().getPath_1(this.getHierarchy_0()).toString_0()), this.getProperties_0().getFileName_0())
    }
    getWebAppPath_0() {
        l_categoryInterface := this.f_categoryHierarchyInterface.getRoot_0()
        return l_categoryInterface.getProperties_0().getWebAppPath_0()
    }
    getPath_0() {
        return this.f_categoryPropertiesInterface.getPath_1(this.f_categoryHierarchyInterface)
    }
    addChildProperty_1(l_categoryPropertiesInterface) {
        this.f_typeVector.add_1(this.f_PROPERTIES)
        return this.f_childCategoryVector.add_1(l_categoryPropertiesInterface)
    }
    addChild_1(l_categoryInterface) {
        this.removeDuplicateChild_1(l_categoryInterface)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3("adding", this, "addChild")
        }
        l_childCategoryHierarchyInterface := l_categoryInterface.getHierarchy_0()
        l_childCategoryHierarchyInterface.setParent_1(this)
        l_childCategoryHierarchyInterface.setRoot_1(this.getHierarchy_0().getRoot_0())
        l_categoryInterface.setHierarchy_1(l_childCategoryHierarchyInterface)
        this.f_typeVector.add_1(this.f_CATEGORY)
        return this.f_childCategoryVector.add_1(l_categoryInterface)
    }
    getChildNodes_0() {
        return this.f_childCategoryVector
    }
    removeChild_1(l_categoryInterface) {
        l_removalVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_bool_return := false
        l_size := this.f_childCategoryVector.size_0()
        l_index := 0
        jforN73840 := true
        while ((jforN73840 ? (jforN73840 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((JR.eq(this.f_CATEGORY, this.f_typeVector.get_1(l_index)))) {
                l_anyType := this.f_childCategoryVector.get_1(l_index)
                l_currentCategoryInterface := l_anyType
                if ((l_currentCategoryInterface.getProperties_0().getValue_0().compareTo_1(l_categoryInterface.getProperties_0().getValue_0()) == 0)) {
                    l_removalVector.add_1(l_currentCategoryInterface)
                    l_bool_return := true
                }
            }
        }
        this.removal_1(l_removalVector)
        return l_bool_return
    }
    removal_1(l_removalVector) {
        l_removalSize := l_removalVector.size_0()
        l_index := 0
        jforN74345 := true
        while ((jforN74345 ? (jforN74345 := false, true) : (l_index++, true)) && ((l_index < l_removalSize))) {
            l_anyType := l_removalVector.get_1(l_index)
            l_objectIndex := this.f_childCategoryVector.indexOf_1(l_anyType)
            this.f_typeVector.remove_1(l_objectIndex)
            this.f_childCategoryVector.remove_1(l_objectIndex)
        }
    }
    removeDuplicateChild_1(l_categoryInterface) {
        l_removalVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_bool_return := false
        l_size := this.f_childCategoryVector.size_0()
        l_index := 0
        jforN74766 := true
        while ((jforN74766 ? (jforN74766 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := this.f_childCategoryVector.get_1(l_index)
            if ((JR.eq(this.f_PROPERTIES, this.f_typeVector.get_1(l_index)))) {
                l_categoryPropertiesInterface := l_anyType
                if ((l_categoryInterface.getProperties_0().getValue_0().compareTo_1(l_categoryPropertiesInterface.getValue_0()) == 0)) {
                    l_removalVector.add_1(l_categoryPropertiesInterface)
                    l_bool_return := true
                    break
                }
            } else if ((JR.eq(this.f_CATEGORY, this.f_typeVector.get_1(l_index)))) {
                l_existingCategoryInterface := l_anyType
                l_categoryPropertiesInterface := l_existingCategoryInterface.getProperties_0()
                if ((l_categoryInterface.getProperties_0().getValue_0().compareTo_1(l_categoryPropertiesInterface.getValue_0()) == 0)) {
                    l_removalVector.add_1(l_existingCategoryInterface)
                    l_bool_return := true
                    break
                }
            }
        }
        this.removal_1(l_removalVector)
        return l_bool_return
    }
    isLeaf_0() {
        if ((this.f_childCategoryVector == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Category Error"))
        }
        if ((this.f_childCategoryVector.size_0() == 0)) {
            return true
        } else {
            return false
        }
    }
    getProperties_0() {
        return this.f_categoryPropertiesInterface
    }
    setProperties_1(l_categoryPropertiesInterface) {
        this.f_categoryPropertiesInterface := l_categoryPropertiesInterface
    }
    getHierarchy_0() {
        return this.f_categoryHierarchyInterface
    }
    setHierarchy_1(l_categoryHierarchyInterface) {
        this.f_categoryHierarchyInterface := l_categoryHierarchyInterface
    }
    isValid_0() {
        if ((!this.f_categoryPropertiesInterface.isValid_0().booleanValue_0())) {
            return false
        }
        l_size := this.f_childCategoryVector.size_0()
        l_index := 0
        jforN75994 := true
        while ((jforN75994 ? (jforN75994 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := this.f_childCategoryVector.get_1(l_index)
            if ((JR.eq(this.f_PROPERTIES, this.f_typeVector.get_1(l_index)))) {
                l_categoryPropertiesInterface := l_anyType
                if ((!l_categoryPropertiesInterface.isValid_0().booleanValue_0())) {
                    return false
                }
            } else if ((JR.eq(this.f_CATEGORY, this.f_typeVector.get_1(l_index)))) {
                l_categoryInterface := l_anyType
                if ((!l_categoryInterface.isValid_0().booleanValue_0())) {
                    return false
                }
            }
        }
        return true
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        return JNull
    }
    toHashMap_0() {
        l_categoryHashMap := this.f_categoryPropertiesInterface.toHashMap_0()
        return l_categoryHashMap
    }
    toVector_0() {
        l_categoryVector := this.f_categoryPropertiesInterface.toVector_0()
        l_categoryVector.add_1(this.f_childCategoryVector)
        return l_categoryVector
    }
    log_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Category Name: ")
            l_stringBuffer.append_1(this.f_categoryPropertiesInterface.getValue_0())
            l_stringBuffer.append_1("`nPath = ")
            l_stringBuffer.append_1(this.getPath_0().toString_0())
            l_stringBuffer.append_1("`nFile Path: ")
            l_stringBuffer.append_1(this.getFilePath_0().toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "log()")
        }
    }
}


