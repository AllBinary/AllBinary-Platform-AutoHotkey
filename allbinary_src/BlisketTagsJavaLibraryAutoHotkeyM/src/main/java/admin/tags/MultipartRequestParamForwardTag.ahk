; Generated Code Do Not Modify
; package admin.tags

class MultipartRequestParamForwardTag extends CustomTagSupport {
    f_page := JNull
    f_command := JNull
    f_paramVector := JNull

    initFields_MultipartRequestParamForwardTag() {
    }

    jinit_MultipartRequestParamForwardTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_MultipartRequestParamForwardTag()
        return this
    }
    setPage_1(l_page) {
        this.f_page := l_page
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setParamVector_1(l_paramVector) {
        this.f_paramVector := l_paramVector
    }
    doStartTag_0() {
        try {
            l_parentTag := this.getParent_0()
            ParentInventoryTagHelper.getInstance_0().isValid_2(this, l_parentTag)
            l_hashMap := StdUtil.getInstance_0().createHashMap_0()
            l_hashMap.put_2(AbTagData.f_PARENT, l_parentTag)
            l_multipartRequestParamForwardHelper := MultipartRequestParamForwardHelper().jinit_MultipartRequestParamForwardHelper_5(l_parentTag, this.f_page, this.f_command, this.f_paramVector, this.f_pageContext)
            l_multipartRequestParamForwardHelper.forward_0()
            return Tag.f_SKIP_BODY
        } catch Any as jcaughtN69216e {
            jcaughtN69216 := JR.caught(jcaughtN69216e)
            if (JR.instanceOf(jcaughtN69216, "LicensingException")) {
                l_e := jcaughtN69216
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return Tag.f_SKIP_BODY
            } else if (JR.instanceOf(jcaughtN69216, "Exception")) {
                l_e := jcaughtN69216
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return Tag.f_SKIP_BODY
            } else {
                throw jcaughtN69216
            }
        }
    }
}


