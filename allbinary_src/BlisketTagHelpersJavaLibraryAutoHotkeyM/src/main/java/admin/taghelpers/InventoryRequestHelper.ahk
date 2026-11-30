; Generated Code Do Not Modify
; package admin.taghelpers

class InventoryRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_itemInterface := JNull

    initFields_InventoryRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_InventoryRequestHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_InventoryRequestHelper()
        l_inventoryTag := l_propertiesHashMap.get_1(AbTagData.f_PARENT)
        l_itemView := InventoryItemViewParentTagHelper.getInstance_0().getInventoryItemView_1(l_inventoryTag)
        this.f_itemInterface := l_itemView.getItemInterface_0()
        return this
    }
    insert_0() {
        try {
            l_dataMappingInterface := this.getItemInterface_0()
            l_values := l_dataMappingInterface.toVector_0()
            InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().insert_1(l_values)
            l_success := "Successfully Added Product"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN71948e {
            jcaughtN71948 := JR.caught(jcaughtN71948e)
            if (JR.instanceOf(jcaughtN71948, "Exception")) {
                l_e := jcaughtN71948
            l_error := "Failed to add item to Inventory"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71948
            }
        }
    }
    delete_0() {
        try {
            l_dataMappingInterface := this.getItemInterface_0()
            l_id := l_dataMappingInterface.getKey_0()
            InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().deleteWhere_2(this.f_basicItemData.f_ID, l_id)
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Successfully Removed the item with ")
            l_stringBuffer.append_1(this.f_basicItemData.f_ID)
            l_stringBuffer.append_1("=")
            l_stringBuffer.append_1(l_id)
            l_stringBuffer.append_1(" from to the Inventory table")
            l_success := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_tagStrings.f_DO_START_TAG)
            }
            return l_success
        } catch Any as jcaughtN72483e {
            jcaughtN72483 := JR.caught(jcaughtN72483e)
            if (JR.instanceOf(jcaughtN72483, "Exception")) {
                l_e := jcaughtN72483
            l_error := "Failed to remove item with from Inventory"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_tagStrings.f_DO_START_TAG, l_e)
            }
            return l_error
            } else {
                throw jcaughtN72483
            }
        }
    }
    update_0() {
        try {
            this.delete_0()
            this.insert_0()
            l_success := "Item Successfully Updated"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN73261e {
            jcaughtN73261 := JR.caught(jcaughtN73261e)
            if (JR.instanceOf(jcaughtN73261, "Exception")) {
                l_e := jcaughtN73261
            l_error := "Failed To Update Item"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73261
            }
        }
    }
    getItemInterface_0() {
        return this.f_itemInterface
    }
}


