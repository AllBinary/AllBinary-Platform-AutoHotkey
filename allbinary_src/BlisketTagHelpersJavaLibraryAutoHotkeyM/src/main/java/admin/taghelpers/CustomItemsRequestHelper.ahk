; Generated Code Do Not Modify
; package admin.taghelpers

class CustomItemsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_id := JNull
    f_className := JNull
    f_packageName := JNull
    f_timeEntered := JNull
    f_lastModified := JNull

    initFields_CustomItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_CustomItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_CustomItemsRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
        this.f_className := this.f_request.getParameter_1(DynamicObjectData.f_NAME)
        this.f_packageName := this.f_request.getParameter_1(CustomItemData.f_PACKAGE)
        this.f_timeEntered := this.f_request.getParameter_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := this.f_request.getParameter_1(EntryData.getInstance_0().f_LASTMODIFIED)
    }
    getHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(this.f_basicItemData.f_ID, this.f_id)
        l_values.put_2(DynamicObjectData.f_NAME, this.f_className)
        l_values.put_2(CustomItemData.f_PACKAGE, this.f_packageName)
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
            l_values.add_1(this.f_className)
            l_values.add_1(this.f_packageName)
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            CustomItemsEntityFactory.getInstance_0().getCustomItemsEntityInstance_0().insert_1(l_values)
            l_success := (("Successfully inserted " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN72388e {
            jcaughtN72388 := JR.caught(jcaughtN72388e)
            if (JR.instanceOf(jcaughtN72388, "Exception")) {
                l_e := jcaughtN72388
            l_error := (("Failed to insert " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "inserts()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72388
            }
        }
    }
    delete_0() {
        try {
            CustomItemsEntityFactory.getInstance_0().getCustomItemsEntityInstance_0().delete_1(this.f_id)
            l_success := "Successfully deleted"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN73196e {
            jcaughtN73196 := JR.caught(jcaughtN73196e)
            if (JR.instanceOf(jcaughtN73196, "Exception")) {
                l_e := jcaughtN73196
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73196
            }
        }
    }
    update_0() {
        try {
            l_success := "Update Pricing Successful"
            l_values := this.getHashMap_0()
            CustomItemsEntityFactory.getInstance_0().getCustomItemsEntityInstance_0().update_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_id).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_success).toString_0(), this, "update()")
            }
            return l_success
        } catch Any as jcaughtN73630e {
            jcaughtN73630 := JR.caught(jcaughtN73630e)
            if (JR.instanceOf(jcaughtN73630, "Exception")) {
                l_e := jcaughtN73630
            l_error := ("Failed to update: " . this.f_id)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73630
            }
        }
    }
}


