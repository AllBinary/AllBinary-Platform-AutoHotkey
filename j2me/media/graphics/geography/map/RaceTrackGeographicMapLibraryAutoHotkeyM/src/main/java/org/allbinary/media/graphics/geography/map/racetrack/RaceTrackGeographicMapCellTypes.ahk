; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellTypes extends JObject {
    f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := JNull
    f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := JNull
    f_TOP_LEFT_TURN_ROAD_CELL_TYPE := JNull
    f_TOP_RIGHT_TURN_ROAD_CELL_TYPE := JNull
    f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := JNull
    f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE := JNull
    f_START_LINE_ROAD_CELL_TYPE := JNull
    f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackGeographicMapCellTypes")
            return
        RaceTrackGeographicMapCellTypes.f_instance := RaceTrackGeographicMapCellTypes().jinit_RaceTrackGeographicMapCellTypes_0()
    }

    initFields_RaceTrackGeographicMapCellTypes() {
    }
    static getInstance_0() {
        return RaceTrackGeographicMapCellTypes.f_instance
    }
    jinit_RaceTrackGeographicMapCellTypes_0() {
        this.jinit_JObject_0()
        this.initFields_RaceTrackGeographicMapCellTypes()
        this.f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Bottom Left Turn", 1, 1, 0)
        this.f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Bottom Right Turn", 2, 1, 0)
        this.f_TOP_LEFT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Top Left Turn", 3, 1, 0)
        this.f_TOP_RIGHT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Top Right Turne", 4, 1, 0)
        this.f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Horizontal Straight", 5, 1, 0)
        this.f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Vertical Straight", 6, 1, 0)
        this.f_START_LINE_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Start Line", 7, 1, 0)
        this.f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Finish Line", 8, 1, 0)
        return this
    }
}


