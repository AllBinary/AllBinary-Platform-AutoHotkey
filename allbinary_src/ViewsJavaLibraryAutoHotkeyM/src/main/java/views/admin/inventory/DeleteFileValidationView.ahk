; Generated Code Do Not Modify
; package views.admin.inventory

class DeleteFileValidationView extends InventoryItemView {
    static jinterfaces := " ValidationComponentInterface "
    f_id := JNull

    initFields_DeleteFileValidationView() {
    }
    jinit_DeleteFileValidationView_1(l_transformInfoInterface) {
        this.jinit_InventoryItemView_2(l_transformInfoInterface, StringUtil.getInstance_0().f_EMPTY_STRING)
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
    }
    isValid_0() {
        try {
            if (((this.f_id == JNull) || (!StringValidationUtil.getInstance_0().isNumber_1(this.f_id)))) {
                return false
            }
            this.f_itemInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_id)
            if ((this.f_itemInterface == JNull)) {
                return false
            }
            return true
        } catch Any as jcaughtN71044e {
            jcaughtN71044 := JR.caught(jcaughtN71044e)
            if (JR.instanceOf(jcaughtN71044, "Exception")) {
                l_e := jcaughtN71044
            return false
            } else {
                throw jcaughtN71044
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
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71460e {
            jcaughtN71460 := JR.caught(jcaughtN71460e)
            if (JR.instanceOf(jcaughtN71460, "Exception")) {
                l_e := jcaughtN71460
            return "Unkown Validation Error.<br />"
            } else {
                throw jcaughtN71460
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


