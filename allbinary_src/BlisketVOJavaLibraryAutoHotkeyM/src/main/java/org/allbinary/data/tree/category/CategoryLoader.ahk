; Generated Code Do Not Modify
; package org.allbinary.data.tree.category

class CategoryLoader extends CategoryModifierTree {
    static jinterfaces := " CategoryLoaderInterface "
    f_logUtil := JNull

    initFields_CategoryLoader() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryLoader_1(l_categoryFactoryInterface) {
        this.jinit_CategoryModifierTree_1(l_categoryFactoryInterface)
        this.initFields_CategoryLoader()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")
        }
        return this
    }
    getDoc_1(l_categoryInterface) {
        try {
            if ((l_categoryInterface.getProperties_0().getPath_1(l_categoryInterface.getHierarchy_0()) != JNull)) {
                if ((l_categoryInterface.getHierarchy_0().getLevel_0() == 1)) {
                    l_rootAbFile := AbFile.createAbFileFromAbPath_1(l_categoryInterface.getRootFilePath_0())
                    if ((!l_rootAbFile.isDirectory_0())) {
                        l_rootAbFile.mkdirs_0()
                        if ((!l_rootAbFile.isDirectory_0())) {
                            throw JR.throwable(Exception().jinit_Exception_1("Could Not Create Directory"))
                        }
                        this.save_1(l_categoryInterface)
                    }
                }
                l_fileAbPath := l_categoryInterface.getFilePath_0()
                l_cryptFileReader := CryptFileReader().jinit_CryptFileReader_2(CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION, CategoryData.getInstance_0().f_ENCRYPTED_EXTENSION)
                l_document := DomDocumentHelper.create_1(l_cryptFileReader.get_1(l_fileAbPath))
                return l_document
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("Null Category"))
            }
        } catch Any as jcaughtN71823e {
            jcaughtN71823 := JR.caught(jcaughtN71823e)
            if (JR.instanceOf(jcaughtN71823, "Exception")) {
                l_e := jcaughtN71823
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                try {
                    l_categoryInterface.log_0()
                } catch Any as jcaughtN72455e {
                    jcaughtN72455 := JR.caught(jcaughtN72455e)
                    if (JR.instanceOf(jcaughtN72455, "Exception")) {
                        l_e2 := jcaughtN72455
                    this.f_logUtil.put_4("Could Not Log Category", this, "getDoc", l_e)
                    } else {
                        throw jcaughtN72455
                    }
                }
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "getDoc", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71823
            }
        }
    }
    get_1_CategoryInterface(l_categoryInterface) {
        try {
            l_document := this.getDoc_1(l_categoryInterface)
            l_categoryNode := DomSearchHelper.getNode_2(CategoryData.getInstance_0().f_NAME, l_document.getChildNodes_0())
            return this.addProperties_2(l_categoryInterface, l_categoryNode.getChildNodes_0())
        } catch Any as jcaughtN72713e {
            jcaughtN72713 := JR.caught(jcaughtN72713e)
            if (JR.instanceOf(jcaughtN72713, "Exception")) {
                l_e := jcaughtN72713
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN72713
            }
        }
    }
    get_1_Document(l_document) {
        try {
            l_categoryNode := DomSearchHelper.getNode_2(CategoryData.getInstance_0().f_NAME, l_document.getChildNodes_0())
            l_loadedCategoryInterface := this.f_categoryFactoryInterface.getRootInstanceFromNode_1(l_categoryNode)
            return this.addProperties_2(l_loadedCategoryInterface, l_categoryNode.getChildNodes_0())
        } catch Any as jcaughtN73135e {
            jcaughtN73135 := JR.caught(jcaughtN73135e)
            if (JR.instanceOf(jcaughtN73135, "Exception")) {
                l_e := jcaughtN73135
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN73135
            }
        }
    }
    getAll_1_CategoryInterface(l_categoryInterface) {
        try {
            l_document := this.getDoc_1(l_categoryInterface)
            return this.getAll_1(l_document)
        } catch Any as jcaughtN73565e {
            jcaughtN73565 := JR.caught(jcaughtN73565e)
            if (JR.instanceOf(jcaughtN73565, "Exception")) {
                l_e := jcaughtN73565
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN73565
            }
        }
    }
    getAll_1_Document(l_document) {
        try {
            l_categoryNode := DomSearchHelper.getNode_2(CategoryData.getInstance_0().f_NAME, l_document.getChildNodes_0())
            l_loadedCategoryInterface := this.f_categoryFactoryInterface.getRootInstanceFromNode_1(l_categoryNode)
            return this.addProperties_2(l_loadedCategoryInterface, l_categoryNode.getChildNodes_0())
        } catch Any as jcaughtN73885e {
            jcaughtN73885 := JR.caught(jcaughtN73885e)
            if (JR.instanceOf(jcaughtN73885, "Exception")) {
                l_e := jcaughtN73885
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN73885
            }
        }
    }
    getAll_2(l_parentCategoryInterface, l_categoryNodeList) {
        try {
            if ((l_categoryNodeList != JNull)) {
                l_index := 0
                jforN74347 := true
                while ((jforN74347 ? (jforN74347 := false, true) : (l_index++, true)) && ((l_index < l_categoryNodeList.getLength_0()))) {
                    l_categoryNode := l_categoryNodeList.item_1(l_index)
                    if (((l_categoryNode != JNull) && (l_categoryNode.getNodeName_0().compareTo_1(CategoryData.getInstance_0().f_NAME) == 0))) {
                        l_categoryInterface := this.f_categoryFactoryInterface.getInstance_3(l_parentCategoryInterface.getHierarchy_0().getRoot_0(), l_parentCategoryInterface, l_categoryNode)
                        l_parentCategoryInterface.addChild_1(l_categoryInterface)
                    }
                }
            }
            return l_parentCategoryInterface
        } catch Any as jcaughtN74315e {
            jcaughtN74315 := JR.caught(jcaughtN74315e)
            if (JR.instanceOf(jcaughtN74315, "Exception")) {
                l_e := jcaughtN74315
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN74315
            }
        }
    }
    addProperties_2(l_loadedCategoryInterface, l_categoryNodeList) {
        try {
            if ((l_categoryNodeList != JNull)) {
                l_index := 0
                jforN75004 := true
                while ((jforN75004 ? (jforN75004 := false, true) : (l_index++, true)) && ((l_index < l_categoryNodeList.getLength_0()))) {
                    l_categoryNode := l_categoryNodeList.item_1(l_index)
                    if (((l_categoryNode != JNull) && (l_categoryNode.getNodeName_0().compareTo_1(CategoryData.getInstance_0().f_NAME) == 0))) {
                        l_categoryPropertiesInterface := CategoryProperties().jinit_CategoryProperties_1(l_categoryNode)
                        l_loadedCategoryInterface.addChildProperty_1(l_categoryPropertiesInterface)
                    }
                }
            }
            return l_loadedCategoryInterface
        } catch Any as jcaughtN74972e {
            jcaughtN74972 := JR.caught(jcaughtN74972e)
            if (JR.instanceOf(jcaughtN74972, "Exception")) {
                l_e := jcaughtN74972
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN74972
            }
        }
    }
    get_1(a1) {
        if (JR.isA(a1, "CategoryInterface"))
            return this.get_1_CategoryInterface(a1)
        if (JR.isA(a1, "Document"))
            return this.get_1_Document(a1)
        return this.get_1_CategoryInterface(a1)
    }
    getAll_1(a1) {
        if (JR.isA(a1, "CategoryInterface"))
            return this.getAll_1_CategoryInterface(a1)
        if (JR.isA(a1, "Document"))
            return this.getAll_1_Document(a1)
        return this.getAll_1_CategoryInterface(a1)
    }
}


