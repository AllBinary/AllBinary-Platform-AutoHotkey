; Generated Code Do Not Modify
; package views.admin.orderhistory

class DateRangeOrderHistoryView extends HttpStoreComponentView {
    static jinterfaces := " ValidationComponentInterface DomNodeInterface "
    f_logUtil := JNull
    f_VIEWALLORDERS := JNull
    f_VIEWORDERSINLASTHOUR := JNull
    f_VIEWORDERSINLASTDAY := JNull
    f_VIEWORDERSINLASTWEEK := JNull
    f_VIEWORDERSINLAST30DAYS := JNull
    f_request := JNull
    f_shipped := JNull
    f_partiallyShipped := JNull
    f_processing := JNull
    f_preprocessing := JNull
    f_cancelled := JNull
    f_dateType := JNull
    f_toDate := JNull
    f_fromDate := JNull
    f_fromYear := JNull
    f_fromMonth := JNull
    f_fromDay := JNull
    f_fromHour := JNull
    f_toYear := JNull
    f_toMonth := JNull
    f_toDay := JNull
    f_toHour := JNull
    f_command := JNull
    f_ON := JNull
    f_MAXLEN := 0

    initFields_DateRangeOrderHistoryView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_VIEWALLORDERS := "View All"
        this.f_VIEWORDERSINLASTHOUR := "Last Hour"
        this.f_VIEWORDERSINLASTDAY := "Last Day"
        this.f_VIEWORDERSINLASTWEEK := "Last Week"
        this.f_VIEWORDERSINLAST30DAYS := "30 Days"
        this.f_ON := "on"
        this.f_MAXLEN := 15
    }
    jinit_DateRangeOrderHistoryView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_DateRangeOrderHistoryView()
        this.f_request := this.getPageContext_0().getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_dateType := this.f_request.getParameter_1(OrderHistoryData.f_DATETYPE)
        this.f_preprocessing := this.f_request.getParameter_1(OrderHistoryData.f_PREPROCESSINGNAME)
        this.f_shipped := this.f_request.getParameter_1(OrderHistoryData.f_SHIPPEDNAME)
        this.f_partiallyShipped := this.f_request.getParameter_1(OrderHistoryData.f_PARTIALLYSHIPPEDNAME)
        this.f_processing := this.f_request.getParameter_1(OrderHistoryData.f_PROCESSINGNAME)
        this.f_cancelled := this.f_request.getParameter_1(OrderHistoryData.f_CANCELLEDNAME)
        this.f_fromYear := this.f_request.getParameter_1(OrderHistoryData.f_FROMYEAR)
        this.f_fromMonth := this.f_request.getParameter_1(OrderHistoryData.f_FROMMONTH)
        this.f_fromDay := this.f_request.getParameter_1(OrderHistoryData.f_FROMDAY)
        this.f_fromHour := this.f_request.getParameter_1(OrderHistoryData.f_FROMHOUR)
        this.f_toYear := this.f_request.getParameter_1(OrderHistoryData.f_TOYEAR)
        this.f_toMonth := this.f_request.getParameter_1(OrderHistoryData.f_TOMONTH)
        this.f_toDay := this.f_request.getParameter_1(OrderHistoryData.f_TODAY)
        this.f_toHour := this.f_request.getParameter_1(OrderHistoryData.f_TOHOUR)
        this.f_command := this.f_request.getParameter_1(GLOBALS2.f_ADMINCOMMAND)
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN76485e {
            jcaughtN76485 := JR.caught(jcaughtN76485e)
            if (JR.instanceOf(jcaughtN76485, "Exception")) {
                l_e := jcaughtN76485
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN76485
            }
        }
    }
    toXmlNode_1(l_document) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Attempt to View orders in (fromDate=")
                l_stringBuffer.append_1(this.f_fromDate)
                l_stringBuffer.append_1(",toDate=")
                l_stringBuffer.append_1(this.f_toDate)
                l_stringBuffer.append_1(") and status")
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "view")
            }
            l_node := l_document.createElement_1(OrderData.f_ORDERS)
            if (((this.f_preprocessing != JNull) && (this.f_preprocessing.compareTo_1(this.f_ON) == 0))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Adding Preprocessing Orders", this, "toXmlNode")
                }
                l_orderHistoryVector := OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.f_PREPROCESSING, this.f_fromDate, this.f_toDate)
                l_size := l_orderHistoryVector.size_0()
                l_index := 0
                jforN77407 := true
                while ((jforN77407 ? (jforN77407 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_orderHistory := l_orderHistoryVector.get_1(l_index)
                    l_node.appendChild_1(l_orderHistory.toXmlNode_1(l_document))
                }
            }
            if (((this.f_shipped != JNull) && (this.f_shipped.compareTo_1(this.f_ON) == 0))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Adding Shipped Orders", this, "toXmlNode")
                }
                l_orderHistoryVector := OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.f_SHIPPED, this.f_fromDate, this.f_toDate)
                l_size := l_orderHistoryVector.size_0()
                l_index := 0
                jforN77909 := true
                while ((jforN77909 ? (jforN77909 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_orderHistory := l_orderHistoryVector.get_1(l_index)
                    l_node.appendChild_1(l_orderHistory.toXmlNode_1(l_document))
                }
            }
            if (((this.f_partiallyShipped != JNull) && (this.f_partiallyShipped.compareTo_1(this.f_ON) == 0))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Adding Partially Shipped Orders", this, "toDomNode")
                }
                l_orderHistoryVector := OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.f_PARTIALLYSHIPPED, this.f_fromDate, this.f_toDate)
                l_size := l_orderHistoryVector.size_0()
                l_index := 0
                jforN78407 := true
                while ((jforN78407 ? (jforN78407 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_orderHistory := l_orderHistoryVector.get_1(l_index)
                    l_node.appendChild_1(l_orderHistory.toXmlNode_1(l_document))
                }
            }
            if (((this.f_processing != JNull) && (this.f_processing.compareTo_1(this.f_ON) == 0))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Adding Processing Orders", this, "toXmlNode")
                }
                l_orderHistoryVector := OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.f_PROCESSING, this.f_fromDate, this.f_toDate)
                l_size := l_orderHistoryVector.size_0()
                l_index := 0
                jforN78905 := true
                while ((jforN78905 ? (jforN78905 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_orderHistory := l_orderHistoryVector.get_1(l_index)
                    l_node.appendChild_1(l_orderHistory.toXmlNode_1(l_document))
                }
            }
            if (((this.f_cancelled != JNull) && (this.f_cancelled.compareTo_1(this.f_ON) == 0))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Adding Cancelled Orders", this, "view")
                }
                l_orderHistoryVector := OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.f_CANCELLED, this.f_fromDate, this.f_toDate)
                l_size := l_orderHistoryVector.size_0()
                l_index := 0
                jforN79403 := true
                while ((jforN79403 ? (jforN79403 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_orderHistory := l_orderHistoryVector.get_1(l_index)
                    l_node.appendChild_1(l_orderHistory.toXmlNode_1(l_document))
                }
            }
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_PREPROCESSINGNAME, OrderHistoryData.f_PREPROCESSING))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_PROCESSINGNAME, OrderHistoryData.f_PROCESSING))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_CANCELLEDNAME, OrderHistoryData.f_CANCELLED))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_PARTIALLYSHIPPEDNAME, OrderHistoryData.f_PARTIALLYSHIPPED))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_SHIPPEDNAME, OrderHistoryData.f_SHIPPED))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, GLOBALS2.f_VIEWNAME, GLOBALS2.f_VIEW))
            return l_node
        } catch Any as jcaughtN76733e {
            jcaughtN76733 := JR.caught(jcaughtN76733e)
            if (JR.instanceOf(jcaughtN76733, "Exception")) {
                l_e := jcaughtN76733
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN76733
            }
        }
    }
    isValid_0() {
        try {
            l_isValid := true
            if (((this.f_dateType == JNull) || (((this.f_dateType.compareTo_1(OrderHistoryData.f_TYPELONG) != 0) && (this.f_dateType.compareTo_1(OrderHistoryData.f_TYPECAESAR) != 0))))) {
                l_isValid := false
            }
            if ((this.f_dateType != JNull)) {
                if ((this.f_dateType.compareTo_1(OrderHistoryData.f_TYPELONG) == 0)) {
                    l_calendar := Calendar.getInstance_0()
                    l_currentTime := l_calendar.getTimeInMillis_0()
                    l_rangeDate := StringUtil.getInstance_0().f_EMPTY_STRING
                    if ((this.f_command.compareTo_1(this.f_VIEWORDERSINLASTHOUR) == 0)) {
                        l_oneHour := ((60 * 60) * 1000)
                        l_rangeDate := l_oneHour.toString_0()
                    } else if ((this.f_command.compareTo_1(this.f_VIEWORDERSINLASTDAY) == 0)) {
                        l_oneDay := (((24 * 60) * 60) * 1000)
                        l_rangeDate := l_oneDay.toString_0()
                    } else if ((this.f_command.compareTo_1(this.f_VIEWORDERSINLASTWEEK) == 0)) {
                        l_oneWeek := ((((7 * 24) * 60) * 60) * 1000)
                        l_rangeDate := l_oneWeek.toString_0()
                    } else if ((this.f_command.compareTo_1(this.f_VIEWORDERSINLAST30DAYS) == 0)) {
                        l_thirtyDays := ((((30 * 24) * 60) * 60) * 1000)
                        l_rangeDate := l_thirtyDays.toString_0()
                    } else if ((this.f_command.compareTo_1(this.f_VIEWALLORDERS) == 0)) {
                        l_rangeDate := l_currentTime.toString_0()
                    }
                    l_rangeDateLong := l_rangeDate.longValue_0()
                    this.f_fromDate := (l_currentTime - l_rangeDateLong).toString_0()
                    l_time := JString.newString_1(l_currentTime.toString_0())
                    this.f_toDate := l_time
                } else if ((this.f_dateType.compareTo_1(OrderHistoryData.f_TYPECAESAR) == 0)) {
                    l_calendar := Calendar.getInstance_0()
                    TimeUtil.getInstance_0().setCalendar_5(l_calendar, this.f_fromYear, this.f_fromMonth, this.f_fromDay, this.f_fromHour)
                    this.f_fromDate := l_calendar.getTimeInMillis_0().toString_0()
                    TimeUtil.getInstance_0().setCalendar_5(l_calendar, this.f_toYear, this.f_toMonth, this.f_toDay, this.f_toHour)
                    this.f_toDate := l_calendar.getTimeInMillis_0().toString_0()
                }
                if ((StringValidationUtil.getInstance_0().isEmpty_1(this.f_toDate) || (this.f_toDate.length_0() > this.f_MAXLEN))) {
                    l_isValid := false
                }
                if ((StringValidationUtil.getInstance_0().isEmpty_1(this.f_fromDate) || (this.f_fromDate.length_0() > this.f_MAXLEN))) {
                    l_isValid := false
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Attempt to View orders in (fromDate=")
                l_stringBuffer.append_1(this.f_fromDate)
                l_stringBuffer.append_1(",toDate=")
                l_stringBuffer.append_1(this.f_toDate)
                l_stringBuffer.append_1(")")
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_isValid
        } catch Any as jcaughtN80314e {
            jcaughtN80314 := JR.caught(jcaughtN80314e)
            if (JR.instanceOf(jcaughtN80314, "Exception")) {
                l_e := jcaughtN80314
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.put_4("Exception in validation", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN80314
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        try {
            l_result := StringMaker().jinit_StringMaker_0()
            if (((this.f_dateType == JNull) || (((this.f_dateType.compareTo_1(OrderHistoryData.f_TYPELONG) != 0) && (this.f_dateType.compareTo_1(OrderHistoryData.f_TYPECAESAR) != 0))))) {
                l_result.append_1("DATETYPE not recognized")
            }
            if ((StringValidationUtil.getInstance_0().isEmpty_1(this.f_toDate) || (this.f_toDate.length_0() > this.f_MAXLEN))) {
                l_result.append_1("Invalid To Date")
            }
            if ((StringValidationUtil.getInstance_0().isEmpty_1(this.f_fromDate) || (this.f_fromDate.length_0() > this.f_MAXLEN))) {
                l_result.append_1("Invalid From Date")
            }
            return l_result.toString_0()
        } catch Any as jcaughtN83000e {
            jcaughtN83000 := JR.caught(jcaughtN83000e)
            if (JR.instanceOf(jcaughtN83000, "Exception")) {
                l_e := jcaughtN83000
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN83000
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


