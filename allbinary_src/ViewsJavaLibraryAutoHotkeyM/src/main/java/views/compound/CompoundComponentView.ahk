; Generated Code Do Not Modify
; package views.compound

class CompoundComponentView extends HttpStoreComponentView {
    f_logUtil := JNull

    initFields_CompoundComponentView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CompoundComponentView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_CompoundComponentView()
        return this
    }
    view_0() {
        try {
            l_success := XmlDocumentHelper.toString_1(this.getDoc_0())
            l_result := CompoundTransform().jinit_CompoundTransform_1(this.getTransformInfoInterface_0()).translate_1(l_success)
            return l_result
        } catch Any as jcaughtN70040e {
            jcaughtN70040 := JR.caught(jcaughtN70040e)
            if (JR.instanceOf(jcaughtN70040, "Exception")) {
                l_e := jcaughtN70040
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70040
            }
        }
    }
}


