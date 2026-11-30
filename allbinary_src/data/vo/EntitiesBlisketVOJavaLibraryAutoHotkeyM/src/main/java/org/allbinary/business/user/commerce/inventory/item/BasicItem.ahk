; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class BasicItem extends JObject {
    static jinterfaces := " ItemInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_basicItemData := JNull
    f_itemId := JNull
    f_number := JNull
    f_inBaskets := JNull
    f_weight := JNull
    f_enabled := JNull
    f_newOrUsed := JNull
    f_summary := JNull
    f_distributor := JNull
    f_idUsedByDistributor := JNull
    f_producedBy := JNull
    f_productionDate := JNull
    f_startProductionDate := JNull
    f_description := JNull
    f_keywords := JNull
    f_category := JNull
    f_type := JNull
    f_smallImage := JNull
    f_mediumImage := JNull
    f_largeImage := JNull
    f_price := JNull
    f_comment := JNull
    f_customs := JNull
    f_downloads := JNull
    f_groups := JNull
    f_options := JNull
    f_permissions := JNull
    f_specials := JNull
    f_downloadable := false
    f_timeEntered := JNull
    f_lastModified := JNull

    initFields_BasicItem() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_BasicItem_1(l_itemHashMap) {
        this.jinit_JObject_0()
        this.initFields_BasicItem()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "Constructor(HashMap)")
        }
        this.f_itemId := l_itemHashMap.get_1(this.f_basicItemData.f_ID)
        this.f_number := l_itemHashMap.get_1(this.f_basicItemData.f_NUMBER)
        this.f_inBaskets := l_itemHashMap.get_1(this.f_basicItemData.f_INBASKETS)
        this.f_weight := l_itemHashMap.get_1(this.f_basicItemData.f_WEIGHT)
        this.f_enabled := l_itemHashMap.get_1(EntryData.getInstance_0().f_ENABLE)
        this.f_newOrUsed := l_itemHashMap.get_1(this.f_basicItemData.f_NEWORUSED)
        this.f_summary := l_itemHashMap.get_1(this.f_basicItemData.f_SUMMARY)
        this.f_distributor := l_itemHashMap.get_1(this.f_basicItemData.f_DISTRIBUTOR)
        this.f_idUsedByDistributor := l_itemHashMap.get_1(this.f_basicItemData.f_IDUSEDBYDISTRIBUTOR)
        this.f_producedBy := l_itemHashMap.get_1(this.f_basicItemData.f_PRODUCEDBY)
        this.f_productionDate := l_itemHashMap.get_1(this.f_basicItemData.f_PRODUCTIONDATE)
        this.f_startProductionDate := l_itemHashMap.get_1(this.f_basicItemData.f_STARTPRODUCTIONDATE)
        this.f_description := l_itemHashMap.get_1(this.f_basicItemData.f_DESCRIPTION)
        this.f_keywords := l_itemHashMap.get_1(this.f_basicItemData.f_KEYWORDS)
        this.f_category := l_itemHashMap.get_1(this.f_basicItemData.f_CATEGORY)
        this.f_type := l_itemHashMap.get_1(this.f_basicItemData.f_TYPE)
        this.f_smallImage := l_itemHashMap.get_1(this.f_basicItemData.f_SMALLIMAGE)
        this.f_mediumImage := l_itemHashMap.get_1(this.f_basicItemData.f_MEDIUMIMAGE)
        this.f_largeImage := l_itemHashMap.get_1(this.f_basicItemData.f_LARGEIMAGE)
        this.f_timeEntered := l_itemHashMap.get_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := l_itemHashMap.get_1(EntryData.getInstance_0().f_LASTMODIFIED)
        this.f_price := Money().jinit_Money_1(l_itemHashMap.get_1(this.f_basicItemData.f_PRICE))
        this.f_comment := l_itemHashMap.get_1(this.f_basicItemData.f_COMMENT)
        this.f_customs := l_itemHashMap.get_1(this.f_basicItemData.f_CUSTOMS)
        this.setDownloads_1(l_itemHashMap.get_1(this.f_basicItemData.f_DOWNLOADS))
        this.f_groups := l_itemHashMap.get_1(this.f_basicItemData.f_GROUPS)
        this.f_options := l_itemHashMap.get_1(this.f_basicItemData.f_OPTIONS)
        this.f_permissions := l_itemHashMap.get_1(this.f_basicItemData.f_PERMISSIONS)
        this.f_specials := l_itemHashMap.get_1(this.f_basicItemData.f_SPECIALS)
        return this
    }
    jinit_BasicItem_0() {
        this.jinit_JObject_0()
        this.initFields_BasicItem()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        l_EMPTY := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_itemId := ProductIdGenerator().jinit_ProductIdGenerator_0().getNext_0()
        this.f_number := CommonPhoneStrings.getInstance_0().f_ZERO
        this.f_inBaskets := l_EMPTY
        this.f_weight := l_EMPTY
        this.f_enabled := l_EMPTY
        this.f_newOrUsed := l_EMPTY
        this.f_summary := l_EMPTY
        this.f_distributor := l_EMPTY
        this.f_idUsedByDistributor := l_EMPTY
        this.f_producedBy := l_EMPTY
        this.f_productionDate := l_EMPTY
        this.f_startProductionDate := l_EMPTY
        this.f_description := l_EMPTY
        this.f_keywords := l_EMPTY
        this.f_category := l_EMPTY
        this.f_type := l_EMPTY
        this.f_smallImage := l_EMPTY
        this.f_mediumImage := l_EMPTY
        this.f_largeImage := l_EMPTY
        this.f_timeEntered := l_EMPTY
        this.f_lastModified := l_EMPTY
        this.f_price := Money().jinit_Money_0()
        this.f_comment := l_EMPTY
        this.f_customs := l_EMPTY
        this.setDownloads_1(l_EMPTY)
        this.f_groups := l_EMPTY
        this.f_options := l_EMPTY
        this.f_permissions := l_EMPTY
        this.f_specials := l_EMPTY
        return this
    }
    setId_1(l_itemId) {
        this.f_itemId := l_itemId
    }
    setNumber_1(l_number) {
        this.f_number := l_number
    }
    setInBaskets_1(l_value) {
        this.f_inBaskets := l_value
    }
    setWeight_1(l_value) {
        this.f_weight := l_value
    }
    setNewOrUsed_1(l_value) {
        this.f_newOrUsed := l_value
    }
    setSummary_1(l_value) {
        this.f_summary := l_value
    }
    setDistributor_1(l_value) {
        this.f_distributor := l_value
    }
    setIdUsedByDistributor_1(l_value) {
        this.f_idUsedByDistributor := l_value
    }
    setProducedBy_1(l_value) {
        this.f_producedBy := l_value
    }
    setProductionDate_1(l_value) {
        this.f_productionDate := l_value
    }
    setStartProductionDate_1(l_value) {
        this.f_startProductionDate := l_value
    }
    setDescription_1(l_value) {
        this.f_description := l_value
    }
    setKeywords_1(l_value) {
        this.f_keywords := l_value
    }
    setCategory_1(l_value) {
        this.f_category := l_value
    }
    setType_1(l_value) {
        this.f_type := l_value
    }
    setSmallImage_1(l_value) {
        this.f_smallImage := l_value
    }
    setMediumImage_1(l_value) {
        this.f_mediumImage := l_value
    }
    setLargeImage_1(l_value) {
        this.f_largeImage := l_value
    }
    setTimeEntered_1(l_value) {
        this.f_timeEntered := l_value
    }
    setLastModified_1(l_value) {
        this.f_lastModified := l_value
    }
    setPrice_1(l_value) {
        this.f_price := l_value
    }
    setComment_1(l_value) {
        this.f_comment := l_value
    }
    setCustoms_1(l_value) {
        this.f_customs := l_value
    }
    setDownloads_1(l_value) {
        this.f_downloads := l_value
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(this.f_downloads))) {
            l_downloadInteger := JInteger.valueOf_1(this.f_downloads)
            if ((l_downloadInteger.intValue_0() != 0)) {
                this.setDownloadable_1(true)
            }
        }
    }
    setGroups_1(l_value) {
        this.f_groups := l_value
    }
    setOptions_1(l_value) {
        this.f_options := l_value
    }
    setPermissions_1(l_value) {
        this.f_permissions := l_value
    }
    setSpecials_1(l_value) {
        this.f_specials := l_value
    }
    setEnabled_1(l_value) {
        this.f_enabled := l_value
    }
    getId_0() {
        return this.f_itemId
    }
    getNumber_0() {
        return this.f_number
    }
    getInBaskets_0() {
        return this.f_inBaskets
    }
    getWeight_0() {
        return this.f_weight
    }
    getNewOrUsed_0() {
        return this.f_newOrUsed
    }
    getSummary_0() {
        return this.f_summary
    }
    getDistributor_0() {
        return this.f_distributor
    }
    getIdUsedByDistributor_0() {
        return this.f_idUsedByDistributor
    }
    getProducedBy_0() {
        return this.f_producedBy
    }
    getProductionDate_0() {
        return this.f_productionDate
    }
    getStartProductionDate_0() {
        return this.f_startProductionDate
    }
    getDescription_0() {
        return this.f_description
    }
    getKeywords_0() {
        return this.f_keywords
    }
    getCategory_0() {
        return this.f_category
    }
    getType_0() {
        return this.f_type
    }
    getSmallImage_0() {
        return this.f_smallImage
    }
    getMediumImage_0() {
        return this.f_mediumImage
    }
    getLargeImage_0() {
        return this.f_largeImage
    }
    getTimeEntered_0() {
        return this.f_timeEntered
    }
    getLastModified_0() {
        return this.f_lastModified
    }
    getPrice_0() {
        return this.f_price
    }
    getComment_0() {
        return this.f_comment
    }
    getCustoms_0() {
        return this.f_customs
    }
    getDownloads_0() {
        return this.f_downloads
    }
    getGroups_0() {
        return this.f_groups
    }
    getOptions_0() {
        return this.f_options
    }
    getPermissions_0() {
        return this.f_permissions
    }
    getSpecials_0() {
        return this.f_specials
    }
    setDownloadable_1(l_downloadable) {
        this.f_downloadable := l_downloadable
    }
    isDownloadable_0() {
        return this.f_downloadable
    }
    getEnabled_0() {
        return this.f_enabled
    }
    getTotal_0() {
        l_itemTotal := Money().jinit_Money_1(this.f_price)
        l_itemTotal.multiply_1(this.f_number.intValue_0())
        return l_itemTotal
    }
    toHashMap_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "toHashMap")
        }
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(this.f_basicItemData.f_ID, this.f_itemId)
        l_hashMap.put_2(this.f_basicItemData.f_NUMBER, this.f_number)
        l_hashMap.put_2(this.f_basicItemData.f_INBASKETS, this.f_inBaskets)
        l_hashMap.put_2(this.f_basicItemData.f_WEIGHT, this.f_weight)
        l_hashMap.put_2(EntryData.getInstance_0().f_ENABLE, this.f_enabled)
        l_hashMap.put_2(this.f_basicItemData.f_NEWORUSED, this.f_newOrUsed)
        l_hashMap.put_2(this.f_basicItemData.f_SUMMARY, this.f_summary)
        l_hashMap.put_2(this.f_basicItemData.f_DISTRIBUTOR, this.f_distributor)
        l_hashMap.put_2(this.f_basicItemData.f_IDUSEDBYDISTRIBUTOR, this.f_idUsedByDistributor)
        l_hashMap.put_2(this.f_basicItemData.f_PRODUCEDBY, this.f_producedBy)
        l_hashMap.put_2(this.f_basicItemData.f_PRODUCTIONDATE, this.f_productionDate)
        l_hashMap.put_2(this.f_basicItemData.f_STARTPRODUCTIONDATE, this.f_startProductionDate)
        l_hashMap.put_2(this.f_basicItemData.f_DESCRIPTION, this.f_description)
        l_hashMap.put_2(this.f_basicItemData.f_KEYWORDS, this.f_keywords)
        l_hashMap.put_2(this.f_basicItemData.f_CATEGORY, this.f_category)
        l_hashMap.put_2(this.f_basicItemData.f_TYPE, this.f_type)
        l_hashMap.put_2(this.f_basicItemData.f_SMALLIMAGE, this.f_smallImage)
        l_hashMap.put_2(this.f_basicItemData.f_MEDIUMIMAGE, this.f_mediumImage)
        l_hashMap.put_2(this.f_basicItemData.f_LARGEIMAGE, this.f_largeImage)
        l_calendar := Calendar.getInstance_0()
        l_time := l_calendar.getTimeInMillis_0().toString_0()
        l_hashMap.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        l_hashMap.put_2(this.f_basicItemData.f_PRICE, this.f_price.toString_0())
        l_hashMap.put_2(this.f_basicItemData.f_COMMENT, this.f_comment)
        l_hashMap.put_2(this.f_basicItemData.f_CUSTOMS, this.f_customs)
        l_hashMap.put_2(this.f_basicItemData.f_DOWNLOADS, this.getDownloads_0())
        l_hashMap.put_2(this.f_basicItemData.f_GROUPS, this.f_groups)
        l_hashMap.put_2(this.f_basicItemData.f_OPTIONS, this.f_options)
        l_hashMap.put_2(this.f_basicItemData.f_PERMISSIONS, this.f_permissions)
        l_hashMap.put_2(this.f_basicItemData.f_SPECIALS, this.f_specials)
        return l_hashMap
    }
    toVector_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "toVector")
        }
        l_values := BasicArrayListD().jinit_BasicArrayListD_0()
        l_values.add_1(this.f_itemId)
        l_values.add_1(this.f_number)
        l_values.add_1(this.f_inBaskets)
        l_values.add_1(this.f_weight)
        l_values.add_1(this.f_enabled)
        l_values.add_1(this.f_newOrUsed)
        l_values.add_1(this.f_summary)
        l_values.add_1(this.f_distributor)
        l_values.add_1(this.f_idUsedByDistributor)
        l_values.add_1(this.f_producedBy)
        l_values.add_1(this.f_productionDate)
        l_values.add_1(this.f_startProductionDate)
        l_values.add_1(this.f_description)
        l_values.add_1(this.f_keywords)
        l_values.add_1(this.f_category)
        l_values.add_1(this.f_type)
        l_values.add_1(this.getSmallImage_0())
        l_values.add_1(this.getMediumImage_0())
        l_values.add_1(this.getLargeImage_0())
        l_calendar := Calendar.getInstance_0()
        l_time := l_calendar.getTimeInMillis_0().toString_0()
        l_values.add_1(l_time)
        l_values.add_1(l_time)
        l_values.add_1(this.f_price.toString_0())
        l_values.add_1(this.f_comment)
        l_values.add_1(this.f_customs)
        l_values.add_1(this.getDownloads_0())
        l_values.add_1(this.f_groups)
        l_values.add_1(this.f_options)
        l_values.add_1(this.f_permissions)
        l_values.add_1(this.f_specials)
        return l_values
    }
    getKey_0() {
        return this.getId_0()
    }
}


