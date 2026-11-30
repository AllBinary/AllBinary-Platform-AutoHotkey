; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentTransactionResultHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_PaymentTransactionResultHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentTransactionResultHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_PaymentTransactionResultHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := TransactionResultEntity().jinit_TransactionResultEntity_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN71912e {
            jcaughtN71912 := JR.caught(jcaughtN71912e)
            if (JR.instanceOf(jcaughtN71912, "Exception")) {
                l_e := jcaughtN71912
            l_error := "Failed to drop payment transaction result table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN71912
            }
        }
    }
    create_0() {
        try {
            l_success := TransactionResultEntity().jinit_TransactionResultEntity_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN72342e {
            jcaughtN72342 := JR.caught(jcaughtN72342e)
            if (JR.instanceOf(jcaughtN72342, "Exception")) {
                l_e := jcaughtN72342
            l_error := "Failed to create payment transaction result table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72342
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(TransactionResultEntity().jinit_TransactionResultEntity_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN72742e {
            jcaughtN72742 := JR.caught(jcaughtN72742e)
            if (JR.instanceOf(jcaughtN72742, "Exception")) {
                l_e := jcaughtN72742
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72742
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(TransactionResultEntity().jinit_TransactionResultEntity_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN73217e {
            jcaughtN73217 := JR.caught(jcaughtN73217e)
            if (JR.instanceOf(jcaughtN73217, "Exception")) {
                l_e := jcaughtN73217
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73217
            }
        }
    }
}


