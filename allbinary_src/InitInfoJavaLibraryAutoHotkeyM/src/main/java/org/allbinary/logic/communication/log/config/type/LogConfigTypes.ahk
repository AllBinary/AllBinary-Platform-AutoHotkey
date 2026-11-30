; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigTypes extends JObject {
    static f_JSP_ERROR_NO_FUNCTION := "in JSP Not In Function"
    static f_LOGGING := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigTypes")
            return
        LogConfigTypes.f_LOGGING := BasicArrayListD().jinit_BasicArrayListD_0()
        LogConfigTypes.init_0()
    }

    initFields_LogConfigTypes() {
    }
    
    jinit_LogConfigTypes_0() {
        this.jinit_JObject_0()
        this.initFields_LogConfigTypes()
        return this
    }
    static init_0() {
        try {
            PreLogUtil.put_3("Initialize LogconfigTypes", "LogConfigTypes", "init()")
            LogConfigTypeFactory.getInstance_0()
            l_loggingInitInfo := LoggingInitInfo().jinit_LoggingInitInfo_0()
            l_logConfigTypeVector := l_loggingInitInfo.getTypeList_0()
            PreLogUtil.put_3(("Number Of Log Configs: " . JR.str(l_loggingInitInfo.getNumberOfLogConfigs_0())), "LogConfigTypes", "init()")
            PreLogUtil.put_3(("Number Of Log Config Type Names: " . JR.str(l_logConfigTypeVector.size_0())), "LogConfigTypes", "init()")
            LogConfigTypes.f_LOGGING.addAllList_1(l_logConfigTypeVector)
            LogConfigTypes.f_LOGGING.add_1(LogConfigTypeFactory.getInstance_0().f_NETBEANS_MODULE)
        } catch Any as jcaughtN68333e {
            jcaughtN68333 := JR.caught(jcaughtN68333e)
            if (JR.instanceOf(jcaughtN68333, "Exception")) {
                l_e := jcaughtN68333
            PreLogUtil.putSE_4("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", l_e)
            } else {
                throw jcaughtN68333
            }
        }
    }
    static getInstance_1(l_node) {
        l_nameValueNode := DomSearchHelper.getNode_2(LogConfigTypeData.getInstance_0().f_NAME, l_node.getChildNodes_0())
        l_name := DomNodeHelper.getTextNodeValue_1(l_nameValueNode)
        l_descriptionValueNode := DomSearchHelper.getNodeNoThrow_2(LogConfigTypeData.getInstance_0().f_DESCRIPTION, l_node.getChildNodes_0())
        if ((l_descriptionValueNode != JNull)) {
            l_description := DomNodeHelper.getTextNodeValue_1(l_descriptionValueNode)
        }
        l_availableLogConfigTypes := LogConfigType.f_availableLogConfigTypes
        l_size := l_availableLogConfigTypes.size_0()
        l_logConfigType := JNull
        l_index := 0
        jforN69275 := true
        while ((jforN69275 ? (jforN69275 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_logConfigType := l_availableLogConfigTypes.get_1(l_index)
            if ((l_logConfigType.getName_0().compareTo_1(l_name) == 0)) {
                return l_logConfigType
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(("No Such LogConfigType: " . l_name)))
    }
}


