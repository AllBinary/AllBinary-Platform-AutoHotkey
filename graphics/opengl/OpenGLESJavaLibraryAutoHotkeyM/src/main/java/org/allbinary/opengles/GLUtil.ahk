; Generated Code Do Not Modify
; package org.allbinary.opengles

class GLUtil extends JObject {
    f_BYTES_PER_FLOAT := 0
    f_NULL_FLOAT_BUFFER := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GLUtil")
            return
        GLUtil.f_instance := GLUtil().jinit_GLUtil_0()
    }

    initFields_GLUtil() {
        this.f_BYTES_PER_FLOAT := 4
        this.f_NULL_FLOAT_BUFFER := ByteBuffer.allocateDirect_1(0).asFloatBuffer_0()
    }

    jinit_GLUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GLUtil()
        return this
    }
    static getInstance_0() {
        return GLUtil.f_instance
    }
    makeFloatBuffer3_3(l_p_a, l_p_b, l_p_c) {
        l_b := ByteBuffer.allocateDirect_1(JR.i32(3 * this.f_BYTES_PER_FLOAT))
        l_b.order_1(ByteOrder.nativeOrder_0())
        l_buffer := l_b.asFloatBuffer_0()
        l_buffer.put_1(l_p_a)
        l_buffer.put_1(l_p_b)
        l_buffer.put_1(l_p_c)
        this.position_2(l_buffer, 0)
        return l_buffer
    }
    makeFloatBuffer4_4(l_p_a, l_p_b, l_p_c, l_p_d) {
        l_b := ByteBuffer.allocateDirect_1(JR.i32(4 * this.f_BYTES_PER_FLOAT))
        l_b.order_1(ByteOrder.nativeOrder_0())
        l_buffer := l_b.asFloatBuffer_0()
        l_buffer.put_1(l_p_a)
        l_buffer.put_1(l_p_b)
        l_buffer.put_1(l_p_c)
        l_buffer.put_1(l_p_d)
        this.position_2(l_buffer, 0)
        return l_buffer
    }
    makeFloatBuffer_1(l_byteBuffer) {
        l_b := ByteBuffer.allocateDirect_1((l_byteBuffer.limit_0() * this.f_BYTES_PER_FLOAT))
        l_b.order_1(ByteOrder.nativeOrder_0())
        l_buffer := l_b.asFloatBuffer_0()
        l_unsigned := 0
        l_v := 0.0
        while (l_byteBuffer.hasRemaining_0()) {
            l_unsigned := ((JR.d2i(l_byteBuffer.get_0())) & 0xFF)
            l_v := JR.f32(JR.fdiv((JR.f32(l_unsigned)), JR.f32(255.0)))
            l_buffer.put_1(l_v)
        }
        this.position_2(l_buffer, 0)
        return l_buffer
    }
    position_2(l_buffer, l_newPosition) {
        return l_buffer.position_1(l_newPosition)
    }
    rotateUVs_4(l_uvs, l_angleDegrees, l_pivotU, l_pivotV) {
        l_angleRad := Math.toRadians_1(Float(l_angleDegrees))
        l_cosA := Math.cos_1(l_angleRad)
        l_sinA := Math.sin_1(l_angleRad)
        l_i := 0
        jforN67655 := true
        while ((jforN67655 ? (jforN67655 := false, true) : (l_i := JR.i32(l_i + 2), true)) && ((l_i < l_uvs.Length))) {
            l_u := l_uvs[l_i + 1]
            l_v := l_uvs[JR.i32(l_i + 1) + 1]
            l_du := JR.f32(l_u - l_pivotU)
            l_dv := JR.f32(l_v - l_pivotV)
            l_ru := JR.f32(JR.f32((((Float(l_du) * l_cosA) - (Float(l_dv) * l_sinA)))) + l_pivotU)
            l_rv := JR.f32(JR.f32((((Float(l_du) * l_sinA) + (Float(l_dv) * l_cosA)))) + l_pivotV)
            l_uvs[l_i + 1] := l_ru
            l_uvs[JR.i32(l_i + 1) + 1] := l_rv
        }
    }
}


