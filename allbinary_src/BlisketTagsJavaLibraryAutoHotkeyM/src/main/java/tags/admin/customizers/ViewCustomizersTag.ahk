; Generated Code Do Not Modify
; package tags.admin.customizers

class ViewCustomizersTag extends StoreValidationTransformTag {

    initFields_ViewCustomizersTag() {
    }
    jinit_ViewCustomizersTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_ViewCustomizersTag()
        return this
    }
    doStartTag_0() {
        try {
            this.setName_1("Add Validation Customizers View")
            this.setObjectFile_1("views.admin.customizers.CustomizersValidationView")
            return super.doStartTag_0()
        } catch Any as jcaughtN67024e {
            jcaughtN67024 := JR.caught(jcaughtN67024e)
            if (JR.instanceOf(jcaughtN67024, "Exception")) {
                l_e := jcaughtN67024
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ViewCustomizersTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67024
            }
        }
    }
}


