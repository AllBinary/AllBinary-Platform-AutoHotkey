; Generated Code Do Not Modify
; package org.allbinary.game.terrain

class TerrainEvent extends AllBinaryEventObject {
    f_basicTerrainInfo := JNull

    initFields_TerrainEvent() {
        this.f_basicTerrainInfo := BasicTerrainInfo.f_NULL_BASIC_TERRAIN_INFO
    }
    jinit_TerrainEvent_1(l_basicTerrainInfo) {
        this.jinit_AllBinaryEventObject_1(l_basicTerrainInfo)
        this.initFields_TerrainEvent()
        this.setBasicTerrainInfo_1(this.f_basicTerrainInfo)
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("TerrainEvent: `n")
        l_stringBuffer.append_1("LayerInterface: ")
        l_stringBuffer.append_1(this.f_basicTerrainInfo.toString_0())
        return l_stringBuffer.toString_0()
    }
    getBasicTerrainInfo_0() {
        return this.f_basicTerrainInfo
    }
    setBasicTerrainInfo_1(l_basicTerrainInfo) {
        this.f_basicTerrainInfo := l_basicTerrainInfo
    }
    setBasicTerrainInfoForCircularStaticPool_1(l_basicTerrainInfo) {
        this.f_basicTerrainInfo := l_basicTerrainInfo
    }
}


