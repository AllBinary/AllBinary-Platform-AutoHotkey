; Generated Code Do Not Modify
; package views.admin.inventory

class InventoryItemView extends HttpStoreComponentView {
    static jinterfaces := " RequestMapInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_imageFileName := JNull
    f_mediaData := JNull
    f_itemInterface := JNull
    f_downloadableItemVector := JNull
    f_requestHashMap := JNull
    static f_TYPE_ID := 10

    initFields_InventoryItemView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_InventoryItemView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_InventoryItemView()
        this.f_request := this.getPageContext_0().getRequest_0()
        this.getFormData_0()
        return this
    }
    jinit_InventoryItemView_2(l_transformInfoInterface, l_empty) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_InventoryItemView()
        this.f_request := this.getPageContext_0().getRequest_0()
        return this
    }
    getTypeId_0() {
        return InventoryItemView.f_TYPE_ID
    }
    getFormData_0() {
        this.setRequestHashMap_1(MultipartRequestParams().jinit_MultipartRequestParams_1(this.f_request).toHashMap_0())
        l_imageFileItemObject := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_IMAGE)
        if (HttpFileUploadUtil.getInstance_0().isValid_1(l_imageFileItemObject)) {
            l_fileItem := l_imageFileItemObject
            if (((l_fileItem != JNull) && (l_fileItem.getSize_0() > 1))) {
                this.f_imageFileName := HttpRequestUtil.getInstance_0().generateFileName_1(l_fileItem.getName_0())
                l_pathData := AbPathData.getInstance_0()
                l_pathUtil := PathUtil.getInstance_0()
                this.f_mediaData := MediaData.get_1(l_pathData.getExtension_1(this.f_imageFileName))
                this.f_imageFileName := l_pathUtil.getWithoutExtension_1(this.f_imageFileName)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Uploaded File Data: ")
                    l_stringBuffer.append_1(this.f_imageFileName)
                    l_stringBuffer.append_1(" Extension: ")
                    l_stringBuffer.append_1(this.f_mediaData.getName_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "getFormData()")
                }
            }
        }
        this.f_itemInterface := BasicItem().jinit_BasicItem_1(this.getRequestHashMap_0())
    }
    addDomNodeInterfaces_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_downloadableItem := JNull
        l_size := this.f_downloadableItemVector.size_0()
        l_index := 0
        jforN76525 := true
        while ((jforN76525 ? (jforN76525 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_downloadableItem := this.f_downloadableItemVector.get_1(l_index)
            l_vector.add_1(DownloadableItemView().jinit_DownloadableItemView_1(l_downloadableItem))
        }
        this.addDomNodeInterface_1(BasicItemView().jinit_BasicItemView_2(this.f_itemInterface, l_vector))
    }
    getItemInterface_0() {
        return this.f_itemInterface
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN76828e {
            jcaughtN76828 := JR.caught(jcaughtN76828e)
            if (JR.instanceOf(jcaughtN76828, "Exception")) {
                l_e := jcaughtN76828
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN76828
            }
        }
    }
    processImageFiles_0() {
        l_set := this.getRequestHashMap_0().keySet_0()
        l_fieldNameArray := l_set.toArray_0()
        l_size := l_fieldNameArray.Length
        l_index := 0
        jforN77227 := true
        while ((jforN77227 ? (jforN77227 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_fieldName := l_fieldNameArray[l_index + 1]
            if ((l_fieldName.compareTo_1(this.f_basicItemData.f_IMAGE) == 0)) {
                l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
                l_inventoryUploadMediaUtil := InventoryUploadMediaUtil().jinit_InventoryUploadMediaUtil_2(l_storeFrontInterface, this.f_itemInterface)
                l_fileItem := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_IMAGE)
                this.f_itemInterface := l_inventoryUploadMediaUtil.saveFiles_3(l_fileItem.get_0(), this.f_imageFileName, this.f_mediaData)
            }
        }
    }
    setRequestHashMap_1(l_requestHashMap) {
        this.f_requestHashMap := l_requestHashMap
    }
    getRequestHashMap_0() {
        return this.f_requestHashMap
    }
}


