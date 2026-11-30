; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentHelper extends Table {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_request := JNull
    f_value := JNull
    f_portion := JNull

    initFields_PaymentHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentHelper_2(l_hashMap, l_pageContext) {
        this.jinit_Table_0()
        this.initFields_PaymentHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_value := this.f_request.getParameter_1("VALUE")
    }
    insert_0() {
        try {
            l_success := "Successfully Added Payment"
            l_paymentEntity := PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0()
            l_paymentInterface := PaymentFactory.getInstance_1(this.f_request)
            l_paymentEntity.add_2(this.f_weblisketSession.getUserName_0(), l_paymentInterface)
            l_paymentEntity.setDefault_2(this.f_weblisketSession.getUserName_0(), l_paymentEntity.getLastId_1(this.f_weblisketSession.getUserName_0()))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "addPayment()")
            }
            return l_success
        } catch Any as jcaughtN89697e {
            jcaughtN89697 := JR.caught(jcaughtN89697e)
            if (JR.instanceOf(jcaughtN89697, "Exception")) {
                l_e := jcaughtN89697
            l_error := "Failed to add Payment"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "addPayment()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN89697
            }
        }
    }
    select_0() {
        try {
            l_success := "Successfully Selected Payment"
            l_paymentEntity := PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0()
            l_paymentEntity.setDefault_2(this.f_weblisketSession.getUserName_0(), this.f_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "selectPayment()")
            }
            return l_success
        } catch Any as jcaughtN90334e {
            jcaughtN90334 := JR.caught(jcaughtN90334e)
            if (JR.instanceOf(jcaughtN90334, "Exception")) {
                l_e := jcaughtN90334
            l_error := "Failed to select Payment"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "selectPayment()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN90334
            }
        }
    }
    delete_0() {
        try {
            l_success := "Successfully Removed Payment"
            l_paymentEntity := PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0()
            l_paymentEntity.remove_2(this.f_weblisketSession.getUserName_0(), this.f_value)
            l_paymentInterface := l_paymentEntity.getDefault_1(this.f_weblisketSession.getUserName_0())
            if ((l_paymentInterface == JNull)) {
                l_paymentEntity.setDefault_2(this.f_weblisketSession.getUserName_0(), l_paymentEntity.getLastId_1(this.f_weblisketSession.getUserName_0()))
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "removePayment()")
            }
            return l_success
        } catch Any as jcaughtN90837e {
            jcaughtN90837 := JR.caught(jcaughtN90837e)
            if (JR.instanceOf(jcaughtN90837, "Exception")) {
                l_e := jcaughtN90837
            l_error := "Failed to remove Payment"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "removePayment()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN90837
            }
        }
    }
    drop_0() {
        try {
            l_paymentEntity := PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0()
            l_success := l_paymentEntity.dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN91527e {
            jcaughtN91527 := JR.caught(jcaughtN91527e)
            if (JR.instanceOf(jcaughtN91527, "Exception")) {
                l_e := jcaughtN91527
            l_error := "Failed to drop Admin table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN91527
            }
        }
    }
    create_0() {
        try {
            l_paymentEntity := PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0()
            l_success := l_paymentEntity.createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN92004e {
            jcaughtN92004 := JR.caught(jcaughtN92004e)
            if (JR.instanceOf(jcaughtN92004, "Exception")) {
                l_e := jcaughtN92004
            l_error := "Failed to create user table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN92004
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN92451e {
            jcaughtN92451 := JR.caught(jcaughtN92451e)
            if (JR.instanceOf(jcaughtN92451, "Exception")) {
                l_e := jcaughtN92451
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN92451
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN92935e {
            jcaughtN92935 := JR.caught(jcaughtN92935e)
            if (JR.instanceOf(jcaughtN92935, "Exception")) {
                l_e := jcaughtN92935
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN92935
            }
        }
    }
    update_0() {
        return this.f_commonStrings.f_NOT_IMPLEMENTED
    }
}


