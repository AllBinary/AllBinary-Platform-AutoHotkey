; Generated Code Do Not Modify
; package views.admin.inventory

class UpdateFileValidationView extends InventoryItemView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    static f_UPDATEPRODUCT := JNull

    static __New() {
        if (this.Prototype.__Class != "UpdateFileValidationView")
            return
        UpdateFileValidationView.f_UPDATEPRODUCT := CommonStrings.getInstance_0().f_UPDATE
    }

    initFields_UpdateFileValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UpdateFileValidationView_1(l_transformInfoInterface) {
        this.jinit_InventoryItemView_1(l_transformInfoInterface)
        this.initFields_UpdateFileValidationView()
        return this
    }
    isValid_0() {
        try {
            l_command := this.getRequestHashMap_0().get_1(GLOBALS2.f_ADMINCOMMAND)
            if (((l_command == JNull) || (l_command.compareTo_1(UpdateFileValidationView.f_UPDATEPRODUCT) != 0))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("Invalid AdminCommand=" . l_command), this, this.f_commonStrings.f_IS_VALID)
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
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
            l_stringBuffer.append_1(l_storeFrontInterface.getCurrentHostNamePath_0())
            l_stringBuffer.append_1(this.f_itemInterface.getCategory_0())
            l_fullCategory := l_stringBuffer.toString_0()
            l_categoryFile := AbFile.createAbFile_1(l_fullCategory)
            if ((!l_categoryFile.isDirectory_0())) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("Category Does Not Exist: " . l_fullCategory), this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            l_inventoryEntity := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            if ((l_inventoryEntity.getItem_1(this.f_itemInterface.getId_0()) == JNull)) {
                return false
            }
            l_anyType := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_IMAGE)
            if (HttpFileUploadUtil.getInstance_0().isValid_1(l_anyType)) {
                l_fileItem := l_anyType
                l_size := l_fileItem.getSize_0()
                l_fileName := l_fileItem.getName_0()
                HttpFileUploadUtil.log_1(l_fileItem)
                if ((JR.eq(this.isValid_2(l_fileName, l_size), false))) {
                    return false
                }
            }
            return true
        } catch Any as jcaughtN77575e {
            jcaughtN77575 := JR.caught(jcaughtN77575e)
            if (JR.instanceOf(jcaughtN77575, "Exception")) {
                l_e := jcaughtN77575
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.put_4("Exception in validation", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN77575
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
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_command := this.getRequestHashMap_0().get_1(GLOBALS2.f_ADMINCOMMAND)
        if (((l_command == JNull) || (l_command.compareTo_1(UpdateFileValidationView.f_UPDATEPRODUCT) != 0))) {
            return CommonSeps.getInstance_0().f_SPACE
        }
        l_stringBuffer.append_1(BasicItemValidation().jinit_BasicItemValidation_1(this.f_itemInterface).validationInfo_0())
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0())
        l_fullCategory := ((JR.str(URLGLOBALS.getWebappPath_0()) . l_storeFrontInterface.getCurrentHostNamePath_0()) . this.f_itemInterface.getCategory_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Category: " . l_fullCategory), this, "validationInfo()")
        }
        try {
            if ((InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_itemInterface.getId_0()) == JNull)) {
                l_stringBuffer.append_1("Item does not exist.<br>")
            }
        } catch Any as jcaughtN79949e {
            jcaughtN79949 := JR.caught(jcaughtN79949e)
            if (JR.instanceOf(jcaughtN79949, "MoneyException")) {
                l_e := jcaughtN79949
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Existing Item With MoneyException", this, "validationInfo()")
            }
            } else {
                throw jcaughtN79949
            }
        }
        l_anyType := this.getRequestHashMap_0().get_1(this.f_basicItemData.f_IMAGE)
        if (HttpFileUploadUtil.getInstance_0().isValid_1(l_anyType)) {
            l_fileItem := l_anyType
            l_size := l_fileItem.getSize_0()
            l_fileName := l_fileItem.getName_0()
            l_fileItemFieldName := l_fileItem.getFieldName_0()
            this.validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size)
        }
        return l_stringBuffer.toString_0()
    }
    isValid_2(l_fileName, l_size) {
        l_fileData := FileData.getInstance_0()
        if ((l_size > l_fileData.f_MINIMAGEFILESIZE)) {
            if ((l_size < l_fileData.f_MAXIMAGEFILESIZE)) {
                if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_fileName, l_fileData.f_MINLEN, l_fileData.f_MAXLEN))) {
                    return false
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
                        l_stringBuffer.append_1("and <")
                        l_stringBuffer.appendint_1(l_fileData.f_MAXLEN)
                        l_stringBuffer.append_1("<br />")
                    }
                } else {
                    l_stringBuffer.append_1("Image File Is Not The Right Size. ")
                    l_stringBuffer.appendint_1(l_fileData.f_MINIMAGEFILESIZE)
                    l_stringBuffer.append_1("< > ")
                    l_stringBuffer.appendint_1(l_fileData.f_MAXIMAGEFILESIZE)
                    l_stringBuffer.append_1("<br />")
                }
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


