; Generated Code Do Not Modify
; package org.allbinary.logic.communication.java.vm.stats

class JvmStatisticsView extends JvmStatisticsMapping {
    static jinterfaces := " DomNodeInterface "

    initFields_JvmStatisticsView() {
    }
    jinit_JvmStatisticsView_0() {
        this.jinit_JvmStatisticsMapping_0()
        this.initFields_JvmStatisticsView()
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, JvmStatisticsData.f_NAME, l_hashMap)
        return l_node
    }
}


