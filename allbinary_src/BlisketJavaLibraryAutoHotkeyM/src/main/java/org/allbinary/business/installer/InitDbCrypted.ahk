; Generated Code Do Not Modify
; package org.allbinary.business.installer

class InitDbCrypted extends AbDatabaseManagement {
    f_logUtil := JNull
    f_userDbInitInfo := JNull
    f_inventoryDbInitInfo := JNull
    f_historyDbInitInfo := JNull
    f_staticpagesDbInitInfo := JNull
    f_logDbInitInfo := JNull
    f_SQL_FILE := JNull

    initFields_InitDbCrypted() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_SQL_FILE := "initWeblisket.sql"
    }
    jinit_InitDbCrypted_1(l_databaseConnectionInfoInterface) {
        this.jinit_AbDatabaseManagement_1(l_databaseConnectionInfoInterface)
        this.initFields_InitDbCrypted()
        return this
    }
    addUsers_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_METHOD_ADD_USERS)
            this.f_userDbInitInfo := UserDbInitInfo().jinit_UserDbInitInfo_0()
            this.f_inventoryDbInitInfo := InventoryDbInitInfo().jinit_InventoryDbInitInfo_0()
            this.f_historyDbInitInfo := HistoryDbInitInfo().jinit_HistoryDbInitInfo_0()
            this.f_staticpagesDbInitInfo := StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_0()
            this.f_logDbInitInfo := LogDbInitInfo().jinit_LogDbInitInfo_0()
            l_CUSTOMERDB := this.f_userDbInitInfo.getName_0()
            l_CUSTOMERDBUSER := this.f_userDbInitInfo.getUserName_0()
            l_CUSTOMERDBPASSWORD := this.f_userDbInitInfo.getPassword_0()
            if ((!this.addDbUser_3(l_CUSTOMERDB, l_CUSTOMERDBUSER, l_CUSTOMERDBPASSWORD))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_USER) . l_CUSTOMERDBUSER), this, this.f_METHOD_ADD_USERS)
                return false
            }
            l_INVENTORYDB := this.f_inventoryDbInitInfo.getName_0()
            l_INVENTORYDBUSER := this.f_inventoryDbInitInfo.getUserName_0()
            l_INVENTORYDBPASSWORD := this.f_inventoryDbInitInfo.getPassword_0()
            if ((!this.addDbUser_3(l_INVENTORYDB, l_INVENTORYDBUSER, l_INVENTORYDBPASSWORD))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_USER) . l_INVENTORYDBUSER), this, this.f_METHOD_ADD_USERS)
                return false
            }
            l_HISTORYDB := this.f_historyDbInitInfo.getName_0()
            l_HISTORYDBUSER := this.f_historyDbInitInfo.getUserName_0()
            l_HISTORYDBPASSWORD := this.f_historyDbInitInfo.getPassword_0()
            if ((!this.addDbUser_3(l_HISTORYDB, l_HISTORYDBUSER, l_HISTORYDBPASSWORD))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_USER) . l_HISTORYDBUSER), this, this.f_METHOD_ADD_USERS)
                return false
            }
            l_STATICPAGESDB := this.f_staticpagesDbInitInfo.getName_0()
            l_STATICPAGESDBUSER := this.f_staticpagesDbInitInfo.getUserName_0()
            l_STATICPAGESDBPASSWORD := this.f_staticpagesDbInitInfo.getPassword_0()
            if ((!this.addDbUser_3(l_STATICPAGESDB, l_STATICPAGESDBUSER, l_STATICPAGESDBPASSWORD))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_USER) . l_STATICPAGESDBUSER), this, this.f_METHOD_ADD_USERS)
                return false
            }
            l_LOGDB := this.f_logDbInitInfo.getName_0()
            l_LOGDBUSER := this.f_logDbInitInfo.getUserName_0()
            l_LOGDBPASSWORD := this.f_logDbInitInfo.getPassword_0()
            if ((!this.addDbUser_3(l_LOGDB, l_LOGDBUSER, l_LOGDBPASSWORD))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_USER) . l_LOGDBUSER), this, this.f_METHOD_ADD_USERS)
                return false
            }
            this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_METHOD_ADD_USERS)
            return true
        } catch Any as jcaughtN76054e {
            jcaughtN76054 := JR.caught(jcaughtN76054e)
            if (JR.instanceOf(jcaughtN76054, "Exception")) {
                l_e := jcaughtN76054
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_METHOD_ADD_USERS, l_e)
            return true
            } else {
                throw jcaughtN76054
            }
        }
    }
    addDatabases_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_METHOD_ADD_DATABASES)
            this.f_userDbInitInfo := UserDbInitInfo().jinit_UserDbInitInfo_0()
            this.f_inventoryDbInitInfo := InventoryDbInitInfo().jinit_InventoryDbInitInfo_0()
            this.f_historyDbInitInfo := HistoryDbInitInfo().jinit_HistoryDbInitInfo_0()
            this.f_staticpagesDbInitInfo := StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_0()
            this.f_logDbInitInfo := LogDbInitInfo().jinit_LogDbInitInfo_0()
            l_CUSTOMERDB := this.f_userDbInitInfo.getName_0()
            if ((!this.addDb_1(l_CUSTOMERDB))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_DATABASE) . l_CUSTOMERDB), this, this.f_METHOD_ADD_DATABASES)
                return false
            }
            l_INVENTORYDB := this.f_inventoryDbInitInfo.getName_0()
            if ((!this.addDb_1(l_INVENTORYDB))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_DATABASE) . l_INVENTORYDB), this, this.f_METHOD_ADD_DATABASES)
                return false
            }
            l_HISTORYDB := this.f_historyDbInitInfo.getName_0()
            if ((!this.addDb_1(l_HISTORYDB))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_DATABASE) . l_HISTORYDB), this, this.f_METHOD_ADD_DATABASES)
                return false
            }
            l_STATICPAGESDB := this.f_staticpagesDbInitInfo.getName_0()
            if ((!this.addDb_1(l_STATICPAGESDB))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_DATABASE) . l_STATICPAGESDB), this, this.f_METHOD_ADD_DATABASES)
                return false
            }
            l_LOGDB := this.f_logDbInitInfo.getName_0()
            if ((!this.addDb_1(l_LOGDB))) {
                this.f_logUtil.putF_3((JR.str(this.f_UNABLE_TO_CREATE_DATABASE) . l_LOGDB), this, this.f_METHOD_ADD_DATABASES)
                return false
            }
            l_file := FileFactory.getInstance_0().getInstance_1(this.f_SQL_FILE)
            l_file.createNewFile_0()
            l_idOutData := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_file)
            l_idOutData.writeBytes_1(this.f_sqlCommandLog.toString_0())
            return true
        } catch Any as jcaughtN77896e {
            jcaughtN77896 := JR.caught(jcaughtN77896e)
            if (JR.instanceOf(jcaughtN77896, "Exception")) {
                l_e := jcaughtN77896
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_METHOD_ADD_DATABASES, l_e)
            return true
            } else {
                throw jcaughtN77896
            }
        }
    }
    addTables_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_METHOD_ADD_TABLES)
            l_stringBuffer.append_1(UserEntityFactory.getInstance_0().createTable_0())
            l_stringBuffer.append_1(StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_stringUtil.f_EMPTY_STRING).createTable_0())
            l_stringBuffer.append_1(ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_stringUtil.f_EMPTY_STRING).createTable_0())
            l_stringBuffer.append_1(PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(OrderHistoryEntityFactory.getInstance_0().createTable_0())
            l_stringBuffer.append_1(OrderItemsEntityFactory.getInstance_0().createTable_0())
            l_stringBuffer.append_1(TransactionEntityFactory.getInstance_0().getTransactionEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(TransactionResultEntityFactory.getInstance_0().getTransactionResultEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(PaymentGatewayEntityFactory.getInstance_0().createTable_0())
            l_stringBuffer.append_1(InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(InitInfoEntity().jinit_InitInfoEntity_0().createTable_0())
            l_stringBuffer.append_1(LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0().createTable_0())
            l_stringBuffer.append_1(TransformInfoEntityBuilder.getInstance_0().createTable_0())
            this.f_logUtil.putF_3((JR.str(this.f_ADD_TABLES_RESULTS_LABEL) . l_stringBuffer.toString_0()), this, this.f_METHOD_ADD_TABLES)
            return true
        } catch Any as jcaughtN79328e {
            jcaughtN79328 := JR.caught(jcaughtN79328e)
            if (JR.instanceOf(jcaughtN79328, "Exception")) {
                l_e := jcaughtN79328
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_METHOD_ADD_TABLES, l_e)
            return false
            } else {
                throw jcaughtN79328
            }
        }
    }
}


