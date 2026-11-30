; Generated Code Do Not Modify
; package org.allbinary.business.time.modified

class TimeLastModifiedView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_timeLastModified := JNull

    initFields_TimeLastModifiedView() {
    }
    jinit_TimeLastModifiedView_1_TimeLastModified(l_timeLastModified) {
        this.jinit_JObject_0()
        this.initFields_TimeLastModifiedView()
        this.setTimeLastModified_1(l_timeLastModified)
        return this
    }
    jinit_TimeLastModifiedView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_TimeLastModifiedView()
        this.setTimeLastModified_1(TimeLastModified().jinit_TimeLastModified_1(DomNodeHelper.getTextNodeValue_1(l_node)))
        return this
    }
    toXmlNode_1(l_document) {
        return ModDomHelper.createTextNode_3(l_document, EntryData.getInstance_0().f_TIMECREATED, this.getTimeLastModified_0().toString_0())
    }
    getTimeLastModified_0() {
        return this.f_timeLastModified
    }
    setTimeLastModified_1(l_timeLastModified) {
        this.f_timeLastModified := l_timeLastModified
    }
    jinit_TimeLastModifiedView_1(a1) {
        if (JR.isA(a1, "TimeLastModified"))
            return this.jinit_TimeLastModifiedView_1_TimeLastModified(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_TimeLastModifiedView_1_Node(a1)
        return this.jinit_TimeLastModifiedView_1_TimeLastModified(a1)
    }
}


