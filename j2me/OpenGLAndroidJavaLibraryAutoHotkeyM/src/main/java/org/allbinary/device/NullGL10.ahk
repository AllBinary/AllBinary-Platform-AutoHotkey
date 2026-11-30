; Generated Code Do Not Modify
; package org.allbinary.device

class NullGL10 extends JObject {
    static jinterfaces := " GL10 "
    static f_NULL_GL10 := JNull

    static __New() {
        if (this.Prototype.__Class != "NullGL10")
            return
        NullGL10.f_NULL_GL10 := NullGL10().jinit_NullGL10_0()
    }

    initFields_NullGL10() {
    }

    jinit_NullGL10_0() {
        this.jinit_JObject_0()
        this.initFields_NullGL10()
        return this
    }
    glActiveTexture_1(l_texture) {
        return
    }
    glAlphaFunc_2(l_func, l_ref) {
        return
    }
    glAlphaFuncx_2(l_func, l_ref) {
    }
    glBindTexture_2(l_target, l_texture) {
        return
    }
    glBlendFunc_2(l_sfactor, l_dfactor) {
        return
    }
    glClear_1(l_mask) {
        return
    }
    glClearColor_4(l_red, l_green, l_blue, l_alpha) {
        return
    }
    glClearColorx_4(l_red, l_green, l_blue, l_alpha) {
    }
    glClearDepthf_1(l_depth) {
        return
    }
    glClearDepthx_1(l_depth) {
    }
    glClearStencil_1(l_s) {
        return
    }
    glClientActiveTexture_1(l_texture) {
        return
    }
    glColor4f_4(l_red, l_green, l_blue, l_alpha) {
        return
    }
    glColor4x_4(l_red, l_green, l_blue, l_alpha) {
    }
    glColorMask_4(l_red, l_green, l_blue, l_alpha) {
        return
    }
    glColorPointer_4(l_size, l_type, l_stride, l_pointer) {
        return
    }
    glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data) {
        return
    }
    glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data) {
        return
    }
    glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border) {
        return
    }
    glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height) {
        return
    }
    glCullFace_1(l_mode) {
        return
    }
    glDeleteTextures_3(l_n, l_textures, l_offset) {
        return
    }
    glDeleteTextures_2(l_n, l_textures) {
        return
    }
    glDepthFunc_1(l_func) {
        return
    }
    glDepthMask_1(l_flag) {
        return
    }
    glDepthRangef_2(l_zNear, l_zFar) {
        return
    }
    glDepthRangex_2(l_zNear, l_zFar) {
    }
    glDisable_1(l_cap) {
        return
    }
    glDisableClientState_1(l_array) {
        return
    }
    glDrawArrays_3(l_mode, l_first, l_count) {
        return
    }
    glDrawElements_4(l_mode, l_count, l_type, l_indices) {
        return
    }
    glEnable_1(l_cap) {
        return
    }
    glEnableClientState_1(l_array) {
        return
    }
    glFinish_0() {
        return
    }
    glFlush_0() {
        return
    }
    glFogf_2(l_pname, l_param) {
        return
    }
    glFogfv_3(l_pname, l_params, l_offset) {
        return
    }
    glFogfv_2(l_pname, l_params) {
        return
    }
    glFogx_2(l_pname, l_param) {
    }
    glFogxv_3(l_pname, l_params, l_offset) {
    }
    glFogxv_2(l_pname, l_params) {
    }
    glFrontFace_1(l_mode) {
        return
    }
    glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) {
        return
    }
    glFrustumx_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) {
    }
    glGenTextures_3(l_n, l_textures, l_offset) {
        return
    }
    glGenTextures_2(l_n, l_textures) {
        return
    }
    glGetError_0() {
        return 0
    }
    glGetIntegerv_3(l_pname, l_params, l_offset) {
        return
    }
    glGetIntegerv_2(l_pname, l_params) {
        return
    }
    glGetString_1(l_name) {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    glHint_2(l_target, l_mode) {
        return
    }
    glLightModelf_2(l_pname, l_param) {
        return
    }
    glLightModelfv_3(l_pname, l_params, l_offset) {
        return
    }
    glLightModelfv_2(l_pname, l_params) {
        return
    }
    glLightModelx_2(l_pname, l_param) {
    }
    glLightModelxv_3(l_pname, l_params, l_offset) {
    }
    glLightModelxv_2(l_pname, l_params) {
    }
    glLightf_3(l_light, l_pname, l_param) {
        return
    }
    glLightfv_4(l_light, l_pname, l_params, l_offset) {
        return
    }
    glLightfv_3(l_light, l_pname, l_params) {
        return
    }
    glLightx_3(l_light, l_pname, l_param) {
    }
    glLightxv_4(l_light, l_pname, l_params, l_offset) {
    }
    glLightxv_3(l_light, l_pname, l_params) {
    }
    glLineWidth_1(l_width) {
        return
    }
    glLineWidthx_1(l_width) {
    }
    glLoadIdentity_0() {
        return
    }
    glLoadMatrixf_2(l_m, l_offset) {
        return
    }
    glLoadMatrixf_1(l_m) {
        return
    }
    glLoadMatrixx_2(l_m, l_offset) {
    }
    glLoadMatrixx_1(l_m) {
    }
    glLogicOp_1(l_opcode) {
        return
    }
    glMaterialf_3(l_face, l_pname, l_param) {
        return
    }
    glMaterialfv_4(l_face, l_pname, l_params, l_offset) {
        return
    }
    glMaterialfv_3(l_face, l_pname, l_params) {
        return
    }
    glMaterialx_3(l_face, l_pname, l_param) {
    }
    glMaterialxv_4(l_face, l_pname, l_params, l_offset) {
    }
    glMaterialxv_3(l_face, l_pname, l_params) {
    }
    glMatrixMode_1(l_mode) {
        return
    }
    glMultMatrixf_2(l_m, l_offset) {
        return
    }
    glMultMatrixf_1(l_m) {
        return
    }
    glMultMatrixx_2(l_m, l_offset) {
    }
    glMultMatrixx_1(l_m) {
    }
    glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q) {
        return
    }
    glMultiTexCoord4x_5(l_target, l_s, l_t, l_r, l_q) {
    }
    glNormal3f_3(l_nx, l_ny, l_nz) {
        return
    }
    glNormal3x_3(l_nx, l_ny, l_nz) {
    }
    glNormalPointer_3(l_type, l_stride, l_pointer) {
        return
    }
    glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) {
        return
    }
    glOrthox_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) {
    }
    glPixelStorei_2(l_pname, l_param) {
        return
    }
    glPointSize_1(l_size) {
        return
    }
    glPointSizex_1(l_size) {
    }
    glPolygonOffset_2(l_factor, l_units) {
        return
    }
    glPolygonOffsetx_2(l_factor, l_units) {
    }
    glPopMatrix_0() {
        return
    }
    glPushMatrix_0() {
        return
    }
    glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels) {
        return
    }
    glRotatef_4(l_angle, l_x, l_y, l_z) {
        return
    }
    glRotatex_4(l_angle, l_x, l_y, l_z) {
        return
    }
    glSampleCoverage_2(l_value, l_invert) {
        return
    }
    glSampleCoveragex_2(l_value, l_invert) {
    }
    glScalef_3(l_x, l_y, l_z) {
        return
    }
    glScalex_3(l_x, l_y, l_z) {
        return
    }
    glScissor_4(l_x, l_y, l_width, l_height) {
        return
    }
    glShadeModel_1(l_mode) {
        return
    }
    glStencilFunc_3(l_func, l_ref, l_mask) {
        return
    }
    glStencilMask_1(l_mask) {
        return
    }
    glStencilOp_3(l_fail, l_zfail, l_zpass) {
        return
    }
    glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer) {
        return
    }
    glTexEnvf_3(l_target, l_pname, l_param) {
        return
    }
    glTexEnvfv_4(l_target, l_pname, l_params, l_offset) {
        return
    }
    glTexEnvfv_3(l_target, l_pname, l_params) {
        return
    }
    glTexEnvx_3(l_target, l_pname, l_param) {
    }
    glTexEnvxv_4(l_target, l_pname, l_params, l_offset) {
    }
    glTexEnvxv_3(l_target, l_pname, l_params) {
    }
    glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels) {
        return
    }
    glTexParameterf_3(l_target, l_pname, l_param) {
        return
    }
    glTexParameterx_3(l_target, l_pname, l_param) {
    }
    glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels) {
        return
    }
    glTranslatef_3(l_x, l_y, l_z) {
        return
    }
    glTranslatex_3(l_x, l_y, l_z) {
    }
    glVertexPointer_4(l_size, l_type, l_stride, l_pointer) {
        return
    }
    glViewport_4(l_x, l_y, l_width, l_height) {
        return
    }
}


