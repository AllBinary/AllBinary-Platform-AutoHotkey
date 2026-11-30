; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AdvancedRTSLayerUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AdvancedRTSLayerUtil")
            return
        AdvancedRTSLayerUtil.f_instance := AdvancedRTSLayerUtil().jinit_AdvancedRTSLayerUtil_0()
    }

    initFields_AdvancedRTSLayerUtil() {
    }

    jinit_AdvancedRTSLayerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AdvancedRTSLayerUtil()
        return this
    }
    static getInstance_0() {
        return AdvancedRTSLayerUtil.f_instance
    }
    createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap) {
        l_hashtable := RTSLayerUtil.getInstance_0().createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap)
        l_hashtable.put_2(WorkWaypoint.f_ID, SmallIntegerSingletonFactory.getInstance_0().getAt_1(50))
        return l_hashtable
    }
}


