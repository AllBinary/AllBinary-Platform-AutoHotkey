; Generated Code Do Not Modify

class AppTest extends JObject {

    initFields_AppTest() {
    }

    jinit_AppTest_0() {
        this.jinit_JObject_0()
        this.initFields_AppTest()
        return this
    }
    testAddition_0() {
        Assertions.assertEquals_2(2, JR.i32(1 + 1))
    }
    testStringEquality_0() {
        l_expected := "Hello World!"
        l_actual := "Hello World!"
        Assertions.assertEquals_2(l_expected, l_actual)
    }
    testBooleanAssertions_0() {
        Assertions.assertTrue_1(true)
        Assertions.assertFalse_1(false)
    }
}


