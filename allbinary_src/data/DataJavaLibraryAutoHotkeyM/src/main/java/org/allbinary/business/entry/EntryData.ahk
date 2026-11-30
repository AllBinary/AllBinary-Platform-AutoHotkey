; Generated Code Do Not Modify
; package org.allbinary.business.entry

class EntryData extends JObject {
    f_ID := JNull
    f_ENCRYPTION := JNull
    f_TIMECREATED := JNull
    f_LASTMODIFIED := JNull
    f_DEFAULT := JNull
    f_SPECIAL := JNull
    f_ENABLE := JNull
    f_YES := JNull
    f_NO := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "EntryData")
            return
        EntryData.f_instance := EntryData().jinit_EntryData_0()
    }

    initFields_EntryData() {
        this.f_ID := "ENTRY_ID"
        this.f_ENCRYPTION := "ENTRY_ENCRYPTION"
        this.f_TIMECREATED := "ENTRY_TIMECREATED"
        this.f_LASTMODIFIED := "ENTRY_LASTMODIFIED"
        this.f_DEFAULT := "ENTRY_DEFAULT"
        this.f_SPECIAL := "ENTRY_SPECIAL"
        this.f_ENABLE := "ENTRY_ENABLE"
        this.f_YES := "Yes"
        this.f_NO := "No"
    }
    static getInstance_0() {
        return EntryData.f_instance
    }
    jinit_EntryData_0() {
        this.jinit_JObject_0()
        this.initFields_EntryData()
        return this
    }
}


