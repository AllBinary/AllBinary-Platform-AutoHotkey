; Generated Code Do Not Modify
; package org.allbinary.business.user.quoterequest

class QuoteRequest extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_id := JNull
    f_userName := JNull
    f_projectInfo := JNull
    f_userComments := JNull
    f_budget := JNull
    f_timeFrame := JNull
    f_comments := JNull

    initFields_QuoteRequest() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_QuoteRequest_2(l_userName, l_request) {
        this.jinit_JObject_0()
        this.initFields_QuoteRequest()
        l_quoteRequestData := QuoteRequestData.getInstance_0()
        this.f_id := QuoteRequestIdGenerator().jinit_QuoteRequestIdGenerator_0().getNext_0()
        this.setUserName_1(l_userName)
        this.setProjectInfo_1(l_request.getParameter_1(l_quoteRequestData.f_PROJECT_INFO))
        this.setUserComments_1(l_request.getParameter_1(l_quoteRequestData.f_CUSTOMER_COMMENTS))
        this.setBudget_1(l_request.getParameter_1(l_quoteRequestData.f_BUDGET))
        this.setTimeFrame_1(l_request.getParameter_1(l_quoteRequestData.f_TIMEFRAME))
        this.setComments_1(l_request.getParameter_1(l_quoteRequestData.f_COMMENTS))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
            this.f_logUtil.putF_3(("Created with: " . JR.str(this.toHashMap_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    jinit_QuoteRequest_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_QuoteRequest()
        l_quoteRequestData := QuoteRequestData.getInstance_0()
        this.f_id := l_hashMap.get_1(l_quoteRequestData.f_ID)
        this.setUserName_1(l_hashMap.get_1(UserData.f_USERNAME))
        this.setProjectInfo_1(l_hashMap.get_1(l_quoteRequestData.f_PROJECT_INFO))
        this.setUserComments_1(l_hashMap.get_1(l_quoteRequestData.f_CUSTOMER_COMMENTS))
        this.setBudget_1(l_hashMap.get_1(l_quoteRequestData.f_BUDGET))
        this.setTimeFrame_1(l_hashMap.get_1(l_quoteRequestData.f_TIMEFRAME))
        this.setComments_1(l_hashMap.get_1(l_quoteRequestData.f_COMMENTS))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
            this.f_logUtil.putF_3(("Created with: " . JR.str(this.toHashMap_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            if ((((this.f_userName == JNull) || (this.f_userName.length_0() < 4)) || (this.f_userName.length_0() > 250))) {
                l_valid := false
            }
            if ((((this.f_projectInfo == JNull) || (this.f_projectInfo.length_0() < 0)) || (this.f_projectInfo.length_0() > AbSqlData.f_MAXBLOB))) {
                l_valid := false
            }
            if ((((this.f_userComments == JNull) || (this.f_userComments.length_0() < 0)) || (this.f_userComments.length_0() > AbSqlData.f_MAXBLOB))) {
                l_valid := false
            }
            if ((((this.f_budget == JNull) || (this.f_budget.length_0() < 0)) || (this.f_budget.length_0() > AbSqlData.f_MAXBLOB))) {
                l_valid := false
            }
            if ((((this.f_timeFrame == JNull) || (this.f_timeFrame.length_0() < 0)) || (this.f_timeFrame.length_0() > AbSqlData.f_MAXBLOB))) {
                l_valid := false
            }
            if ((((this.f_comments == JNull) || (this.f_comments.length_0() < 0)) || (this.f_comments.length_0() > AbSqlData.f_MAXBLOB))) {
                l_valid := false
            }
            return l_valid
        } catch Any as jcaughtN73671e {
            jcaughtN73671 := JR.caught(jcaughtN73671e)
            if (JR.instanceOf(jcaughtN73671, "Exception")) {
                l_e := jcaughtN73671
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN73671
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((((this.f_userName == JNull) || (this.f_userName.length_0() < 4)) || (this.f_userName.length_0() > 250))) {
                l_stringBuffer.append_1("Please enter a User Name with more than 4 characters.<br>")
            }
            if ((((this.f_projectInfo == JNull) || (this.f_projectInfo.length_0() < 0)) || (this.f_projectInfo.length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1((("Please enter Project Info with less than " . JR.str(AbSqlData.f_MAXBLOB)) . " characters.<br>"))
            }
            if ((((this.f_userComments == JNull) || (this.f_userComments.length_0() < 0)) || (this.f_userComments.length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1((("Please enter User Comments with less than " . JR.str(AbSqlData.f_MAXBLOB)) . " characters.<br>"))
            }
            if ((((this.f_budget == JNull) || (this.f_budget.length_0() < 0)) || (this.f_budget.length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1((("Please enter Budget with less than " . JR.str(AbSqlData.f_MAXBLOB)) . " characters.<br>"))
            }
            if ((((this.f_timeFrame == JNull) || (this.f_timeFrame.length_0() < 0)) || (this.f_timeFrame.length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1((("Please enter time frame with less than " . JR.str(AbSqlData.f_MAXBLOB)) . " characters.<br>"))
            }
            if ((((this.f_comments == JNull) || (this.f_comments.length_0() < 0)) || (this.f_comments.length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1((("Please enter comments with less than " . JR.str(AbSqlData.f_MAXBLOB)) . " characters.<br>"))
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN74775e {
            jcaughtN74775 := JR.caught(jcaughtN74775e)
            if (JR.instanceOf(jcaughtN74775, "Exception")) {
                l_e := jcaughtN74775
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN74775
            }
        }
    }
    toVector_0() {
        l_values := BasicArrayListD().jinit_BasicArrayListD_0()
        l_values.add_1(this.f_id)
        l_values.add_1(this.f_userName)
        l_values.add_1(this.f_projectInfo)
        l_values.add_1(this.f_userComments)
        l_values.add_1(this.f_budget)
        l_values.add_1(this.f_timeFrame)
        l_values.add_1(this.f_comments)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.add_1(l_time)
        l_values.add_1(l_time)
        return l_values
    }
    toHashMap_0() {
        l_quoteRequestData := QuoteRequestData.getInstance_0()
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(UserData.f_USERNAME, this.f_userName)
        l_values.put_2(l_quoteRequestData.f_PROJECT_INFO, this.f_projectInfo)
        l_values.put_2(l_quoteRequestData.f_CUSTOMER_COMMENTS, this.f_userComments)
        l_values.put_2(l_quoteRequestData.f_BUDGET, this.f_budget)
        l_values.put_2(l_quoteRequestData.f_TIMEFRAME, this.f_timeFrame)
        l_values.put_2(l_quoteRequestData.f_COMMENTS, this.f_comments)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_values
    }
    setUserName_1(l_value) {
        this.f_userName := l_value
    }
    setProjectInfo_1(l_value) {
        this.f_projectInfo := l_value
    }
    setUserComments_1(l_value) {
        this.f_userComments := l_value
    }
    setBudget_1(l_value) {
        this.f_budget := l_value
    }
    setTimeFrame_1(l_value) {
        this.f_timeFrame := l_value
    }
    setComments_1(l_value) {
        this.f_comments := l_value
        l_stringUtil := StringUtil.getInstance_0()
        if ((this.f_comments == JNull)) {
            this.f_comments := l_stringUtil.f_EMPTY_STRING
        }
    }
    getUserName_0() {
        return this.f_userName
    }
    getProjectInfo_0() {
        return this.f_projectInfo
    }
    getUserComments_0() {
        return this.f_userComments
    }
    getBudget_0() {
        return this.f_budget
    }
    getTimeFrame_0() {
        return this.f_timeFrame
    }
    getComments_0() {
        return this.f_comments
    }
}


