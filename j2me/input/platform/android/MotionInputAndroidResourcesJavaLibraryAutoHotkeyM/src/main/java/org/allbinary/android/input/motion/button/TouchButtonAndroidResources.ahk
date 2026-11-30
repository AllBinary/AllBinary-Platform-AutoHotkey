; Generated Code Do Not Modify
; package org.allbinary.android.input.motion.button

class TouchButtonAndroidResources extends Init {

    initFields_TouchButtonAndroidResources() {
    }

    jinit_TouchButtonAndroidResources_0() {
        this.jinit_Init_0()
        this.initFields_TouchButtonAndroidResources()
        return this
    }
    init_0() {
        l_resourceUtil := ResourceUtil.getInstance_0()
        l_androidResources := AndroidResources.getInstance_0()
        l_RESOURCE_STRING_ARRAY := [TouchButtonBlankResource.getInstance_0(), TouchButtonGenericActionResource.getInstance_0(), TouchButtonStartResource.getInstance_0(), TouchButtonUpResource.getInstance_0(), TouchButtonDownResource.getInstance_0(), TouchButtonTurnLeftResource.getInstance_0(), TouchButtonTurnRightResource.getInstance_0(), TouchButtonStrafeLeftResource.getInstance_0(), TouchButtonStrafeRightResource.getInstance_0()]
        l_RESOURCE_ARRAY := JR.newArray(l_RESOURCE_STRING_ARRAY.Length, 0)
        if ((CommonButtons.getInstance_0().f_STANDARD_BUTTON_SIZE == 128)) {
            l_RESOURCE_ARRAY[1] := l_androidResources.f_raw.f_touch_button_128_by_128
            l_RESOURCE_ARRAY[2] := l_androidResources.f_raw.f_touch_button_generic_action_128_by_128
            l_RESOURCE_ARRAY[3] := l_androidResources.f_raw.f_touch_button_start_128_by_128
            l_RESOURCE_ARRAY[4] := l_androidResources.f_raw.f_touch_button_up_arrow_128_by_128
            l_RESOURCE_ARRAY[5] := l_androidResources.f_raw.f_touch_button_down_arrow_128_by_128
            l_RESOURCE_ARRAY[6] := l_androidResources.f_raw.f_touch_button_turn_left_arrow_128_by_128
            l_RESOURCE_ARRAY[7] := l_androidResources.f_raw.f_touch_button_turn_right_arrow_128_by_128
            l_RESOURCE_ARRAY[8] := l_androidResources.f_raw.f_touch_button_strafe_left_arrow_128_by_128
            l_RESOURCE_ARRAY[9] := l_androidResources.f_raw.f_touch_button_strafe_right_arrow_128_by_128
            if (OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
                l_resourceUtil.addResource_2(l_RESOURCE_STRING_ARRAY[3].f_HINT, JInteger.valueOf_1(l_androidResources.f_raw.f_ouya_o))
            }
        } else {
            l_RESOURCE_ARRAY[1] := l_androidResources.f_raw.f_touch_button_64_by_64
            l_RESOURCE_ARRAY[2] := l_androidResources.f_raw.f_touch_button_generic_action_64_by_64
            l_RESOURCE_ARRAY[3] := l_androidResources.f_raw.f_touch_button_start_64_by_64
            l_RESOURCE_ARRAY[4] := l_androidResources.f_raw.f_touch_button_up_arrow_64_by_64
            l_RESOURCE_ARRAY[5] := l_androidResources.f_raw.f_touch_button_down_arrow_64_by_64
            l_RESOURCE_ARRAY[6] := l_androidResources.f_raw.f_touch_button_turn_left_arrow_64_by_64
            l_RESOURCE_ARRAY[7] := l_androidResources.f_raw.f_touch_button_turn_right_arrow_64_by_64
            l_RESOURCE_ARRAY[8] := l_androidResources.f_raw.f_touch_button_strafe_left_arrow_64_by_64
            l_RESOURCE_ARRAY[9] := l_androidResources.f_raw.f_touch_button_strafe_right_arrow_64_by_64
        }
        l_index := 0
        jforN70306 := true
        while ((jforN70306 ? (jforN70306 := false, true) : (l_index++, true)) && ((l_index < l_RESOURCE_ARRAY.Length))) {
            l_resourceUtil.addResource_2(l_RESOURCE_STRING_ARRAY[l_index + 1].f_RESOURCE, JInteger.valueOf_1(l_RESOURCE_ARRAY[l_index + 1]))
        }
    }
}


