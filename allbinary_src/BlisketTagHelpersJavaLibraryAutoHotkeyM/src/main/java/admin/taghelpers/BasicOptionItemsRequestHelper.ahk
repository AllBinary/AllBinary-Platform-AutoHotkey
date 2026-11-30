; Generated Code Do Not Modify
; package admin.taghelpers

class BasicOptionItemsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_id := JNull
    f_optionOneTitle := JNull
    f_defaultOptionItem := JNull
    f_defaultOptionValue := JNull
    f_optionItem := JNull
    f_optionValue := JNull
    f_timeEntered := JNull
    f_lastModified := JNull

    initFields_BasicOptionItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_BasicOptionItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_BasicOptionItemsRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_optionItem := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_optionValue := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
        this.f_optionOneTitle := this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_TITLE)
        this.f_defaultOptionItem := this.f_request.getParameter_1(BasicOptionItemData.f_DEFAULT_OPTION_ITEM)
        this.f_defaultOptionValue := this.f_request.getParameter_1(BasicOptionItemData.f_DEFAULT_OPTION_VALUE)
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_ONE_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_ONE_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_TWO_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_TWO_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_THREE_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_THREE_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_FOUR_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_FOUR_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_FIVE_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_FIVE_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_SIX_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_SIX_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_SEVEN_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_SEVEN_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_EIGHT_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_EIGHT_VALUE))
        this.f_optionItem.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_NINE_ITEM))
        this.f_optionValue.add_1(this.f_request.getParameter_1(BasicOptionItemData.f_OPTION_ONE_NINE_VALUE))
        this.f_timeEntered := this.f_request.getParameter_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := this.f_request.getParameter_1(EntryData.getInstance_0().f_LASTMODIFIED)
    }
    getHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(this.f_basicItemData.f_ID, this.f_id)
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_ONE_ITEM, this.f_optionItem.get_1(0))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_ONE_VALUE, this.f_optionValue.get_1(0))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_TWO_ITEM, this.f_optionItem.get_1(1))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_TWO_VALUE, this.f_optionValue.get_1(1))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_THREE_ITEM, this.f_optionItem.get_1(2))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_THREE_VALUE, this.f_optionValue.get_1(2))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_FOUR_ITEM, this.f_optionItem.get_1(3))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_FOUR_VALUE, this.f_optionValue.get_1(3))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_FIVE_ITEM, this.f_optionItem.get_1(4))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_FIVE_VALUE, this.f_optionValue.get_1(4))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_SIX_ITEM, this.f_optionItem.get_1(5))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_SIX_VALUE, this.f_optionValue.get_1(5))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_SEVEN_ITEM, this.f_optionItem.get_1(6))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_SEVEN_VALUE, this.f_optionValue.get_1(6))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_EIGHT_ITEM, this.f_optionItem.get_1(7))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_EIGHT_VALUE, this.f_optionValue.get_1(7))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_NINE_ITEM, this.f_optionItem.get_1(8))
        l_values.put_2(BasicOptionItemData.f_OPTION_ONE_NINE_VALUE, this.f_optionValue.get_1(8))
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
            l_size := this.f_optionValue.size_0()
            l_index := 0
            jforN75189 := true
            while ((jforN75189 ? (jforN75189 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_values.add_1(this.f_optionValue.get_1(l_index))
                l_values.add_1(this.f_optionItem.get_1(l_index))
            }
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().insert_1(l_values)
            l_success := (("Successfully inserted " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN74914e {
            jcaughtN74914 := JR.caught(jcaughtN74914e)
            if (JR.instanceOf(jcaughtN74914, "Exception")) {
                l_e := jcaughtN74914
            l_error := (("Failed to insert " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "inserts()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74914
            }
        }
    }
    delete_0() {
        try {
            BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().delete_1(this.f_id)
            l_success := "Successfully deleted"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN75911e {
            jcaughtN75911 := JR.caught(jcaughtN75911e)
            if (JR.instanceOf(jcaughtN75911, "Exception")) {
                l_e := jcaughtN75911
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75911
            }
        }
    }
    update_0() {
        try {
            l_success := "Update Pricing Successful"
            l_values := this.getHashMap_0()
            BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().update_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_id).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_success).toString_0(), this, "update()")
            }
            return l_success
        } catch Any as jcaughtN76345e {
            jcaughtN76345 := JR.caught(jcaughtN76345e)
            if (JR.instanceOf(jcaughtN76345, "Exception")) {
                l_e := jcaughtN76345
            l_error := ("Failed to update: " . this.f_id)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76345
            }
        }
    }
}


