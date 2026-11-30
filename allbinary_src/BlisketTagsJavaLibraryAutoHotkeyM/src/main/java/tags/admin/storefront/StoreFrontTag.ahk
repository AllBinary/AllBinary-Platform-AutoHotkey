; Generated Code Do Not Modify
; package tags.admin.storefront

class StoreFrontTag extends StoreValidationTransformTag {

    initFields_StoreFrontTag() {
    }
    jinit_StoreFrontTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_StoreFrontTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                    this.setName_1("Add Validation StoreFront View")
                    this.setObjectFile_1("views.admin.storefront.AddValidationStoreFrontView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_EDIT) == 0)) {
                    this.setName_1("Edit Validation StoreFront View")
                    this.setObjectFile_1("views.admin.storefront.EditValidationStoreFrontView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) {
                    this.setName_1("Update Validation StoreFront View")
                    this.setObjectFile_1("views.admin.storefront.UpdateValidationStoreFrontView")
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                    this.setName_1("Delete Validation StoreFront View")
                    this.setObjectFile_1("views.admin.storefront.DeleteValidationStoreFrontView")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_BACKUP) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_RESTORE) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DROP) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_CREATE) == 0)) {
                    throw JR.throwable(Exception().jinit_Exception_1("View not implemented"))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67441e {
            jcaughtN67441 := JR.caught(jcaughtN67441e)
            if (JR.instanceOf(jcaughtN67441, "LicensingException")) {
                l_e := jcaughtN67441
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67441, "Exception")) {
                l_e := jcaughtN67441
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67441
            }
        }
    }
}


