; Generated Code Do Not Modify
; package tags.generic.basket

class BasketTag extends StoreValidationTransformTag {

    initFields_BasketTag() {
    }
    jinit_BasketTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_BasketTag()
        return this
    }
    doStartTag_0() {
        try {
            this.setName_1("Basic Basket View")
            this.setObjectFile_1("views.generic.basket.ValidationView")
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67382e {
            jcaughtN67382 := JR.caught(jcaughtN67382e)
            if (JR.instanceOf(jcaughtN67382, "Exception")) {
                l_e := jcaughtN67382
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BasketTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67382
            }
        }
    }
}


