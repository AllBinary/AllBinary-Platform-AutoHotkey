; Generated Code Do Not Modify
; package org.allbinary.canvas

class GameStatisticsFactory extends AndroidGameStatistics {
    f_stringBuffer := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "GameStatisticsFactory")
            return
        GameStatisticsFactory.f_SINGLETON := GameStatisticsFactory().jinit_GameStatisticsFactory_0()
    }

    initFields_GameStatisticsFactory() {
        this.f_stringBuffer := StringMaker().jinit_StringMaker_0()
    }

    jinit_GameStatisticsFactory_0() {
        this.jinit_AndroidGameStatistics_0()
        this.initFields_GameStatisticsFactory()
        return this
    }
    static getInstance_0() {
        return GameStatisticsFactory.f_SINGLETON
    }
    add_1(l_string) {
        if ((this.f_stringBuffer.length_0() > 12000)) {
            this.f_stringBuffer.delete_2(0, this.f_stringBuffer.length_0())
            this.f_stringBuffer.append_1("Old Stats Cleared")
        }
        this.f_stringBuffer.append_1(l_string)
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(super.toString_0()).append_1(this.f_stringBuffer.toString_0()).toString_0()
    }
}


