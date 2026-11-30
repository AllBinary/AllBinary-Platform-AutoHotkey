; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.order

class OrderItemsEntity extends AbSqlBean {
    static jinterfaces := " OrderItemsEntityInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_tableName := JNull

    initFields_OrderItemsEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_tableName := "orderitems"
    }
    jinit_OrderItemsEntity_0() {
        this.jinit_AbSqlBean_1(HistoryDbInitInfo().jinit_HistoryDbInitInfo_0())
        this.initFields_OrderItemsEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_2(l_userName, l_order) {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        try {
            l_basket := l_order.getBasket_0()
            l_items := l_basket.getIds_0()
            l_ZERO_STRING := TableDataFactory.getInstance_0().f_ZERO_STRING
            l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
            l_inventoryEntity := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            l_itemsArray := l_items.toArray_0()
            l_itemsSize := l_itemsArray.Length
            l_i := 0
            jforN79459 := true
            while ((jforN79459 ? (jforN79459 := false, true) : (l_i++, true)) && ((l_i < l_itemsSize))) {
                l_item := l_itemsArray[l_i + 1]
                l_itemInterface := l_inventoryEntity.getItem_1(l_item)
                l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
                l_vector.add_1(OrderItemIdGenerator().jinit_OrderItemIdGenerator_0().getNext_0())
                l_vector.add_1(l_order.getId_0())
                l_vector.add_1(TableDataFactory.getInstance_0().f_INTEGER_MAX_VALUE_STRING)
                l_vector.add_1(l_userName)
                l_vector.add_1(l_order.getStoreName_0())
                l_vector.add_1(l_itemInterface.getId_0())
                l_vector.add_1(l_basket.getNumberOf_1(l_item).toString_0())
                l_vector.add_1(l_itemInterface.getNewOrUsed_0())
                l_vector.add_1(l_itemInterface.getSummary_0())
                l_vector.add_1(l_itemInterface.getDistributor_0())
                l_vector.add_1(l_itemInterface.getIdUsedByDistributor_0())
                l_vector.add_1(l_itemInterface.getProducedBy_0())
                l_vector.add_1(l_itemInterface.getProductionDate_0())
                l_vector.add_1(l_itemInterface.getStartProductionDate_0())
                l_vector.add_1(l_itemInterface.getDescription_0())
                l_vector.add_1(l_itemInterface.getKeywords_0())
                l_vector.add_1(l_itemInterface.getCategory_0())
                l_vector.add_1(l_itemInterface.getType_0())
                l_vector.add_1(l_itemInterface.getSmallImage_0())
                l_vector.add_1(l_itemInterface.getMediumImage_0())
                l_vector.add_1(l_itemInterface.getLargeImage_0())
                l_vector.add_1(l_itemInterface.getWeight_0())
                l_vector.add_1(l_itemInterface.getPrice_0().toString_0())
                l_vector.add_1(l_itemInterface.getComment_0())
                l_vector.add_1(l_itemInterface.getCustoms_0())
                l_vector.add_1(l_itemInterface.getDownloads_0())
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_EMPTY_STRING)
                l_vector.add_1(l_ZERO_STRING)
                l_vector.add_1(l_ZERO_STRING)
                l_vector.add_1(l_ZERO_STRING)
                l_vector.add_1(l_ZERO_STRING)
                this.insert_1(l_vector)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(("Command Success Added: " . JR.str(l_items.size_0())), this, this.f_INSERT)
            }
        } catch Any as jcaughtN79107e {
            jcaughtN79107 := JR.caught(jcaughtN79107e)
            if (JR.instanceOf(jcaughtN79107, "Exception")) {
                l_e := jcaughtN79107
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(("Command Failed: " . l_vector.toString_0()), this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN79107
            }
        }
    }
    setStatus_3(l_orderId, l_groupId, l_status) {
        try {
            l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_updateHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereHashMap.put_2(OrderData.f_ID, l_orderId)
            l_whereHashMap.put_2(ShippingMethodData.f_GROUP, l_groupId)
            l_updateHashMap.put_2(OrderHistoryData.f_STATUS, l_status)
            super.updateWhere_2(l_whereHashMap, l_updateHashMap)
        } catch Any as jcaughtN81634e {
            jcaughtN81634 := JR.caught(jcaughtN81634e)
            if (JR.instanceOf(jcaughtN81634, "Exception")) {
                l_e := jcaughtN81634
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "setStatus", l_e)
            }
            } else {
                throw jcaughtN81634
            }
        }
    }
    isEverythingShipped_1(l_orderId) {
        try {
            l_itemStatusVector := super.getColumnWhere_3(OrderHistoryData.f_STATUS, OrderData.f_ID, l_orderId)
            l_size := l_itemStatusVector.size_0()
            l_index := 0
            jforN82301 := true
            while ((jforN82301 ? (jforN82301 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_status := l_itemStatusVector.get_1(l_index)
                if ((l_status.compareTo_1(OrderHistoryData.f_SHIPPED) != 0)) {
                    return false
                }
            }
            return true
        } catch Any as jcaughtN82159e {
            jcaughtN82159 := JR.caught(jcaughtN82159e)
            if (JR.instanceOf(jcaughtN82159, "Exception")) {
                l_e := jcaughtN82159
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "isEverythingShipped", l_e)
            }
            return false
            } else {
                throw jcaughtN82159
            }
        }
    }
    getBasketReview_1(l_orderId) {
        try {
            l_basketReview := BasketReview().jinit_BasketReview_0()
            l_keyValues := StdUtil.getInstance_0().createHashMap_0()
            l_keyValues.put_2(OrderData.f_ID, l_orderId)
            l_items := super.getRows_1(l_keyValues)
            l_entryData := EntryData.getInstance_0()
            if (((l_items != JNull) && (l_items.size_0() > 0))) {
                l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
                l_itemsArray := l_items.toArray_0()
                l_itemsSize := l_itemsArray.Length
                l_i := 0
                jforN83173 := true
                while ((jforN83173 ? (jforN83173 := false, true) : (l_i++, true)) && ((l_i < l_itemsSize))) {
                    l_itemHashMap := l_itemsArray[l_i + 1]
                    l_itemHashMap.put_2(this.f_basicItemData.f_INBASKETS, l_EMPTY_STRING)
                    l_itemHashMap.put_2(l_entryData.f_ENABLE, l_EMPTY_STRING)
                    l_itemHashMap.put_2(l_entryData.f_TIMECREATED, l_EMPTY_STRING)
                    l_itemHashMap.put_2(l_entryData.f_LASTMODIFIED, l_EMPTY_STRING)
                    l_itemHashMap.put_2(this.f_basicItemData.f_GROUPS, l_EMPTY_STRING)
                    l_itemHashMap.put_2(this.f_basicItemData.f_OPTIONS, l_EMPTY_STRING)
                    l_itemHashMap.put_2(this.f_basicItemData.f_PERMISSIONS, l_EMPTY_STRING)
                    l_itemHashMap.put_2(this.f_basicItemData.f_SPECIALS, l_EMPTY_STRING)
                    l_item := Item().jinit_Item_1(l_itemHashMap)
                    l_basketReview.addItem_1(l_item)
                }
                return l_basketReview
            } else {
                return JNull
            }
        } catch Any as jcaughtN82723e {
            jcaughtN82723 := JR.caught(jcaughtN82723e)
            if (JR.instanceOf(jcaughtN82723, "Exception")) {
                l_e := jcaughtN82723
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "getBasketReview", l_e)
            }
            return JNull
            } else {
                throw jcaughtN82723
            }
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
        l_stringBuffer.append_1(ShippingMethodData.f_GROUP)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(UserData.f_USERNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(StoreFrontData.getInstance_0().f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_ID)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_NUMBER)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_NEWORUSED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_SUMMARY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_DISTRIBUTOR)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_IDUSEDBYDISTRIBUTOR)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PRODUCEDBY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PRODUCTIONDATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_STARTPRODUCTIONDATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_DESCRIPTION)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_KEYWORDS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_CATEGORY)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_TYPE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_SMALLIMAGE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_MEDIUMIMAGE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_LARGEIMAGE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_WEIGHT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_PRICE)
        l_stringBuffer.append_1(" VARCHAR(20) NOT NULL,")
        l_stringBuffer.append_1(this.f_basicItemData.f_COMMENT)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_CUSTOMS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_basicItemData.f_DOWNLOADS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(ShippingMethodData.f_COST)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_TAX)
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
        l_stringBuffer.append_1(l_entryData.f_SPECIAL)
        l_stringBuffer.append_1(" VARCHAR(255) ,")
        l_stringBuffer.append_1(OrderHistoryData.f_STATUS)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_CANCELINFO)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_CANCELTYPE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_SHIPPEDDATE)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
        l_stringBuffer.append_1(OrderHistoryData.f_ORDERDATE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(OrderHistoryData.f_TRANSDATE)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
        l_stringBuffer.append_1(OrderHistoryData.f_CANCELDATE)
        l_stringBuffer.append_1(" BIGINT(19) UNSIGNED ,")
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
    insert_1(l_values) {
        super.insert_1(l_values)
    }
}


