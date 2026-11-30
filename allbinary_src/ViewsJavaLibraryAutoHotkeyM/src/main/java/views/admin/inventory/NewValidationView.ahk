; Generated Code Do Not Modify
; package views.admin.inventory

class NewValidationView extends InventoryItemView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_NewValidationView() {
    }
    jinit_NewValidationView_1(l_transformInfoInterface) {
        this.jinit_InventoryItemView_2(l_transformInfoInterface, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.initFields_NewValidationView()
        this.f_itemInterface := BasicItem().jinit_BasicItem_0()
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN70555e {
            jcaughtN70555 := JR.caught(jcaughtN70555e)
            if (JR.instanceOf(jcaughtN70555, "Exception")) {
                l_e := jcaughtN70555
            return false
            } else {
                throw jcaughtN70555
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
        return "Error Creating New Item"
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


