; Generated Code Do Not Modify
; package views.admin.inventory.listings

class ProductListing extends JObject {
    static jinterfaces := " ProductListingInterface "
    f_logUtil := JNull
    f_directory := JNull
    f_basicItemData := JNull
    f_storeFronts := JNull
    f_staticPages := JNull
    f_inventory_0 := JNull
    f_searchRequest := JNull
    f_INVENTORY_9 := JNull

    initFields_ProductListing() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_directory := Directory.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_INVENTORY_9 := ".InventoryView"
    }
    jinit_ProductListing_1(l_searchRequest) {
        this.jinit_JObject_0()
        this.initFields_ProductListing()
        this.f_searchRequest := l_searchRequest
        this.f_storeFronts := StoreFrontsEntity().jinit_StoreFrontsEntity_0()
        this.f_staticPages := StaticPagesEntity().jinit_StaticPagesEntity_0()
        this.f_inventory_0 := InventoryEntity().jinit_InventoryEntity_0()
        return this
    }
    getHashSet_1(l_storeFront) {
        l_inventoryColumnUtil := InventoryColumnUtil.getInstance_0()
        l_keywords := l_inventoryColumnUtil.getColumnWhereLike_3(this.f_inventory_0, l_storeFront.getCategoryPath_0(), this.f_basicItemData.f_KEYWORDS)
        l_subStoreVector := l_storeFront.getSubStores_0()
        l_size := l_subStoreVector.size_0()
        l_index := 0
        jforN79395 := true
        while ((jforN79395 ? (jforN79395 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_subStore := l_subStoreVector.get_1(l_index)
            l_substoreKeywords := l_inventoryColumnUtil.getColumnWhereLike_3(this.f_inventory_0, (AbPathData.getInstance_0().f_SEPARATOR . l_subStore), this.f_basicItemData.f_CATEGORY)
            l_keywords.addAllList_1(l_substoreKeywords)
        }
        l_uniqueTokens := UniqueTokens().jinit_UniqueTokens_0()
        l_keywordHashSet := l_uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens_1(l_keywords)
        return l_keywordHashSet
    }
    savePage_2(l_file, l_data) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STATICPAGEGENERATIONLOGGING)) {
            this.f_logUtil.putF_3(("Creating File: " . l_file), this, "generateAll()")
        }
        l_newFile := AbFile.createAbFile_1(l_file)
        if (l_newFile.exists_0()) {
            l_newFile.delete_0()
        }
        l_newFile.createNewFile_0()
        if (l_newFile.exists_0()) {
            l_idOutData := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_newFile)
            l_idOutData.writeBytes_1(l_data)
            l_idOutData.flush_0()
            StreamUtil.getInstance_0().close_1(l_idOutData)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STATICPAGEGENERATIONLOGGING)) {
                this.f_logUtil.putF_3(("Wrote Total Bytes: " . JR.str(l_newFile.length_0())), this, "generateAll()")
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("Could Not Create: " . l_file)))
        }
    }
    create_4(l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_hashMap := SpecialCharacterUtil.getHashMap_0()
        l_hashMap.put_2(CommonSeps.getInstance_0().f_SPACE, StringUtil.getInstance_0().f_EMPTY_STRING)
        l_pageName := Replace().jinit_Replace_1(l_hashMap).all_1(l_keywordData)
        l_searchParams := this.f_searchRequest.getParams_0()
        l_searchParams.add_2(this.f_basicItemData.f_KEYWORDS, l_keywordData)
        l_searchParams.setStartPage_1(CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_searchRequest.setParams_1(l_searchParams)
        this.f_searchRequest.setFileBaseName_1(l_pageName)
        l_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        l_inventorySearchUtil := InventorySearchUtil.getInstance_0()
        l_productListingPages := l_inventorySearchUtil.search_3(l_abeClientInformation, this.f_searchRequest, l_vector)
        l_index := 0
        jforN81125 := true
        while ((jforN81125 ? (jforN81125 := false, true) : (l_index++, true)) && ((l_index < l_productListingPages.Length))) {
            if ((l_productListingPages[l_index + 1] == JNull)) {
                break
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STATICPAGEGENERATIONLOGGING)) {
                this.f_logUtil.putF_3(("Saving Listing: " . JR.str(l_index)), this, "generateAll()")
            }
            l_indexStr := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((l_index > 0)) {
                l_indexStr := l_index.toString_0()
            }
            l_keywordFilenameHashMap.put_2(l_keywordData, (l_pageName . l_indexStr))
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_staticPath.toString_0())
            l_stringBuffer.append_1(l_pageName)
            l_stringBuffer.append_1(l_indexStr)
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
            l_stringBuffer.append_1(InputOutputTypeData.getInstance_0().f_DEFAULT)
            l_file := l_stringBuffer.toString_0()
            if ((!this.f_directory.create_1(l_staticPath))) {
                throw JR.throwable(Exception().jinit_Exception_1(("Could Not Create Directory: " . JR.str(l_staticPath))))
            }
            this.savePage_2(l_file, l_productListingPages[l_index + 1])
        }
    }
    addStaticPageInfoToDatabase_2(l_storeFront, l_keywordFilenameHashMap) {
        l_keywordHashSet := l_keywordFilenameHashMap.keySet_0()
        l_keywordArray := l_keywordHashSet.toArray_0()
        l_size := l_keywordArray.Length
        l_index := 0
        jforN82209 := true
        while ((jforN82209 ? (jforN82209 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_insertVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_keywordData := l_keywordArray[l_index + 1]
            l_fileName := l_keywordFilenameHashMap.get_1(l_keywordData)
            l_insertVector.add_1(l_storeFront.getName_0())
            l_insertVector.add_1(l_keywordData)
            l_insertVector.add_1(l_fileName)
            this.f_staticPages.insert_1(l_insertVector)
        }
    }
    generateAll_0() {
        try {
            l_storeFront := this.f_searchRequest.getStoreFront_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            l_stringBuffer.append_1(l_storeFront.getName_0())
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
            l_stringBuffer.append_1(l_storeFront.getStaticPath_0())
            l_staticPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STATICPAGEGENERATIONLOGGING)) {
                this.f_logUtil.putF_3(("Store Static Pages Path: " . JR.str(l_staticPath)), this, "generateAll()")
            }
            l_keywordHashSet := this.getHashSet_1(l_storeFront)
            l_keywordArray := l_keywordHashSet.toArray_0()
            l_size := l_keywordArray.Length
            l_keywordFilenameHashMap := StdUtil.getInstance_0().createHashMap_0()
            if ((l_size == 0)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1("Products For ")
                l_stringBuffer.append_1(l_storeFront.getName_0())
                l_stringBuffer.append_1(" Store Not Found")
                return l_stringBuffer.toString_0()
            }
            l_inventorySearchUtil := InventorySearchUtil.getInstance_0()
            l_vector := l_inventorySearchUtil.getBasicItemIdColumn_1(this.f_searchRequest)
            l_index := 0
            jforN83635 := true
            while ((jforN83635 ? (jforN83635 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_keywordData := l_keywordArray[l_index + 1]
                if ((l_keywordData.length_0() > 1)) {
                    this.create_4(l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath)
                }
            }
            this.addStaticPageInfoToDatabase_2(l_storeFront, l_keywordFilenameHashMap)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("Static Files Generated Successfully For ")
            l_stringBuffer.append_1(l_storeFront.getName_0())
            l_stringBuffer.append_1(" it used packages ")
            l_stringBuffer.append_1(l_storeFront.getPackageLocation_0())
            l_stringBuffer.append_1(this.f_INVENTORY_9)
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN82645e {
            jcaughtN82645 := JR.caught(jcaughtN82645e)
            if (JR.instanceOf(jcaughtN82645, "Exception")) {
                l_e := jcaughtN82645
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN82645
            }
        }
    }
    generateAll_1(l_storeName) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((l_storeName != JNull)) {
                if ((l_storeName.compareTo_1(GLOBALS2.f_GENERATEALLSTORES) != 0)) {
                    this.f_searchRequest.setStoreFront_1(this.f_storeFronts.getStoreFrontInterface_1(l_storeName))
                    l_stringBuffer.append_1(this.generateAll_0())
                    l_stringBuffer.append_1("<br />")
                } else {
                    l_storeFrontVector := this.f_storeFronts.getStoreFrontNames_0()
                    l_size := l_storeFrontVector.size_0()
                    l_index := 0
                    jforN84435 := true
                    while ((jforN84435 ? (jforN84435 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                        l_storeName := l_storeFrontVector.get_1(l_index)
                        this.f_searchRequest.setStoreFront_1(this.f_storeFronts.getStoreFrontInterface_1(l_storeName))
                        l_stringBuffer.append_1(this.generateAll_0())
                        l_stringBuffer.append_1("<br />")
                    }
                }
            } else {
                return "Generation Failed No Store Specified<br/>"
            }
            l_stringBuffer.append_1("All Static Pages Generated<br/>")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN84205e {
            jcaughtN84205 := JR.caught(jcaughtN84205e)
            if (JR.instanceOf(jcaughtN84205, "Exception")) {
                l_e := jcaughtN84205
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN84205
            }
        }
    }
}


