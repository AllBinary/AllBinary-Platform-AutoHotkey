; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class AllBinaryOrientationSensor extends AllBinarySensor {
    f_sensorDataFloatArray := JNull
    f_listener := JNull
    static f_NULL_ALLBINARY_ORIENTATION_SENSOR := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryOrientationSensor")
            return
        AllBinaryOrientationSensor.f_NULL_ALLBINARY_ORIENTATION_SENSOR := AllBinaryOrientationSensor().jinit_AllBinaryOrientationSensor_0()
    }

    initFields_AllBinaryOrientationSensor() {
        this.f_sensorDataFloatArray := PrimitiveFloatUtil.getArrayInstance_0()
        this.f_listener := NoCompleteMotionGestureInputEventListener.getInstance_0()
    }
    setCompleteMotionGestureInputEventListener_1(l_completeMotionGestureInputEventListenerInterface) {
        this.f_listener := l_completeMotionGestureInputEventListenerInterface
    }
    jinit_AllBinaryOrientationSensor_0() {
        this.jinit_AllBinarySensor_0()
        this.initFields_AllBinaryOrientationSensor()
        return this
    }
    getOrientation_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
}


