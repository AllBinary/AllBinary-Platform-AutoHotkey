; Generated Code Do Not Modify
; package tags.generic.basket

class MiniBasketTag extends StoreValidationTransformTag {

    initFields_MiniBasketTag() {
    }
    jinit_MiniBasketTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_MiniBasketTag()
        return this
    }
    doStartTag_0() {
        try {
            this.setName_1("Mini Basket View")
            this.setObjectFile_1("views.generic.basket.mini.ValidationView")
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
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
            return JR.getStatic(MiniBasketTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67441, "Exception")) {
                l_e := jcaughtN67441
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(MiniBasketTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67441
            }
        }
    }
}


