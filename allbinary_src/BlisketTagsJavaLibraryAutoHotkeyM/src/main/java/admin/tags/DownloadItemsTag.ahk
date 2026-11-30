; Generated Code Do Not Modify
; package admin.tags

class DownloadItemsTag extends TableTag {

    initFields_DownloadItemsTag() {
    }
    jinit_DownloadItemsTag_0() {
        this.jinit_TableTag_0()
        this.initFields_DownloadItemsTag()
        this.setTagHelperFactory_1(DownloadItemsHelperFactory().jinit_DownloadItemsHelperFactory_0())
        this.setTagRequestHelperFactory_1(DownloadItemsRequestHelperFactory().jinit_DownloadItemsRequestHelperFactory_0())
        return this
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    if (((((this.getCommand_0().compareTo_1(GLOBALS2.f_BACKUP) != 0) && (this.getCommand_0().compareTo_1(GLOBALS2.f_RESTORE) != 0)) && (this.getCommand_0().compareTo_1(this.f_commonStrings.f_CREATE) != 0)) && (this.getCommand_0().compareTo_1(this.f_commonStrings.f_DROP) != 0))) {
                        l_parentTag := this.getParent_0()
                        ParentInventoryTagHelper.getInstance_0().isValid_2(this, l_parentTag)
                        this.getPropertiesHashMap_0().put_2(AbTagData.f_PARENT, l_parentTag)
                    }
                    return super.doStartTag_0()
                }
            }
            return JR.getStatic(DownloadItemsTag, "f_SKIP_BODY")
        } catch Any as jcaughtN68338e {
            jcaughtN68338 := JR.caught(jcaughtN68338e)
            if (JR.instanceOf(jcaughtN68338, "Exception")) {
                l_e := jcaughtN68338
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(DownloadItemsTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN68338
            }
        }
    }
}


