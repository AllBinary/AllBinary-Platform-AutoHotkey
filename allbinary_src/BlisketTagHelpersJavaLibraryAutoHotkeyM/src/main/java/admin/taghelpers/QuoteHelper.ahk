; Generated Code Do Not Modify
; package admin.taghelpers

class QuoteHelper extends BasicTable {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_portion := JNull

    initFields_QuoteHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_QuoteHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_QuoteHelper()
        l_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        } else {
            this.f_storeFrontInterface := StoreFront().jinit_StoreFront_0()
        }
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    emailUser_1(l_quoteRequest) {
        l_user := UserEntityFactory.getInstance_0().getUser_1(l_quoteRequest.getUserName_0())
        l_userEmailSubject := "Quote Request Receipt"
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("This is just a verification email. ")
        l_stringBuffer.append_1("We usually respond to quote request within 24 hours.")
        l_stringBuffer.append_1("`n`nThank You For Your Business.")
        l_userEmailTextBody := l_stringBuffer.toString_0()
        l_basicEmailInfo := StoreEmailInfo().jinit_StoreEmailInfo_3(this.f_storeFrontInterface, l_userEmailSubject, l_userEmailTextBody)
        l_emailInfo := EmailInfo().jinit_EmailInfo_1(l_basicEmailInfo)
        l_userEmailEventHandler := UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(this.f_abeClientInformation, UserEmailEventNameData.f_QUOTEREQUEST, l_user)
        l_userEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_QUOTEREQUEST, l_emailInfo)
    }
    emailAdmins_1(l_quoteRequest) {
        l_adminEmailSubject := "Quote Request"
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("`nUserName: ")
        l_stringBuffer.append_1(l_quoteRequest.getUserName_0())
        l_stringBuffer.append_1("`nProject Info: `n")
        l_stringBuffer.append_1(l_quoteRequest.getProjectInfo_0())
        l_stringBuffer.append_1("`nUser Comments: `n")
        l_stringBuffer.append_1(l_quoteRequest.getUserComments_0())
        l_stringBuffer.append_1("`nBudget: `n")
        l_stringBuffer.append_1(l_quoteRequest.getBudget_0())
        l_stringBuffer.append_1("`nTime Frame: `n")
        l_stringBuffer.append_1(l_quoteRequest.getTimeFrame_0())
        l_stringBuffer.append_1("`nComments: `n")
        l_stringBuffer.append_1(l_quoteRequest.getComments_0())
        l_adminEmailTextBody := l_stringBuffer.toString_0()
        l_basicEmailInfo := StoreEmailInfo().jinit_StoreEmailInfo_3(this.f_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody)
        l_emailInfo := EmailInfo().jinit_EmailInfo_1(l_basicEmailInfo)
        l_storeAdminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.f_abeClientInformation, UserEmailEventNameData.f_QUOTEREQUEST)
        l_adminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(UserEmailEventNameData.f_QUOTEREQUEST, this.f_abeClientInformation, this.f_storeFrontInterface)
        l_storeAdminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_QUOTEREQUEST, l_emailInfo)
        l_adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_QUOTEREQUEST, l_emailInfo)
    }
    email_0() {
        try {
            l_quoteRequestEntity := QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0()
            l_userName := this.f_weblisketSession.getUserName_0()
            l_vector := l_quoteRequestEntity.getIds_1(l_userName)
            l_id := 0
            l_size := l_vector.size_0()
            l_index := 0
            jforN79504 := true
            while ((jforN79504 ? (jforN79504 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_nextId := (l_vector.get_1(l_index)).intValue_0()
                if ((l_id < l_nextId)) {
                    l_id := l_nextId
                }
            }
            l_quoteRequest := l_quoteRequestEntity.get_2(l_userName, l_id)
            if ((l_quoteRequest != JNull)) {
                this.emailUser_1(l_quoteRequest)
                this.emailAdmins_1(l_quoteRequest)
                return "Thank You For Your Business.<p/>"
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("No Quote Request"))
            }
        } catch Any as jcaughtN79247e {
            jcaughtN79247 := JR.caught(jcaughtN79247e)
            if (JR.instanceOf(jcaughtN79247, "Exception")) {
                l_e := jcaughtN79247
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "email", l_e)
            }
            return "Thank You For Your Business.<p>"
            } else {
                throw jcaughtN79247
            }
        }
    }
    drop_0() {
        try {
            l_success := QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN80094e {
            jcaughtN80094 := JR.caught(jcaughtN80094e)
            if (JR.instanceOf(jcaughtN80094, "Exception")) {
                l_e := jcaughtN80094
            l_error := "Failed to drop QuoteRequest table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN80094
            }
        }
    }
    create_0() {
        try {
            l_success := QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN80536e {
            jcaughtN80536 := JR.caught(jcaughtN80536e)
            if (JR.instanceOf(jcaughtN80536, "Exception")) {
                l_e := jcaughtN80536
            l_error := "Failed to create new QuoteRequest table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN80536
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN80948e {
            jcaughtN80948 := JR.caught(jcaughtN80948e)
            if (JR.instanceOf(jcaughtN80948, "Exception")) {
                l_e := jcaughtN80948
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN80948
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN81432e {
            jcaughtN81432 := JR.caught(jcaughtN81432e)
            if (JR.instanceOf(jcaughtN81432, "Exception")) {
                l_e := jcaughtN81432
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN81432
            }
        }
    }
}


