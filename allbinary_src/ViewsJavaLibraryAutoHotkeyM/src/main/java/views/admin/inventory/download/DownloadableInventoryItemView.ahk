; Generated Code Do Not Modify
; package views.admin.inventory.download

class DownloadableInventoryItemView extends HttpStoreComponentView {
    static jinterfaces := " RequestMapInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    f_request := JNull
    f_id := JNull
    f_itemInterface := JNull
    f_downloadableItem := JNull
    f_requestHashMap := JNull
    static f_TYPE_ID := 11

    initFields_DownloadableInventoryItemView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_DownloadableInventoryItemView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_DownloadableInventoryItemView()
        this.f_request := this.getPageContext_0().getRequest_0()
        this.getFormData_0()
        return this
    }
    jinit_DownloadableInventoryItemView_2(l_transformInfoInterface, l_empty) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_DownloadableInventoryItemView()
        this.f_request := this.getPageContext_0().getRequest_0()
        return this
    }
    getTypeId_0() {
        return DownloadableInventoryItemView.f_TYPE_ID
    }
    getFormData_0() {
        this.setRequestHashMap_1(MultipartRequestParams().jinit_MultipartRequestParams_1(this.f_request).toHashMap_0())
        this.f_id := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_ID)
    }
    addDomNodeInterfaces_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        if ((this.f_downloadableItem != JNull)) {
            l_vector.add_1(DownloadableItemView().jinit_DownloadableItemView_1(this.f_downloadableItem))
        }
        this.addDomNodeInterface_1(BasicItemView().jinit_BasicItemView_2(this.f_itemInterface, l_vector))
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN77163e {
            jcaughtN77163 := JR.caught(jcaughtN77163e)
            if (JR.instanceOf(jcaughtN77163, "Exception")) {
                l_e := jcaughtN77163
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN77163
            }
        }
    }
    processFile_1(l_fileItem) {
        l_fileName := l_fileItem.getName_0()
        l_fullPath := this.getItemFilePath_0()
        l_itemResourceFile := AbFile.createAbFile_1(l_fullPath)
        l_itemResourceFile.mkdir_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_fullPath)
        l_stringBuffer.append_1(l_fileName)
        this.f_logUtil.putF_3(("FileName: " . l_fileName), this, "processFile()")
        l_file := AbFile.createAbFile_1(l_stringBuffer.toString_0())
        this.f_logUtil.putF_3(l_file.getPath_0(), this, "processFiles()")
        l_file.createNewFile_0()
        l_byteArray := l_fileItem.get_0()
        FileUtil.getInstance_0().write_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_byteArray), l_file)
    }
    unzip_1(l_fileItem) {
        l_fileName := l_fileItem.getName_0()
        l_fullPath := this.getItemFilePath_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_fullPath)
        l_stringBuffer.append_1(l_fileName)
        this.f_logUtil.putF_3(("FileName: " . l_fileName), this, "unzip()")
        l_file := AbFile.createAbFile_1(l_stringBuffer.toString_0())
        this.f_logUtil.putF_3(l_file.getPath_0(), this, "unzip()")
        ZipFileUtil.getInstance_0().unzip_3(l_fullPath, l_file, l_fileName)
    }
    getItemFilePath_0() {
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
        l_filePathData := FilePathData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        l_stringBuffer.append_1(l_storeFrontInterface.getCurrentHostNamePath_0())
        l_stringBuffer.append_1(this.f_itemInterface.getCategory_0())
        l_stringBuffer.appendchar_1(l_filePathData.f_SEPARATORCHAR)
        l_stringBuffer.append_1(this.f_itemInterface.getId_0())
        l_stringBuffer.appendchar_1(l_filePathData.f_SEPARATORCHAR)
        l_stringBuffer.append_1(this.f_downloadableItem.getId_0())
        l_stringBuffer.appendchar_1(l_filePathData.f_SEPARATORCHAR)
        return l_stringBuffer.toString_0()
    }
    setRequestHashMap_1(l_requestHashMap) {
        this.f_requestHashMap := l_requestHashMap
    }
    getRequestHashMap_0() {
        return this.f_requestHashMap
    }
    getDownloadableItem_0() {
        return this.f_downloadableItem
    }
}


