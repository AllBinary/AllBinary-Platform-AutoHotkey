; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEventUtil extends JObject {
    f_geographicMapCellPositionEvent := JNull
    f_geographicMapCellPositionEventHandler := JNull

    initFields_GeographicMapCellPositionEventUtil() {
        this.f_geographicMapCellPositionEventHandler := GeographicMapCellPositionEventHandler.getInstance_0()
    }
    jinit_GeographicMapCellPositionEventUtil_1(l_anyType) {
        this.jinit_JObject_0()
        this.initFields_GeographicMapCellPositionEventUtil()
        this.f_geographicMapCellPositionEvent := GeographicMapCellPositionEvent().jinit_GeographicMapCellPositionEvent_2(l_anyType, CellPositionFactory.getInstance_0().f_NONE)
        return this
    }
    update_1(l_geographicMapCellPositionTracking) {
        this.f_geographicMapCellPositionEvent.setGeographicMapCellPosition_1(l_geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0())
        this.f_geographicMapCellPositionEventHandler.fireEvent_1(this.f_geographicMapCellPositionEvent)
    }
    remove_1(l_geographicMapCellPositionTracking) {
        this.f_geographicMapCellPositionEvent.setGeographicMapCellPosition_1(l_geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0())
        this.f_geographicMapCellPositionEventHandler.fireRemoveEvent_1(this.f_geographicMapCellPositionEvent)
    }
}


