; Generated Code Do Not Modify
; package admin.taghelpers

class XmlOptionItemsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_id := JNull
    f_xmlFileStatus := JNull
    f_optionXmlFile := JNull
    f_timeEntered := JNull
    f_lastModified := JNull

    initFields_XmlOptionItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_XmlOptionItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_XmlOptionItemsRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
        this.f_xmlFileStatus := this.f_request.getParameter_1(XmlOptionItemData.f_XML_FILE_STATUS)
        this.f_optionXmlFile := this.f_request.getParameter_1(XmlOptionItemData.f_OPTION_XML_FILE)
        this.f_timeEntered := this.f_request.getParameter_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := this.f_request.getParameter_1(EntryData.getInstance_0().f_LASTMODIFIED)
    }
    getHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(this.f_basicItemData.f_ID, this.f_id)
        l_values.put_2(XmlOptionItemData.f_XML_FILE_STATUS, this.f_xmlFileStatus)
        l_values.put_2(XmlOptionItemData.f_OPTION_XML_FILE, this.f_optionXmlFile)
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
            l_values.add_1(this.f_xmlFileStatus)
            l_values.add_1(this.f_optionXmlFile)
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            XmlOptionItemsEntityFactory.getInstance_0().getXmlOptionItemsEntityInstance_0().insert_1(l_values)
            l_success := (("Successfully inserted " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN72352e {
            jcaughtN72352 := JR.caught(jcaughtN72352e)
            if (JR.instanceOf(jcaughtN72352, "Exception")) {
                l_e := jcaughtN72352
            l_error := (("Failed to insert " . this.f_id) . " into items table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "inserts()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72352
            }
        }
    }
    delete_0() {
        try {
            XmlOptionItemsEntityFactory.getInstance_0().getXmlOptionItemsEntityInstance_0().delete_1(this.f_id)
            l_success := "Successfully deleted"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN73160e {
            jcaughtN73160 := JR.caught(jcaughtN73160e)
            if (JR.instanceOf(jcaughtN73160, "Exception")) {
                l_e := jcaughtN73160
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73160
            }
        }
    }
    update_0() {
        try {
            l_success := "Update Successful"
            l_values := this.getHashMap_0()
            XmlOptionItemsEntityFactory.getInstance_0().getXmlOptionItemsEntityInstance_0().update_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_id).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_success).toString_0(), this, "update()")
            }
            return l_success
        } catch Any as jcaughtN73594e {
            jcaughtN73594 := JR.caught(jcaughtN73594e)
            if (JR.instanceOf(jcaughtN73594, "Exception")) {
                l_e := jcaughtN73594
            l_error := ("Failed to update: " . this.f_id)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73594
            }
        }
    }
}


