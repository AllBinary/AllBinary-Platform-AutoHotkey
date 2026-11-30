; Generated Code Do Not Modify
; package admin.tags

class TableTag extends PropertiesTag {
    f_logUtil := JNull
    f_enabled := JNull
    f_tagHelperFactoryInterface := JNull
    f_tagRequestHelperFactoryInterface := JNull
    f_requestObject := JNull
    f_current := JNull
    f_total := JNull

    initFields_TableTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TableTag_0() {
        this.jinit_PropertiesTag_0()
        this.initFields_TableTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    setIsSelected_1(l_enabled) {
        this.f_enabled := l_enabled
    }
    isEnabled_0() {
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(this.f_enabled))) {
            if ((BooleanUtil.getInstance_0().getFromString_1(this.f_enabled) || (this.f_enabled.compareTo_1("on") == 0))) {
                return true
            }
        }
        return false
    }
    setTagHelperFactory_1(l_tagHelperFactoryInterface) {
        this.f_tagHelperFactoryInterface := l_tagHelperFactoryInterface
    }
    getTagHelperFactoryInterface_0() {
        return this.f_tagHelperFactoryInterface
    }
    setTagRequestHelperFactory_1(l_tagHelperFactoryInterface) {
        this.f_tagRequestHelperFactoryInterface := l_tagHelperFactoryInterface
    }
    getTagRequestHelperFactoryInterface_0() {
        return this.f_tagRequestHelperFactoryInterface
    }
    setCurrent_1(l_current) {
        this.f_current := l_current
    }
    getCurrent_0() {
        return this.f_current
    }
    setTotal_1(l_total) {
        this.f_total := l_total
    }
    getTotal_0() {
        return this.f_total
    }
    drop_0() {
        try {
            l_anyType := this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("drop", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN71768e {
            jcaughtN71768 := JR.caught(jcaughtN71768e)
            if (JR.instanceOf(jcaughtN71768, "Exception")) {
                l_e := jcaughtN71768
            l_error := "Failed to drop table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN71768
            }
        }
    }
    create_0() {
        try {
            l_anyType := this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("create", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN72284e {
            jcaughtN72284 := JR.caught(jcaughtN72284e)
            if (JR.instanceOf(jcaughtN72284, "Exception")) {
                l_e := jcaughtN72284
            l_error := "Failed to create table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72284
            }
        }
    }
    restore_0() {
        try {
            l_anyType := this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("restore", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN72785e {
            jcaughtN72785 := JR.caught(jcaughtN72785e)
            if (JR.instanceOf(jcaughtN72785, "Exception")) {
                l_e := jcaughtN72785
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72785
            }
        }
    }
    backup_0() {
        try {
            l_anyType := this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("backup", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN73286e {
            jcaughtN73286 := JR.caught(jcaughtN73286e)
            if (JR.instanceOf(jcaughtN73286, "Exception")) {
                l_e := jcaughtN73286
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73286
            }
        }
    }
    insert_0() {
        try {
            l_helperClass := JR.getClass(this.f_requestObject)
            l_method := l_helperClass.getMethod_2("insert", JNull)
            l_result := l_method.invoke_2(this.f_requestObject, JNull)
            return l_result
        } catch Any as jcaughtN73787e {
            jcaughtN73787 := JR.caught(jcaughtN73787e)
            if (JR.instanceOf(jcaughtN73787, "Exception")) {
                l_e := jcaughtN73787
            l_error := "Failed to insert"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73787
            }
        }
    }
    delete_0() {
        try {
            l_helperClass := JR.getClass(this.f_requestObject)
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_delete, JNull)
            l_result := l_method.invoke_2(this.f_requestObject, JNull)
            return l_result
        } catch Any as jcaughtN74219e {
            jcaughtN74219 := JR.caught(jcaughtN74219e)
            if (JR.instanceOf(jcaughtN74219, "Exception")) {
                l_e := jcaughtN74219
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74219
            }
        }
    }
    update_0() {
        try {
            l_helperClass := JR.getClass(this.f_requestObject)
            l_method := l_helperClass.getMethod_2("update", JNull)
            l_result := l_method.invoke_2(this.f_requestObject, JNull)
            return l_result
        } catch Any as jcaughtN74663e {
            jcaughtN74663 := JR.caught(jcaughtN74663e)
            if (JR.instanceOf(jcaughtN74663, "Exception")) {
                l_e := jcaughtN74663
            l_error := "Failed to update"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74663
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                l_request := this.f_pageContext.getRequest_0()
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("TableTag Helper: ")
                l_stringBuffer.append_1(JR.getClass(this.getTagHelperFactoryInterface_0()).getName_0())
                l_stringBuffer.append_1(" Request URI: ")
                l_stringBuffer.append_1(l_request.getRequestURI_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
            }
            if ((this.getTagRequestHelperFactoryInterface_0() != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                    this.f_logUtil.putF_3(("TableTag RequestHelper: " . JR.getClass(this.getTagRequestHelperFactoryInterface_0()).getName_0()), this, this.f_tagStrings.f_DO_START_TAG)
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                    this.f_logUtil.putF_3("TableTag RequestHelper: null", this, this.f_tagStrings.f_DO_START_TAG)
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(("TableTag this.getCommand(): " . JR.str(this.getCommand_0())), this, this.f_tagStrings.f_DO_START_TAG)
            }
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    if ((((((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0) || (this.getCommand_0().compareTo_1(SqlStrings.getInstance_0().f_INSERT_INTO) == 0)) || (this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) || (this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) || (this.getCommand_0().compareTo_1(SqlStrings.getInstance_0().f_UPDATE) == 0))) {
                        this.f_requestObject := this.getTagRequestHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
                    }
                    if (((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0) || (this.getCommand_0().compareTo_1(SqlStrings.getInstance_0().f_INSERT_INTO) == 0))) {
                        this.insert_0()
                    } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                        this.delete_0()
                    } else if (((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0) || (this.getCommand_0().compareTo_1(SqlStrings.getInstance_0().f_UPDATE) == 0))) {
                        this.update_0()
                    }
                    if ((this.getCommand_0().compareTo_1(GLOBALS2.f_BACKUP) == 0)) {
                        l_output := this.backup_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                        return JR.getStatic(TableTag, "f_SKIP_BODY")
                    } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_RESTORE) == 0)) {
                        this.getPropertiesHashMap_0().put_2("current", this.getCurrent_0())
                        this.getPropertiesHashMap_0().put_2("total", this.getTotal_0())
                        l_output := this.restore_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                        return JR.getStatic(TableTag, "f_SKIP_BODY")
                    } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DROP) == 0)) {
                        l_output := this.drop_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                        return JR.getStatic(TableTag, "f_SKIP_BODY")
                    } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_CREATE) == 0)) {
                        l_output := this.create_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                        return JR.getStatic(TableTag, "f_SKIP_BODY")
                    } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_INSERT) == 0)) {
                        l_output := this.insert_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                    } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_DELETE) == 0)) {
                        l_output := this.delete_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                    } else if ((this.getCommand_0().compareTo_1(this.f_commonStrings.f_UPDATE) == 0)) {
                        l_output := this.update_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                    }
                }
            }
            return JR.getStatic(TableTag, "f_EVAL_BODY_INCLUDE")
        } catch Any as jcaughtN75099e {
            jcaughtN75099 := JR.caught(jcaughtN75099e)
            if (JR.instanceOf(jcaughtN75099, "LicensingException")) {
                l_e := jcaughtN75099
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TableTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN75099, "Exception")) {
                l_e := jcaughtN75099
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TableTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN75099
            }
        }
    }
}


