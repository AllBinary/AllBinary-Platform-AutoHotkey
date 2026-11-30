; Generated Code Do Not Modify
; package tags

class ModifyTag extends HelperTag {
    f_logUtil := JNull

    initFields_ModifyTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ModifyTag_1(l_tagHelperFactoryInterface) {
        this.jinit_HelperTag_1(l_tagHelperFactoryInterface)
        this.initFields_ModifyTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    insert_0() {
        try {
            l_helperClass := JR.getClass(this.getHelper_0())
            l_method := l_helperClass.getMethod_2("insert", JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result
        } catch Any as jcaughtN69703e {
            jcaughtN69703 := JR.caught(jcaughtN69703e)
            if (JR.instanceOf(jcaughtN69703, "Exception")) {
                l_e := jcaughtN69703
            l_error := "Failed to insert"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69703
            }
        }
    }
    delete_0() {
        try {
            l_helperClass := JR.getClass(this.getHelper_0())
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_delete_0, JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result
        } catch Any as jcaughtN70135e {
            jcaughtN70135 := JR.caught(jcaughtN70135e)
            if (JR.instanceOf(jcaughtN70135, "Exception")) {
                l_e := jcaughtN70135
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70135
            }
        }
    }
    update_0() {
        try {
            l_helperClass := JR.getClass(this.getHelper_0())
            l_method := l_helperClass.getMethod_2("update", JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result
        } catch Any as jcaughtN70579e {
            jcaughtN70579 := JR.caught(jcaughtN70579e)
            if (JR.instanceOf(jcaughtN70579, "Exception")) {
                l_e := jcaughtN70579
            l_error := "Failed to update"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70579
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                l_request := this.f_pageContext.getRequest_0()
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Command: ")
                l_stringBuffer.append_1(this.getCommand_0())
                l_stringBuffer.append_1(" Request URI: ")
                l_stringBuffer.append_1(l_request.getRequestURI_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            }
            if ((this.getCommand_0() != JNull)) {
                this.setHelper_0()
                l_commonStrings := CommonStrings.getInstance_0()
                if ((this.getCommand_0().compareTo_1(l_commonStrings.f_INSERT) == 0)) {
                    l_output := this.insert_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                        this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                    }
                } else if ((this.getCommand_0().compareTo_1(l_commonStrings.f_DELETE_6) == 0)) {
                    l_output := this.delete_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                        this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                    }
                } else if ((this.getCommand_0().compareTo_1(l_commonStrings.f_UPDATE) == 0)) {
                    l_output := this.update_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                        this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                    }
                }
            }
            return this.f_EVAL_BODY_INCLUDE
        } catch Any as jcaughtN71011e {
            jcaughtN71011 := JR.caught(jcaughtN71011e)
            if (JR.instanceOf(jcaughtN71011, "LicensingException")) {
                l_e := jcaughtN71011
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ModifyTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71011, "Exception")) {
                l_e := jcaughtN71011
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ModifyTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71011
            }
        }
    }
}


