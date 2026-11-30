; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item.download

class DownloadableItemValidation extends Validation {
    f_logUtil := JNull
    f_downloadableItem := JNull

    initFields_DownloadableItemValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DownloadableItemValidation_1(l_downloadableItem) {
        this.jinit_Validation_0()
        this.initFields_DownloadableItemValidation()
        this.f_downloadableItem := l_downloadableItem
        return this
    }
    isValid_0() {
        try {
            if ((((this.f_downloadableItem.getId_0() == JNull) || (this.f_downloadableItem.getId_0().length_0() < 1)) || (this.f_downloadableItem.getId_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if (((this.f_downloadableItem.getId_0() != JNull) && (!StringValidationUtil.getInstance_0().isNumber_1(this.f_downloadableItem.getId_0())))) {
                return false
            }
            if ((((this.f_downloadableItem.getSystem_0() == JNull) || (this.f_downloadableItem.getSystem_0().length_0() < 1)) || (this.f_downloadableItem.getSystem_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_downloadableItem.getPlatform_0() == JNull) || (this.f_downloadableItem.getPlatform_0().length_0() < 1)) || (this.f_downloadableItem.getPlatform_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_downloadableItem.getSpecialName_0() == JNull) || (this.f_downloadableItem.getSpecialName_0().length_0() < 0)) || (this.f_downloadableItem.getSpecialName_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_downloadableItem.getVersion_0() == JNull) || (this.f_downloadableItem.getVersion_0().length_0() < 1)) || (this.f_downloadableItem.getVersion_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_downloadableItem.getChanges_0() == JNull) || (this.f_downloadableItem.getChanges_0().length_0() < 1)) || (this.f_downloadableItem.getChanges_0().length_0() > AbSqlData.f_MAXBLOB))) {
                return false
            }
            if ((this.f_downloadableItem.getSize_0() == JNull)) {
                return false
            } else {
                l_size := this.f_downloadableItem.getSize_0().toString_0()
                if (((l_size.length_0() < 1) || (l_size.length_0() > AbSqlData.f_MAXNUM))) {
                    return false
                }
            }
            if ((this.f_downloadableItem.getValidTime_0() == JNull)) {
                return false
            } else {
                l_size := this.f_downloadableItem.getValidTime_0().toString_0()
                if (((l_size.length_0() < 1) || (l_size.length_0() > AbSqlData.f_MAXNUM))) {
                    return false
                }
            }
            if ((this.f_downloadableItem.getRetries_0() == JNull)) {
                return false
            } else {
                l_size := this.f_downloadableItem.getRetries_0().toString_0()
                if (((l_size.length_0() < 1) || (l_size.length_0() > AbSqlData.f_MAXNUM))) {
                    return false
                }
            }
            return true
        } catch Any as jcaughtN69770e {
            jcaughtN69770 := JR.caught(jcaughtN69770e)
            if (JR.instanceOf(jcaughtN69770, "Exception")) {
                l_e := jcaughtN69770
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69770
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((((this.f_downloadableItem.getId_0() == JNull) || (this.f_downloadableItem.getId_0().length_0() < 1)) || (this.f_downloadableItem.getId_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1("Id is invalid. Must be number < ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXNUM)
                l_stringBuffer.append_1(" and > 0 digits.<br/>")
            }
            if (((this.f_downloadableItem.getId_0() != JNull) && (!StringValidationUtil.getInstance_0().isNumber_1(this.f_downloadableItem.getId_0())))) {
                l_stringBuffer.append_1("Id is invalid. Must be > 0.<br/>")
            }
            if ((((this.f_downloadableItem.getSystem_0() == JNull) || (this.f_downloadableItem.getSystem_0().length_0() < 1)) || (this.f_downloadableItem.getSystem_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1("System value is invalid. Must be < ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXSTRING)
                l_stringBuffer.append_1(" and > 0 characters long.<br/>")
            }
            if ((((this.f_downloadableItem.getPlatform_0() == JNull) || (this.f_downloadableItem.getPlatform_0().length_0() < 1)) || (this.f_downloadableItem.getPlatform_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1("Platform value is invalid. Must be < ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXSTRING)
                l_stringBuffer.append_1(" and > 0 characters long.<br/>")
            }
            if ((((this.f_downloadableItem.getSpecialName_0() == JNull) || (this.f_downloadableItem.getSpecialName_0().length_0() < 0)) || (this.f_downloadableItem.getSpecialName_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1("Special Name value is invalid. Must be < ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXSTRING)
                l_stringBuffer.append_1(" and > 0 characters long.<br/>")
            }
            if ((((this.f_downloadableItem.getVersion_0() == JNull) || (this.f_downloadableItem.getVersion_0().length_0() < 1)) || (this.f_downloadableItem.getVersion_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1("Version value is invalid. Must be < ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXSTRING)
                l_stringBuffer.append_1(" and > 0 characters long.<br/>")
            }
            if ((((this.f_downloadableItem.getChanges_0() == JNull) || (this.f_downloadableItem.getChanges_0().length_0() < 0)) || (this.f_downloadableItem.getChanges_0().length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1("Changes value is invalid. Must be < ")
                l_stringBuffer.appendint_1(AbSqlData.f_MAXBLOB)
                l_stringBuffer.append_1(" and >= 0 characters long.<br/>")
            }
            if ((this.f_downloadableItem.getSize_0() == JNull)) {
                l_stringBuffer.append_1("File Size is null")
            } else {
                l_size := this.f_downloadableItem.getSize_0().toString_0()
                if (((l_size.length_0() < 1) || (l_size.length_0() > AbSqlData.f_MAXNUM))) {
                    l_stringBuffer.append_1("File Size is invalid. Must be number < ")
                    l_stringBuffer.appendint_1(AbSqlData.f_MAXNUM)
                    l_stringBuffer.append_1(" and > 0 digits.<br/>")
                }
            }
            if ((this.f_downloadableItem.getValidTime_0() == JNull)) {
                l_stringBuffer.append_1("Valid Time is null")
            } else {
                l_size := this.f_downloadableItem.getValidTime_0().toString_0()
                if (((l_size.length_0() < 1) || (l_size.length_0() > AbSqlData.f_MAXNUM))) {
                    l_stringBuffer.append_1("Valid Time is invalid. Must be number < ")
                    l_stringBuffer.appendint_1(AbSqlData.f_MAXNUM)
                    l_stringBuffer.append_1(" and > 0 digits.<br/>")
                }
            }
            if ((this.f_downloadableItem.getRetries_0() == JNull)) {
                l_stringBuffer.append_1("Retries is null")
            } else {
                l_size := this.f_downloadableItem.getRetries_0().toString_0()
                if (((l_size.length_0() < 1) || (l_size.length_0() > AbSqlData.f_MAXNUM))) {
                    l_stringBuffer.append_1("Retries is invalid. Must be number < ")
                    l_stringBuffer.appendint_1(AbSqlData.f_MAXNUM)
                    l_stringBuffer.append_1(" and > 0 digits.<br/>")
                }
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71686e {
            jcaughtN71686 := JR.caught(jcaughtN71686e)
            if (JR.instanceOf(jcaughtN71686, "Exception")) {
                l_e := jcaughtN71686
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71686
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
}


