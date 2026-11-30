; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item.download

class DownloadableItem extends JObject {
    f_id := JNull
    f_basicItemId := JNull
    f_enabled := JNull
    f_system := JNull
    f_platform := JNull
    f_specialName := JNull
    f_version := JNull
    f_changes := JNull
    f_licenseFile := JNull
    f_file := JNull
    f_size := JNull
    f_validTime := JNull
    f_retries := JNull

    initFields_DownloadableItem() {
    }
    jinit_DownloadableItem_1_String(l_id) {
        this.jinit_JObject_0()
        this.initFields_DownloadableItem()
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_id := ProductIdGenerator().jinit_ProductIdGenerator_0().getNext_0()
        this.f_basicItemId := l_id
        this.f_enabled := EntryData.getInstance_0().f_YES
        this.f_system := "Java"
        this.f_platform := "Android"
        this.f_specialName := l_EMPTY_STRING
        this.f_version := l_EMPTY_STRING
        this.f_changes := l_EMPTY_STRING
        this.f_licenseFile := l_EMPTY_STRING
        this.f_file := l_EMPTY_STRING
        this.f_size := Long.valueOf_1(0)
        this.f_validTime := Long.valueOf_1(0)
        this.f_retries := l_EMPTY_STRING
        return this
    }
    jinit_DownloadableItem_1_HashMap(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_DownloadableItem()
        this.f_id := l_hashMap.get_1(DownloadItemData.f_ID)
        this.f_basicItemId := l_hashMap.get_1(BasicItemData.getInstance_0().f_ID)
        this.f_enabled := l_hashMap.get_1(EntryData.getInstance_0().f_ENABLE)
        this.f_system := l_hashMap.get_1(DownloadItemData.f_SYSTEM)
        this.f_platform := l_hashMap.get_1(DownloadItemData.f_PLATFORM)
        this.f_specialName := l_hashMap.get_1(DownloadItemData.f_SPECIAL_NAME)
        this.f_version := l_hashMap.get_1(DownloadItemData.f_VERSION)
        this.f_changes := l_hashMap.get_1(DownloadItemData.f_CHANGES)
        this.f_licenseFile := l_hashMap.get_1(DownloadItemData.f_LICENSE_FILE)
        this.f_file := l_hashMap.get_1(DownloadItemData.f_FILE)
        l_value := l_hashMap.get_1(DownloadItemData.f_SIZE)
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_value))) {
            this.f_size := Long.valueOf_1(l_value)
        } else {
            this.f_size := 0
        }
        l_validTime := l_hashMap.get_1(DownloadItemData.f_VALID_TIME)
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_validTime))) {
            this.f_validTime := Long.valueOf_1(l_validTime)
        } else {
            l_totalYears := l_hashMap.get_1(DownloadItemData.f_VALID_TIME_YEARS)
            l_totalMonths := l_hashMap.get_1(DownloadItemData.f_VALID_TIME_MONTHS)
            l_totalDays := l_hashMap.get_1(DownloadItemData.f_VALID_TIME_DAYS)
            l_totalHours := l_hashMap.get_1(DownloadItemData.f_VALID_TIME_HOURS)
            l_totalMinutes := l_hashMap.get_1(DownloadItemData.f_VALID_TIME_MINUTES)
            l_totalSeconds := l_hashMap.get_1(DownloadItemData.f_VALID_TIME_SECONDS)
            l_totalTime := TimeUtil.getInstance_0().getTotalTime_6(l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds)
            this.f_validTime := l_totalTime
        }
        this.f_retries := l_hashMap.get_1(DownloadItemData.f_RETRIES)
        return this
    }
    toVector_0() {
        l_calendar := Calendar.getInstance_0()
        l_time := l_calendar.getTimeInMillis_0().toString_0()
        l_values := BasicArrayListD().jinit_BasicArrayListD_0()
        l_values.add_1(this.getId_0())
        l_values.add_1(this.f_basicItemId)
        l_values.add_1(this.f_enabled)
        l_values.add_1(this.getSpecialName_0())
        l_values.add_1(this.getVersion_0())
        l_values.add_1(this.getChanges_0())
        l_values.add_1(this.getSystem_0())
        l_values.add_1(this.getPlatform_0())
        l_values.add_1(this.getLicenseFile_0())
        l_values.add_1(this.getFile_0())
        l_values.add_1(this.getSize_0().toString_0())
        l_values.add_1(this.getValidTime_0().toString_0())
        l_values.add_1(this.getRetries_0())
        l_values.add_1(l_time)
        l_values.add_1(l_time)
        return l_values
    }
    toHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(DownloadItemData.f_ID, this.getId_0())
        l_values.put_2(BasicItemData.getInstance_0().f_ID, this.f_basicItemId)
        l_values.put_2(EntryData.getInstance_0().f_ENABLE, this.f_enabled)
        l_values.put_2(DownloadItemData.f_SYSTEM, this.getSystem_0())
        l_values.put_2(DownloadItemData.f_PLATFORM, this.getPlatform_0())
        l_values.put_2(DownloadItemData.f_SPECIAL_NAME, this.getSpecialName_0())
        l_values.put_2(DownloadItemData.f_VERSION, this.getVersion_0())
        l_values.put_2(DownloadItemData.f_CHANGES, this.getChanges_0())
        l_values.put_2(DownloadItemData.f_LICENSE_FILE, this.getLicenseFile_0())
        l_values.put_2(DownloadItemData.f_FILE, this.getFile_0())
        l_values.put_2(DownloadItemData.f_SIZE, this.getSize_0().toString_0())
        l_values.put_2(DownloadItemData.f_VALID_TIME, this.getValidTime_0().toString_0())
        l_values.put_2(DownloadItemData.f_RETRIES, this.getRetries_0())
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_values
    }
    getId_0() {
        return this.f_id
    }
    getSystem_0() {
        return this.f_system
    }
    getPlatform_0() {
        return this.f_platform
    }
    getSpecialName_0() {
        return this.f_specialName
    }
    getVersion_0() {
        return this.f_version
    }
    getChanges_0() {
        return this.f_changes
    }
    getLicenseFile_0() {
        return this.f_licenseFile
    }
    getFile_0() {
        return this.f_file
    }
    getSize_0() {
        return this.f_size
    }
    getValidTime_0() {
        return this.f_validTime
    }
    getRetries_0() {
        return this.f_retries
    }
    jinit_DownloadableItem_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_DownloadableItem_1_String(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_DownloadableItem_1_HashMap(a1)
        return this.jinit_DownloadableItem_1_String(a1)
    }
}


