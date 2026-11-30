; Generated Code Do Not Modify
; package views.admin.inventory.download

class NewValidationView extends DownloadableInventoryItemView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_NewValidationView() {
    }
    jinit_NewValidationView_1(l_transformInfoInterface) {
        this.jinit_DownloadableInventoryItemView_2(l_transformInfoInterface, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.initFields_NewValidationView()
        this.f_itemInterface := BasicItem().jinit_BasicItem_0()
        this.f_downloadableItem := DownloadableItem().jinit_DownloadableItem_1(this.f_itemInterface.getId_0())
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN70559e {
            jcaughtN70559 := JR.caught(jcaughtN70559e)
            if (JR.instanceOf(jcaughtN70559, "Exception")) {
                l_e := jcaughtN70559
            return false
            } else {
                throw jcaughtN70559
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
        return "Error Creating New Downloadable Item"
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


