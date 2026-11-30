; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.order

class OrderHistoryEntity extends AbSqlBean {
    static jinterfaces := " OrderHistoryEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_OrderHistoryEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "orderhistory"
    }
    jinit_OrderHistoryEntity_0() {
        this.jinit_AbSqlBean_1(HistoryDbInitInfo().jinit_HistoryDbInitInfo_0())
        this.initFields_OrderHistoryEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_2(l_userName, l_order) {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        try {
            l_paymentInterface := PaymentEntity().jinit_PaymentEntity_0().getDefault_1(l_userName)
            l_billingAddress := BillingAddressesEntity().jinit_BillingAddressesEntity_1(l_userName).getDefault_0()
            l_shippingAddress := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(l_userName).getDefault_0()
            l_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_order.getStoreName_0())
            l_shippingInterface := ShippingMethods().jinit_ShippingMethods_2(l_abeClientInformation, l_storeFrontInterface).getShippingInterface_1(l_order.getShippingMethod_0())
            l_shippingCost := l_shippingInterface.getCost_1(l_order)
            l_basketInterface := l_order.getBasket_0()
            l_subTotal := l_basketInterface.getSubTotal_0()
            l_taxRate := TaxFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_storeFrontInterface).getTaxRate_2(l_shippingAddress, l_storeFrontInterface)
            l_tax := Money().jinit_Money_0()
            l_total := Money().jinit_Money_0()
            l_total.add_1(l_shippingCost.toString_0())
            l_total.add_1(l_subTotal.toString_0())
            l_tax.add_1(l_total.toString_0())
            l_tax.multiply_1(l_taxRate)
            l_total.add_1(l_tax.toString_0())
            l_empty := StringUtil.getInstance_0().f_EMPTY_STRING
            l_vector.add_1(OrderHistoryIdGenerator().jinit_OrderHistoryIdGenerator_0().getNext_0())
            l_ZERO := TableDataFactory.getInstance_0().f_ZERO_STRING
            l_vector.add_1(l_order.getId_0())
            l_vector.add_1(l_userName)
            l_vector.add_1(l_order.getStoreName_0())
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_vector.add_1(l_ZERO)
            l_vector.add_1(l_time)
            l_vector.add_1(l_ZERO)
            l_vector.add_1(l_ZERO)
            l_vector.add_1(OrderHistoryData.f_PREPROCESSING)
            l_vector.add_1(l_order.getPaymentMethod_0())
            if ((l_paymentInterface != JNull)) {
                l_vector.add_1(l_paymentInterface.getName_0())
                l_vector.add_1(l_paymentInterface.getType_0())
                l_vector.add_1(l_paymentInterface.getExpiration_0())
                l_random := JRandom().jinit_JRandom_0().nextInt_1(SuperCrypt.f_KEYMAX)
                l_vector.add_1(SuperCrypt().jinit_SuperCrypt_1(l_random).encrypt_1(l_paymentInterface.getNumber_0()))
                l_vector.add_1(l_random.toString_0())
            } else {
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_ZERO)
            }
            if ((l_billingAddress != JNull)) {
                l_vector.add_1(l_billingAddress.getName_0())
                l_vector.add_1(l_billingAddress.getStreet_0())
                l_vector.add_1(l_billingAddress.getCity_0())
                l_vector.add_1(l_billingAddress.getState_0())
                l_vector.add_1(l_billingAddress.getCode_0())
                l_vector.add_1(l_billingAddress.getCountry_0())
            } else {
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
            }
            if ((l_shippingAddress != JNull)) {
                l_vector.add_1(l_shippingAddress.getName_0())
                l_vector.add_1(l_shippingAddress.getStreet_0())
                l_vector.add_1(l_shippingAddress.getCity_0())
                l_vector.add_1(l_shippingAddress.getState_0())
                l_vector.add_1(l_shippingAddress.getCode_0())
                l_vector.add_1(l_shippingAddress.getCountry_0())
            } else {
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
                l_vector.add_1(l_empty)
            }
            l_vector.add_1(l_order.getShippingMethod_0())
            l_vector.add_1(l_subTotal.toString_0())
            l_vector.add_1(l_shippingCost.toString_0())
            l_vector.add_1(l_tax.toString_0())
            l_vector.add_1(l_total.toString_0())
            l_vector.add_1(l_order.getSpecial_0())
            l_vector.add_1(l_order.getUserComments_0())
            l_vector.add_1(l_order.getUserCancelComments_0())
            l_vector.add_1(l_order.getStoreComments_0())
            l_vector.add_1(l_order.getStoreCancelComments_0())
            this.insert_1(l_vector)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN80719e {
            jcaughtN80719 := JR.caught(jcaughtN80719e)
            if (JR.instanceOf(jcaughtN80719, "Exception")) {
                l_e := jcaughtN80719
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(("Command Failed: " . JR.str(l_vector)), this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN80719
            }
        }
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN84433e {
            jcaughtN84433 := JR.caught(jcaughtN84433e)
            if (JR.instanceOf(jcaughtN84433, "Exception")) {
                l_e := jcaughtN84433
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN84433
            }
        }
    }
    setStatus_2(l_orderId, l_status) {
        try {
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_updateHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_updateHashMap.put_2(OrderHistoryData.f_STATUS, l_status)
            if ((l_status.compareTo_1(OrderHistoryData.f_CANCELLED) == 0)) {
                l_updateHashMap.put_2(OrderHistoryData.f_CANCELDATE, l_time)
            } else if ((l_status.compareTo_1(OrderHistoryData.f_SHIPPED) == 0)) {
                l_updateHashMap.put_2(OrderHistoryData.f_SHIPPEDDATE, l_time)
            }
            super.updateWhere_3(OrderData.f_ID, l_orderId, l_updateHashMap)
        } catch Any as jcaughtN84791e {
            jcaughtN84791 := JR.caught(jcaughtN84791e)
            if (JR.instanceOf(jcaughtN84791, "Exception")) {
                l_e := jcaughtN84791
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "setStatus", l_e)
            }
            } else {
                throw jcaughtN84791
            }
        }
    }
    setPaymentMethod_2(l_orderId, l_paymentMethod) {
        try {
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_updateHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_updateHashMap.put_2(PaymentData.f_METHOD, l_paymentMethod)
            l_updateHashMap.put_2(OrderHistoryData.f_TRANSDATE, l_time)
            super.updateWhere_3(OrderData.f_ID, l_orderId, l_updateHashMap)
        } catch Any as jcaughtN85494e {
            jcaughtN85494 := JR.caught(jcaughtN85494e)
            if (JR.instanceOf(jcaughtN85494, "Exception")) {
                l_e := jcaughtN85494
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "setPaymentMethod", l_e)
            }
            } else {
                throw jcaughtN85494
            }
        }
    }
    getStoreOrders_1(l_storeFrontInterface) {
        l_orderReviewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_whereHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeFrontInterface.getName_0())
        l_orderHashMapVector := super.getRows_1(l_whereHashMap)
        l_size := l_orderHashMapVector.size_0()
        l_i := 0
        jforN86281 := true
        while ((jforN86281 ? (jforN86281 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_orderReviewHashMap := l_orderHashMapVector.get_1(l_i)
            l_orderReview := OrderHistory().jinit_OrderHistory_2(Basket().jinit_Basket_0(), l_orderReviewHashMap)
            l_orderReviewVector.add_1(l_orderReview)
        }
        return l_orderReviewVector
    }
    getOrders_1(l_userName) {
        l_orderReviewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_whereHashMap.put_2(UserData.f_USERNAME, l_userName)
        l_orderHashMapVector := super.getRows_1(l_whereHashMap)
        l_size := l_orderHashMapVector.size_0()
        l_index := 0
        jforN86824 := true
        while ((jforN86824 ? (jforN86824 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_orderReviewHashMap := l_orderHashMapVector.get_1(l_index)
            l_orderReview := OrderHistory().jinit_OrderHistory_2(Basket().jinit_Basket_0(), l_orderReviewHashMap)
            l_orderReviewVector.add_1(l_orderReview)
        }
        return l_orderReviewVector
    }
    getOrders_3(l_status, l_fromDate, l_toDate) {
        l_orderReviewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_whereHashMap.put_2(OrderHistoryData.f_STATUS, l_status)
        l_orderHashMapVector := super.getRowsWhereBetween_4(l_whereHashMap, OrderHistoryData.f_ORDERDATE, l_fromDate, l_toDate)
        l_size := l_orderHashMapVector.size_0()
        l_index := 0
        jforN87395 := true
        while ((jforN87395 ? (jforN87395 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_orderReviewHashMap := l_orderHashMapVector.get_1(l_index)
            l_orderReview := OrderHistory().jinit_OrderHistory_2(Basket().jinit_Basket_0(), l_orderReviewHashMap)
            l_orderReviewVector.add_1(l_orderReview)
        }
        return l_orderReviewVector
    }
    getOrders_2(l_fromDate, l_toDate) {
        l_orderReviewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_orderHashMapVector := super.getRowsWhereBetween_3(OrderHistoryData.f_ORDERDATE, l_fromDate, l_toDate)
        l_size := l_orderHashMapVector.size_0()
        l_index := 0
        jforN87894 := true
        while ((jforN87894 ? (jforN87894 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_orderReviewHashMap := l_orderHashMapVector.get_1(l_index)
            l_orderReview := OrderHistory().jinit_OrderHistory_2(Basket().jinit_Basket_0(), l_orderReviewHashMap)
            l_orderReviewVector.add_1(l_orderReview)
        }
        return l_orderReviewVector
    }
    getOrder_1(l_id) {
        l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_whereHashMap.put_2(OrderData.f_ID, l_id)
        l_orderReviewHashMap := super.getRow_1(l_whereHashMap)
        if ((l_orderReviewHashMap != JNull)) {
            l_orderHistory := OrderHistory().jinit_OrderHistory_2(Basket().jinit_Basket_0(), l_orderReviewHashMap)
            return l_orderHistory
        } else {
            return JNull
        }
    }
    createTableStatement_0() {
        l_entryData := EntryData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("CREATE TABLE ")
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(" (")
        l_stringBuffer.append_1(l_entryData.f_ID)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(OrderData.f_ID)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(UserData.f_USERNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(StoreFrontData.getInstance_0().f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_SHIPPEDDATE)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
        l_stringBuffer.append_1(OrderHistoryData.f_ORDERDATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_TRANSDATE)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
        l_stringBuffer.append_1(OrderHistoryData.f_CANCELDATE)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
        l_stringBuffer.append_1(OrderHistoryData.f_STATUS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentData.f_METHOD)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentData.f_NAME)
        l_stringBuffer.append_1(" VARCHAR(255) ,")
        l_stringBuffer.append_1(PaymentData.f_TYPE)
        l_stringBuffer.append_1(" VARCHAR(255) ,")
        l_stringBuffer.append_1(PaymentData.f_EXPIRATION)
        l_stringBuffer.append_1(" VARCHAR(255) ,")
        l_stringBuffer.append_1(PaymentData.f_NUMBER)
        l_stringBuffer.append_1(" VARCHAR(255) ,")
        l_stringBuffer.append_1(l_entryData.f_ENCRYPTION)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
        l_stringBuffer.append_1(BillingAddressData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(BillingAddressData.f_STREET)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(BillingAddressData.f_CITY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(BillingAddressData.f_STATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(BillingAddressData.f_CODE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(BillingAddressData.f_COUNTRY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingAddressData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingAddressData.f_STREET)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingAddressData.f_CITY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingAddressData.f_STATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingAddressData.f_CODE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingAddressData.f_COUNTRY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(ShippingMethodData.f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_SUBTOTAL)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_SHIPPINGCOST)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_TAX)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_TOTAL)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_entryData.f_SPECIAL)
        l_stringBuffer.append_1(" VARCHAR(255) ,")
        l_stringBuffer.append_1(OrderData.f_CUSTOMERCOMMENT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(OrderData.f_CUSTOMERCANCELCOMMENT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(OrderData.f_STORECOMMENT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(OrderData.f_STORECANCELCOMMENT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1("PRIMARY KEY(")
        l_stringBuffer.append_1(l_entryData.f_ID)
        l_stringBuffer.append_1(") )")
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
    update_2(l_whereHashMap, l_orderHashMap) {
        try {
            this.updateWhere_2(l_whereHashMap, l_orderHashMap)
        } catch Any as jcaughtN91836e {
            jcaughtN91836 := JR.caught(jcaughtN91836e)
            if (JR.instanceOf(jcaughtN91836, "Exception")) {
                l_e := jcaughtN91836
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN91836
            }
        }
    }
}


