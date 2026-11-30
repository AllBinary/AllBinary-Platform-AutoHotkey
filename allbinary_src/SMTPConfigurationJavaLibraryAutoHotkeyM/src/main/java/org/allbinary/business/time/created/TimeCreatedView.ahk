; Generated Code Do Not Modify
; package org.allbinary.business.time.created

class TimeCreatedView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_timeCreated := JNull

    initFields_TimeCreatedView() {
    }
    jinit_TimeCreatedView_1_TimeCreated(l_timeCreated) {
        this.jinit_JObject_0()
        this.initFields_TimeCreatedView()
        this.setTimeCreated_1(l_timeCreated)
        return this
    }
    jinit_TimeCreatedView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_TimeCreatedView()
        this.setTimeCreated_1(TimeCreated().jinit_TimeCreated_1(DomNodeHelper.getTextNodeValue_1(l_node)))
        return this
    }
    toXmlNode_1(l_document) {
        return ModDomHelper.createTextNode_3(l_document, EntryData.getInstance_0().f_TIMECREATED, this.getTimeCreated_0().toString_0())
    }
    getTimeCreated_0() {
        return this.f_timeCreated
    }
    setTimeCreated_1(l_timeCreated) {
        this.f_timeCreated := l_timeCreated
    }
    jinit_TimeCreatedView_1(a1) {
        if (JR.isA(a1, "TimeCreated"))
            return this.jinit_TimeCreatedView_1_TimeCreated(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_TimeCreatedView_1_Node(a1)
        return this.jinit_TimeCreatedView_1_TimeCreated(a1)
    }
}


