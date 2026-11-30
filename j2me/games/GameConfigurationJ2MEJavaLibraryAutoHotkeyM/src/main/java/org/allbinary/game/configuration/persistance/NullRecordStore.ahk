; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class NullRecordStore extends RecordStore {
    static f_NULL_RECORD_STORE := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRecordStore")
            return
        NullRecordStore.f_NULL_RECORD_STORE := NullRecordStore().jinit_NullRecordStore_0()
    }

    initFields_NullRecordStore() {
    }

    jinit_NullRecordStore_0() {
        this.jinit_RecordStore_0()
        this.initFields_NullRecordStore()
        return this
    }
}


