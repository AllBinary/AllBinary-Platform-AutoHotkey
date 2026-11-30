; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class DynamicRaceTracksPathPrinter extends RaceTracksPathPrinter {
    f_logUtil := JNull

    initFields_DynamicRaceTracksPathPrinter() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_DynamicRaceTracksPathPrinter_0() {
        this.jinit_RaceTracksPathPrinter_0()
        this.initFields_DynamicRaceTracksPathPrinter()
        return this
    }
    printAllPaths_3(l_raceTrackGeographicMapInterfaceFactoryInterface, l_pathFindingInfo, l_size) {
        try {
            l_index := 0
            jforN70589 := true
            while ((jforN70589 ? (jforN70589 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_geographicMapInterface := l_raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance_1(SmallIntegerSingletonFactory.getInstance_0().getAt_1(l_index))
                l_list := PathGenerator.getInstance_0().createList_4(l_geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0(), l_pathFindingInfo, 10)
                System.f_out.println_1(("Track " . JR.str(l_index)))
                this.printPaths_1(l_list)
            }
        } catch Any as jcaughtN70581e {
            jcaughtN70581 := JR.caught(jcaughtN70581e)
            if (JR.instanceOf(jcaughtN70581, "Exception")) {
                l_e := jcaughtN70581
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN70581
            }
        }
    }
}


