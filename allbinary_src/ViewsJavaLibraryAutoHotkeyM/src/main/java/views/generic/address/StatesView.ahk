; Generated Code Do Not Modify
; package views.generic.address

class StatesView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_StatesView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_StatesView_0() {
        this.jinit_JObject_0()
        this.initFields_StatesView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_node := l_document.createElement_1(StreetAddressData.f_STATES)
            l_statesFile := ((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_LINEDATAPATH) . "states.txt")
            l_lineReader := LineReader().jinit_LineReader_1(l_statesFile)
            while (l_lineReader.hasNext_0()) {
                l_option := l_lineReader.next_0()
                l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, StreetAddressData.f_STATE, l_option))
            }
            return l_node
        } catch Any as jcaughtN70183e {
            jcaughtN70183 := JR.caught(jcaughtN70183e)
            if (JR.instanceOf(jcaughtN70183, "Exception")) {
                l_e := jcaughtN70183
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70183
            }
        }
    }
}


