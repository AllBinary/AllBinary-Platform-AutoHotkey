; Generated Code Do Not Modify
; package views.generic.inventory

class InventorySearchUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_commonPhoneStrings := JNull
    f_basicItemData := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InventorySearchUtil")
            return
        InventorySearchUtil.f_instance := InventorySearchUtil().jinit_InventorySearchUtil_0()
    }

    initFields_InventorySearchUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }

    jinit_InventorySearchUtil_0() {
        this.jinit_JObject_0()
        this.initFields_InventorySearchUtil()
        return this
    }
    static getInstance_0() {
        return InventorySearchUtil.f_instance
    }
    getBasicItemIdColumn_1(l_searchRequest) {
        l_inventoryEntityInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        l_storeFrontInterface := l_searchRequest.getStoreFront_0()
        l_inventorySearchUtil := InventoryColumnUtil.getInstance_0()
        l_column := l_inventorySearchUtil.getColumnWhereLike_3(l_inventoryEntityInterface, l_storeFrontInterface.getCategoryPath_0(), this.f_basicItemData.f_ID)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(("Number Of Items Found: " . JR.str(l_column.size_0())), this, "search")
        }
        l_subStoreVector := l_storeFrontInterface.getSubStores_0()
        l_size := l_subStoreVector.size_0()
        l_index := 0
        jforN78055 := true
        while ((jforN78055 ? (jforN78055 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_subStore := l_subStoreVector.get_1(l_index)
            l_substoreIdColumn := l_inventorySearchUtil.getColumnWhereLike_3(l_inventoryEntityInterface, l_subStore, this.f_basicItemData.f_ID)
            l_column.addAllList_1(l_substoreIdColumn)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(("Number Of Items Found Including SubStores: " . JR.str(l_column.size_0())), this, "search")
        }
        return l_column
    }
    getNoResults_2(l_viewDocumentInterface, l_inventoryNode) {
        l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), SearchData.f_TOTAL_NUMBER_PAGES, this.f_commonPhoneStrings.f_ZERO))
        l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), SearchData.f_TOTAL_NUMBER_ITEMS, this.f_commonPhoneStrings.f_ZERO))
        l_success := XmlDocumentHelper.toString_1(l_viewDocumentInterface.getDoc_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(("No Results Xml: " . l_success), this, "search")
        }
        return l_success
    }
    search_3(l_abeClientInformation, l_searchRequest, l_column) {
        try {
            l_inventoryEntityInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            l_searchParams := l_searchRequest.getParams_0()
            l_startPage := l_searchParams.getStartPageInt_0().intValue_0()
            l_endPage := l_searchParams.getEndPageInt_0().intValue_0()
            l_pageLength := l_searchParams.getLengthInt_0().intValue_0()
            l_savedPagesInRange := 0
            l_columnValueHashMap := l_searchParams.get_0()
            l_keyword := Replace().jinit_Replace_2("-", CommonSeps.getInstance_0().f_SPACE).all_1(l_columnValueHashMap.get_1(this.f_basicItemData.f_KEYWORDS))
            if (StringValidationUtil.getInstance_0().isEmpty_1(l_keyword)) {
                return JNull
            }
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((l_startPage >= 0)) {
                if ((l_pageLength == 0)) {
                    l_pageLength := SearchData.f_DEFAULT_PAGE_LENGTH
                }
                l_MAXPAGES := 100
                l_productListingPages := JR.newArray(l_MAXPAGES, JNull)
                l_documents := JR.newArray(l_MAXPAGES, JNull)
                l_inventoryNodes := JR.newArray(l_MAXPAGES, JNull)
                l_keyword := l_keyword.toUpperCase_0()
                l_lastPage := JR.i32(-(1))
                l_numberOfResultsOnCurrentPage := 0
                l_numberOfResults := 0
                l_viewDocumentInterface := TransformStoreDocumentFactory.getInstance_1(l_searchRequest)
                l_inventoryNode := l_viewDocumentInterface.getDoc_0().createElement_1(InventoryData.f_INVENTORY)
                l_viewDocumentInterface.getBaseNode_0().appendChild_1(l_inventoryNode)
                l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), SearchData.f_PAGE, l_startPage.toString_0()))
                if ((l_searchRequest.getFileBaseName_0() != JNull)) {
                    l_inventoryNode.appendChild_1(l_searchRequest.getFileBaseNameNode_1(l_viewDocumentInterface.getDoc_0()))
                }
                l_currentPage := JR.i32(-(1))
                l_size := l_column.size_0()
                l_index := 0
                jforN80388 := true
                while ((jforN80388 ? (jforN80388 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_product := JString.newString_1(l_column.get_1(l_index))
                    l_itemInterface := l_inventoryEntityInterface.getItem_1(l_product)
                    l_keywords := l_itemInterface.getKeywords_0()
                    l_keywords := l_keywords.toUpperCase_0()
                    if ((l_keywords.indexOf_1(l_keyword) != JR.i32(-(1)))) {
                        if (((JR.i32(l_currentPage + 1) >= l_startPage) && (JR.i32(l_currentPage + 1) <= l_endPage))) {
                            l_itemNode := BasicItemView().jinit_BasicItemView_2(l_itemInterface, BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(l_viewDocumentInterface.getDoc_0())
                            l_itemNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), BasketData.f_ITEMTOTALINBASKET, this.f_commonPhoneStrings.f_ONE))
                            l_inventoryNode.appendChild_1(l_itemNode.cloneNode_1(true))
                        }
                        l_currentPage := JR.i32((JR.idiv((JR.i32(l_numberOfResults + 1)), l_pageLength)) - 1)
                        l_numberOfResultsOnCurrentPage++
                        if ((l_lastPage < l_currentPage)) {
                            if (((l_currentPage >= l_startPage) && (l_currentPage <= l_endPage))) {
                                l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), SearchData.f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, l_numberOfResultsOnCurrentPage.toString_0()))
                                l_documents[l_currentPage + 1] := l_viewDocumentInterface.getDoc_0()
                                l_inventoryNodes[l_currentPage + 1] := l_inventoryNode
                                l_savedPagesInRange++
                                l_viewDocumentInterface := TransformStoreDocumentFactory.getInstance_1(l_searchRequest)
                                l_inventoryNode := l_viewDocumentInterface.getDoc_0().createElement_1(InventoryData.f_INVENTORY)
                                l_viewDocumentInterface.getBaseNode_0().appendChild_1(l_inventoryNode)
                                l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), SearchData.f_PAGE, JR.i32(l_currentPage + 1).toString_0()))
                                if ((l_searchRequest.getFileBaseName_0() != JNull)) {
                                    l_inventoryNode.appendChild_1(l_searchRequest.getFileBaseNameNode_1(l_viewDocumentInterface.getDoc_0()))
                                }
                            }
                            l_lastPage := l_currentPage
                            l_numberOfResultsOnCurrentPage := 0
                        }
                        l_numberOfResults++
                        if ((l_lastPage >= JR.i32(l_MAXPAGES - 1))) {
                            break
                        }
                    }
                }
                if (((l_numberOfResultsOnCurrentPage > 0) && (((JR.i32(l_currentPage + 1) >= l_startPage) && (JR.i32(l_currentPage + 1) <= l_endPage))))) {
                    l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_viewDocumentInterface.getDoc_0(), SearchData.f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, JR.i32(l_numberOfResultsOnCurrentPage - 1).toString_0()))
                    l_documents[JR.i32(l_lastPage + 1) + 1] := l_viewDocumentInterface.getDoc_0()
                    l_inventoryNodes[JR.i32(l_lastPage + 1) + 1] := l_inventoryNode
                    l_savedPagesInRange++
                }
                if ((l_numberOfResultsOnCurrentPage > 0)) {
                    l_lastPage++
                }
                if ((l_endPage > JR.i32(l_MAXPAGES - 1))) {
                    l_endPage := JR.i32(l_MAXPAGES - 1)
                }
                l_index := l_startPage
                jforN82350 := true
                while ((jforN82350 ? (jforN82350 := false, true) : (l_index++, true)) && ((l_index <= l_endPage))) {
                    if ((l_index <= l_lastPage)) {
                        l_tempDocument := l_documents[l_index + 1]
                        l_inventoryNodes[l_index + 1].appendChild_1(ModDomHelper.createNameValueNodes_3(l_tempDocument, SearchData.f_TOTAL_NUMBER_PAGES, JR.i32(l_lastPage + 1).toString_0()))
                        l_inventoryNodes[l_index + 1].appendChild_1(ModDomHelper.createNameValueNodes_3(l_tempDocument, SearchData.f_TOTAL_NUMBER_ITEMS, l_numberOfResults.toString_0()))
                        l_pageIndex := 0
                        jforN82665 := true
                        while ((jforN82665 ? (jforN82665 := false, true) : (l_pageIndex++, true)) && ((l_pageIndex <= l_lastPage))) {
                            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                            l_stringBuffer.append_1(l_searchRequest.getFileBaseName_0())
                            if ((l_stringBuffer.length_0() > 0)) {
                                if ((l_pageIndex != 0)) {
                                    l_stringBuffer.append_1(JInteger.toString_1(l_pageIndex))
                                }
                                l_inventoryNodes[l_index + 1].appendChild_1(ModDomHelper.createNameValueNodes_4(l_tempDocument, SearchData.f_PAGE_INFO, JInteger.toString_1(l_pageIndex), l_stringBuffer.toString_0()))
                            } else {
                                l_inventoryNodes[l_index + 1].appendChild_1(ModDomHelper.createNameValueNodes_4(l_tempDocument, SearchData.f_PAGE_INFO, JInteger.toString_1(l_pageIndex), SearchData.f_SEARCH))
                            }
                        }
                        l_success := XmlDocumentHelper.toString_1(l_tempDocument)
                        l_productListingPages[l_index + 1] := StoreTransformer().jinit_StoreTransformer_2(l_abeClientInformation, TransformInfoHttpSearch().jinit_TransformInfoHttpSearch_1(l_searchRequest)).translate_1(l_success)
                    }
                }
                if ((l_savedPagesInRange == 0)) {
                    l_result := this.getNoResults_2(l_viewDocumentInterface, l_inventoryNode)
                    l_productListingPages[1] := StoreTransformer().jinit_StoreTransformer_2(l_abeClientInformation, TransformInfoHttpSearch().jinit_TransformInfoHttpSearch_1(l_searchRequest)).translate_1(l_result)
                }
                return l_productListingPages
            } else {
                return JNull
            }
        } catch Any as jcaughtN78953e {
            jcaughtN78953 := JR.caught(jcaughtN78953e)
            if (JR.instanceOf(jcaughtN78953, "Exception")) {
                l_e := jcaughtN78953
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "search", l_e)
            }
            return JNull
            } else {
                throw jcaughtN78953
            }
        }
    }
}


