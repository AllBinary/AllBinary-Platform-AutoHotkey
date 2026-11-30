; Generated Code Do Not Modify
; package admin.taghelpers

class DownloadItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_DownloadItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DownloadItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_DownloadItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return DownloadItemsRequestHelper().jinit_DownloadItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68687e {
            jcaughtN68687 := JR.caught(jcaughtN68687e)
            if (JR.instanceOf(jcaughtN68687, "Exception")) {
                l_e := jcaughtN68687
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68687
            }
        }
    }
}


