; Generated Code Do Not Modify
; package views.admin.inventory.download

class AddFileValidationView extends DownloadableInventoryItemView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    static f_ADDPRODUCT := "Finish"
    static f_ADDANOTHERDOWNLOADABLE := "Add Another"

    initFields_AddFileValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_AddFileValidationView_1(l_transformInfoInterface) {
        this.jinit_DownloadableInventoryItemView_1(l_transformInfoInterface)
        this.initFields_AddFileValidationView()
        return this
    }
    isValid_0() {
        try {
            l_command := this.getRequestHashMap_0().get_1(GLOBALS2.f_ADMINCOMMAND)
            if ((StringValidationUtil.getInstance_0().isEmpty_1(l_command) || (((l_command.compareTo_1(AddFileValidationView.f_ADDPRODUCT) != 0) && (l_command.compareTo_1(AddFileValidationView.f_ADDANOTHERDOWNLOADABLE) != 0))))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("Invalid AdminCommand=" . l_command), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            try {
                l_inventoryEntity := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
                this.f_itemInterface := l_inventoryEntity.getItem_1(this.f_id)
            } catch Any as jcaughtN78475e {
                jcaughtN78475 := JR.caught(jcaughtN78475e)
                if (JR.instanceOf(jcaughtN78475, "MoneyException")) {
                    l_e := jcaughtN78475
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.put_4("Existing Item With MoneyException", this, this.f_commonStrings.f_IS_VALID, l_e)
                }
                } else {
                    throw jcaughtN78475
                }
            }
            if ((this.f_itemInterface == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Item Does Not Exist", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            if ((JR.eq(BasicItemValidation().jinit_BasicItemValidation_1(this.f_itemInterface).isValid_0(), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("BasicItem is not valid", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
            l_fullCategory := StringMaker().jinit_StringMaker_0().append_1(URLGLOBALS.getWebappPath_0()).append_1(l_storeFrontInterface.getCurrentHostNamePath_0()).append_1(this.f_itemInterface.getCategory_0()).toString_0()
            l_categoryFile := AbFile.createAbFile_1(l_fullCategory)
            if ((!l_categoryFile.isDirectory_0())) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("Category Does Not Exist: " . l_fullCategory), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            l_downloadableFileObject := this.getRequestHashMap_0().get_1(DownloadItemData.f_FILE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_downloadableFileObject)) {
                l_fileItem := l_downloadableFileObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                HttpFileUploadUtil.log_1(l_fileItem)
                if ((JR.eq(this.isValid_2(l_fileName, l_size), false))) {
                    return false
                } else {
                    this.processFile_1(l_fileItem)
                    this.getRequestHashMap_0().put_2(DownloadItemData.f_SIZE, Long.toString_1(l_size))
                }
            } else {
                this.getRequestHashMap_0().remove_1(DownloadItemData.f_FILE)
            }
            l_licenseFileObject := this.getRequestHashMap_0().get_1(DownloadItemData.f_LICENSE_FILE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_licenseFileObject)) {
                l_fileItem := l_licenseFileObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                HttpFileUploadUtil.log_1(l_fileItem)
                if ((JR.eq(this.isValid_2(l_fileName, l_size), false))) {
                } else {
                    this.processFile_1(l_fileItem)
                }
            } else {
                this.getRequestHashMap_0().remove_1(DownloadItemData.f_LICENSE_FILE)
            }
            l_extraFilesObject := this.getRequestHashMap_0().get_1(DownloadItemData.f_EXTRA_FILES)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_extraFilesObject)) {
                l_fileItem := l_extraFilesObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                HttpFileUploadUtil.log_1(l_fileItem)
                if ((JR.eq(this.isValid_2(l_fileName, l_size), false))) {
                } else {
                    this.processFile_1(l_fileItem)
                    this.unzip_1(l_fileItem)
                }
            } else {
                this.getRequestHashMap_0().remove_1(DownloadItemData.f_EXTRA_FILES)
            }
            l_hashMap := this.getRequestHashMap_0()
            l_hashMap.put_2(this.f_basicItemData.f_ID, this.f_itemInterface.getId_0())
            l_licenseObject := l_hashMap.get_1(DownloadItemData.f_LICENSE_FILE)
            if ((l_licenseObject != JNull)) {
                l_hashMap.put_2(DownloadItemData.f_LICENSE_FILE, (l_licenseObject).getName_0())
            } else {
                l_hashMap.put_2(DownloadItemData.f_LICENSE_FILE, StringUtil.getInstance_0().f_EMPTY_STRING)
            }
            l_fileObject := l_hashMap.get_1(DownloadItemData.f_FILE)
            if ((l_fileObject != JNull)) {
                l_hashMap.put_2(DownloadItemData.f_FILE, (l_fileObject).getName_0())
            } else {
                l_hashMap.put_2(DownloadItemData.f_FILE, StringUtil.getInstance_0().f_EMPTY_STRING)
            }
            this.f_downloadableItem := DownloadableItem().jinit_DownloadableItem_1(l_hashMap)
            l_downloadableItemValidation := DownloadableItemValidation().jinit_DownloadableItemValidation_1(this.f_downloadableItem)
            if ((JR.eq(l_downloadableItemValidation.isValid_0(), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("DownloadableItem is not valid", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            return true
        } catch Any as jcaughtN78103e {
            jcaughtN78103 := JR.caught(jcaughtN78103e)
            if (JR.instanceOf(jcaughtN78103, "Exception")) {
                l_e := jcaughtN78103
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Exception in validation", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN78103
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
            l_command := this.getRequestHashMap_0().get_1(GLOBALS2.f_ADMINCOMMAND)
            if ((StringValidationUtil.getInstance_0().isEmpty_1(l_command) || (((l_command.compareTo_1(AddFileValidationView.f_ADDPRODUCT) != 0) && (l_command.compareTo_1(AddFileValidationView.f_ADDANOTHERDOWNLOADABLE) != 0))))) {
                return StringUtil.getInstance_0().f_EMPTY_STRING
            }
            if ((this.f_itemInterface == JNull)) {
                l_ITEM_NOT_FOUND := "Item Does Not Exist"
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(l_ITEM_NOT_FOUND, this, "validationInfo()")
                }
                return l_ITEM_NOT_FOUND
            }
            l_basicItemValidation := BasicItemValidation().jinit_BasicItemValidation_1(this.f_itemInterface)
            if ((JR.eq(l_basicItemValidation.isValid_0(), false))) {
                l_stringBuffer.append_1(l_basicItemValidation.validationInfo_0())
                l_stringBuffer.append_1("<br/>")
            }
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
            l_fullCategory := StringMaker().jinit_StringMaker_0().append_1(URLGLOBALS.getWebappPath_0()).append_1(l_storeFrontInterface.getCurrentHostNamePath_0()).append_1(this.f_itemInterface.getCategory_0()).toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Category: " . l_fullCategory), this, "validationInfo()")
            }
            l_categoryFile := AbFile.createAbFile_1(l_fullCategory)
            if ((!l_categoryFile.isDirectory_0())) {
                l_stringBuffer.append_1("Category ")
                l_stringBuffer.append_1(this.f_itemInterface.getCategory_0())
                l_stringBuffer.append_1(" does not exist.")
                l_stringBuffer.append_1("<br />")
            }
            l_downloadableFileObject := this.getRequestHashMap_0().get_1(DownloadItemData.f_FILE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_downloadableFileObject)) {
                l_fileItem := l_downloadableFileObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                this.validationInfo_3(l_stringBuffer, l_fileName, l_size)
            } else {
                l_stringBuffer.append_1("Download File Missing")
                l_stringBuffer.append_1("<br/>")
            }
            l_licenseFileObject := this.getRequestHashMap_0().get_1(DownloadItemData.f_LICENSE_FILE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_licenseFileObject)) {
                l_fileItem := l_licenseFileObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                this.validationInfo_3(l_stringBuffer, l_fileName, l_size)
            } else {
            }
            l_extraFilesObject := this.getRequestHashMap_0().get_1(DownloadItemData.f_EXTRA_FILES)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_extraFilesObject)) {
                l_fileItem := l_extraFilesObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                this.validationInfo_3(l_stringBuffer, l_fileName, l_size)
            } else {
            }
            if ((this.f_downloadableItem != JNull)) {
                l_downloadableItemValidation := DownloadableItemValidation().jinit_DownloadableItemValidation_1(this.f_downloadableItem)
                if ((JR.eq(l_downloadableItemValidation.isValid_0(), false))) {
                    l_log := l_downloadableItemValidation.validationInfo_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        this.f_logUtil.putF_3(l_log, this, this.f_commonStrings.f_IS_VALID)
                    }
                    l_stringBuffer.append_1(l_log)
                    l_stringBuffer.append_1("<br/>")
                }
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN82054e {
            jcaughtN82054 := JR.caught(jcaughtN82054e)
            if (JR.instanceOf(jcaughtN82054, "Exception")) {
                l_e := jcaughtN82054
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN82054
            }
        }
    }
    isValid_2(l_fileName, l_size) {
        l_fileData := FileData.getInstance_0()
        if ((l_size > l_fileData.f_MINDOWNLOADABLEFILESIZE)) {
            if ((l_size < l_fileData.f_MAXDOWNLOADABLEFILESIZE)) {
                if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_fileName, l_fileData.f_MINLEN, l_fileData.f_MAXLEN))) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("File name is not valid: ")
                        l_stringBuffer.append_1(l_fileName)
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                    }
                    return false
                } else {
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("File Size To Large: ")
                    l_stringBuffer.appendlong_1(l_size)
                    l_stringBuffer.append_1(">")
                    l_stringBuffer.appendint_1(l_fileData.f_MAXDOWNLOADABLEFILESIZE)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("File Size To Small: ")
                l_stringBuffer.appendlong_1(l_size)
                l_stringBuffer.append_1(">")
                l_stringBuffer.appendint_1(l_fileData.f_MINDOWNLOADABLEFILESIZE)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
            }
            return false
        }
        return true
    }
    validationInfo_3(l_stringBuffer, l_fileName, l_size) {
        l_fileData := FileData.getInstance_0()
        if ((l_size > l_fileData.f_MINDOWNLOADABLEFILESIZE)) {
            if ((l_size < l_fileData.f_MAXDOWNLOADABLEFILESIZE)) {
                if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_fileName, l_fileData.f_MINLEN, l_fileData.f_MAXLEN))) {
                    l_stringBuffer.append_1("File Name must be more than ")
                    l_stringBuffer.appendint_1(l_fileData.f_MINLEN)
                    l_stringBuffer.append_1(" and less than ")
                    l_stringBuffer.appendint_1(l_fileData.f_MAXLEN)
                    l_stringBuffer.append_1(" characters in length: ")
                    l_stringBuffer.append_1(l_fileName)
                    l_stringBuffer.append_1("<br/>")
                } else {
                }
            } else {
                l_stringBuffer.append_1("File Is Not The Right Size. ")
                l_stringBuffer.appendint_1(l_fileData.f_MINDOWNLOADABLEFILESIZE)
                l_stringBuffer.append_1("< >")
                l_stringBuffer.appendint_1(l_fileData.f_MAXDOWNLOADABLEFILESIZE)
                l_stringBuffer.append_1("<br/>")
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


