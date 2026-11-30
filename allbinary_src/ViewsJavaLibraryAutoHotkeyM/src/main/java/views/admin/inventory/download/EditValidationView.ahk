; Generated Code Do Not Modify
; package views.admin.inventory.download

class EditValidationView extends DownloadableInventoryItemView {
    static jinterfaces := " ValidationComponentInterface "
    f_downloadItemId := JNull

    initFields_EditValidationView() {
    }
    jinit_EditValidationView_1(l_transformInfoInterface) {
        this.jinit_DownloadableInventoryItemView_2(l_transformInfoInterface, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.initFields_EditValidationView()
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
        if (((this.f_id == JNull) || (!StringValidationUtil.getInstance_0().isNumber_1(this.f_id)))) {
            return false
        }
        this.f_itemInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_id)
        if ((this.f_itemInterface == JNull)) {
            return false
        }
        l_downloadable := JInteger.parseInt_1(this.f_itemInterface.getDownloads_0())
        if ((l_downloadable != 0)) {
            l_downloadItemsEntity := DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0()
            l_vector := l_downloadItemsEntity.getForItem_2(this.f_id, this.f_downloadItemId)
            if ((l_vector.size_0() != 1)) {
                return false
            }
            this.f_downloadableItem := l_vector.get_1(0)
        } else {
            return false
        }
        return true
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if (((this.f_id == JNull) || (!StringValidationUtil.getInstance_0().isNumber_1(this.f_id)))) {
            l_stringBuffer.append_1("Id is not valid.<br />")
        }
        if ((InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_id) == JNull)) {
            l_stringBuffer.append_1("Item does not exist.<br />")
        }
        l_downloadable := JInteger.parseInt_1(this.f_itemInterface.getDownloads_0())
        if ((l_downloadable != 0)) {
            if ((this.f_downloadableItem == JNull)) {
                l_stringBuffer.append_1("DownloadableItem does not exist for item.<br />")
            }
        } else {
            l_stringBuffer.append_1("Item should not have DownloadableItem.<br />")
        }
        return l_stringBuffer.toString_0()
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


