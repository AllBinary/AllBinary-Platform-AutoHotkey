; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class StaticPathGenerator extends JObject {
    static jinterfaces := " PathGeneratorInterface "
    f_logUtil := JNull
    f_basicArrayListUtil := JNull

    initFields_StaticPathGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_StaticPathGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_StaticPathGenerator()
        PreLogUtil.put_3("Using Static Path Finding", this, CommonStrings.getInstance_0().f_CONSTRUCTOR)
        return this
    }
    init_2(l_geographicMapInterface, l_totalPaths) {
    }
    getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2(l_geographicMapCellPositionFactory, l_pathList) {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_pathList.size_0()
        l_basicGeographicMapCellPosition := JNull
        l_geographicMapCellPosition := JNull
        l_index := 0
        jforN71610 := true
        while ((jforN71610 ? (jforN71610 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_basicGeographicMapCellPosition := l_pathList.get_1(l_index)
            l_geographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(l_basicGeographicMapCellPosition.getColumn_0(), l_basicGeographicMapCellPosition.getRow_0())
            l_list.add_1(l_geographicMapCellPosition)
        }
        return l_list
    }
    createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_pathCacheFactory := PathCacheFactory.getInstance_0()
            l_mapIdInteger := l_geographicMapInterface.getAllBinaryTiledLayer_0().getDataId_0()
            l_list := l_pathCacheFactory.getOrCreate_1(l_mapIdInteger)
            if ((JR.eq(l_list, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
                l_list := BasicArrayListD().jinit_BasicArrayListD_0()
                l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
                l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
                l_id := JR.i32(PathData.getInstance_0().f_OFFSET + l_mapIdInteger.intValue_0())
                l_basicList := l_pathCacheFactory.getOrCreate_1(l_smallIntegerSingletonFactory.getAt_1(l_id))
                l_size := l_basicList.size_0()
                l_pathList := JNull
                l_index := 0
                jforN72565 := true
                while ((jforN72565 ? (jforN72565 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_pathList := this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2(l_geographicMapCellPositionFactory, l_basicList.get_1(l_index))
                    l_list.add_1(l_pathList)
                }
                l_pathCacheFactory.add_2(l_mapIdInteger, l_list)
                l_pathCacheFactory.remove_1(l_smallIntegerSingletonFactory.getAt_1(l_id))
            }
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Using Cached Path(s): ").append_1(StringUtil.getInstance_0().toString_1(l_list)).toString_0(), this, l_commonStrings.f_GET_INSTANCE)
            return l_list
        } catch Any as jcaughtN71998e {
            jcaughtN71998 := JR.caught(jcaughtN71998e)
            if (JR.instanceOf(jcaughtN71998, "Exception")) {
                l_e := jcaughtN71998
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            return BasicArrayListD().jinit_BasicArrayListD_0()
            } else {
                throw jcaughtN71998
            }
        }
    }
}


