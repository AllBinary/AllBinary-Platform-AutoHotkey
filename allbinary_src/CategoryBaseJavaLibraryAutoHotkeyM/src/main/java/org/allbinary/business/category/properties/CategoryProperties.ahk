; Generated Code Do Not Modify
; package org.allbinary.business.category.properties

class CategoryProperties extends JObject {
    static jinterfaces := " CategoryPropertiesInterface "
    f_logUtil := JNull
    f_category := JNull
    static f_MAXDEPTH := 100

    initFields_CategoryProperties() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryProperties_1_String(l_name) {
        this.jinit_JObject_0()
        this.initFields_CategoryProperties()
        this.f_category := l_name
        return this
    }
    jinit_CategoryProperties_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_CategoryProperties()
        this.f_category := CategoryUtil.getNameFromNode_1(l_node)
        return this
    }
    jinit_CategoryProperties_1_HashMap(l_categoryPropertiesHashMap) {
        this.jinit_JObject_0()
        this.initFields_CategoryProperties()
        this.f_category := JString.newString_1(l_categoryPropertiesHashMap.get_1(CategoryData.getInstance_0().f_NAME))
        return this
    }
    isRealRoot_0() {
        return false
    }
    isRoot_0() {
        return false
    }
    getKey_0() {
        return this.getValue_0()
    }
    getValue_0() {
        return this.f_category
    }
    getPath_1(l_categoryHierarchyInterface) {
        l_abPathData := AbPathData.getInstance_0()
        l_pathStringBuffer := StringMaker().jinit_StringMaker_0()
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_nextParentCategoryInterface := l_categoryHierarchyInterface.getParent_0()
        if ((!JR.eq(this, l_nextParentCategoryInterface.getProperties_0()))) {
            l_depthIndex := 0
            while ((l_nextParentCategoryInterface != JNull)) {
                if (l_nextParentCategoryInterface.getProperties_0().isRealRoot_0()) {
                    break
                }
                if (l_nextParentCategoryInterface.getProperties_0().isRoot_0()) {
                    l_list.addAt_2(0, l_nextParentCategoryInterface.getPath_0().toString_0())
                } else {
                    l_pathStringBuffer.delete_2(0, l_pathStringBuffer.length_0())
                    l_list.addAt_2(0, l_pathStringBuffer.append_1(l_abPathData.f_SEPARATOR).append_1(l_nextParentCategoryInterface.getProperties_0().getValue_0()).toString_0())
                }
                if ((JR.eq(l_nextParentCategoryInterface, l_nextParentCategoryInterface.getHierarchy_0().getParent_0()))) {
                    break
                }
                l_nextParentCategoryInterface := l_nextParentCategoryInterface.getHierarchy_0().getParent_0()
                l_depthIndex++
                if ((l_depthIndex > CategoryProperties.f_MAXDEPTH)) {
                    throw JR.throwable(Exception().jinit_Exception_1("Probably Major Error"))
                }
            }
        }
        l_pathStringBuffer.delete_2(0, l_pathStringBuffer.length_0())
        l_pathStringBuffer.append_1(l_abPathData.f_SEPARATOR).append_1(this.getValue_0())
        l_size := l_list.size_0()
        l_index := 0
        jforN72468 := true
        while ((jforN72468 ? (jforN72468 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_pathStringBuffer.append_1(l_list.get_1(l_index))
        }
        l_pathStringBuffer.append_1(l_abPathData.f_SEPARATOR)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(("path = " . l_pathStringBuffer.toString_0()), this, "getPath")
        }
        return AbPath().jinit_AbPath_2(l_pathStringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    getFileName_0() {
        return ((JR.str(this.getValue_0()) . AbPathData.getInstance_0().f_EXTENSION_SEP) . CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION)
    }
    getWebAppPath_0() {
        throw JR.throwable(Exception().jinit_Exception_1("Not Root"))
    }
    setValue_1(l_value) {
        this.f_category := l_value
    }
    isValid_0() {
        l_returnBoolean := false
        if (StringValidationUtil.getInstance_0().isValidRequired_3(this.f_category, 1, AbSqlData.f_MAXSTRING)) {
            l_returnBoolean := true
        }
        return l_returnBoolean
    }
    toHashMap_0() {
        l_categoryHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_categoryHashMap.put_2(CategoryData.getInstance_0().f_NAME, this.f_category)
        return l_categoryHashMap
    }
    toVector_0() {
        l_categoryVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_categoryVector.add_1(this.f_category)
        return l_categoryVector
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
    jinit_CategoryProperties_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_CategoryProperties_1_String(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_CategoryProperties_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_CategoryProperties_1_HashMap(a1)
        return this.jinit_CategoryProperties_1_String(a1)
    }
}


