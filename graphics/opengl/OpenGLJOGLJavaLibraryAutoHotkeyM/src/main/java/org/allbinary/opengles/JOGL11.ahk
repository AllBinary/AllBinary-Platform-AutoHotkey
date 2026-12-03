; Generated Code Do Not Modify
; package org.allbinary.opengles

class JOGL11 extends JOGL10 {
    static jinterfaces := " GL11 "
    f_gl11 := JNull

    initFields_JOGL11() {
    }
    jinit_JOGL11_1(l_gl) {
        this.jinit_JOGL11_2(l_gl, l_gl)
        return this
    }
    jinit_JOGL11_2(l_gl, l_gl2) {
        this.jinit_JOGL10_2(l_gl, l_gl2)
        this.initFields_JOGL11()
        this.f_gl11 := this.getJOGLGL_0()
        return this
    }
    glBindBuffer_2(l_target, l_buffer) {
        this.f_gl11.glBindBuffer_2(l_target, l_buffer)
    }
    glBufferData_4(l_target, l_size, l_data, l_usage) {
        this.f_gl11.glBufferData_4(l_target, l_size, l_data, l_usage)
    }
    glBufferSubData_4(l_target, l_offset, l_size, l_data) {
        this.f_gl11.glBufferSubData_4(l_target, l_offset, l_size, l_data)
    }
    glClipPlanef_3(l_plane, l_equation, l_offset) {
        this.f_gl11.glClipPlanef_3(l_plane, l_equation, l_offset)
    }
    glClipPlanef_2(l_plane, l_equation) {
        this.f_gl11.glClipPlanef_2(l_plane, l_equation)
    }
    glColor4ub_4(l_red, l_green, l_blue, l_alpha) {
        this.f_gl11.glColor4ub_4(l_red, l_green, l_blue, l_alpha)
    }
    glColorPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset) {
        this.f_gl11.glColorPointer_4(l_size, l_type, l_stride, l_offset)
    }
    glDeleteBuffers_3(l_n, l_buffers, l_offset) {
        this.f_gl11.glDeleteBuffers_3(l_n, l_buffers, l_offset)
    }
    glDeleteBuffers_2(l_n, l_buffers) {
        this.f_gl11.glDeleteBuffers_2(l_n, l_buffers)
    }
    glDrawElements_4_int_int_int_int(l_mode, l_count, l_type, l_offset) {
        this.f_gl11.glDrawElements_4(l_mode, l_count, l_type, l_offset)
    }
    glGenBuffers_3(l_n, l_buffers, l_offset) {
        this.f_gl11.glGenBuffers_3(l_n, l_buffers, l_offset)
    }
    glGenBuffers_2(l_n, l_buffers) {
        this.f_gl11.glGenBuffers_2(l_n, l_buffers)
    }
    glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset)
    }
    glGetBufferParameteriv_3(l_target, l_pname, l_params) {
        this.f_gl11.glGetBufferParameteriv_3(l_target, l_pname, l_params)
    }
    glGetClipPlanef_3(l_pname, l_eqn, l_offset) {
        this.f_gl11.glGetClipPlanef_3(l_pname, l_eqn, l_offset)
    }
    glGetClipPlanef_2(l_pname, l_eqn) {
        this.f_gl11.glGetClipPlanef_2(l_pname, l_eqn)
    }
    glGetFloatv_3(l_pname, l_params, l_offset) {
        this.f_gl11.glGetFloatv_3(l_pname, l_params, l_offset)
    }
    glGetFloatv_2(l_pname, l_params) {
        this.f_gl11.glGetFloatv_2(l_pname, l_params)
    }
    glGetLightfv_4(l_light, l_pname, l_params, l_offset) {
        this.f_gl11.glGetLightfv_4(l_light, l_pname, l_params, l_offset)
    }
    glGetLightfv_3(l_light, l_pname, l_params) {
        this.f_gl11.glGetLightfv_3(l_light, l_pname, l_params)
    }
    glGetMaterialfv_4(l_face, l_pname, l_params, l_offset) {
        this.f_gl11.glGetMaterialfv_4(l_face, l_pname, l_params, l_offset)
    }
    glGetMaterialfv_3(l_face, l_pname, l_params) {
        this.f_gl11.glGetMaterialfv_3(l_face, l_pname, l_params)
    }
    glGetTexEnviv_4(l_env, l_pname, l_params, l_offset) {
        this.f_gl11.glGetTexEnviv_4(l_env, l_pname, l_params, l_offset)
    }
    glGetTexEnviv_3(l_env, l_pname, l_params) {
        this.f_gl11.glGetTexEnviv_3(l_env, l_pname, l_params)
    }
    glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset)
    }
    glGetTexParameterfv_3(l_target, l_pname, l_params) {
        this.f_gl11.glGetTexParameterfv_3(l_target, l_pname, l_params)
    }
    glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset)
    }
    glGetTexParameteriv_3(l_target, l_pname, l_params) {
        this.f_gl11.glGetTexParameteriv_3(l_target, l_pname, l_params)
    }
    glIsBuffer_1(l_buffer) {
        return this.f_gl11.glIsBuffer_1(l_buffer)
    }
    glIsEnabled_1(l_cap) {
        return this.f_gl11.glIsEnabled_1(l_cap)
    }
    glIsTexture_1(l_texture) {
        return this.f_gl11.glIsTexture_1(l_texture)
    }
    glNormalPointer_3_int_int_int(l_type, l_stride, l_offset) {
        this.f_gl11.glNormalPointer_3(l_type, l_stride, l_offset)
    }
    glPointParameterf_2(l_pname, l_param) {
        this.f_gl11.glPointParameterf_2(l_pname, l_param)
    }
    glPointParameterfv_3(l_pname, l_params, l_offset) {
        this.f_gl11.glPointParameterfv_3(l_pname, l_params, l_offset)
    }
    glPointParameterfv_2(l_pname, l_params) {
        this.f_gl11.glPointParameterfv_2(l_pname, l_params)
    }
    glTexCoordPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset) {
        this.f_gl11.glTexCoordPointer_4(l_size, l_type, l_stride, l_offset)
    }
    glTexEnvi_3(l_target, l_pname, l_param) {
        this.f_gl11.glTexEnvi_3(l_target, l_pname, l_param)
    }
    glTexEnviv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glTexEnviv_4(l_target, l_pname, l_params, l_offset)
    }
    glTexEnviv_3(l_target, l_pname, l_params) {
        this.f_gl11.glTexEnviv_3(l_target, l_pname, l_params)
    }
    glTexParameterfv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glTexParameterfv_4(l_target, l_pname, l_params, l_offset)
    }
    glTexParameterfv_3(l_target, l_pname, l_params) {
        this.f_gl11.glTexParameterfv_3(l_target, l_pname, l_params)
    }
    glTexParameteri_3(l_target, l_pname, l_param) {
        this.f_gl11.glTexParameteri_3(l_target, l_pname, l_param)
    }
    glTexParameteriv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glTexParameteriv_4(l_target, l_pname, l_params, l_offset)
    }
    glTexParameteriv_3(l_target, l_pname, l_params) {
        this.f_gl11.glTexParameteriv_3(l_target, l_pname, l_params)
    }
    glTexParameterxv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl11.glTexParameteriv_4(l_target, l_pname, l_params, l_offset)
    }
    glVertexPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset) {
        this.f_gl11.glVertexPointer_4(l_size, l_type, l_stride, l_offset)
    }
    glColorPointer_4_int_int_int_Buffer(a1, a2, a3, a4) {
        return JR.superCall(JOGL10, this, "glColorPointer_4", "glColorPointer_4", a1, a2, a3, a4)
    }
    glColorPointer_4(a1, a2, a3, a4) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isInt(a4))
            return this.glColorPointer_4_int_int_int_int(a1, a2, a3, a4)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isA(a4, "JBuffer"))
            return this.glColorPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
        return this.glColorPointer_4_int_int_int_int(a1, a2, a3, a4)
    }
    glDrawElements_4_int_int_int_Buffer(a1, a2, a3, a4) {
        return JR.superCall(JOGL10, this, "glDrawElements_4", "glDrawElements_4", a1, a2, a3, a4)
    }
    glDrawElements_4(a1, a2, a3, a4) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isInt(a4))
            return this.glDrawElements_4_int_int_int_int(a1, a2, a3, a4)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isA(a4, "JBuffer"))
            return this.glDrawElements_4_int_int_int_Buffer(a1, a2, a3, a4)
        return this.glDrawElements_4_int_int_int_int(a1, a2, a3, a4)
    }
    glNormalPointer_3_int_int_Buffer(a1, a2, a3) {
        return JR.superCall(JOGL10, this, "glNormalPointer_3", "glNormalPointer_3", a1, a2, a3)
    }
    glNormalPointer_3(a1, a2, a3) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3))
            return this.glNormalPointer_3_int_int_int(a1, a2, a3)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isA(a3, "JBuffer"))
            return this.glNormalPointer_3_int_int_Buffer(a1, a2, a3)
        return this.glNormalPointer_3_int_int_int(a1, a2, a3)
    }
    glTexCoordPointer_4_int_int_int_Buffer(a1, a2, a3, a4) {
        return JR.superCall(JOGL10, this, "glTexCoordPointer_4", "glTexCoordPointer_4", a1, a2, a3, a4)
    }
    glTexCoordPointer_4(a1, a2, a3, a4) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isInt(a4))
            return this.glTexCoordPointer_4_int_int_int_int(a1, a2, a3, a4)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isA(a4, "JBuffer"))
            return this.glTexCoordPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
        return this.glTexCoordPointer_4_int_int_int_int(a1, a2, a3, a4)
    }
    glVertexPointer_4_int_int_int_Buffer(a1, a2, a3, a4) {
        return JR.superCall(JOGL10, this, "glVertexPointer_4", "glVertexPointer_4", a1, a2, a3, a4)
    }
    glVertexPointer_4(a1, a2, a3, a4) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isInt(a4))
            return this.glVertexPointer_4_int_int_int_int(a1, a2, a3, a4)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isA(a4, "JBuffer"))
            return this.glVertexPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
        return this.glVertexPointer_4_int_int_int_int(a1, a2, a3, a4)
    }
}


