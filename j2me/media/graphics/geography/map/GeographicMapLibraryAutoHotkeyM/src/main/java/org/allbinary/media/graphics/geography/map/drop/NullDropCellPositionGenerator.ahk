; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.drop

class NullDropCellPositionGenerator extends BaseDropCellPositionGenerator {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullDropCellPositionGenerator")
            return
        NullDropCellPositionGenerator.f_instance := NullDropCellPositionGenerator().jinit_NullDropCellPositionGenerator_0()
    }

    initFields_NullDropCellPositionGenerator() {
    }

    jinit_NullDropCellPositionGenerator_0() {
        this.jinit_BaseDropCellPositionGenerator_0()
        this.initFields_NullDropCellPositionGenerator()
        return this
    }
    static getInstance_0() {
        return NullDropCellPositionGenerator.f_instance
    }
}


