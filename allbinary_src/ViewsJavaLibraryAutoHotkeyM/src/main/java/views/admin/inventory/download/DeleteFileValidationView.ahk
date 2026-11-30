; Generated Code Do Not Modify
; package views.admin.inventory.download

class DeleteFileValidationView extends DownloadableInventoryItemView {
    static jinterfaces := " ValidationComponentInterface "
    f_downloadItemId := JNull

    initFields_DeleteFileValidationView() {
    }
    jinit_DeleteFileValidationView_1(l_transformInfoInterface) {
        this.jinit_DownloadableInventoryItemView_2(l_transformInfoInterface, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.initFields_DeleteFileValidationView()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        l_hashMap := RequestParams().jinit_RequestParams_1(this.f_request).toHashMap_0()
        if ((l_hashMap == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Request Params Found"))
        }
        this.f_id := l_hashMap.get_1(this.f_basicItemData.f_ID)
        this.f_downloadItemId := l_hashMap.get_1(DownloadItemData.f_ID)
    }
    isValid_0() {
        try {
            if (((this.f_id == JNull) || (!StringValidationUtil.getInstance_0().isNumber_1(this.f_id)))) {
                return false
            }
            l_inventoryEntity := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            this.f_itemInterface := l_inventoryEntity.getItem_1(this.f_id)
            if ((this.f_itemInterface == JNull)) {
                return false
            }
            l_downloadItemsEntity := DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0()
            l_vector := l_downloadItemsEntity.getForItem_2(this.f_id, this.f_downloadItemId)
            if ((l_vector.size_0() != 1)) {
                return false
            }
            return true
        } catch Any as jcaughtN74321e {
            jcaughtN74321 := JR.caught(jcaughtN74321e)
            if (JR.instanceOf(jcaughtN74321, "Exception")) {
                l_e := jcaughtN74321
            return false
            } else {
                throw jcaughtN74321
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if (((this.f_id == JNull) || (!StringValidationUtil.getInstance_0().isNumber_1(this.f_id)))) {
                l_stringBuffer.append_1("Id is not valid.<br />")
            }
            if ((InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_id) == JNull)) {
                l_stringBuffer.append_1("Item does not exist.<br />")
            }
            l_downloadItemsEntity := DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0()
            l_vector := l_downloadItemsEntity.getForItem_2(this.f_id, this.f_downloadItemId)
            if ((l_vector.size_0() == 0)) {
                l_stringBuffer.append_1("DownloadItem does not exist.<br />")
            }
            if ((l_vector.size_0() > 1)) {
                l_stringBuffer.append_1("To Many DownloadItems exist.<br />")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN74951e {
            jcaughtN74951 := JR.caught(jcaughtN74951e)
            if (JR.instanceOf(jcaughtN74951, "Exception")) {
                l_e := jcaughtN74951
            return "Unkown Validation Error.<br />"
            } else {
                throw jcaughtN74951
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


