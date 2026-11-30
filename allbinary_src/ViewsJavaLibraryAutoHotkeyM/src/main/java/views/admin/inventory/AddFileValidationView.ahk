; Generated Code Do Not Modify
; package views.admin.inventory

class AddFileValidationView extends InventoryItemView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_basicItemData := JNull
    static f_ADDPRODUCT := "Add Product"
    static f_NEXTSTEP := JNull

    static __New() {
        if (this.Prototype.__Class != "AddFileValidationView")
            return
        AddFileValidationView.f_NEXTSTEP := (CommonLabels.getInstance_0().f_NEXT . " Step")
    }

    initFields_AddFileValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_AddFileValidationView_1(l_transformInfoInterface) {
        this.jinit_InventoryItemView_1(l_transformInfoInterface)
        this.initFields_AddFileValidationView()
        return this
    }
    isValid_0() {
        try {
            l_command := this.getRequestHashMap_0().get_1(GLOBALS2.f_ADMINCOMMAND)
            if ((StringValidationUtil.getInstance_0().isEmpty_1(l_command) || (((l_command.compareTo_1(AddFileValidationView.f_ADDPRODUCT) != 0) && (l_command.compareTo_1(AddFileValidationView.f_NEXTSTEP) != 0))))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Invalid AdminCommand: ")
                    l_stringBuffer.append_1(l_command)
                    l_stringBuffer.append_1(" must be: ")
                    l_stringBuffer.append_1(AddFileValidationView.f_ADDPRODUCT)
                    l_stringBuffer.append_1(" or ")
                    l_stringBuffer.append_1(AddFileValidationView.f_NEXTSTEP)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            l_basicItemValidation := BasicItemValidation().jinit_BasicItemValidation_1(this.f_itemInterface)
            if ((JR.eq(l_basicItemValidation.isValid_0(), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(l_basicItemValidation.validationInfo_0(), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
            this.f_itemInterface.setCategory_1((l_storeFrontInterface.getCategoryPath_0() . this.f_itemInterface.getCategory_0()))
            l_fullCategory := StringMaker().jinit_StringMaker_0().append_1(URLGLOBALS.getWebappPath_0()).append_1(l_storeFrontInterface.getCurrentHostNamePath_0()).append_1(this.f_itemInterface.getCategory_0()).toString_0()
            l_categoryFile := AbFile.createAbFile_1(l_fullCategory)
            if ((!l_categoryFile.isDirectory_0())) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("Category Does Not Exist: " . l_fullCategory), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            if ((InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_itemInterface.getId_0()) != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Item Already Exists", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            l_imageFileItemObject := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_IMAGE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_imageFileItemObject)) {
                l_fileItem := l_imageFileItemObject
                l_fileName := l_fileItem.getName_0()
                l_size := l_fileItem.getSize_0()
                HttpFileUploadUtil.log_1(l_fileItem)
                if ((JR.eq(this.isValid_2(l_fileName, l_size), false))) {
                    return false
                }
            }
            return true
        } catch Any as jcaughtN75554e {
            jcaughtN75554 := JR.caught(jcaughtN75554e)
            if (JR.instanceOf(jcaughtN75554, "Exception")) {
                l_e := jcaughtN75554
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Exception in validation", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN75554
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
            if ((StringValidationUtil.getInstance_0().isEmpty_1(l_command) || (((l_command.compareTo_1(AddFileValidationView.f_ADDPRODUCT) != 0) && (l_command.compareTo_1(AddFileValidationView.f_NEXTSTEP) != 0))))) {
                return StringUtil.getInstance_0().f_EMPTY_STRING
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
                l_stringBuffer.append_1(" does not exist.<br />")
            }
            try {
                if ((InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_itemInterface.getId_0()) != JNull)) {
                    l_stringBuffer.append_1("Id is already in use. Refresh the page for a valid id.<br/>")
                }
            } catch Any as jcaughtN78736e {
                jcaughtN78736 := JR.caught(jcaughtN78736e)
                if (JR.instanceOf(jcaughtN78736, "MoneyException")) {
                    l_e := jcaughtN78736
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Existing Item With MoneyException", this, "validationInfo()")
                }
                } else {
                    throw jcaughtN78736
                }
            }
            l_anyType := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_IMAGE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_anyType)) {
                l_fileItem := l_anyType
                l_fileName := l_fileItem.getName_0()
                l_fileItemFieldName := l_fileItem.getFieldName_0()
                l_size := l_fileItem.getSize_0()
                this.validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size)
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN77787e {
            jcaughtN77787 := JR.caught(jcaughtN77787e)
            if (JR.instanceOf(jcaughtN77787, "Exception")) {
                l_e := jcaughtN77787
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN77787
            }
        }
    }
    isValid_2(l_fileName, l_size) {
        l_fileData := FileData.getInstance_0()
        if ((l_size > l_fileData.f_MINIMAGEFILESIZE)) {
            if ((l_size < l_fileData.f_MAXIMAGEFILESIZE)) {
                if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_fileName, l_fileData.f_MINLEN, l_fileData.f_MAXLEN))) {
                    return false
                } else {
                    l_pathData := AbPathData.getInstance_0()
                    l_extension := l_pathData.getExtension_1(l_fileName)
                    l_uploadMedia := UploadMediaSingleton.getInstance_0()
                    if (((!l_uploadMedia.isWriterSupported_1(l_extension)) && (!l_uploadMedia.isReaderSupported_1(l_extension)))) {
                        return false
                    }
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("File Size To Large: ")
                    l_stringBuffer.appendlong_1(l_size)
                    l_stringBuffer.append_1(">")
                    l_stringBuffer.appendint_1(l_fileData.f_MAXIMAGEFILESIZE)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            this.processImageFiles_0()
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("File Size To Small: ")
                l_stringBuffer.appendlong_1(l_size)
                l_stringBuffer.append_1(">")
                l_stringBuffer.appendint_1(l_fileData.f_MINIMAGEFILESIZE)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
            }
            return false
        }
        return true
    }
    validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size) {
        l_fileData := FileData.getInstance_0()
        if ((l_size > l_fileData.f_MINIMAGEFILESIZE)) {
            if ((l_fileItemFieldName.compareTo_1(this.f_basicItemData.f_IMAGE) == 0)) {
                if ((l_size < l_fileData.f_MAXIMAGEFILESIZE)) {
                    if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_fileName, l_fileData.f_MINLEN, l_fileData.f_MAXLEN))) {
                        l_stringBuffer.append_1("FileName must be >")
                        l_stringBuffer.appendint_1(l_fileData.f_MINLEN)
                        l_stringBuffer.append_1(" and <")
                        l_stringBuffer.appendint_1(l_fileData.f_MAXLEN)
                        l_stringBuffer.append_1("<br/>")
                    } else {
                        l_pathData := AbPathData.getInstance_0()
                        l_extension := l_pathData.getExtension_1(l_fileName)
                        l_uploadMedia := UploadMediaSingleton.getInstance_0()
                        if (((!l_uploadMedia.isWriterSupported_1(l_extension)) && (!l_uploadMedia.isReaderSupported_1(l_extension)))) {
                            l_stringBuffer.append_1("Image type: ")
                            l_stringBuffer.append_1(l_extension)
                            l_stringBuffer.append_1(" not supported.<br />")
                        }
                    }
                } else {
                    l_stringBuffer.append_1("Image File Is To Large. ")
                    l_stringBuffer.appendint_1(l_fileData.f_MINIMAGEFILESIZE)
                    l_stringBuffer.append_1(" < > ")
                    l_stringBuffer.appendint_1(l_fileData.f_MAXIMAGEFILESIZE)
                    l_stringBuffer.append_1("<br/>")
                }
            }
        } else {
            l_stringBuffer.append_1("Image File Is To Small. ")
            l_stringBuffer.appendint_1(l_fileData.f_MINIMAGEFILESIZE)
            l_stringBuffer.append_1(" < > ")
            l_stringBuffer.appendint_1(l_fileData.f_MAXIMAGEFILESIZE)
            l_stringBuffer.append_1("<br/>")
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


