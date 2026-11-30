; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class NullRecordFilter extends JObject {
    static jinterfaces := " RecordFilter "
    static f_NULL_RECORD_FILTER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRecordFilter")
            return
        NullRecordFilter.f_NULL_RECORD_FILTER := NullRecordFilter().jinit_NullRecordFilter_0()
    }

    initFields_NullRecordFilter() {
    }

    jinit_NullRecordFilter_0() {
        this.jinit_JObject_0()
        this.initFields_NullRecordFilter()
        return this
    }
    matches_1(l_candidate) {
        return true
    }
}


