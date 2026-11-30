; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class NullRecordComparator extends JObject {
    static jinterfaces := " RecordComparator "
    static f_NULL_RECORD_COMPARATOR := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRecordComparator")
            return
        NullRecordComparator.f_NULL_RECORD_COMPARATOR := NullRecordComparator().jinit_NullRecordComparator_0()
    }

    initFields_NullRecordComparator() {
    }

    jinit_NullRecordComparator_0() {
        this.jinit_JObject_0()
        this.initFields_NullRecordComparator()
        return this
    }
    compare_2(l_rec1, l_rec2) {
        return 0
    }
}


