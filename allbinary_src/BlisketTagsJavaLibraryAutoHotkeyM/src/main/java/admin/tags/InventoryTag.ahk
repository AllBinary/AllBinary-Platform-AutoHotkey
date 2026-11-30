; Generated Code Do Not Modify
; package admin.tags

class InventoryTag extends TableTag {
    f_storeName := JNull

    initFields_InventoryTag() {
    }
    jinit_InventoryTag_0() {
        this.jinit_TableTag_0()
        this.initFields_InventoryTag()
        this.setTagHelperFactory_1(InventoryHelperFactory().jinit_InventoryHelperFactory_0())
        this.setTagRequestHelperFactory_1(InventoryRequestHelperFactory().jinit_InventoryRequestHelperFactory_0())
        return this
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    if (((((this.getCommand_0().compareTo_1(GLOBALS2.f_BACKUP) != 0) && (this.getCommand_0().compareTo_1(GLOBALS2.f_RESTORE) != 0)) && (this.getCommand_0().compareTo_1(this.f_commonStrings.f_CREATE) != 0)) && (this.getCommand_0().compareTo_1(this.f_commonStrings.f_DROP) != 0))) {
                        l_parentTag := this.getParent_0()
                        ParentInventoryTagHelper.getInstance_0().isValid_2(this, l_parentTag)
                        this.getPropertiesHashMap_0().put_2(AbTagData.f_PARENT, l_parentTag)
                        this.getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                    }
                    return super.doStartTag_0()
                }
            }
            return JR.getStatic(InventoryTag, "f_SKIP_BODY")
        } catch Any as jcaughtN68686e {
            jcaughtN68686 := JR.caught(jcaughtN68686e)
            if (JR.instanceOf(jcaughtN68686, "Exception")) {
                l_e := jcaughtN68686
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(InventoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN68686
            }
        }
    }
}


