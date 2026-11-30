; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class BasicItemValidation extends Validation {
    f_logUtil := JNull
    f_MAXWEIGHT := 0
    f_MAXPRICE := 0
    f_itemInterface := JNull

    initFields_BasicItemValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_MAXWEIGHT := 14
        this.f_MAXPRICE := 14
    }
    jinit_BasicItemValidation_1(l_itemInterface) {
        this.jinit_Validation_0()
        this.initFields_BasicItemValidation()
        this.f_itemInterface := l_itemInterface
        return this
    }
    isValid_0() {
        try {
            if ((((this.f_itemInterface.getId_0() == JNull) || (this.f_itemInterface.getId_0().length_0() < 1)) || (this.f_itemInterface.getId_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (((this.f_itemInterface.getId_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getId_0())))) {
                return false
            }
            if ((((this.f_itemInterface.getNumber_0() == JNull) || (this.f_itemInterface.getNumber_0().length_0() < 1)) || (this.f_itemInterface.getNumber_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if (((this.f_itemInterface.getNumber_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getNumber_0())))) {
                return false
            }
            if ((((this.f_itemInterface.getInBaskets_0() == JNull) || (this.f_itemInterface.getInBaskets_0().length_0() < 1)) || (this.f_itemInterface.getInBaskets_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if (((this.f_itemInterface.getInBaskets_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getInBaskets_0())))) {
                return false
            }
            if ((((this.f_itemInterface.getWeight_0() == JNull) || (this.f_itemInterface.getWeight_0().length_0() < 1)) || (this.f_itemInterface.getWeight_0().length_0() > this.f_MAXWEIGHT))) {
                return false
            }
            if (((this.f_itemInterface.getWeight_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getWeight_0())))) {
                return false
            }
            if ((((this.f_itemInterface.getEnabled_0() == JNull) || (this.f_itemInterface.getEnabled_0().length_0() < 1)) || (this.f_itemInterface.getEnabled_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_itemInterface.getNewOrUsed_0() == JNull) || (this.f_itemInterface.getNewOrUsed_0().length_0() < 1)) || (this.f_itemInterface.getNewOrUsed_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_itemInterface.getSummary_0() == JNull) || (this.f_itemInterface.getSummary_0().length_0() < 1)) || (this.f_itemInterface.getSummary_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_itemInterface.getDescription_0() == JNull) || (this.f_itemInterface.getDescription_0().length_0() < 1)) || (this.f_itemInterface.getDescription_0().length_0() > AbSqlData.f_MAXBLOB))) {
                return false
            }
            if ((((this.f_itemInterface.getKeywords_0() == JNull) || (this.f_itemInterface.getKeywords_0().length_0() < 1)) || (this.f_itemInterface.getKeywords_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_itemInterface.getCategory_0() == JNull) || (this.f_itemInterface.getCategory_0().length_0() < 1)) || (this.f_itemInterface.getCategory_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if ((((this.f_itemInterface.getType_0() == JNull) || (this.f_itemInterface.getType_0().length_0() < 1)) || (this.f_itemInterface.getType_0().length_0() > AbSqlData.f_MAXSTRING))) {
                return false
            }
            if (((this.f_itemInterface.getPrice_0() == JNull) || (!this.f_itemInterface.getPrice_0().isValid_0()))) {
                return false
            }
            if ((((this.f_itemInterface.getCustoms_0() == JNull) || (this.f_itemInterface.getCustoms_0().length_0() < 1)) || (this.f_itemInterface.getCustoms_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if ((((this.f_itemInterface.getDownloads_0() == JNull) || (this.f_itemInterface.getDownloads_0().length_0() < 1)) || (this.f_itemInterface.getDownloads_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if ((((this.f_itemInterface.getGroups_0() == JNull) || (this.f_itemInterface.getGroups_0().length_0() < 1)) || (this.f_itemInterface.getGroups_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if ((((this.f_itemInterface.getOptions_0() == JNull) || (this.f_itemInterface.getOptions_0().length_0() < 1)) || (this.f_itemInterface.getOptions_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if ((((this.f_itemInterface.getPermissions_0() == JNull) || (this.f_itemInterface.getPermissions_0().length_0() < 1)) || (this.f_itemInterface.getPermissions_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            if ((((this.f_itemInterface.getSpecials_0() == JNull) || (this.f_itemInterface.getSpecials_0().length_0() < 1)) || (this.f_itemInterface.getSpecials_0().length_0() > AbSqlData.f_MAXNUM))) {
                return false
            }
            return true
        } catch Any as jcaughtN70089e {
            jcaughtN70089 := JR.caught(jcaughtN70089e)
            if (JR.instanceOf(jcaughtN70089, "Exception")) {
                l_e := jcaughtN70089
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70089
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((((this.f_itemInterface.getId_0() == JNull) || (this.f_itemInterface.getId_0().length_0() < 1)) || (this.f_itemInterface.getId_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Id is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (((this.f_itemInterface.getId_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getId_0())))) {
                l_stringBuffer.append_1("Id is invalid. Must be > 0.<br />")
            }
            if ((((this.f_itemInterface.getNumber_0() == JNull) || (this.f_itemInterface.getNumber_0().length_0() < 1)) || (this.f_itemInterface.getNumber_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Number of items is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if (((this.f_itemInterface.getNumber_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getNumber_0())))) {
                l_stringBuffer.append_1("Number of items value is not a valid number.<br />")
            }
            if ((((this.f_itemInterface.getInBaskets_0() == JNull) || (this.f_itemInterface.getInBaskets_0().length_0() < 1)) || (this.f_itemInterface.getInBaskets_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Number in baskets is invalid. Must be < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if (((this.f_itemInterface.getInBaskets_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getInBaskets_0())))) {
                l_stringBuffer.append_1("In Baskets value is not a valid number.<br />")
            }
            if ((((this.f_itemInterface.getWeight_0() == JNull) || (this.f_itemInterface.getWeight_0().length_0() < 1)) || (this.f_itemInterface.getWeight_0().length_0() > this.f_MAXWEIGHT))) {
                l_stringBuffer.append_1((("Weight value is invalid. Must be < " . JR.str(this.f_MAXWEIGHT)) . " and > 0 digits.<br />"))
            }
            if (((this.f_itemInterface.getWeight_0() != JNull) && (!l_stringValidationUtil.isNumber_1(this.f_itemInterface.getWeight_0())))) {
                l_stringBuffer.append_1("Weight value is not a valid number.<br />")
            }
            if ((((this.f_itemInterface.getEnabled_0() == JNull) || (this.f_itemInterface.getEnabled_0().length_0() < 1)) || (this.f_itemInterface.getEnabled_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1((("For Sale value is invalid. Must be < " . JR.str(AbSqlData.f_MAXSTRING)) . " and > 0 characters long.<br />"))
            }
            if ((((this.f_itemInterface.getNewOrUsed_0() == JNull) || (this.f_itemInterface.getNewOrUsed_0().length_0() < 1)) || (this.f_itemInterface.getNewOrUsed_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1((("New Or Used value is invalid. Must be < " . JR.str(AbSqlData.f_MAXSTRING)) . " and > 0 characters long.<br />"))
            }
            if ((((this.f_itemInterface.getSummary_0() == JNull) || (this.f_itemInterface.getSummary_0().length_0() < 1)) || (this.f_itemInterface.getSummary_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1((("Summary value is invalid. Must be < " . JR.str(AbSqlData.f_MAXSTRING)) . " and > 0 characters long.<br />"))
            }
            if ((((this.f_itemInterface.getDescription_0() == JNull) || (this.f_itemInterface.getDescription_0().length_0() < 1)) || (this.f_itemInterface.getDescription_0().length_0() > AbSqlData.f_MAXBLOB))) {
                l_stringBuffer.append_1((("Description value is invalid. Must be < " . JR.str(AbSqlData.f_MAXBLOB)) . " and > 0 characters long.<br />"))
            }
            if ((((this.f_itemInterface.getKeywords_0() == JNull) || (this.f_itemInterface.getKeywords_0().length_0() < 1)) || (this.f_itemInterface.getKeywords_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1((("Keywords value is invalid. Must be < " . JR.str(AbSqlData.f_MAXSTRING)) . " and > 0 characters long.<br />"))
            }
            if ((((this.f_itemInterface.getCategory_0() == JNull) || (this.f_itemInterface.getCategory_0().length_0() < 1)) || (this.f_itemInterface.getCategory_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1((("Category value is invalid. Must be < " . JR.str(AbSqlData.f_MAXSTRING)) . " and > 0 characters long.<br />"))
            }
            if ((((this.f_itemInterface.getType_0() == JNull) || (this.f_itemInterface.getType_0().length_0() < 1)) || (this.f_itemInterface.getType_0().length_0() > AbSqlData.f_MAXSTRING))) {
                l_stringBuffer.append_1((("Type value is invalid. Must be < " . JR.str(AbSqlData.f_MAXSTRING)) . " and > 0 characters long.<br />"))
            }
            if (((this.f_itemInterface.getPrice_0() == JNull) || (!this.f_itemInterface.getPrice_0().isValid_0()))) {
                l_stringBuffer.append_1((("Price value is invalid. Must be < " . JR.str(this.f_MAXPRICE)) . " and > 0 in length.<br />"))
            }
            if ((((this.f_itemInterface.getCustoms_0() == JNull) || (this.f_itemInterface.getCustoms_0().length_0() < 1)) || (this.f_itemInterface.getCustoms_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Custom items value is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if ((((this.f_itemInterface.getDownloads_0() == JNull) || (this.f_itemInterface.getDownloads_0().length_0() < 1)) || (this.f_itemInterface.getDownloads_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Downloadable item value is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if ((((this.f_itemInterface.getGroups_0() == JNull) || (this.f_itemInterface.getGroups_0().length_0() < 1)) || (this.f_itemInterface.getGroups_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Group item value is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if ((((this.f_itemInterface.getOptions_0() == JNull) || (this.f_itemInterface.getOptions_0().length_0() < 1)) || (this.f_itemInterface.getOptions_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Option item value is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if ((((this.f_itemInterface.getPermissions_0() == JNull) || (this.f_itemInterface.getPermissions_0().length_0() < 1)) || (this.f_itemInterface.getPermissions_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Permission item value is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            if ((((this.f_itemInterface.getSpecials_0() == JNull) || (this.f_itemInterface.getSpecials_0().length_0() < 1)) || (this.f_itemInterface.getSpecials_0().length_0() > AbSqlData.f_MAXNUM))) {
                l_stringBuffer.append_1((("Special item value is invalid. Must be number < " . JR.str(AbSqlData.f_MAXNUM)) . " and > 0 digits.<br />"))
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN73477e {
            jcaughtN73477 := JR.caught(jcaughtN73477e)
            if (JR.instanceOf(jcaughtN73477, "Exception")) {
                l_e := jcaughtN73477
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN73477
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


