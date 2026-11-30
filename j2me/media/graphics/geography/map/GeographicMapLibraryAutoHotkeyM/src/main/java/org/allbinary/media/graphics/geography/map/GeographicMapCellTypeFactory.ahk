; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellTypeFactory extends JObject {
    f_logUtil := JNull
    f_geographicMapCellTypeArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapCellTypeFactory")
            return
        GeographicMapCellTypeFactory.f_instance := GeographicMapCellTypeFactory().jinit_GeographicMapCellTypeFactory_0()
    }

    initFields_GeographicMapCellTypeFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_geographicMapCellTypeArray := JR.newArray(512, JNull)
    }

    jinit_GeographicMapCellTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GeographicMapCellTypeFactory()
        return this
    }
    static getInstance_0() {
        return GeographicMapCellTypeFactory.f_instance
    }
    get_1(l_type) {
        return this.f_geographicMapCellTypeArray[l_type + 1]
    }
    getGeographicMapCellTypeArray_0() {
        return this.f_geographicMapCellTypeArray
    }
    getStartType_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getEndType_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getEmptyType_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isPath_1(l_cellType) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


