; Generated Code Do Not Modify
; package org.allbinary.time

class TimeTypeTest extends JObject {

    initFields_TimeTypeTest() {
    }

    jinit_TimeTypeTest_0() {
        this.jinit_JObject_0()
        this.initFields_TimeTypeTest()
        return this
    }
    static millisForHourLocal_1(l_hour) {
        l_cal := Calendar.getInstance_0()
        l_cal.set_2(Calendar.f_HOUR_OF_DAY, l_hour)
        l_cal.set_2(Calendar.f_MINUTE, 0)
        l_cal.set_2(Calendar.f_SECOND, 0)
        l_cal.set_2(Calendar.f_MILLISECOND, 0)
        return l_cal.getTimeInMillis_0()
    }
    isNight_returnsTrue_for_hours_less_than_6_0() {
        for l_h in JR.each([0, 1, 2, 3, 4, 5]) {
            l_util := TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(l_h)
            Assertions.assertTrue_2(l_util.isNight_0(), ("Expected night for hour=" . JR.str(l_h)))
        }
    }
    isNight_returnsTrue_for_hours_greater_than_18_0() {
        for l_h in JR.each([19, 20, 21, 22, 23]) {
            l_util := TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(l_h)
            Assertions.assertTrue_2(l_util.isNight_0(), ("Expected night for hour=" . JR.str(l_h)))
        }
    }
    isNight_returnsFalse_for_boundary_hours_6_and_18_0() {
        for l_h in JR.each([6, 18]) {
            l_util := TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(l_h)
            Assertions.assertFalse_2(l_util.isNight_0(), ("Expected day for boundary hour=" . JR.str(l_h)))
        }
    }
    getNightOrDay_returns_expected_label_0() {
        l_nightUtil := TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(0)
        Assertions.assertEquals_2(l_nightUtil.f_NIGHT, l_nightUtil.getNightOrDay_0())
        l_dayUtil := TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(12)
        Assertions.assertEquals_2(l_dayUtil.f_DAY, l_dayUtil.getNightOrDay_0())
    }
    getHourOfDay_long_converts_epoch_to_local_hour_0() {
        l_util := TimeTypeUtil().jinit_TimeTypeUtil_0()
        for l_h in JR.each([0, 6, 12, 18, 23]) {
            l_millis := TimeTypeTest.millisForHourLocal_1(l_h)
            Assertions.assertEquals_3(l_h, l_util.getHourOfDay_1(l_millis), ("Hour mismatch for h=" . JR.str(l_h)))
        }
    }
    isNight_long_expected_ranges_0() {
        l_util := TimeTypeUtil().jinit_TimeTypeUtil_0()
        for l_h in JR.each([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23]) {
            l_millis := TimeTypeTest.millisForHourLocal_1(l_h)
            Assertions.assertTrue_2(l_util.isNight_1(l_millis), ("Expected night for hour=" . JR.str(l_h)))
        }
        for l_h in JR.each([6, 7, 12, 18]) {
            l_millis := TimeTypeTest.millisForHourLocal_1(l_h)
            Assertions.assertFalse_2(l_util.isNight_1(l_millis), ("Expected day for hour=" . JR.str(l_h)))
        }
    }
    getNightOrDay_long_consistency_0() {
        l_util := TimeTypeUtil().jinit_TimeTypeUtil_0()
        l_nightMillis := TimeTypeTest.millisForHourLocal_1(0)
        l_dayMillis := TimeTypeTest.millisForHourLocal_1(12)
        Assertions.assertEquals_2(l_util.f_NIGHT, l_util.getNightOrDay_1(l_nightMillis))
        Assertions.assertEquals_2(l_util.f_DAY, l_util.getNightOrDay_1(l_dayMillis))
    }
    boundaries_day_for_long_based_api_0() {
        l_util := TimeTypeUtil().jinit_TimeTypeUtil_0()
        for l_h in JR.each([6, 18]) {
            l_millis := TimeTypeTest.millisForHourLocal_1(l_h)
            Assertions.assertFalse_1(l_util.isNight_1(l_millis))
            Assertions.assertEquals_2(l_util.f_DAY, l_util.getNightOrDay_1(l_millis))
        }
    }
    constants_accessible_and_stable_0() {
        l_util := TimeTypeUtil().jinit_TimeTypeUtil_0()
        Assertions.assertEquals_2("Night", l_util.f_NIGHT)
        Assertions.assertEquals_2("Day", l_util.f_DAY)
    }
    getInstance_returns_same_singleton_0() {
        l_a := TimeTypeUtil.getInstance_0()
        l_b := TimeTypeUtil.getInstance_0()
        Assertions.assertSame_2(l_a, l_b)
    }
}

class TimeTypeTest_TestableTimeTypeUtil extends TimeTypeUtil {
    f_hour := 0

    initFields_TimeTypeTest_TestableTimeTypeUtil() {
    }
        jinit_TimeTypeTest_TestableTimeTypeUtil_1(l_hour) {
            this.jinit_TimeTypeUtil_0()
            this.initFields_TimeTypeTest_TestableTimeTypeUtil()
            this.f_hour := l_hour
            return this
        }
        getHourOfDay_0() {
            return this.f_hour
        }
}


