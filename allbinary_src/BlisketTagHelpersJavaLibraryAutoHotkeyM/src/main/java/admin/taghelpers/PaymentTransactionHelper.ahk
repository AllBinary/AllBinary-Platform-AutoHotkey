; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentTransactionHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_PaymentTransactionHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentTransactionHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_PaymentTransactionHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := TransactionEntity().jinit_TransactionEntity_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN71754e {
            jcaughtN71754 := JR.caught(jcaughtN71754e)
            if (JR.instanceOf(jcaughtN71754, "Exception")) {
                l_e := jcaughtN71754
            l_error := "Failed to drop payment transaction result table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN71754
            }
        }
    }
    create_0() {
        try {
            l_success := TransactionEntity().jinit_TransactionEntity_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN72184e {
            jcaughtN72184 := JR.caught(jcaughtN72184e)
            if (JR.instanceOf(jcaughtN72184, "Exception")) {
                l_e := jcaughtN72184
            l_error := "Failed to create payment transaction result table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72184
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(TransactionEntity().jinit_TransactionEntity_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN72584e {
            jcaughtN72584 := JR.caught(jcaughtN72584e)
            if (JR.instanceOf(jcaughtN72584, "Exception")) {
                l_e := jcaughtN72584
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72584
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(TransactionEntity().jinit_TransactionEntity_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN73056e {
            jcaughtN73056 := JR.caught(jcaughtN73056e)
            if (JR.instanceOf(jcaughtN73056, "Exception")) {
                l_e := jcaughtN73056
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73056
            }
        }
    }
}


