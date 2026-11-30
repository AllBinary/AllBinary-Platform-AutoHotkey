; Generated Code Do Not Modify
; package tags.admin.inventory

class InventoryTag extends StoreValidationTransformTag {

    initFields_InventoryTag() {
    }
    jinit_InventoryTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_InventoryTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Add Inventory Item Validation View")
                    this.setObjectFile_1("views.admin.inventory.AddFileValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    this.setName_1("Delete Inventory Item Validation View")
                    this.setObjectFile_1("views.admin.inventory.DeleteFileValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_EDIT) == 0)) {
                    this.setName_1("Edit Inventory Item Validation View")
                    this.setObjectFile_1("views.admin.inventory.EditValidationView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_NEW) == 0)) {
                    this.setName_1("New Inventory Item Validation View")
                    this.setObjectFile_1("views.admin.inventory.NewValidationView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) {
                    this.setName_1("Update Inventory Item Validation View")
                    this.setObjectFile_1("views.admin.inventory.UpdateFileValidationView")
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67724e {
            jcaughtN67724 := JR.caught(jcaughtN67724e)
            if (JR.instanceOf(jcaughtN67724, "LicensingException")) {
                l_e := jcaughtN67724
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(InventoryTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67724, "Exception")) {
                l_e := jcaughtN67724
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(InventoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67724
            }
        }
    }
}


