; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellPositionFactory extends GeographicMapCellPositionBaseFactory {
    f_logUtil := JNull
    static f_hashtable := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapCellPositionFactory")
            return
        GeographicMapCellPositionFactory.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }

    initFields_GeographicMapCellPositionFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_GeographicMapCellPositionFactory_0() {
        this.jinit_GeographicMapCellPositionBaseFactory_0()
        this.initFields_GeographicMapCellPositionFactory()
        return this
    }
    getInstance_1(l_geographicMapInterface) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_geographicMapCellPositionFactoryCanBeNull := GeographicMapCellPositionFactory.f_hashtable.get_1(l_allBinaryTiledLayer.getDataId_0())
        if ((l_geographicMapCellPositionFactoryCanBeNull == JNull)) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint_1(l_allBinaryTiledLayer.getDataId_0().intValue_0()).toString_0(), this, l_commonStrings.f_GET_INSTANCE)
            l_geographicMapCellPositionFactoryCanBeNull := BasicGeographicMapCellPositionFactory().jinit_BasicGeographicMapCellPositionFactory_1(l_geographicMapInterface)
            GeographicMapCellPositionFactory.f_hashtable.put_2(l_allBinaryTiledLayer.getDataId_0(), l_geographicMapCellPositionFactoryCanBeNull)
            return l_geographicMapCellPositionFactoryCanBeNull
        } else {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint_1(l_allBinaryTiledLayer.getDataId_0().intValue_0()).toString_0(), this, l_commonStrings.f_GET_INSTANCE)
            return l_geographicMapCellPositionFactoryCanBeNull
        }
    }
    static getHashtable_0() {
        return GeographicMapCellPositionFactory.f_hashtable
    }
}


