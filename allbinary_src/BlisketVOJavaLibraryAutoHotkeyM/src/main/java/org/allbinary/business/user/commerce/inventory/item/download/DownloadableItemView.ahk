; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item.download

class DownloadableItemView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_downloadableItem := JNull

    initFields_DownloadableItemView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_DownloadableItemView_1(l_downloadableItem) {
        this.jinit_JObject_0()
        this.initFields_DownloadableItemView()
        this.f_downloadableItem := l_downloadableItem
        return this
    }
    toXmlNode_1(l_document) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "toXmlNode")
        }
        l_hashMap := this.f_downloadableItem.toHashMap_0()
        l_totalTime := this.f_downloadableItem.getValidTime_0().longValue_0()
        l_calendar := Calendar.getInstance_0()
        l_year := l_calendar.get_1(Calendar.f_YEAR)
        l_month := l_calendar.get_1(Calendar.f_MONTH)
        l_day := l_calendar.get_1(Calendar.f_DAY_OF_MONTH)
        l_hour := l_calendar.get_1(Calendar.f_HOUR)
        l_minute := l_calendar.get_1(Calendar.f_MINUTE)
        l_second := l_calendar.get_1(Calendar.f_SECOND)
        l_calendar.setTimeInMillis_1((l_calendar.getTimeInMillis_0() + l_totalTime))
        l_yearDelta := l_calendar.get_1(Calendar.f_YEAR)
        l_monthDelta := l_calendar.get_1(Calendar.f_MONTH)
        l_dayDelta := l_calendar.get_1(Calendar.f_DAY_OF_MONTH)
        l_hourDelta := l_calendar.get_1(Calendar.f_HOUR)
        l_minuteDelta := l_calendar.get_1(Calendar.f_MINUTE)
        l_secondDelta := l_calendar.get_1(Calendar.f_SECOND)
        l_hashMap.put_2(DownloadItemData.f_VALID_TIME_YEARS, JInteger.valueOf_1(JR.i32(l_yearDelta - l_year)))
        l_hashMap.put_2(DownloadItemData.f_VALID_TIME_MONTHS, JInteger.valueOf_1(JR.i32(l_monthDelta - l_month)))
        l_hashMap.put_2(DownloadItemData.f_VALID_TIME_DAYS, JInteger.valueOf_1(JR.i32(l_dayDelta - l_day)))
        l_hashMap.put_2(DownloadItemData.f_VALID_TIME_HOURS, JInteger.valueOf_1(JR.i32(l_hourDelta - l_hour)))
        l_hashMap.put_2(DownloadItemData.f_VALID_TIME_MINUTES, JInteger.valueOf_1(JR.i32(l_minuteDelta - l_minute)))
        l_hashMap.put_2(DownloadItemData.f_VALID_TIME_SECONDS, JInteger.valueOf_1(JR.i32(l_secondDelta - l_second)))
        l_keySet := l_hashMap.keySet_0()
        l_node := l_document.createElement_1(DownloadItemData.f_NAME)
        l_stringUtil := StringUtil.getInstance_0()
        l_nameArray := l_keySet.toArray_0()
        l_size := l_nameArray.Length
        l_index := 0
        jforN72098 := true
        while ((jforN72098 ? (jforN72098 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_name := l_nameArray[l_index + 1]
            l_value := l_hashMap.get_1(l_name)
            l_value := l_stringUtil.getNonNull_1(l_value)
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
        }
        return l_node
    }
    toXmlDoc_0() {
        return JNull
    }
    view_0() {
        return JNull
    }
}


