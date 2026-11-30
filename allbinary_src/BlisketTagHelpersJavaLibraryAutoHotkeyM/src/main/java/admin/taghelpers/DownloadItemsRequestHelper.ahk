; Generated Code Do Not Modify
; package admin.taghelpers

class DownloadItemsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_downloadableItem := JNull

    initFields_DownloadItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DownloadItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_DownloadItemsRequestHelper()
        l_inventoryTag := l_hashMap.get_1(AbTagData.f_PARENT)
        l_inventoryItemViewParentTagHelper := InventoryItemViewParentTagHelper.getInstance_0()
        l_downloadableInventoryItemView := l_inventoryItemViewParentTagHelper.getDownloadableInventoryItemView_1(l_inventoryTag)
        this.f_downloadableItem := l_downloadableInventoryItemView.getDownloadableItem_0()
        return this
    }
    insert_0() {
        try {
            l_vector := this.f_downloadableItem.toVector_0()
            DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().insert_1(l_vector)
            l_success := (("Successfully inserted " . this.f_downloadableItem.getId_0()) . " into downloaditems table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN71839e {
            jcaughtN71839 := JR.caught(jcaughtN71839e)
            if (JR.instanceOf(jcaughtN71839, "Exception")) {
                l_e := jcaughtN71839
            l_error := (("Failed to insert " . this.f_downloadableItem.getId_0()) . " into downloaditems table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "inserts()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71839
            }
        }
    }
    delete_0() {
        try {
            DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().delete_1(this.f_downloadableItem.getId_0())
            l_success := "Successfully deleted"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN72382e {
            jcaughtN72382 := JR.caught(jcaughtN72382e)
            if (JR.instanceOf(jcaughtN72382, "Exception")) {
                l_e := jcaughtN72382
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72382
            }
        }
    }
    update_0() {
        try {
            l_success := "Update Successful"
            l_values := this.f_downloadableItem.toHashMap_0()
            DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().update_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(((this.f_downloadableItem.getId_0() . CommonSeps.getInstance_0().f_SPACE) . l_success), this, "update()")
            }
            return l_success
        } catch Any as jcaughtN72824e {
            jcaughtN72824 := JR.caught(jcaughtN72824e)
            if (JR.instanceOf(jcaughtN72824, "Exception")) {
                l_e := jcaughtN72824
            l_error := ("Failed to update: " . this.f_downloadableItem.getId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72824
            }
        }
    }
}


