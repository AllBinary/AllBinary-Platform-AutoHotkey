; Generated Code Do Not Modify
; package org.allbinary.game.configuration.persistance

class PersistanceStrings extends JObject {
    f_SAVING := JNull
    f_NUMBER_OF_RECORDS := JNull
    f_LOADING_ID := JNull
    f_LOAD_ALL := JNull
    f_DELETING_WITH_ID := JNull
    f_CLOSING_RECORDSTORE := JNull
    f_NOT_SAVING := JNull
    f_ERROR_LOADING := JNull
    f_ERROR_LOADING_ID := JNull
    f_ID := JNull
    f_GAME_ACTION_INPUT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PersistanceStrings")
            return
        PersistanceStrings.f_instance := PersistanceStrings().jinit_PersistanceStrings_0()
    }

    initFields_PersistanceStrings() {
        this.f_SAVING := "Saving: "
        this.f_NUMBER_OF_RECORDS := "Number of records: "
        this.f_LOADING_ID := "Loading data with id: "
        this.f_LOAD_ALL := "loadAll"
        this.f_DELETING_WITH_ID := "Deleting data with id: "
        this.f_CLOSING_RECORDSTORE := "Closing RecordStore"
        this.f_NOT_SAVING := "Not Saving: "
        this.f_ERROR_LOADING := "Error Loading gameActionInput: "
        this.f_ERROR_LOADING_ID := "Error Loading id: "
        this.f_ID := " id: "
        this.f_GAME_ACTION_INPUT := " GameActionInput: "
    }

    jinit_PersistanceStrings_0() {
        this.jinit_JObject_0()
        this.initFields_PersistanceStrings()
        return this
    }
    static getInstance_0() {
        return PersistanceStrings.f_instance
    }
}


