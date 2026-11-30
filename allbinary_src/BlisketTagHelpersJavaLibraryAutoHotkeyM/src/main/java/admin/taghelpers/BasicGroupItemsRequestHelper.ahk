; Generated Code Do Not Modify
; package admin.taghelpers

class BasicGroupItemsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_id := JNull
    f_itemOne := JNull
    f_itemTwo := JNull
    f_itemThree := JNull
    f_itemFour := JNull
    f_itemFive := JNull
    f_itemSix := JNull
    f_itemSeven := JNull
    f_itemEight := JNull
    f_itemNine := JNull
    f_itemTen := JNull
    f_timeEntered := JNull
    f_lastModified := JNull

    initFields_BasicGroupItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_BasicGroupItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_BasicGroupItemsRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
        this.f_itemOne := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_ONE)
        this.f_itemTwo := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_TWO)
        this.f_itemThree := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_THREE)
        this.f_itemFour := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_FOUR)
        this.f_itemFive := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_FIVE)
        this.f_itemSix := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_SIX)
        this.f_itemSeven := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_SEVEN)
        this.f_itemEight := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_EIGHT)
        this.f_itemNine := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_NINE)
        this.f_itemTen := this.f_request.getParameter_1(BasicGroupItemData.f_ITEM_TEN)
        this.f_timeEntered := this.f_request.getParameter_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := this.f_request.getParameter_1(EntryData.getInstance_0().f_LASTMODIFIED)
    }
    getHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(this.f_basicItemData.f_ID, this.f_id)
        l_values.put_2(BasicGroupItemData.f_ITEM_ONE, this.f_itemOne)
        l_values.put_2(BasicGroupItemData.f_ITEM_TWO, this.f_itemTwo)
        l_values.put_2(BasicGroupItemData.f_ITEM_THREE, this.f_itemThree)
        l_values.put_2(BasicGroupItemData.f_ITEM_FOUR, this.f_itemFour)
        l_values.put_2(BasicGroupItemData.f_ITEM_FIVE, this.f_itemFive)
        l_values.put_2(BasicGroupItemData.f_ITEM_SIX, this.f_itemSix)
        l_values.put_2(BasicGroupItemData.f_ITEM_SEVEN, this.f_itemSeven)
        l_values.put_2(BasicGroupItemData.f_ITEM_EIGHT, this.f_itemEight)
        l_values.put_2(BasicGroupItemData.f_ITEM_NINE, this.f_itemNine)
        l_values.put_2(BasicGroupItemData.f_ITEM_TEN, this.f_itemTen)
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
            l_values.add_1(this.f_itemOne)
            l_values.add_1(this.f_itemTwo)
            l_values.add_1(this.f_itemThree)
            l_values.add_1(this.f_itemFour)
            l_values.add_1(this.f_itemFive)
            l_values.add_1(this.f_itemSix)
            l_values.add_1(this.f_itemSeven)
            l_values.add_1(this.f_itemEight)
            l_values.add_1(this.f_itemNine)
            l_values.add_1(this.f_itemTen)
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().insert_1(l_values)
            l_success := (("Successfully inserted " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN73533e {
            jcaughtN73533 := JR.caught(jcaughtN73533e)
            if (JR.instanceOf(jcaughtN73533, "Exception")) {
                l_e := jcaughtN73533
            l_error := (("Failed to insert " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "inserts()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73533
            }
        }
    }
    delete_0() {
        try {
            BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().delete_1(this.f_id)
            l_success := "Successfully deleted"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN74613e {
            jcaughtN74613 := JR.caught(jcaughtN74613e)
            if (JR.instanceOf(jcaughtN74613, "Exception")) {
                l_e := jcaughtN74613
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74613
            }
        }
    }
    update_0() {
        try {
            l_success := "Update Pricing Successful"
            l_values := this.getHashMap_0()
            BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().update_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_id).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_success).toString_0(), this, "update()")
            }
            return l_success
        } catch Any as jcaughtN75047e {
            jcaughtN75047 := JR.caught(jcaughtN75047e)
            if (JR.instanceOf(jcaughtN75047, "Exception")) {
                l_e := jcaughtN75047
            l_error := ("Failed to update: " . this.f_id)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75047
            }
        }
    }
}


