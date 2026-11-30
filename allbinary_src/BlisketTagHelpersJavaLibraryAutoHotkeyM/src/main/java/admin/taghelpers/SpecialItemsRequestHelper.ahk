; Generated Code Do Not Modify
; package admin.taghelpers

class SpecialItemsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_id := JNull
    f_enabled := JNull
    f_number := JNull
    f_startTime := JNull
    f_endTime := JNull
    f_price := JNull
    f_timeEntered := JNull
    f_lastModified := JNull

    initFields_SpecialItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_SpecialItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_SpecialItemsRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
        this.f_number := this.f_request.getParameter_1(this.f_basicItemData.f_NUMBER)
        this.f_enabled := this.f_request.getParameter_1(EntryData.getInstance_0().f_ENABLE)
        this.f_startTime := this.f_request.getParameter_1(SpecialItemData.f_START_TIME)
        this.f_endTime := this.f_request.getParameter_1(SpecialItemData.f_END_TIME)
        this.f_price := this.f_request.getParameter_1(this.f_basicItemData.f_PRICE)
        this.f_timeEntered := this.f_request.getParameter_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := this.f_request.getParameter_1(EntryData.getInstance_0().f_LASTMODIFIED)
    }
    getHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(this.f_basicItemData.f_ID, this.f_id)
        l_values.put_2(this.f_basicItemData.f_NUMBER, this.f_number)
        l_values.put_2(EntryData.getInstance_0().f_ENABLE, this.f_enabled)
        l_values.put_2(SpecialItemData.f_START_TIME, this.f_startTime)
        l_values.put_2(SpecialItemData.f_END_TIME, this.f_endTime)
        l_values.put_2(this.f_basicItemData.f_PRICE, this.f_price)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_values
    }
    insert_0() {
        try {
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_values := BasicArrayListD().jinit_BasicArrayListD_0()
            l_values.add_1(this.f_id)
            l_values.add_1(this.f_number)
            l_values.add_1(this.f_enabled)
            l_values.add_1(this.f_startTime)
            l_values.add_1(this.f_endTime)
            l_values.add_1(this.f_price)
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            SpecialItemsEntityFactory.getInstance_0().getSpecialItemsEntityInstance_0().insert_1(l_values)
            l_success := (("Successfully inserted " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN72797e {
            jcaughtN72797 := JR.caught(jcaughtN72797e)
            if (JR.instanceOf(jcaughtN72797, "Exception")) {
                l_e := jcaughtN72797
            l_error := (("Failed to insert " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "inserts()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72797
            }
        }
    }
    delete_0() {
        try {
            SpecialItemsEntityFactory.getInstance_0().getSpecialItemsEntityInstance_0().delete_1(this.f_id)
            l_success := "Successfully deleted"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN73707e {
            jcaughtN73707 := JR.caught(jcaughtN73707e)
            if (JR.instanceOf(jcaughtN73707, "Exception")) {
                l_e := jcaughtN73707
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73707
            }
        }
    }
    update_0() {
        try {
            l_success := "Update Successful"
            l_values := this.getHashMap_0()
            SpecialItemsEntityFactory.getInstance_0().getSpecialItemsEntityInstance_0().update_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_id).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_success).toString_0(), this, "update()")
            }
            return l_success
        } catch Any as jcaughtN74141e {
            jcaughtN74141 := JR.caught(jcaughtN74141e)
            if (JR.instanceOf(jcaughtN74141, "Exception")) {
                l_e := jcaughtN74141
            l_error := ("Failed to update: " . this.f_id)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74141
            }
        }
    }
}


