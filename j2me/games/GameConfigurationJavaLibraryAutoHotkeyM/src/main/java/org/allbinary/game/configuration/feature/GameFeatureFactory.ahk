; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GameFeatureFactory extends JObject {
    f_SOUND := JNull
    f_MUSIC := JNull
    f_SCREEN_SHAKE := JNull
    f_POST_IMAGE_LOADING_MODIFICATION := JNull
    f_HEALTH_BARS := JNull
    f_DAMAGE_FLOATERS := JNull
    f_GAME_INPUT_LAYER_PROCESSOR := JNull
    f_ARTIFICIAL_INTELLEGENCE_PROCESSOR := JNull
    f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR := JNull
    f_TICKABLE_LAYER_PROCESSOR := JNull
    f_CHEATING := JNull
    f_DROPPED_ITEMS := JNull
    f_DROPPED_ITEMS_FROM_DEATH := JNull
    f_TEST_DESTROYED_LAYER_PROCESSOR := JNull
    f_COLLISIONS_WITH_SOURCE := JNull
    f_COLLISIONS_FORCED_TWO_DIMENSIONAL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameFeatureFactory")
            return
        GameFeatureFactory.f_instance := GameFeatureFactory().jinit_GameFeatureFactory_0()
    }

    initFields_GameFeatureFactory() {
        this.f_SOUND := GameFeature().jinit_GameFeature_1("Sound")
        this.f_MUSIC := GameFeature().jinit_GameFeature_1("Music")
        this.f_SCREEN_SHAKE := Feature().jinit_Feature_1("Screen Shake")
        this.f_POST_IMAGE_LOADING_MODIFICATION := Feature().jinit_Feature_1("Post Image Loading Modification (Scaling, Rotation, or Other)")
        this.f_HEALTH_BARS := GameFeature().jinit_GameFeature_1("Health Bars")
        this.f_DAMAGE_FLOATERS := GameFeature().jinit_GameFeature_1("Damage Floaters")
        this.f_GAME_INPUT_LAYER_PROCESSOR := GameFeature().jinit_GameFeature_1("Game Input Layer Processor")
        this.f_ARTIFICIAL_INTELLEGENCE_PROCESSOR := GameFeature().jinit_GameFeature_1("Artificial Intelligence Layer Processor")
        this.f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR := GameFeature().jinit_GameFeature_1("Collidable Interface Layer Processor")
        this.f_TICKABLE_LAYER_PROCESSOR := GameFeature().jinit_GameFeature_1("Tickable Layer Processor")
        this.f_CHEATING := GameFeature().jinit_GameFeature_1("Cheating")
        this.f_DROPPED_ITEMS := GameFeature().jinit_GameFeature_1("Drops")
        this.f_DROPPED_ITEMS_FROM_DEATH := GameFeature().jinit_GameFeature_1("Drops from Dead")
        this.f_TEST_DESTROYED_LAYER_PROCESSOR := GameFeature().jinit_GameFeature_1("Destroyed Layer Processor")
        this.f_COLLISIONS_WITH_SOURCE := GameFeature().jinit_GameFeature_1("Allow Collisions With Source")
        this.f_COLLISIONS_FORCED_TWO_DIMENSIONAL := GameFeature().jinit_GameFeature_1("Collisions Forced Two Dimensional")
    }
    static getInstance_0() {
        return GameFeatureFactory.f_instance
    }
    jinit_GameFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameFeatureFactory()
        return this
    }
}


