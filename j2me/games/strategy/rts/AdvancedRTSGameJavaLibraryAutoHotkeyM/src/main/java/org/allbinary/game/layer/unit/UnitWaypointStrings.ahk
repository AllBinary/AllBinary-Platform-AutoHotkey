; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class UnitWaypointStrings extends JObject {
    f_PATHING := JNull
    f_WANDERING := JNull
    f_THINKING := JNull
    f_THINKING_ABOUT_TARGET := JNull
    f_TARGET := JNull
    f_KILL := JNull
    f_STOP := JNull
    f_WAYPOINT_DESTROYED_SHORT := JNull
    f_WAYPOINT_DESTROYED := JNull
    f_ALL_VISITED_SHORT := JNull
    f_ALL_VISITED := JNull
    f_ALREADY_THERE_SHORT := JNull
    f_ALREADY_THERE := JNull
    f_NEXT_PATH_NODE := JNull
    f__ALL_VISITED_SHORT := JNull
    f__ALREADY_THERE_SHORT := JNull
    f_VISITED_MOST_OF_THE_PATH := JNull
    f_RETURNING_AS_WAYPOINT_PATH_LIST := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UnitWaypointStrings")
            return
        UnitWaypointStrings.f_instance := UnitWaypointStrings().jinit_UnitWaypointStrings_0()
    }

    initFields_UnitWaypointStrings() {
        this.f_PATHING := "Pathing"
        this.f_WANDERING := "Order?"
        this.f_THINKING := "Thinking"
        this.f_THINKING_ABOUT_TARGET := "Hmmm"
        this.f_TARGET := "Target"
        this.f_KILL := "Kill!"
        this.f_STOP := "Stop"
        this.f_WAYPOINT_DESTROYED_SHORT := "Uh Oh"
        this.f_WAYPOINT_DESTROYED := "Waypoint Destroyed"
        this.f_ALL_VISITED_SHORT := "Arrived"
        this.f_ALL_VISITED := "All Visited"
        this.f_ALREADY_THERE_SHORT := "Again?"
        this.f_ALREADY_THERE := "Already There"
        this.f_NEXT_PATH_NODE := (CommonLabels.getInstance_0().f_NEXT . " Path Node")
        this.f__ALL_VISITED_SHORT := " Arrived"
        this.f__ALREADY_THERE_SHORT := " Again?"
        this.f_VISITED_MOST_OF_THE_PATH := " visited most of the path"
        this.f_RETURNING_AS_WAYPOINT_PATH_LIST := " returning as waypointPathsList was runningWaypointPathList"
    }

    jinit_UnitWaypointStrings_0() {
        this.jinit_JObject_0()
        this.initFields_UnitWaypointStrings()
        return this
    }
    static getInstance_0() {
        return UnitWaypointStrings.f_instance
    }
}


