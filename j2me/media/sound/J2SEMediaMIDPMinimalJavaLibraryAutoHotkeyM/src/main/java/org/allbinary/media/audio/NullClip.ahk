; Generated Code Do Not Modify
; package org.allbinary.media.audio

class NullClip extends JObject {
    static jinterfaces := " Clip "
    static f_NULL_CONTROL := JNull

    static __New() {
        if (this.Prototype.__Class != "NullClip")
            return
        NullClip.f_NULL_CONTROL := NullJ2SEControl().jinit_NullJ2SEControl_1(BooleanControl.f_Type.f_MUTE)
    }

    initFields_NullClip() {
    }

    jinit_NullClip_0() {
        this.jinit_JObject_0()
        this.initFields_NullClip()
        return this
    }
    open_4(l_format, l_data, l_offset, l_bufferSize) {
    }
    open_1(l_stream) {
    }
    getFrameLength_0() {
        return 0
    }
    getMicrosecondLength_0() {
        return 0
    }
    setFramePosition_1(l_frames) {
    }
    setMicrosecondPosition_1(l_microseconds) {
    }
    setLoopPoints_2(l_start, l_end) {
    }
    loop_1(l_count) {
    }
    drain_0() {
    }
    flush_0() {
    }
    start_0() {
    }
    stop_0() {
    }
    isRunning_0() {
        return false
    }
    isActive_0() {
        return false
    }
    getFormat_0() {
        return NullAudioFormat.f_NULL_AUDIO_FORMAT
    }
    getBufferSize_0() {
        return 0
    }
    available_0() {
        return 0
    }
    getFramePosition_0() {
        return 0
    }
    getLongFramePosition_0() {
        return 0
    }
    getMicrosecondPosition_0() {
        return 0
    }
    getLevel_0() {
        return JR.f32(0.0)
    }
    getLineInfo_0() {
        return Info().jinit_Info_2(JR.getClass(this), NullAudioFormat.f_NULL_AUDIO_FORMAT)
    }
    open_0() {
    }
    close_0() {
    }
    isOpen_0() {
        return false
    }
    getControls_0() {
        return JR.newArray(0, JNull)
    }
    isControlSupported_1(l_control) {
        return false
    }
    getControl_1(l_control) {
        return NullClip.f_NULL_CONTROL
    }
    addLineListener_1(l_listener) {
    }
    removeLineListener_1(l_listener) {
    }
}


