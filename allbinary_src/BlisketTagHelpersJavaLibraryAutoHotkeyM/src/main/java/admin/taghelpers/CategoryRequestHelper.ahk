; Generated Code Do Not Modify
; package admin.taghelpers

class CategoryRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_pageContext := JNull
    f_hashMap := JNull
    f_request := JNull
    f_categoryLoaderInterface := JNull
    f_categoryInterface := JNull
    f_childCategoryInterface := JNull
    f_transformInfoInterface := JNull
    static f_categoryRequest := JNull

    static __New() {
        if (this.Prototype.__Class != "CategoryRequestHelper")
            return
        CategoryRequestHelper.f_categoryRequest := StringMaker().jinit_StringMaker_0().append_1("<").append_1(CategoryData.getInstance_0().f_REQUEST).append_1(">").toString_0()
    }

    initFields_CategoryRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_CategoryRequestHelper()
        try {
            this.f_request := l_pageContext.getRequest_0()
            this.f_pageContext := l_pageContext
            this.f_hashMap := l_hashMap
            this.getXmlData_0()
        } catch Any as jcaughtN73340e {
            jcaughtN73340 := JR.caught(jcaughtN73340e)
            if (JR.instanceOf(jcaughtN73340, "Exception")) {
                l_e := jcaughtN73340
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "CategoryRequestHelper()", l_e)
            }
            } else {
                throw jcaughtN73340
            }
        }
        return this
    }
    getXmlData_0() {
        try {
            l_map := this.f_request.getParameterMap_0()
            l_categoryData := CategoryData.getInstance_0()
            l_keys := l_map.keySet_0()
            l_keyArray := l_keys.toArray_0()
            l_size := l_keyArray.Length
            if ((l_size > 0)) {
                l_xmlRequest := l_keyArray[1]
                l_index := 1
                while (((l_index < l_size) && (!l_xmlRequest.startsWith_1(CategoryRequestHelper.f_categoryRequest)))) {
                    l_xmlRequest := l_keyArray[l_index + 1]
                    if (l_xmlRequest.startsWith_1(CategoryRequestHelper.f_categoryRequest)) {
                        break
                    }
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_logUtil.putF_3(l_xmlRequest, this, "getXmlData()")
                }
                l_document := DomDocumentHelper.create_1(l_xmlRequest)
                l_requestNode := DomSearchHelper.getNode_2(l_categoryData.f_REQUEST, l_document.getChildNodes_0())
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_logUtil.putF_3(XmlDocumentHelper.toString_1(l_document), this, "getXmlData()")
                }
                this.setCategoryLoader_1(l_requestNode)
                l_parentCategoryNode := DomSearchHelper.getNode_2(l_categoryData.f_PARENT, l_requestNode.getChildNodes_0())
                l_categoryNode := DomSearchHelper.getNode_2(l_categoryData.f_NAME, l_parentCategoryNode.getChildNodes_0())
                this.f_categoryInterface := StoreCategoryFactory().jinit_StoreCategoryFactory_1(this.f_transformInfoInterface).getRootInstanceFromNode_1(l_categoryNode)
                this.f_categoryInterface := this.f_categoryLoaderInterface.get_1(this.f_categoryInterface)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_categoryInterface.log_0()
                    this.f_logUtil.putF_3("Loaded Parent Category", this, "getXmlData()")
                }
                l_childCategoryNode := DomSearchHelper.getNodeNoThrow_2(l_categoryData.f_NAME, l_requestNode.getChildNodes_0())
                if ((l_childCategoryNode != JNull)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                        this.f_logUtil.putF_3("Loading Child Category", this, "getXmlData()")
                    }
                    this.f_childCategoryInterface := StoreCategoryFactory().jinit_StoreCategoryFactory_1(this.f_transformInfoInterface).getInstance_1(l_childCategoryNode)
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                        this.f_childCategoryInterface.log_0()
                        this.f_logUtil.putF_3("Loaded Child Category", this, "getXmlData()")
                    }
                } else {
                    this.f_childCategoryInterface := this.f_categoryInterface
                }
            }
        } catch Any as jcaughtN73806e {
            jcaughtN73806 := JR.caught(jcaughtN73806e)
            if (JR.instanceOf(jcaughtN73806, "Exception")) {
                l_e := jcaughtN73806
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getXmlData()", l_e)
            }
            } else {
                throw jcaughtN73806
            }
        }
    }
    setCategoryLoader_1(l_requestNode) {
        l_storeNameNode := DomSearchHelper.getNode_2(StoreFrontData.getInstance_0().f_NAME, l_requestNode.getChildNodes_0())
        if ((l_storeNameNode != JNull)) {
            l_storeName := DomNodeHelper.getTextNodeValue_1(l_storeNameNode)
            if ((l_storeName != JNull)) {
                l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
                this.f_transformInfoInterface := TransformInfoBasic().jinit_TransformInfoBasic_3(l_storeFrontInterface, this.f_hashMap, this.f_pageContext)
                if ((this.f_transformInfoInterface == JNull)) {
                    throw JR.throwable(Exception().jinit_Exception_1("TransformInfo null"))
                }
                l_storeCategoryFactory := StoreCategoryFactory().jinit_StoreCategoryFactory_1(this.f_transformInfoInterface)
                this.f_categoryLoaderInterface := CategoryLoaderFactory.getInstance_1(l_storeCategoryFactory)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("Store Name Error: " . l_storeName)))
            }
        }
    }
    insert_0() {
        try {
            l_success := "Successfully Added the following to the Category table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("inserting", this, "insert()")
            }
            this.f_categoryLoaderInterface.insert_2(this.f_categoryInterface, this.f_childCategoryInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN76340e {
            jcaughtN76340 := JR.caught(jcaughtN76340e)
            if (JR.instanceOf(jcaughtN76340, "Exception")) {
                l_e := jcaughtN76340
            l_error := "Failed to add item to Category"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76340
            }
        }
    }
    delete_0() {
        try {
            l_success := ((("Successfully Removed " . CategoryData.getInstance_0().f_NAME) . "=") . JR.str(this.f_childCategoryInterface.getPath_0()))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Deleting", this, "delete()")
            }
            this.f_categoryLoaderInterface.delete_2(this.f_categoryInterface, this.f_childCategoryInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN76879e {
            jcaughtN76879 := JR.caught(jcaughtN76879e)
            if (JR.instanceOf(jcaughtN76879, "Exception")) {
                l_e := jcaughtN76879
            try {
                l_error := ("Failed to remove category: " . JR.str(this.f_childCategoryInterface.getPath_0()))
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                    this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
                }
                return l_error
            } catch Any as jcaughtN77254e {
                jcaughtN77254 := JR.caught(jcaughtN77254e)
                if (JR.instanceOf(jcaughtN77254, "Exception")) {
                    l_e2 := jcaughtN77254
                l_error := "Failed to remove category and show the path of the failed category"
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                    this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e2)
                }
                return l_error
                } else {
                    throw jcaughtN77254
                }
            }
            } else {
                throw jcaughtN76879
            }
        }
    }
    viewCategory_0() {
        try {
            l_document := CategoryComponent().jinit_CategoryComponent_1(this.f_childCategoryInterface).toXmlDoc_0()
            l_xmlString := XmlDocumentHelper.toString_1(l_document)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_xmlString, this, "viewCategory()")
            }
            return l_xmlString
        } catch Any as jcaughtN77703e {
            jcaughtN77703 := JR.caught(jcaughtN77703e)
            if (JR.instanceOf(jcaughtN77703, "Exception")) {
                l_e := jcaughtN77703
            l_error := "Failed to get Category"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "viewCategory()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN77703
            }
        }
    }
    viewCategories_0() {
        try {
            l_success := StringUtil.getInstance_0().f_EMPTY_STRING
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "viewCategories()")
            }
            return l_success
        } catch Any as jcaughtN78171e {
            jcaughtN78171 := JR.caught(jcaughtN78171e)
            if (JR.instanceOf(jcaughtN78171, "Exception")) {
                l_e := jcaughtN78171
            l_error := "Failed to view Categories table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "viewCategories()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN78171
            }
        }
    }
    update_0() {
        try {
            l_success := "New Item Successfully added"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN78579e {
            jcaughtN78579 := JR.caught(jcaughtN78579e)
            if (JR.instanceOf(jcaughtN78579, "Exception")) {
                l_e := jcaughtN78579
            l_error := "Failed to add Item"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN78579
            }
        }
    }
}


