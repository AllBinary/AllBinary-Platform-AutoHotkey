; Generated Code Do Not Modify
; package views.generic.inventory

class InventorySearch extends JObject {
    static jinterfaces := " InventoryViewSearchInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_basicItemData := JNull
    f_searchRequest := JNull

    initFields_InventorySearch() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_InventorySearch_1(l_searchRequest) {
        this.jinit_JObject_0()
        this.initFields_InventorySearch()
        this.f_searchRequest := l_searchRequest
        return this
    }
    searchSingleStaticPage_0() {
        try {
            l_storeFront := this.f_searchRequest.getStoreFront_0()
            l_searchParams := this.f_searchRequest.getParams_0()
            l_columnValueHashMap := l_searchParams.get_0()
            l_file := StaticPagesEntity().jinit_StaticPagesEntity_0().getFile_2(l_storeFront.getName_0(), Replace().jinit_Replace_2("-", CommonSeps.getInstance_0().f_SPACE).all_1(l_columnValueHashMap.get_1(this.f_basicItemData.f_KEYWORDS)))
            if (StringValidationUtil.getInstance_0().isEmpty_1(l_file)) {
                return JNull
            } else {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1(l_storeFront.getCurrentHostName_0())
                l_stringBuffer.append_1(l_storeFront.getCurrentHostNamePath_0())
                l_stringBuffer.append_1(l_storeFront.getStaticPath_0())
                l_stringBuffer.append_1(l_file)
                l_stringBuffer.append_1(this.f_searchRequest.getParams_0().getEndPage_0())
                l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
                l_stringBuffer.append_1(InputOutputTypeData.getInstance_0().f_DEFAULT)
                l_filePath := Replace().jinit_Replace_2(CommonSeps.getInstance_0().f_SPACE, "%20").all_1(l_stringBuffer.toString_0())
                return l_filePath
            }
        } catch Any as jcaughtN74798e {
            jcaughtN74798 := JR.caught(jcaughtN74798e)
            if (JR.instanceOf(jcaughtN74798, "Exception")) {
                l_e := jcaughtN74798
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "searchSingleStaticPage", l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1("Failed retrieve Single Product Page Static"))
            } else {
                throw jcaughtN74798
            }
        }
    }
    searchSingleDynamicPage_0() {
        try {
            l_str := this.search_0()
            return l_str[this.f_searchRequest.getParams_0().getStartPageInt_0().intValue_0() + 1]
        } catch Any as jcaughtN75833e {
            jcaughtN75833 := JR.caught(jcaughtN75833e)
            if (JR.instanceOf(jcaughtN75833, "Exception")) {
                l_e := jcaughtN75833
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "searchSingleDynamicPage", l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1("Failed retrieve Single Product Page Dynamically"))
            } else {
                throw jcaughtN75833
            }
        }
    }
    search_0() {
        l_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        l_inventorySearchUtil := InventorySearchUtil.getInstance_0()
        l_vector := l_inventorySearchUtil.getBasicItemIdColumn_1(this.f_searchRequest)
        return l_inventorySearchUtil.search_3(l_abeClientInformation, this.f_searchRequest, l_vector)
    }
    getProduct_1(l_product) {
        l_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        return InventorySearchProductUtil.getInstance_0().getProduct_3(l_abeClientInformation, this.f_searchRequest, l_product)
    }
}


