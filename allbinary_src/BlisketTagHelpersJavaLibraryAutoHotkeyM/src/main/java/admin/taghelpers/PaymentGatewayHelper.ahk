; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentGatewayHelper extends BasicTable {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_httpServletRequest := JNull
    f_portion := JNull

    initFields_PaymentGatewayHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentGatewayHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_PaymentGatewayHelper()
        try {
            this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
            this.f_httpServletRequest := l_pageContext.getRequest_0()
            this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        } catch Any as jcaughtN71305e {
            jcaughtN71305 := JR.caught(jcaughtN71305e)
            if (JR.instanceOf(jcaughtN71305, "Exception")) {
                l_e := jcaughtN71305
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71305
            }
        }
        return this
    }
    insert_0() {
        try {
            l_paymentGatewayInterface := PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(this.f_httpServletRequest)
            l_paymentGatewayInterface.setStoreName_1(this.f_weblisketSession.getStoreName_0())
            PaymentGatewayEntityFactory.getInstance_0().add_1(l_paymentGatewayInterface)
            l_success := "Successfully Added New Payment Gateway"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return (l_success . "<br/>")
        } catch Any as jcaughtN71709e {
            jcaughtN71709 := JR.caught(jcaughtN71709e)
            if (JR.instanceOf(jcaughtN71709, "Exception")) {
                l_e := jcaughtN71709
            l_error := "Failed to add"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "add()", l_e)
            }
            return ((((l_error . "<br>") . "Exception: ") . JR.str(l_e)) . "<br>")
            } else {
                throw jcaughtN71709
            }
        }
    }
    update_0() {
        try {
            l_paymentGatewayInterface := PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(this.f_httpServletRequest)
            l_paymentGatewayInterface.setStoreName_1(this.f_weblisketSession.getStoreName_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Gateway Name: ")
                l_stringBuffer.append_1(l_paymentGatewayInterface.getName_0())
                l_stringBuffer.append_1(" HashMap=")
                l_stringBuffer.append_1(l_paymentGatewayInterface.toHashMap_1(true).toString_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "update()")
            }
            PaymentGatewayEntityFactory.getInstance_0().update_1(l_paymentGatewayInterface)
            l_success := "Successfully Updated Payment Gateway information"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return (l_success . "<br/>")
        } catch Any as jcaughtN72284e {
            jcaughtN72284 := JR.caught(jcaughtN72284e)
            if (JR.instanceOf(jcaughtN72284, "Exception")) {
                l_e := jcaughtN72284
            l_error := "Failed to update payment gateway information"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return ((((l_error . "<br/>") . "Exception: ") . JR.str(l_e)) . "<br/>")
            } else {
                throw jcaughtN72284
            }
        }
    }
    delete_0() {
        try {
            l_paymentGatewayInterface := PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(this.f_httpServletRequest)
            l_paymentGatewayInterface.setStoreName_1(this.f_weblisketSession.getStoreName_0())
            l_storeName := l_paymentGatewayInterface.getStoreName_0()
            l_gatewayName := l_paymentGatewayInterface.getName_0()
            PaymentGatewayEntityFactory.getInstance_0().remove_2(l_storeName, BasicPaymentTypeUtil.getInstance_0().get_1(l_gatewayName))
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Successfully Removed payment gateway where store name=")
            l_stringBuffer.append_1(l_storeName)
            l_stringBuffer.append_1(" and gateway name=")
            l_stringBuffer.append_1(l_gatewayName)
            l_success := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return (l_success . "<br/>")
        } catch Any as jcaughtN73156e {
            jcaughtN73156 := JR.caught(jcaughtN73156e)
            if (JR.instanceOf(jcaughtN73156, "Exception")) {
                l_e := jcaughtN73156
            l_error := "Failed to remove payment gateway from table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "remove()", l_e)
            }
            return ((((l_error . "<br/>") . "Exception: ") . JR.str(l_e)) . "<br>")
            } else {
                throw jcaughtN73156
            }
        }
    }
    drop_0() {
        try {
            l_success := PaymentGatewayEntityFactory.getInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN74019e {
            jcaughtN74019 := JR.caught(jcaughtN74019e)
            if (JR.instanceOf(jcaughtN74019, "Exception")) {
                l_e := jcaughtN74019
            l_error := "Failed to drop payment transaction result table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN74019
            }
        }
    }
    create_0() {
        try {
            l_success := PaymentGatewayEntityFactory.getInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN74453e {
            jcaughtN74453 := JR.caught(jcaughtN74453e)
            if (JR.instanceOf(jcaughtN74453, "Exception")) {
                l_e := jcaughtN74453
            l_error := "Failed to create payment transaction result table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74453
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(PaymentGatewayEntityFactory.getInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN74857e {
            jcaughtN74857 := JR.caught(jcaughtN74857e)
            if (JR.instanceOf(jcaughtN74857, "Exception")) {
                l_e := jcaughtN74857
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74857
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(PaymentGatewayEntityFactory.getInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN75336e {
            jcaughtN75336 := JR.caught(jcaughtN75336e)
            if (JR.instanceOf(jcaughtN75336, "Exception")) {
                l_e := jcaughtN75336
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75336
            }
        }
    }
}


