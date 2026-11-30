; Generated Code Do Not Modify
; package tags.generic.order

class OrderTag extends StoreValidationTransformTag {

    initFields_OrderTag() {
    }
    jinit_OrderTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_OrderTag()
        return this
    }
    doStartTag_0() {
        try {
            this.setName_1("Basic Order View")
            this.setObjectFile_1("views.generic.order.ValidationView")
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67431e {
            jcaughtN67431 := JR.caught(jcaughtN67431e)
            if (JR.instanceOf(jcaughtN67431, "Exception")) {
                l_e := jcaughtN67431
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67431
            }
        }
    }
}


