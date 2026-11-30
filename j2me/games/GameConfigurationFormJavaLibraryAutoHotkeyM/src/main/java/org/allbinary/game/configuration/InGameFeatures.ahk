; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class InGameFeatures extends Init {

    initFields_InGameFeatures() {
    }

    jinit_InGameFeatures_0() {
        this.jinit_Init_0()
        this.initFields_InGameFeatures()
        return this
    }
    init_0() {
        l_LABEL := "Screen Buttons"
        l_orientationData := OrientationData.getInstance_0()
        l_exclusiveOrientationSensorVector := GameFeatureChoiceGroups.getExclusiveInstance_0().get_0().get_1(l_orientationData.f_ORIENTATION_SENSOR_INPUT)
        l_inGameFeatureChoiceGroups := InGameFeatureChoiceGroups.getExclusiveInstance_0()
        if ((l_exclusiveOrientationSensorVector != JNull)) {
            l_inGameExclusiveOrientationSensorVectorCanBeNull := l_inGameFeatureChoiceGroups.get_0().get_1(l_orientationData.f_ORIENTATION_SENSOR_INPUT)
            if ((l_inGameExclusiveOrientationSensorVectorCanBeNull == JNull)) {
                this.addToInGameMenu_0()
            } else {
                l_inGameExclusiveOrientationSensorVector := l_inGameExclusiveOrientationSensorVectorCanBeNull
                if ((l_inGameExclusiveOrientationSensorVector.size_0() == 0)) {
                    this.addToInGameMenu_0()
                }
            }
        }
        l_features := Features.getInstance_0()
        if (((l_features.isFeature_1(TouchFeatureFactory.getInstance_0().f_SHOW_SCREEN_BUTTONS) || l_features.isFeature_1(TouchFeatureFactory.getInstance_0().f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) || l_features.isFeature_1(TouchFeatureFactory.getInstance_0().f_HIDE_SCREEN_BUTTONS))) {
            l_exclusiveScreenButtonsVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_touchFeatureFactory := TouchFeatureFactory.getInstance_0()
            l_exclusiveScreenButtonsVector.add_1(l_touchFeatureFactory.f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)
            l_exclusiveScreenButtonsVector.add_1(l_touchFeatureFactory.f_SHOW_SCREEN_BUTTONS)
            l_exclusiveScreenButtonsVector.add_1(l_touchFeatureFactory.f_HIDE_SCREEN_BUTTONS)
            l_inGameFeatureChoiceGroups.add_2(l_LABEL, l_exclusiveScreenButtonsVector)
        }
    }
    addToInGameMenu_0() {
        l_orientationData := OrientationData.getInstance_0()
        l_inGameExclusiveOrientationSensorVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_inGameExclusiveOrientationSensorVector.add_1(SensorFeatureFactory.getInstance_0().f_ORIENTATION_SENSORS)
        l_inGameExclusiveOrientationSensorVector.add_1(SensorFeatureFactory.getInstance_0().f_NO_ORIENTATION)
        InGameFeatureChoiceGroups.getExclusiveInstance_0().add_2(l_orientationData.f_ORIENTATION_SENSOR_INPUT, l_inGameExclusiveOrientationSensorVector)
    }
    isAny_0() {
        l_features := Features.getInstance_0()
        l_touchFeatureFactory := TouchFeatureFactory.getInstance_0()
        if (((l_features.isFeature_1(l_touchFeatureFactory.f_SHOW_SCREEN_BUTTONS) || l_features.isFeature_1(l_touchFeatureFactory.f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) || l_features.isFeature_1(l_touchFeatureFactory.f_HIDE_SCREEN_BUTTONS))) {
            return true
        }
        l_exclusiveOrientationSensorVector := GameFeatureChoiceGroups.getExclusiveInstance_0().get_0().get_1(OrientationData.getInstance_0().f_ORIENTATION_SENSOR_INPUT)
        if ((l_exclusiveOrientationSensorVector != JNull)) {
            return true
        }
        return false
    }
}


