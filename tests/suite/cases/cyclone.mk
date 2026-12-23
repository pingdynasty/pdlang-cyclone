# The repository's test patches (tests/pd, tests/signal, tests/lib) as a family of pdlang's compliance suite,
# written by scripts/gen_suite.py from them and manifest.txt (do not edit; run the script again). `make suite`
# runs them (README.md).

ORACLE_INC.cyclone := src/shared

EXT_PATH.p253_a_atodb_ramp := descriptors
ORACLE_C.p253_a_atodb_ramp := atodb_tilde_setup=src/atodb.c
p253_a_atodb_ramp-libpd p253_a_atodb_ramp-pdlang: golden/libpd-c/p253_a_atodb_ramp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_b_atodb_osc := descriptors
ORACLE_C.p253_b_atodb_osc := atodb_tilde_setup=src/atodb.c
p253_b_atodb_osc-libpd p253_b_atodb_osc-pdlang: golden/libpd-c/p253_b_atodb_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_c_atodb_const := descriptors
ORACLE_C.p253_c_atodb_const := atodb_tilde_setup=src/atodb.c
p253_c_atodb_const-libpd p253_c_atodb_const-pdlang: golden/libpd-c/p253_c_atodb_const.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_d_dbtoa_ramp := descriptors
ORACLE_C.p253_d_dbtoa_ramp := dbtoa_tilde_setup=src/dbtoa.c
p253_d_dbtoa_ramp-libpd p253_d_dbtoa_ramp-pdlang: golden/libpd-c/p253_d_dbtoa_ramp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_e_dbtoa_osc := descriptors
ORACLE_C.p253_e_dbtoa_osc := dbtoa_tilde_setup=src/dbtoa.c
p253_e_dbtoa_osc-libpd p253_e_dbtoa_osc-pdlang: golden/libpd-c/p253_e_dbtoa_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_f_dbtoa_const := descriptors
ORACLE_C.p253_f_dbtoa_const := dbtoa_tilde_setup=src/dbtoa.c
p253_f_dbtoa_const-libpd p253_f_dbtoa_const-pdlang: golden/libpd-c/p253_f_dbtoa_const.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_g_delta_phasor := descriptors
ORACLE_C.p253_g_delta_phasor := delta_tilde_setup=src/delta.c
p253_g_delta_phasor-libpd p253_g_delta_phasor-pdlang: golden/libpd-c/p253_g_delta_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_h_delta_noise := descriptors
ORACLE_C.p253_h_delta_noise := delta_tilde_setup=src/delta.c
p253_h_delta_noise-libpd p253_h_delta_noise-pdlang: golden/libpd-c/p253_h_delta_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_i_delta_const := descriptors
ORACLE_C.p253_i_delta_const := delta_tilde_setup=src/delta.c
p253_i_delta_const-libpd p253_i_delta_const-pdlang: golden/libpd-c/p253_i_delta_const.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_j_delta_lrshift := descriptors
ORACLE_C.p253_j_delta_lrshift := delta_tilde_setup=src/delta.c
p253_j_delta_lrshift-libpd p253_j_delta_lrshift-pdlang: golden/libpd-c/p253_j_delta_lrshift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_k_phasewrap_x7 := descriptors
ORACLE_C.p253_k_phasewrap_x7 := phasewrap_tilde_setup=src/phasewrap.c
p253_k_phasewrap_x7-libpd p253_k_phasewrap_x7-pdlang: golden/libpd-c/p253_k_phasewrap_x7.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_l_phasewrap_xm3 := descriptors
ORACLE_C.p253_l_phasewrap_xm3 := phasewrap_tilde_setup=src/phasewrap.c
p253_l_phasewrap_xm3-libpd p253_l_phasewrap_xm3-pdlang: golden/libpd-c/p253_l_phasewrap_xm3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_m_phasewrap_arg := descriptors
ORACLE_C.p253_m_phasewrap_arg := phasewrap_tilde_setup=src/phasewrap.c
p253_m_phasewrap_arg-libpd p253_m_phasewrap_arg-pdlang: golden/libpd-c/p253_m_phasewrap_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_n_trunc_osc := descriptors
ORACLE_C.p253_n_trunc_osc := trunc_tilde_setup=src/trunc.c
p253_n_trunc_osc-libpd p253_n_trunc_osc-pdlang: golden/libpd-c/p253_n_trunc_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_o_trunc_arg := descriptors
ORACLE_C.p253_o_trunc_arg := trunc_tilde_setup=src/trunc.c
p253_o_trunc_arg-libpd p253_o_trunc_arg-pdlang: golden/libpd-c/p253_o_trunc_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p253_p_wrap_delta := descriptors
ORACLE_C.p253_p_wrap_delta := phasewrap_tilde_setup=src/phasewrap.c delta_tilde_setup=src/delta.c
p253_p_wrap_delta-libpd p253_p_wrap_delta-pdlang: golden/libpd-c/p253_p_wrap_delta.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254a_atodb_positive := descriptors
ORACLE_C.p254a_atodb_positive := atodb_tilde_setup=src/atodb.c
p254a_atodb_positive-libpd p254a_atodb_positive-pdlang: golden/libpd-c/p254a_atodb_positive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254b_atodb_osc := descriptors
ORACLE_C.p254b_atodb_osc := atodb_tilde_setup=src/atodb.c
p254b_atodb_osc-libpd p254b_atodb_osc-pdlang: golden/libpd-c/p254b_atodb_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254c_dbtoa_phasor := descriptors
ORACLE_C.p254c_dbtoa_phasor := dbtoa_tilde_setup=src/dbtoa.c
p254c_dbtoa_phasor-libpd p254c_dbtoa_phasor-pdlang: golden/libpd-c/p254c_dbtoa_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254d_dbtoa_const := descriptors
ORACLE_C.p254d_dbtoa_const := dbtoa_tilde_setup=src/dbtoa.c
p254d_dbtoa_const-libpd p254d_dbtoa_const-pdlang: golden/libpd-c/p254d_dbtoa_const.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254e_delta_phasor := descriptors
ORACLE_C.p254e_delta_phasor := delta_tilde_setup=src/delta.c
p254e_delta_phasor-libpd p254e_delta_phasor-pdlang: golden/libpd-c/p254e_delta_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254f_delta_noise := descriptors
ORACLE_C.p254f_delta_noise := delta_tilde_setup=src/delta.c
p254f_delta_noise-libpd p254f_delta_noise-pdlang: golden/libpd-c/p254f_delta_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254g_delta_osc := descriptors
ORACLE_C.p254g_delta_osc := delta_tilde_setup=src/delta.c
p254g_delta_osc-libpd p254g_delta_osc-pdlang: golden/libpd-c/p254g_delta_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254h_phasewrap_noarg := descriptors
ORACLE_C.p254h_phasewrap_noarg := phasewrap_tilde_setup=src/phasewrap.c
p254h_phasewrap_noarg-libpd p254h_phasewrap_noarg-pdlang: golden/libpd-c/p254h_phasewrap_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254i_phasewrap_arg := descriptors
ORACLE_C.p254i_phasewrap_arg := phasewrap_tilde_setup=src/phasewrap.c
p254i_phasewrap_arg-libpd p254i_phasewrap_arg-pdlang: golden/libpd-c/p254i_phasewrap_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254j_phasewrap_big := descriptors
ORACLE_C.p254j_phasewrap_big := phasewrap_tilde_setup=src/phasewrap.c
p254j_phasewrap_big-libpd p254j_phasewrap_big-pdlang: golden/libpd-c/p254j_phasewrap_big.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254k_trunc_osc := descriptors
ORACLE_C.p254k_trunc_osc := trunc_tilde_setup=src/trunc.c
p254k_trunc_osc-libpd p254k_trunc_osc-pdlang: golden/libpd-c/p254k_trunc_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254l_trunc_arg := descriptors
ORACLE_C.p254l_trunc_arg := trunc_tilde_setup=src/trunc.c
p254l_trunc_arg-libpd p254l_trunc_arg-pdlang: golden/libpd-c/p254l_trunc_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254m_chain := descriptors
ORACLE_C.p254m_chain := phasewrap_tilde_setup=src/phasewrap.c delta_tilde_setup=src/delta.c trunc_tilde_setup=src/trunc.c
p254m_chain-libpd p254m_chain-pdlang: golden/libpd-c/p254m_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254n_lrshift_trunc := descriptors
ORACLE_C.p254n_lrshift_trunc := trunc_tilde_setup=src/trunc.c
p254n_lrshift_trunc-libpd p254n_lrshift_trunc-pdlang: golden/libpd-c/p254n_lrshift_trunc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254o_hostfreq := descriptors
ORACLE_C.p254o_hostfreq := delta_tilde_setup=src/delta.c
p254o_hostfreq-libpd p254o_hostfreq-pdlang: golden/libpd-c/p254o_hostfreq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p254p_subpatch := descriptors
ORACLE_C.p254p_subpatch := phasewrap_tilde_setup=src/phasewrap.c
p254p_subpatch-libpd p254p_subpatch-pdlang: golden/libpd-c/p254p_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_a_maximum_arg := descriptors
ORACLE_C.p255_a_maximum_arg := maximum_tilde_setup=src/maximum.c
p255_a_maximum_arg-libpd p255_a_maximum_arg-pdlang: golden/libpd-c/p255_a_maximum_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_b_maximum_noarg := descriptors
ORACLE_C.p255_b_maximum_noarg := maximum_tilde_setup=src/maximum.c
p255_b_maximum_noarg-libpd p255_b_maximum_noarg-pdlang: golden/libpd-c/p255_b_maximum_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_c_minimum_arg := descriptors
ORACLE_C.p255_c_minimum_arg := minimum_tilde_setup=src/minimum.c
p255_c_minimum_arg-libpd p255_c_minimum_arg-pdlang: golden/libpd-c/p255_c_minimum_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_d_rdiv_arg := descriptors
ORACLE_C.p255_d_rdiv_arg := rdiv_tilde_setup=src/rdiv.c
p255_d_rdiv_arg-libpd p255_d_rdiv_arg-pdlang: golden/libpd-c/p255_d_rdiv_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_e_rminus_arg := descriptors
ORACLE_C.p255_e_rminus_arg := rminus_tilde_setup=src/rminus.c
p255_e_rminus_arg-libpd p255_e_rminus_arg-pdlang: golden/libpd-c/p255_e_rminus_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_f_modulo_arg := descriptors
ORACLE_C.p255_f_modulo_arg := modulo_tilde_setup=src/modulo.c
p255_f_modulo_arg-libpd p255_f_modulo_arg-pdlang: golden/libpd-c/p255_f_modulo_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_g_pow_arg := descriptors
ORACLE_C.p255_g_pow_arg := Pow_tilde_setup=src/pow.c
p255_g_pow_arg-libpd p255_g_pow_arg-pdlang: golden/libpd-c/p255_g_pow_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_h_downsamp_arg := descriptors
ORACLE_C.p255_h_downsamp_arg := downsamp_tilde_setup=src/downsamp.c
p255_h_downsamp_arg-libpd p255_h_downsamp_arg-pdlang: golden/libpd-c/p255_h_downsamp_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_i_downsamp_clamped := descriptors
ORACLE_C.p255_i_downsamp_clamped := downsamp_tilde_setup=src/downsamp.c
p255_i_downsamp_clamped-libpd p255_i_downsamp_clamped-pdlang: golden/libpd-c/p255_i_downsamp_clamped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_j_clip_args := descriptors
ORACLE_C.p255_j_clip_args := Clip_tilde_setup=src/clip.c
p255_j_clip_args-libpd p255_j_clip_args-pdlang: golden/libpd-c/p255_j_clip_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_k_clip_one_arg := descriptors
ORACLE_C.p255_k_clip_one_arg := Clip_tilde_setup=src/clip.c
p255_k_clip_one_arg-libpd p255_k_clip_one_arg-pdlang: golden/libpd-c/p255_k_clip_one_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_l_thresh_args := descriptors
ORACLE_C.p255_l_thresh_args := thresh_tilde_setup=src/thresh.c
p255_l_thresh_args-libpd p255_l_thresh_args-pdlang: golden/libpd-c/p255_l_thresh_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_m_degrade_args := descriptors
ORACLE_C.p255_m_degrade_args := degrade_tilde_setup=src/degrade.c
p255_m_degrade_args-libpd p255_m_degrade_args-pdlang: golden/libpd-c/p255_m_degrade_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_n_degrade_default := descriptors
ORACLE_C.p255_n_degrade_default := degrade_tilde_setup=src/degrade.c
p255_n_degrade_default-libpd p255_n_degrade_default-pdlang: golden/libpd-c/p255_n_degrade_default.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_o_maximum_signal_over_arg := descriptors
ORACLE_C.p255_o_maximum_signal_over_arg := maximum_tilde_setup=src/maximum.c
p255_o_maximum_signal_over_arg-libpd p255_o_maximum_signal_over_arg-pdlang: golden/libpd-c/p255_o_maximum_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_p_maximum_float_over_arg := descriptors
ORACLE_C.p255_p_maximum_float_over_arg := maximum_tilde_setup=src/maximum.c
p255_p_maximum_float_over_arg-libpd p255_p_maximum_float_over_arg-pdlang: golden/libpd-c/p255_p_maximum_float_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_q_series := descriptors
ORACLE_C.p255_q_series := maximum_tilde_setup=src/maximum.c minimum_tilde_setup=src/minimum.c
p255_q_series-libpd p255_q_series-pdlang: golden/libpd-c/p255_q_series.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_r_maximum_main_unconnected := descriptors
ORACLE_C.p255_r_maximum_main_unconnected := maximum_tilde_setup=src/maximum.c
p255_r_maximum_main_unconnected-libpd p255_r_maximum_main_unconnected-pdlang: golden/libpd-c/p255_r_maximum_main_unconnected.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_s_clip_float_over_arg := descriptors
ORACLE_C.p255_s_clip_float_over_arg := Clip_tilde_setup=src/clip.c
p255_s_clip_float_over_arg-libpd p255_s_clip_float_over_arg-pdlang: golden/libpd-c/p255_s_clip_float_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_t_degrade_float_bits := descriptors
ORACLE_C.p255_t_degrade_float_bits := degrade_tilde_setup=src/degrade.c
p255_t_degrade_float_bits-libpd p255_t_degrade_float_bits-pdlang: golden/libpd-c/p255_t_degrade_float_bits.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p255_u_modulo_noarg_zero := descriptors
ORACLE_C.p255_u_modulo_noarg_zero := modulo_tilde_setup=src/modulo.c
p255_u_modulo_noarg_zero-libpd p255_u_modulo_noarg_zero-pdlang: golden/libpd-c/p255_u_modulo_noarg_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256a_maximum_arg := descriptors
ORACLE_C.p256a_maximum_arg := maximum_tilde_setup=src/maximum.c
p256a_maximum_arg-libpd p256a_maximum_arg-pdlang: golden/libpd-c/p256a_maximum_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256b_maximum_noarg := descriptors
ORACLE_C.p256b_maximum_noarg := maximum_tilde_setup=src/maximum.c
p256b_maximum_noarg-libpd p256b_maximum_noarg-pdlang: golden/libpd-c/p256b_maximum_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256c_maximum_sig := descriptors
ORACLE_C.p256c_maximum_sig := maximum_tilde_setup=src/maximum.c
p256c_maximum_sig-libpd p256c_maximum_sig-pdlang: golden/libpd-c/p256c_maximum_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256d_maximum_loadbang := descriptors
ORACLE_C.p256d_maximum_loadbang := maximum_tilde_setup=src/maximum.c
p256d_maximum_loadbang-libpd p256d_maximum_loadbang-pdlang: golden/libpd-c/p256d_maximum_loadbang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256e_minimum_arg := descriptors
ORACLE_C.p256e_minimum_arg := minimum_tilde_setup=src/minimum.c
p256e_minimum_arg-libpd p256e_minimum_arg-pdlang: golden/libpd-c/p256e_minimum_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256f_minimum_noise := descriptors
ORACLE_C.p256f_minimum_noise := minimum_tilde_setup=src/minimum.c
p256f_minimum_noise-libpd p256f_minimum_noise-pdlang: golden/libpd-c/p256f_minimum_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256g_minimum_sig := descriptors
ORACLE_C.p256g_minimum_sig := minimum_tilde_setup=src/minimum.c
p256g_minimum_sig-libpd p256g_minimum_sig-pdlang: golden/libpd-c/p256g_minimum_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256h_rdiv_arg := descriptors
ORACLE_C.p256h_rdiv_arg := rdiv_tilde_setup=src/rdiv.c
p256h_rdiv_arg-libpd p256h_rdiv_arg-pdlang: golden/libpd-c/p256h_rdiv_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256i_rdiv_noarg := descriptors
ORACLE_C.p256i_rdiv_noarg := rdiv_tilde_setup=src/rdiv.c
p256i_rdiv_noarg-libpd p256i_rdiv_noarg-pdlang: golden/libpd-c/p256i_rdiv_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256j_rdiv_zero_divisor := descriptors
ORACLE_C.p256j_rdiv_zero_divisor := rdiv_tilde_setup=src/rdiv.c
p256j_rdiv_zero_divisor-libpd p256j_rdiv_zero_divisor-pdlang: golden/libpd-c/p256j_rdiv_zero_divisor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256k_rdiv_sig := descriptors
ORACLE_C.p256k_rdiv_sig := rdiv_tilde_setup=src/rdiv.c
p256k_rdiv_sig-libpd p256k_rdiv_sig-pdlang: golden/libpd-c/p256k_rdiv_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256l_rminus_arg := descriptors
ORACLE_C.p256l_rminus_arg := rminus_tilde_setup=src/rminus.c
p256l_rminus_arg-libpd p256l_rminus_arg-pdlang: golden/libpd-c/p256l_rminus_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256m_rminus_loadbang := descriptors
ORACLE_C.p256m_rminus_loadbang := rminus_tilde_setup=src/rminus.c
p256m_rminus_loadbang-libpd p256m_rminus_loadbang-pdlang: golden/libpd-c/p256m_rminus_loadbang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256n_modulo_arg := descriptors
ORACLE_C.p256n_modulo_arg := modulo_tilde_setup=src/modulo.c
p256n_modulo_arg-libpd p256n_modulo_arg-pdlang: golden/libpd-c/p256n_modulo_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256o_modulo_noarg := descriptors
ORACLE_C.p256o_modulo_noarg := modulo_tilde_setup=src/modulo.c
p256o_modulo_noarg-libpd p256o_modulo_noarg-pdlang: golden/libpd-c/p256o_modulo_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256p_modulo_sig := descriptors
ORACLE_C.p256p_modulo_sig := modulo_tilde_setup=src/modulo.c
p256p_modulo_sig-libpd p256p_modulo_sig-pdlang: golden/libpd-c/p256p_modulo_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256q_pow_arg := descriptors
ORACLE_C.p256q_pow_arg := Pow_tilde_setup=src/pow.c
p256q_pow_arg-libpd p256q_pow_arg-pdlang: golden/libpd-c/p256q_pow_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256r_pow_negbase_int := descriptors
ORACLE_C.p256r_pow_negbase_int := trunc_tilde_setup=src/trunc.c Pow_tilde_setup=src/pow.c
p256r_pow_negbase_int-libpd p256r_pow_negbase_int-pdlang: golden/libpd-c/p256r_pow_negbase_int.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256s_pow_negbase_frac := descriptors
ORACLE_C.p256s_pow_negbase_frac := Pow_tilde_setup=src/pow.c
p256s_pow_negbase_frac-libpd p256s_pow_negbase_frac-pdlang: golden/libpd-c/p256s_pow_negbase_frac.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256t_pow_sig := descriptors
ORACLE_C.p256t_pow_sig := Pow_tilde_setup=src/pow.c
p256t_pow_sig-libpd p256t_pow_sig-pdlang: golden/libpd-c/p256t_pow_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256u_downsamp_arg := descriptors
ORACLE_C.p256u_downsamp_arg := downsamp_tilde_setup=src/downsamp.c
p256u_downsamp_arg-libpd p256u_downsamp_arg-pdlang: golden/libpd-c/p256u_downsamp_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256v_downsamp_zero := descriptors
ORACLE_C.p256v_downsamp_zero := downsamp_tilde_setup=src/downsamp.c
p256v_downsamp_zero-libpd p256v_downsamp_zero-pdlang: golden/libpd-c/p256v_downsamp_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256w_downsamp_sig := descriptors
ORACLE_C.p256w_downsamp_sig := downsamp_tilde_setup=src/downsamp.c
p256w_downsamp_sig-libpd p256w_downsamp_sig-pdlang: golden/libpd-c/p256w_downsamp_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256x_downsamp_1000 := descriptors
ORACLE_C.p256x_downsamp_1000 := downsamp_tilde_setup=src/downsamp.c
p256x_downsamp_1000-libpd p256x_downsamp_1000-pdlang: golden/libpd-c/p256x_downsamp_1000.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256y_clip_arg := descriptors
ORACLE_C.p256y_clip_arg := Clip_tilde_setup=src/clip.c
p256y_clip_arg-libpd p256y_clip_arg-pdlang: golden/libpd-c/p256y_clip_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256z_clip_noarg := descriptors
ORACLE_C.p256z_clip_noarg := Clip_tilde_setup=src/clip.c
p256z_clip_noarg-libpd p256z_clip_noarg-pdlang: golden/libpd-c/p256z_clip_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256za_clip_sig := descriptors
ORACLE_C.p256za_clip_sig := Clip_tilde_setup=src/clip.c
p256za_clip_sig-libpd p256za_clip_sig-pdlang: golden/libpd-c/p256za_clip_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zb_clip_loadbang := descriptors
ORACLE_C.p256zb_clip_loadbang := Clip_tilde_setup=src/clip.c
p256zb_clip_loadbang-libpd p256zb_clip_loadbang-pdlang: golden/libpd-c/p256zb_clip_loadbang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zc_clip_reversed := descriptors
ORACLE_C.p256zc_clip_reversed := Clip_tilde_setup=src/clip.c
p256zc_clip_reversed-libpd p256zc_clip_reversed-pdlang: golden/libpd-c/p256zc_clip_reversed.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zd_thresh_arg := descriptors
ORACLE_C.p256zd_thresh_arg := thresh_tilde_setup=src/thresh.c
p256zd_thresh_arg-libpd p256zd_thresh_arg-pdlang: golden/libpd-c/p256zd_thresh_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256ze_thresh_noarg := descriptors
ORACLE_C.p256ze_thresh_noarg := thresh_tilde_setup=src/thresh.c
p256ze_thresh_noarg-libpd p256ze_thresh_noarg-pdlang: golden/libpd-c/p256ze_thresh_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zf_thresh_noise := descriptors
ORACLE_C.p256zf_thresh_noise := thresh_tilde_setup=src/thresh.c
p256zf_thresh_noise-libpd p256zf_thresh_noise-pdlang: golden/libpd-c/p256zf_thresh_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zg_thresh_sig := descriptors
ORACLE_C.p256zg_thresh_sig := thresh_tilde_setup=src/thresh.c
p256zg_thresh_sig-libpd p256zg_thresh_sig-pdlang: golden/libpd-c/p256zg_thresh_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zh_degrade_arg := descriptors
ORACLE_C.p256zh_degrade_arg := degrade_tilde_setup=src/degrade.c
p256zh_degrade_arg-libpd p256zh_degrade_arg-pdlang: golden/libpd-c/p256zh_degrade_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zi_degrade_noarg := descriptors
ORACLE_C.p256zi_degrade_noarg := degrade_tilde_setup=src/degrade.c
p256zi_degrade_noarg-libpd p256zi_degrade_noarg-pdlang: golden/libpd-c/p256zi_degrade_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zj_degrade_bits1 := descriptors
ORACLE_C.p256zj_degrade_bits1 := degrade_tilde_setup=src/degrade.c
p256zj_degrade_bits1-libpd p256zj_degrade_bits1-pdlang: golden/libpd-c/p256zj_degrade_bits1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zk_degrade_bits32 := descriptors
ORACLE_C.p256zk_degrade_bits32 := degrade_tilde_setup=src/degrade.c
p256zk_degrade_bits32-libpd p256zk_degrade_bits32-pdlang: golden/libpd-c/p256zk_degrade_bits32.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zl_degrade_sig := descriptors
ORACLE_C.p256zl_degrade_sig := degrade_tilde_setup=src/degrade.c
p256zl_degrade_sig-libpd p256zl_degrade_sig-pdlang: golden/libpd-c/p256zl_degrade_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zm_degrade_loadbang := descriptors
ORACLE_C.p256zm_degrade_loadbang := degrade_tilde_setup=src/degrade.c
p256zm_degrade_loadbang-libpd p256zm_degrade_loadbang-pdlang: golden/libpd-c/p256zm_degrade_loadbang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zn_degrade_rate_big := descriptors
ORACLE_C.p256zn_degrade_rate_big := degrade_tilde_setup=src/degrade.c
p256zn_degrade_rate_big-libpd p256zn_degrade_rate_big-pdlang: golden/libpd-c/p256zn_degrade_rate_big.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zo_chain := descriptors
ORACLE_C.p256zo_chain := maximum_tilde_setup=src/maximum.c downsamp_tilde_setup=src/downsamp.c Clip_tilde_setup=src/clip.c
p256zo_chain-libpd p256zo_chain-pdlang: golden/libpd-c/p256zo_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zp_lrshift_modulo := descriptors
ORACLE_C.p256zp_lrshift_modulo := modulo_tilde_setup=src/modulo.c
p256zp_lrshift_modulo-libpd p256zp_lrshift_modulo-pdlang: golden/libpd-c/p256zp_lrshift_modulo.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zq_maximum_host := descriptors
ORACLE_C.p256zq_maximum_host := maximum_tilde_setup=src/maximum.c
p256zq_maximum_host-libpd p256zq_maximum_host-pdlang: golden/libpd-c/p256zq_maximum_host.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zr_degrade_host := descriptors
ORACLE_C.p256zr_degrade_host := degrade_tilde_setup=src/degrade.c
p256zr_degrade_host-libpd p256zr_degrade_host-pdlang: golden/libpd-c/p256zr_degrade_host.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zs_clip_host := descriptors
ORACLE_C.p256zs_clip_host := Clip_tilde_setup=src/clip.c
p256zs_clip_host-libpd p256zs_clip_host-pdlang: golden/libpd-c/p256zs_clip_host.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zt_hostfreq := descriptors
ORACLE_C.p256zt_hostfreq := thresh_tilde_setup=src/thresh.c
p256zt_hostfreq-libpd p256zt_hostfreq-pdlang: golden/libpd-c/p256zt_hostfreq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p256zu_subpatch := descriptors
ORACLE_C.p256zu_subpatch := degrade_tilde_setup=src/degrade.c
p256zu_subpatch-libpd p256zu_subpatch-pdlang: golden/libpd-c/p256zu_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_a_zerox_osc_count := descriptors
ORACLE_C.p257_a_zerox_osc_count := zerox_tilde_setup=src/zerox.c
p257_a_zerox_osc_count-libpd p257_a_zerox_osc_count-pdlang: golden/libpd-c/p257_a_zerox_osc_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_b_zerox_osc_marker := descriptors
ORACLE_C.p257_b_zerox_osc_marker := zerox_tilde_setup=src/zerox.c
p257_b_zerox_osc_marker-libpd p257_b_zerox_osc_marker-pdlang: golden/libpd-c/p257_b_zerox_osc_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_c_zerox_noise_noarg_marker := descriptors
ORACLE_C.p257_c_zerox_noise_noarg_marker := zerox_tilde_setup=src/zerox.c
p257_c_zerox_noise_noarg_marker-libpd p257_c_zerox_noise_noarg_marker-pdlang: golden/libpd-c/p257_c_zerox_noise_noarg_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_d_zerox_noise_half_marker := descriptors
ORACLE_C.p257_d_zerox_noise_half_marker := zerox_tilde_setup=src/zerox.c
p257_d_zerox_noise_half_marker-libpd p257_d_zerox_noise_half_marker-pdlang: golden/libpd-c/p257_d_zerox_noise_half_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_e_zerox_noise_half_count := descriptors
ORACLE_C.p257_e_zerox_noise_half_count := zerox_tilde_setup=src/zerox.c
p257_e_zerox_noise_half_count-libpd p257_e_zerox_noise_half_count-pdlang: golden/libpd-c/p257_e_zerox_noise_half_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_f_zerox_osc_neg2_marker := descriptors
ORACLE_C.p257_f_zerox_osc_neg2_marker := zerox_tilde_setup=src/zerox.c
p257_f_zerox_osc_neg2_marker-libpd p257_f_zerox_osc_neg2_marker-pdlang: golden/libpd-c/p257_f_zerox_osc_neg2_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_g_zerox_osc_zero_marker := descriptors
ORACLE_C.p257_g_zerox_osc_zero_marker := zerox_tilde_setup=src/zerox.c
p257_g_zerox_osc_zero_marker-libpd p257_g_zerox_osc_zero_marker-pdlang: golden/libpd-c/p257_g_zerox_osc_zero_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_h_zerox_osc_neg2_count := descriptors
ORACLE_C.p257_h_zerox_osc_neg2_count := zerox_tilde_setup=src/zerox.c
p257_h_zerox_osc_neg2_count-libpd p257_h_zerox_osc_neg2_count-pdlang: golden/libpd-c/p257_h_zerox_osc_neg2_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_i_zerox_starts_negative_marker := descriptors
ORACLE_C.p257_i_zerox_starts_negative_marker := zerox_tilde_setup=src/zerox.c
p257_i_zerox_starts_negative_marker-libpd p257_i_zerox_starts_negative_marker-pdlang: golden/libpd-c/p257_i_zerox_starts_negative_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_j_zerox_stays_positive_silent := descriptors
ORACLE_C.p257_j_zerox_stays_positive_silent := zerox_tilde_setup=src/zerox.c
p257_j_zerox_stays_positive_silent-libpd p257_j_zerox_stays_positive_silent-pdlang: golden/libpd-c/p257_j_zerox_stays_positive_silent.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_k_zerox_held_zero_silent := descriptors
ORACLE_C.p257_k_zerox_held_zero_silent := zerox_tilde_setup=src/zerox.c
p257_k_zerox_held_zero_silent-libpd p257_k_zerox_held_zero_silent-pdlang: golden/libpd-c/p257_k_zerox_held_zero_silent.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_l_zerox_after_delta_marker := descriptors
ORACLE_C.p257_l_zerox_after_delta_marker := delta_tilde_setup=src/delta.c zerox_tilde_setup=src/zerox.c
p257_l_zerox_after_delta_marker-libpd p257_l_zerox_after_delta_marker-pdlang: golden/libpd-c/p257_l_zerox_after_delta_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_m_zerox_both_outlets := descriptors
ORACLE_C.p257_m_zerox_both_outlets := zerox_tilde_setup=src/zerox.c
p257_m_zerox_both_outlets-libpd p257_m_zerox_both_outlets-pdlang: golden/libpd-c/p257_m_zerox_both_outlets.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_n_zerox_into_trunc := descriptors
ORACLE_C.p257_n_zerox_into_trunc := trunc_tilde_setup=src/trunc.c zerox_tilde_setup=src/zerox.c
p257_n_zerox_into_trunc-libpd p257_n_zerox_into_trunc-pdlang: golden/libpd-c/p257_n_zerox_into_trunc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p257_o_all18_classes := descriptors
ORACLE_C.p257_o_all18_classes := phasewrap_tilde_setup=src/phasewrap.c atodb_tilde_setup=src/atodb.c dbtoa_tilde_setup=src/dbtoa.c delta_tilde_setup=src/delta.c trunc_tilde_setup=src/trunc.c zerox_tilde_setup=src/zerox.c rdiv_tilde_setup=src/rdiv.c maximum_tilde_setup=src/maximum.c minimum_tilde_setup=src/minimum.c Pow_tilde_setup=src/pow.c downsamp_tilde_setup=src/downsamp.c rminus_tilde_setup=src/rminus.c modulo_tilde_setup=src/modulo.c degrade_tilde_setup=src/degrade.c thresh_tilde_setup=src/thresh.c Clip_tilde_setup=src/clip.c
p257_o_all18_classes-libpd p257_o_all18_classes-pdlang: golden/libpd-c/p257_o_all18_classes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258a_osc_noarg_marker := descriptors
ORACLE_C.p258a_osc_noarg_marker := zerox_tilde_setup=src/zerox.c
p258a_osc_noarg_marker-libpd p258a_osc_noarg_marker-pdlang: golden/libpd-c/p258a_osc_noarg_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258b_osc_half_marker := descriptors
ORACLE_C.p258b_osc_half_marker := zerox_tilde_setup=src/zerox.c
p258b_osc_half_marker-libpd p258b_osc_half_marker-pdlang: golden/libpd-c/p258b_osc_half_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258c_osc_neg2_marker := descriptors
ORACLE_C.p258c_osc_neg2_marker := zerox_tilde_setup=src/zerox.c
p258c_osc_neg2_marker-libpd p258c_osc_neg2_marker-pdlang: golden/libpd-c/p258c_osc_neg2_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258d_osc_zero_marker := descriptors
ORACLE_C.p258d_osc_zero_marker := zerox_tilde_setup=src/zerox.c
p258d_osc_zero_marker-libpd p258d_osc_zero_marker-pdlang: golden/libpd-c/p258d_osc_zero_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258e_noise_noarg_marker := descriptors
ORACLE_C.p258e_noise_noarg_marker := zerox_tilde_setup=src/zerox.c
p258e_noise_noarg_marker-libpd p258e_noise_noarg_marker-pdlang: golden/libpd-c/p258e_noise_noarg_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258f_noise_half_marker := descriptors
ORACLE_C.p258f_noise_half_marker := zerox_tilde_setup=src/zerox.c
p258f_noise_half_marker-libpd p258f_noise_half_marker-pdlang: golden/libpd-c/p258f_noise_half_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258g_noise_neg2_marker := descriptors
ORACLE_C.p258g_noise_neg2_marker := zerox_tilde_setup=src/zerox.c
p258g_noise_neg2_marker-libpd p258g_noise_neg2_marker-pdlang: golden/libpd-c/p258g_noise_neg2_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258h_noise_zero_marker := descriptors
ORACLE_C.p258h_noise_zero_marker := zerox_tilde_setup=src/zerox.c
p258h_noise_zero_marker-libpd p258h_noise_zero_marker-pdlang: golden/libpd-c/p258h_noise_zero_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258i_osc_noarg_count := descriptors
ORACLE_C.p258i_osc_noarg_count := zerox_tilde_setup=src/zerox.c
p258i_osc_noarg_count-libpd p258i_osc_noarg_count-pdlang: golden/libpd-c/p258i_osc_noarg_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258j_noise_half_count := descriptors
ORACLE_C.p258j_noise_half_count := zerox_tilde_setup=src/zerox.c
p258j_noise_half_count-libpd p258j_noise_half_count-pdlang: golden/libpd-c/p258j_noise_half_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258k_osc_neg2_count := descriptors
ORACLE_C.p258k_osc_neg2_count := zerox_tilde_setup=src/zerox.c
p258k_osc_neg2_count-libpd p258k_osc_neg2_count-pdlang: golden/libpd-c/p258k_osc_neg2_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258l_both_outlets := descriptors
ORACLE_C.p258l_both_outlets := zerox_tilde_setup=src/zerox.c
p258l_both_outlets-libpd p258l_both_outlets-pdlang: golden/libpd-c/p258l_both_outlets.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258m_starts_negative_marker := descriptors
ORACLE_C.p258m_starts_negative_marker := zerox_tilde_setup=src/zerox.c
p258m_starts_negative_marker-libpd p258m_starts_negative_marker-pdlang: golden/libpd-c/p258m_starts_negative_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258n_starts_negative_count := descriptors
ORACLE_C.p258n_starts_negative_count := zerox_tilde_setup=src/zerox.c
p258n_starts_negative_count-libpd p258n_starts_negative_count-pdlang: golden/libpd-c/p258n_starts_negative_count.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258o_stays_positive := descriptors
ORACLE_C.p258o_stays_positive := zerox_tilde_setup=src/zerox.c
p258o_stays_positive-libpd p258o_stays_positive-pdlang: golden/libpd-c/p258o_stays_positive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258p_held_zero := descriptors
ORACLE_C.p258p_held_zero := zerox_tilde_setup=src/zerox.c
p258p_held_zero-libpd p258p_held_zero-pdlang: golden/libpd-c/p258p_held_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258q_after_delta_marker := descriptors
ORACLE_C.p258q_after_delta_marker := delta_tilde_setup=src/delta.c zerox_tilde_setup=src/zerox.c
p258q_after_delta_marker-libpd p258q_after_delta_marker-pdlang: golden/libpd-c/p258q_after_delta_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258r_before_trunc := descriptors
ORACLE_C.p258r_before_trunc := trunc_tilde_setup=src/trunc.c zerox_tilde_setup=src/zerox.c
p258r_before_trunc-libpd p258r_before_trunc-pdlang: golden/libpd-c/p258r_before_trunc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258s_lrshift_marker := descriptors
ORACLE_C.p258s_lrshift_marker := zerox_tilde_setup=src/zerox.c
p258s_lrshift_marker-libpd p258s_lrshift_marker-pdlang: golden/libpd-c/p258s_lrshift_marker.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258t_hostfreq := descriptors
ORACLE_C.p258t_hostfreq := zerox_tilde_setup=src/zerox.c
p258t_hostfreq-libpd p258t_hostfreq-pdlang: golden/libpd-c/p258t_hostfreq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p258u_subpatch := descriptors
ORACLE_C.p258u_subpatch := zerox_tilde_setup=src/zerox.c
p258u_subpatch-libpd p258u_subpatch-pdlang: golden/libpd-c/p258u_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260a_del_osc := descriptors
ORACLE_C.p260a_del_osc := avg_tilde_setup=src/avg.c
p260a_del_osc-libpd p260a_del_osc-pdlang: golden/libpd-c/p260a_del_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260b_del_phasor := descriptors
ORACLE_C.p260b_del_phasor := avg_tilde_setup=src/avg.c
p260b_del_phasor-libpd p260b_del_phasor-pdlang: golden/libpd-c/p260b_del_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260c_metro := descriptors
ORACLE_C.p260c_metro := avg_tilde_setup=src/avg.c
p260c_metro-libpd p260c_metro-pdlang: golden/libpd-c/p260c_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260d_fresh_instance := descriptors
ORACLE_C.p260d_fresh_instance := avg_tilde_setup=src/avg.c
p260d_fresh_instance-libpd p260d_fresh_instance-pdlang: golden/libpd-c/p260d_fresh_instance.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260e_two_bangs_one_tick := descriptors
ORACLE_C.p260e_two_bangs_one_tick := avg_tilde_setup=src/avg.c
p260e_two_bangs_one_tick-libpd p260e_two_bangs_one_tick-pdlang: golden/libpd-c/p260e_two_bangs_one_tick.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260f_sign_change := descriptors
ORACLE_C.p260f_sign_change := avg_tilde_setup=src/avg.c
p260f_sign_change-libpd p260f_sign_change-pdlang: golden/libpd-c/p260f_sign_change.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260g_source_stops := descriptors
ORACLE_C.p260g_source_stops := avg_tilde_setup=src/avg.c
p260g_source_stops-libpd p260g_source_stops-pdlang: golden/libpd-c/p260g_source_stops.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260h_two_boxes := descriptors
ORACLE_C.p260h_two_boxes := avg_tilde_setup=src/avg.c
p260h_two_boxes-libpd p260h_two_boxes-pdlang: golden/libpd-c/p260h_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260i_order_ab := descriptors
ORACLE_C.p260i_order_ab := avg_tilde_setup=src/avg.c
p260i_order_ab-libpd p260i_order_ab-pdlang: golden/libpd-c/p260i_order_ab.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260j_order_ba := descriptors
ORACLE_C.p260j_order_ba := avg_tilde_setup=src/avg.c
p260j_order_ba-libpd p260j_order_ba-pdlang: golden/libpd-c/p260j_order_ba.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260k_delay_chain := descriptors
ORACLE_C.p260k_delay_chain := avg_tilde_setup=src/avg.c
p260k_delay_chain-libpd p260k_delay_chain-pdlang: golden/libpd-c/p260k_delay_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260l_delay_chain_ba := descriptors
ORACLE_C.p260l_delay_chain_ba := avg_tilde_setup=src/avg.c
p260l_delay_chain_ba-libpd p260l_delay_chain_ba-pdlang: golden/libpd-c/p260l_delay_chain_ba.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260m_with_lrshift := descriptors
ORACLE_C.p260m_with_lrshift := avg_tilde_setup=src/avg.c
p260m_with_lrshift-libpd p260m_with_lrshift-pdlang: golden/libpd-c/p260m_with_lrshift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260n_with_choice_lrshift := descriptors
ORACLE_C.p260n_with_choice_lrshift := avg_tilde_setup=src/avg.c
p260n_with_choice_lrshift-libpd p260n_with_choice_lrshift-pdlang: golden/libpd-c/p260n_with_choice_lrshift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260o_host_bang := descriptors
ORACLE_C.p260o_host_bang := avg_tilde_setup=src/avg.c
p260o_host_bang-libpd p260o_host_bang-pdlang: golden/libpd-c/p260o_host_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p260p_unconnected_inlet := descriptors
ORACLE_C.p260p_unconnected_inlet := avg_tilde_setup=src/avg.c
p260p_unconnected_inlet-libpd p260p_unconnected_inlet-pdlang: golden/libpd-c/p260p_unconnected_inlet.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261a_wait0_metro := descriptors
ORACLE_C.p261a_wait0_metro := peakamp_tilde_setup=src/peakamp.c
p261a_wait0_metro-libpd p261a_wait0_metro-pdlang: golden/libpd-c/p261a_wait0_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261b_wait10_phasor := descriptors
ORACLE_C.p261b_wait10_phasor := peakamp_tilde_setup=src/peakamp.c
p261b_wait10_phasor-libpd p261b_wait10_phasor-pdlang: golden/libpd-c/p261b_wait10_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261c_wait100_osc := descriptors
ORACLE_C.p261c_wait100_osc := peakamp_tilde_setup=src/peakamp.c
p261c_wait100_osc-libpd p261c_wait100_osc-pdlang: golden/libpd-c/p261c_wait100_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261d_wait1_every_tick := descriptors
ORACLE_C.p261d_wait1_every_tick := peakamp_tilde_setup=src/peakamp.c
p261d_wait1_every_tick-libpd p261d_wait1_every_tick-pdlang: golden/libpd-c/p261d_wait1_every_tick.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261e_wait7_3 := descriptors
ORACLE_C.p261e_wait7_3 := peakamp_tilde_setup=src/peakamp.c
p261e_wait7_3-libpd p261e_wait7_3-pdlang: golden/libpd-c/p261e_wait7_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261f_negative_source := descriptors
ORACLE_C.p261f_negative_source := peakamp_tilde_setup=src/peakamp.c
p261f_negative_source-libpd p261f_negative_source-pdlang: golden/libpd-c/p261f_negative_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261g_ft1_mid_run := descriptors
ORACLE_C.p261g_ft1_mid_run := peakamp_tilde_setup=src/peakamp.c
p261g_ft1_mid_run-libpd p261g_ft1_mid_run-pdlang: golden/libpd-c/p261g_ft1_mid_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261h_bang_between_clocks := descriptors
ORACLE_C.p261h_bang_between_clocks := peakamp_tilde_setup=src/peakamp.c
p261h_bang_between_clocks-libpd p261h_bang_between_clocks-pdlang: golden/libpd-c/p261h_bang_between_clocks.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261i_source_stops := descriptors
ORACLE_C.p261i_source_stops := peakamp_tilde_setup=src/peakamp.c
p261i_source_stops-libpd p261i_source_stops-pdlang: golden/libpd-c/p261i_source_stops.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261j_two_boxes := descriptors
ORACLE_C.p261j_two_boxes := peakamp_tilde_setup=src/peakamp.c
p261j_two_boxes-libpd p261j_two_boxes-pdlang: golden/libpd-c/p261j_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261k_order_ab := descriptors
ORACLE_C.p261k_order_ab := peakamp_tilde_setup=src/peakamp.c
p261k_order_ab-libpd p261k_order_ab-pdlang: golden/libpd-c/p261k_order_ab.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261l_order_ba := descriptors
ORACLE_C.p261l_order_ba := peakamp_tilde_setup=src/peakamp.c
p261l_order_ba-libpd p261l_order_ba-pdlang: golden/libpd-c/p261l_order_ba.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261m_delay_chain := descriptors
ORACLE_C.p261m_delay_chain := peakamp_tilde_setup=src/peakamp.c
p261m_delay_chain-libpd p261m_delay_chain-pdlang: golden/libpd-c/p261m_delay_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261n_delay_chain_ba := descriptors
ORACLE_C.p261n_delay_chain_ba := peakamp_tilde_setup=src/peakamp.c
p261n_delay_chain_ba-libpd p261n_delay_chain_ba-pdlang: golden/libpd-c/p261n_delay_chain_ba.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261o_with_avg_choice := descriptors
ORACLE_C.p261o_with_avg_choice := avg_tilde_setup=src/avg.c peakamp_tilde_setup=src/peakamp.c
p261o_with_avg_choice-libpd p261o_with_avg_choice-pdlang: golden/libpd-c/p261o_with_avg_choice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261p_host_bang_at_clock := descriptors
ORACLE_C.p261p_host_bang_at_clock := peakamp_tilde_setup=src/peakamp.c
p261p_host_bang_at_clock-libpd p261p_host_bang_at_clock-pdlang: golden/libpd-c/p261p_host_bang_at_clock.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261q_host_ft1 := descriptors
ORACLE_C.p261q_host_ft1 := peakamp_tilde_setup=src/peakamp.c
p261q_host_ft1-libpd p261q_host_ft1-pdlang: golden/libpd-c/p261q_host_ft1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p261r_host_ft1_at_clock := descriptors
ORACLE_C.p261r_host_ft1_at_clock := peakamp_tilde_setup=src/peakamp.c
p261r_host_ft1_at_clock-libpd p261r_host_ft1_at_clock-pdlang: golden/libpd-c/p261r_host_ft1_at_clock.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_a_onepole_arg_noise := descriptors
ORACLE_C.p262_a_onepole_arg_noise := onepole_tilde_setup=src/onepole.c
p262_a_onepole_arg_noise-libpd p262_a_onepole_arg_noise-pdlang: golden/libpd-c/p262_a_onepole_arg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_b_onepole_noarg_osc := descriptors
ORACLE_C.p262_b_onepole_noarg_osc := onepole_tilde_setup=src/onepole.c
p262_b_onepole_noarg_osc-libpd p262_b_onepole_noarg_osc-pdlang: golden/libpd-c/p262_b_onepole_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_c_onepole_signal_over_arg := descriptors
ORACLE_C.p262_c_onepole_signal_over_arg := onepole_tilde_setup=src/onepole.c
p262_c_onepole_signal_over_arg-libpd p262_c_onepole_signal_over_arg-pdlang: golden/libpd-c/p262_c_onepole_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_d_onepole_float_inlet := descriptors
ORACLE_C.p262_d_onepole_float_inlet := onepole_tilde_setup=src/onepole.c
p262_d_onepole_float_inlet-libpd p262_d_onepole_float_inlet-pdlang: golden/libpd-c/p262_d_onepole_float_inlet.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_e_onepole_stopped_source := descriptors
ORACLE_C.p262_e_onepole_stopped_source := onepole_tilde_setup=src/onepole.c
p262_e_onepole_stopped_source-libpd p262_e_onepole_stopped_source-pdlang: golden/libpd-c/p262_e_onepole_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_f_lores_args_noise := descriptors
ORACLE_C.p262_f_lores_args_noise := lores_tilde_setup=src/lores.c
p262_f_lores_args_noise-libpd p262_f_lores_args_noise-pdlang: golden/libpd-c/p262_f_lores_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_g_lores_noarg_osc := descriptors
ORACLE_C.p262_g_lores_noarg_osc := lores_tilde_setup=src/lores.c
p262_g_lores_noarg_osc-libpd p262_g_lores_noarg_osc-pdlang: golden/libpd-c/p262_g_lores_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_h_lores_signal_over_arg := descriptors
ORACLE_C.p262_h_lores_signal_over_arg := lores_tilde_setup=src/lores.c
p262_h_lores_signal_over_arg-libpd p262_h_lores_signal_over_arg-pdlang: golden/libpd-c/p262_h_lores_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_i_lores_float_res := descriptors
ORACLE_C.p262_i_lores_float_res := lores_tilde_setup=src/lores.c
p262_i_lores_float_res-libpd p262_i_lores_float_res-pdlang: golden/libpd-c/p262_i_lores_float_res.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_j_reson_args_noise := descriptors
ORACLE_C.p262_j_reson_args_noise := reson_tilde_setup=src/reson.c
p262_j_reson_args_noise-libpd p262_j_reson_args_noise-pdlang: golden/libpd-c/p262_j_reson_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_k_reson_noarg_osc := descriptors
ORACLE_C.p262_k_reson_noarg_osc := reson_tilde_setup=src/reson.c
p262_k_reson_noarg_osc-libpd p262_k_reson_noarg_osc-pdlang: golden/libpd-c/p262_k_reson_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_l_reson_float_gain := descriptors
ORACLE_C.p262_l_reson_float_gain := reson_tilde_setup=src/reson.c
p262_l_reson_float_gain-libpd p262_l_reson_float_gain-pdlang: golden/libpd-c/p262_l_reson_float_gain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_m_reson_signal_over_arg := descriptors
ORACLE_C.p262_m_reson_signal_over_arg := reson_tilde_setup=src/reson.c
p262_m_reson_signal_over_arg-libpd p262_m_reson_signal_over_arg-pdlang: golden/libpd-c/p262_m_reson_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_n_phaseshift_args_noise := descriptors
ORACLE_C.p262_n_phaseshift_args_noise := phaseshift_tilde_setup=src/phaseshift.c
p262_n_phaseshift_args_noise-libpd p262_n_phaseshift_args_noise-pdlang: golden/libpd-c/p262_n_phaseshift_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_o_phaseshift_noarg_osc := descriptors
ORACLE_C.p262_o_phaseshift_noarg_osc := phaseshift_tilde_setup=src/phaseshift.c
p262_o_phaseshift_noarg_osc-libpd p262_o_phaseshift_noarg_osc-pdlang: golden/libpd-c/p262_o_phaseshift_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_p_phaseshift_signal_freq := descriptors
ORACLE_C.p262_p_phaseshift_signal_freq := phaseshift_tilde_setup=src/phaseshift.c
p262_p_phaseshift_signal_freq-libpd p262_p_phaseshift_signal_freq-pdlang: golden/libpd-c/p262_p_phaseshift_signal_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_q_phaseshift_float_q := descriptors
ORACLE_C.p262_q_phaseshift_float_q := phaseshift_tilde_setup=src/phaseshift.c
p262_q_phaseshift_float_q-libpd p262_q_phaseshift_float_q-pdlang: golden/libpd-c/p262_q_phaseshift_float_q.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_r_deltaclip_args_osc := descriptors
ORACLE_C.p262_r_deltaclip_args_osc := deltaclip_tilde_setup=src/deltaclip.c
p262_r_deltaclip_args_osc-libpd p262_r_deltaclip_args_osc-pdlang: golden/libpd-c/p262_r_deltaclip_args_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_s_deltaclip_noarg_noise := descriptors
ORACLE_C.p262_s_deltaclip_noarg_noise := deltaclip_tilde_setup=src/deltaclip.c
p262_s_deltaclip_noarg_noise-libpd p262_s_deltaclip_noarg_noise-pdlang: golden/libpd-c/p262_s_deltaclip_noarg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_t_deltaclip_signal_bounds := descriptors
ORACLE_C.p262_t_deltaclip_signal_bounds := deltaclip_tilde_setup=src/deltaclip.c
p262_t_deltaclip_signal_bounds-libpd p262_t_deltaclip_signal_bounds-pdlang: golden/libpd-c/p262_t_deltaclip_signal_bounds.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_u_deltaclip_float_hi := descriptors
ORACLE_C.p262_u_deltaclip_float_hi := deltaclip_tilde_setup=src/deltaclip.c
p262_u_deltaclip_float_hi-libpd p262_u_deltaclip_float_hi-pdlang: golden/libpd-c/p262_u_deltaclip_float_hi.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_v_round_arg_osc := descriptors
ORACLE_C.p262_v_round_arg_osc := round_tilde_setup=src/round.c
p262_v_round_arg_osc-libpd p262_v_round_arg_osc-pdlang: golden/libpd-c/p262_v_round_arg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_w_round_noarg_noise := descriptors
ORACLE_C.p262_w_round_noarg_noise := round_tilde_setup=src/round.c
p262_w_round_noarg_noise-libpd p262_w_round_noarg_noise-pdlang: golden/libpd-c/p262_w_round_noarg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_x_round_signal_step := descriptors
ORACLE_C.p262_x_round_signal_step := round_tilde_setup=src/round.c
p262_x_round_signal_step-libpd p262_x_round_signal_step-pdlang: golden/libpd-c/p262_x_round_signal_step.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_y_round_float_step := descriptors
ORACLE_C.p262_y_round_float_step := round_tilde_setup=src/round.c
p262_y_round_float_step-libpd p262_y_round_float_step-pdlang: golden/libpd-c/p262_y_round_float_step.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_za_cross_low_noise := descriptors
ORACLE_C.p262_za_cross_low_noise := cross_tilde_setup=src/cross.c
p262_za_cross_low_noise-libpd p262_za_cross_low_noise-pdlang: golden/libpd-c/p262_za_cross_low_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zb_cross_high_noise := descriptors
ORACLE_C.p262_zb_cross_high_noise := cross_tilde_setup=src/cross.c
p262_zb_cross_high_noise-libpd p262_zb_cross_high_noise-pdlang: golden/libpd-c/p262_zb_cross_high_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zc_cross_both_osc := descriptors
ORACLE_C.p262_zc_cross_both_osc := cross_tilde_setup=src/cross.c
p262_zc_cross_both_osc-libpd p262_zc_cross_both_osc-pdlang: golden/libpd-c/p262_zc_cross_both_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zd_cross_signal_freq := descriptors
ORACLE_C.p262_zd_cross_signal_freq := cross_tilde_setup=src/cross.c
p262_zd_cross_signal_freq-libpd p262_zd_cross_signal_freq-pdlang: golden/libpd-c/p262_zd_cross_signal_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_ze_cross_noarg_phasor := descriptors
ORACLE_C.p262_ze_cross_noarg_phasor := cross_tilde_setup=src/cross.c
p262_ze_cross_noarg_phasor-libpd p262_ze_cross_noarg_phasor-pdlang: golden/libpd-c/p262_ze_cross_noarg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zf_cross_stopped_source := descriptors
ORACLE_C.p262_zf_cross_stopped_source := cross_tilde_setup=src/cross.c
p262_zf_cross_stopped_source-libpd p262_zf_cross_stopped_source-pdlang: golden/libpd-c/p262_zf_cross_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zg_triangle_arg_phasor := descriptors
ORACLE_C.p262_zg_triangle_arg_phasor := triangle_tilde_setup=src/triangle.c
p262_zg_triangle_arg_phasor-libpd p262_zg_triangle_arg_phasor-pdlang: golden/libpd-c/p262_zg_triangle_arg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zh_triangle_noarg_phasor := descriptors
ORACLE_C.p262_zh_triangle_noarg_phasor := triangle_tilde_setup=src/triangle.c
p262_zh_triangle_noarg_phasor-libpd p262_zh_triangle_noarg_phasor-pdlang: golden/libpd-c/p262_zh_triangle_noarg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zi_triangle_signal_peak := descriptors
ORACLE_C.p262_zi_triangle_signal_peak := triangle_tilde_setup=src/triangle.c
p262_zi_triangle_signal_peak-libpd p262_zi_triangle_signal_peak-pdlang: golden/libpd-c/p262_zi_triangle_signal_peak.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zj_triangle_float_peak := descriptors
ORACLE_C.p262_zj_triangle_float_peak := triangle_tilde_setup=src/triangle.c
p262_zj_triangle_float_peak-libpd p262_zj_triangle_float_peak-pdlang: golden/libpd-c/p262_zj_triangle_float_peak.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zk_triangle_noise := descriptors
ORACLE_C.p262_zk_triangle_noise := triangle_tilde_setup=src/triangle.c
p262_zk_triangle_noise-libpd p262_zk_triangle_noise-pdlang: golden/libpd-c/p262_zk_triangle_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zl_series_onepole_lores := descriptors
ORACLE_C.p262_zl_series_onepole_lores := lores_tilde_setup=src/lores.c onepole_tilde_setup=src/onepole.c
p262_zl_series_onepole_lores-libpd p262_zl_series_onepole_lores-pdlang: golden/libpd-c/p262_zl_series_onepole_lores.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zm_series_round_phaseshift_cross := descriptors
ORACLE_C.p262_zm_series_round_phaseshift_cross := cross_tilde_setup=src/cross.c phaseshift_tilde_setup=src/phaseshift.c round_tilde_setup=src/round.c
p262_zm_series_round_phaseshift_cross-libpd p262_zm_series_round_phaseshift_cross-pdlang: golden/libpd-c/p262_zm_series_round_phaseshift_cross.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zz_all29_classes := descriptors
ORACLE_C.p262_zz_all29_classes := avg_tilde_setup=src/avg.c peakamp_tilde_setup=src/peakamp.c phasewrap_tilde_setup=src/phasewrap.c atodb_tilde_setup=src/atodb.c dbtoa_tilde_setup=src/dbtoa.c delta_tilde_setup=src/delta.c trunc_tilde_setup=src/trunc.c zerox_tilde_setup=src/zerox.c rdiv_tilde_setup=src/rdiv.c maximum_tilde_setup=src/maximum.c minimum_tilde_setup=src/minimum.c Pow_tilde_setup=src/pow.c downsamp_tilde_setup=src/downsamp.c rminus_tilde_setup=src/rminus.c modulo_tilde_setup=src/modulo.c degrade_tilde_setup=src/degrade.c thresh_tilde_setup=src/thresh.c Clip_tilde_setup=src/clip.c cross_tilde_setup=src/cross.c deltaclip_tilde_setup=src/deltaclip.c lores_tilde_setup=src/lores.c onepole_tilde_setup=src/onepole.c phaseshift_tilde_setup=src/phaseshift.c reson_tilde_setup=src/reson.c round_tilde_setup=src/round.c scale_tilde_setup=src/scale.c svf_tilde_setup=src/svf.c trapezoid_tilde_setup=src/trapezoid.c triangle_tilde_setup=src/triangle.c
p262_zz_all29_classes-libpd p262_zz_all29_classes-pdlang: golden/libpd-c/p262_zz_all29_classes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p262_zzz_control_classes := descriptors
ORACLE_C.p262_zzz_control_classes := atanh_setup=src/control/atanh.c asinh_setup=src/control/asinh.c rminus_setup=src/control/rminus.c rdiv_setup=src/control/rdiv.c acosh_setup=src/control/acosh.c acos_setup=src/control/acos.c asin_setup=src/control/asin.c cosh_setup=src/control/cosh.c sinh_setup=src/control/sinh.c poltocar_setup=src/control/poltocar.c cartopol_setup=src/control/cartopol.c mean_setup=src/control/mean.c linedrive_setup=src/control/linedrive.c maximum_setup=src/control/maximum.c minimum_setup=src/control/minimum.c split_setup=src/control/split.c accum_setup=src/control/accum.c peak_setup=src/control/peak.c trough_setup=src/control/trough.c scale_setup=src/control/scale.c
p262_zzz_control_classes-libpd p262_zzz_control_classes-pdlang: golden/libpd-c/p262_zzz_control_classes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263a_onepole_arg_noise := descriptors
ORACLE_C.p263a_onepole_arg_noise := onepole_tilde_setup=src/onepole.c
p263a_onepole_arg_noise-libpd p263a_onepole_arg_noise-pdlang: golden/libpd-c/p263a_onepole_arg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263b_onepole_noarg_osc := descriptors
ORACLE_C.p263b_onepole_noarg_osc := onepole_tilde_setup=src/onepole.c
p263b_onepole_noarg_osc-libpd p263b_onepole_noarg_osc-pdlang: golden/libpd-c/p263b_onepole_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263c_onepole_signal_cutoff := descriptors
ORACLE_C.p263c_onepole_signal_cutoff := onepole_tilde_setup=src/onepole.c
p263c_onepole_signal_cutoff-libpd p263c_onepole_signal_cutoff-pdlang: golden/libpd-c/p263c_onepole_signal_cutoff.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263d_onepole_loadbang := descriptors
ORACLE_C.p263d_onepole_loadbang := onepole_tilde_setup=src/onepole.c
p263d_onepole_loadbang-libpd p263d_onepole_loadbang-pdlang: golden/libpd-c/p263d_onepole_loadbang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263e_onepole_host_cutoff := descriptors
ORACLE_C.p263e_onepole_host_cutoff := onepole_tilde_setup=src/onepole.c
p263e_onepole_host_cutoff-libpd p263e_onepole_host_cutoff-pdlang: golden/libpd-c/p263e_onepole_host_cutoff.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263f_onepole_host_extremes := descriptors
ORACLE_C.p263f_onepole_host_extremes := onepole_tilde_setup=src/onepole.c
p263f_onepole_host_extremes-libpd p263f_onepole_host_extremes-pdlang: golden/libpd-c/p263f_onepole_host_extremes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263g_onepole_stopped := descriptors
ORACLE_C.p263g_onepole_stopped := onepole_tilde_setup=src/onepole.c
p263g_onepole_stopped-libpd p263g_onepole_stopped-pdlang: golden/libpd-c/p263g_onepole_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263h_lores_args_noise := descriptors
ORACLE_C.p263h_lores_args_noise := lores_tilde_setup=src/lores.c
p263h_lores_args_noise-libpd p263h_lores_args_noise-pdlang: golden/libpd-c/p263h_lores_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263i_lores_noarg_osc := descriptors
ORACLE_C.p263i_lores_noarg_osc := lores_tilde_setup=src/lores.c
p263i_lores_noarg_osc-libpd p263i_lores_noarg_osc-pdlang: golden/libpd-c/p263i_lores_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263j_lores_signal_cutoff_res := descriptors
ORACLE_C.p263j_lores_signal_cutoff_res := lores_tilde_setup=src/lores.c
p263j_lores_signal_cutoff_res-libpd p263j_lores_signal_cutoff_res-pdlang: golden/libpd-c/p263j_lores_signal_cutoff_res.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263k_lores_host_res := descriptors
ORACLE_C.p263k_lores_host_res := lores_tilde_setup=src/lores.c
p263k_lores_host_res-libpd p263k_lores_host_res-pdlang: golden/libpd-c/p263k_lores_host_res.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263l_lores_stopped := descriptors
ORACLE_C.p263l_lores_stopped := lores_tilde_setup=src/lores.c
p263l_lores_stopped-libpd p263l_lores_stopped-pdlang: golden/libpd-c/p263l_lores_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263m_reson_args_noise := descriptors
ORACLE_C.p263m_reson_args_noise := reson_tilde_setup=src/reson.c
p263m_reson_args_noise-libpd p263m_reson_args_noise-pdlang: golden/libpd-c/p263m_reson_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263n_reson_noarg_osc := descriptors
ORACLE_C.p263n_reson_noarg_osc := reson_tilde_setup=src/reson.c
p263n_reson_noarg_osc-libpd p263n_reson_noarg_osc-pdlang: golden/libpd-c/p263n_reson_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263o_reson_signal_freq := descriptors
ORACLE_C.p263o_reson_signal_freq := reson_tilde_setup=src/reson.c
p263o_reson_signal_freq-libpd p263o_reson_signal_freq-pdlang: golden/libpd-c/p263o_reson_signal_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263p_reson_host_gain := descriptors
ORACLE_C.p263p_reson_host_gain := reson_tilde_setup=src/reson.c
p263p_reson_host_gain-libpd p263p_reson_host_gain-pdlang: golden/libpd-c/p263p_reson_host_gain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263q_phaseshift_args_noise := descriptors
ORACLE_C.p263q_phaseshift_args_noise := phaseshift_tilde_setup=src/phaseshift.c
p263q_phaseshift_args_noise-libpd p263q_phaseshift_args_noise-pdlang: golden/libpd-c/p263q_phaseshift_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263r_phaseshift_noarg_osc := descriptors
ORACLE_C.p263r_phaseshift_noarg_osc := phaseshift_tilde_setup=src/phaseshift.c
p263r_phaseshift_noarg_osc-libpd p263r_phaseshift_noarg_osc-pdlang: golden/libpd-c/p263r_phaseshift_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263s_phaseshift_signal_freq := descriptors
ORACLE_C.p263s_phaseshift_signal_freq := phaseshift_tilde_setup=src/phaseshift.c
p263s_phaseshift_signal_freq-libpd p263s_phaseshift_signal_freq-pdlang: golden/libpd-c/p263s_phaseshift_signal_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263t_phaseshift_loadbang_q := descriptors
ORACLE_C.p263t_phaseshift_loadbang_q := phaseshift_tilde_setup=src/phaseshift.c
p263t_phaseshift_loadbang_q-libpd p263t_phaseshift_loadbang_q-pdlang: golden/libpd-c/p263t_phaseshift_loadbang_q.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263u_deltaclip_args_osc := descriptors
ORACLE_C.p263u_deltaclip_args_osc := deltaclip_tilde_setup=src/deltaclip.c
p263u_deltaclip_args_osc-libpd p263u_deltaclip_args_osc-pdlang: golden/libpd-c/p263u_deltaclip_args_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263v_deltaclip_noarg_noise := descriptors
ORACLE_C.p263v_deltaclip_noarg_noise := deltaclip_tilde_setup=src/deltaclip.c
p263v_deltaclip_noarg_noise-libpd p263v_deltaclip_noarg_noise-pdlang: golden/libpd-c/p263v_deltaclip_noarg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263w_deltaclip_signal_bounds := descriptors
ORACLE_C.p263w_deltaclip_signal_bounds := deltaclip_tilde_setup=src/deltaclip.c
p263w_deltaclip_signal_bounds-libpd p263w_deltaclip_signal_bounds-pdlang: golden/libpd-c/p263w_deltaclip_signal_bounds.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263x_deltaclip_host_hi := descriptors
ORACLE_C.p263x_deltaclip_host_hi := deltaclip_tilde_setup=src/deltaclip.c
p263x_deltaclip_host_hi-libpd p263x_deltaclip_host_hi-pdlang: golden/libpd-c/p263x_deltaclip_host_hi.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263y_round_arg_osc := descriptors
ORACLE_C.p263y_round_arg_osc := round_tilde_setup=src/round.c
p263y_round_arg_osc-libpd p263y_round_arg_osc-pdlang: golden/libpd-c/p263y_round_arg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263z_round_noarg_noise := descriptors
ORACLE_C.p263z_round_noarg_noise := round_tilde_setup=src/round.c
p263z_round_noarg_noise-libpd p263z_round_noarg_noise-pdlang: golden/libpd-c/p263z_round_noarg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263za_round_signal_step := descriptors
ORACLE_C.p263za_round_signal_step := round_tilde_setup=src/round.c
p263za_round_signal_step-libpd p263za_round_signal_step-pdlang: golden/libpd-c/p263za_round_signal_step.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zb_round_host_step := descriptors
ORACLE_C.p263zb_round_host_step := round_tilde_setup=src/round.c
p263zb_round_host_step-libpd p263zb_round_host_step-pdlang: golden/libpd-c/p263zb_round_host_step.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zc_cross_low_noise := descriptors
ORACLE_C.p263zc_cross_low_noise := cross_tilde_setup=src/cross.c
p263zc_cross_low_noise-libpd p263zc_cross_low_noise-pdlang: golden/libpd-c/p263zc_cross_low_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zd_cross_high_noise := descriptors
ORACLE_C.p263zd_cross_high_noise := cross_tilde_setup=src/cross.c
p263zd_cross_high_noise-libpd p263zd_cross_high_noise-pdlang: golden/libpd-c/p263zd_cross_high_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263ze_cross_both_osc := descriptors
ORACLE_C.p263ze_cross_both_osc := cross_tilde_setup=src/cross.c
p263ze_cross_both_osc-libpd p263ze_cross_both_osc-pdlang: golden/libpd-c/p263ze_cross_both_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zf_cross_signal_freq := descriptors
ORACLE_C.p263zf_cross_signal_freq := cross_tilde_setup=src/cross.c
p263zf_cross_signal_freq-libpd p263zf_cross_signal_freq-pdlang: golden/libpd-c/p263zf_cross_signal_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zg_cross_noarg_phasor := descriptors
ORACLE_C.p263zg_cross_noarg_phasor := cross_tilde_setup=src/cross.c
p263zg_cross_noarg_phasor-libpd p263zg_cross_noarg_phasor-pdlang: golden/libpd-c/p263zg_cross_noarg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zh_cross_host_freq := descriptors
ORACLE_C.p263zh_cross_host_freq := cross_tilde_setup=src/cross.c
p263zh_cross_host_freq-libpd p263zh_cross_host_freq-pdlang: golden/libpd-c/p263zh_cross_host_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zi_cross_stopped := descriptors
ORACLE_C.p263zi_cross_stopped := cross_tilde_setup=src/cross.c
p263zi_cross_stopped-libpd p263zi_cross_stopped-pdlang: golden/libpd-c/p263zi_cross_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zj_triangle_arg_phasor := descriptors
ORACLE_C.p263zj_triangle_arg_phasor := triangle_tilde_setup=src/triangle.c
p263zj_triangle_arg_phasor-libpd p263zj_triangle_arg_phasor-pdlang: golden/libpd-c/p263zj_triangle_arg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zk_triangle_noarg_phasor := descriptors
ORACLE_C.p263zk_triangle_noarg_phasor := triangle_tilde_setup=src/triangle.c
p263zk_triangle_noarg_phasor-libpd p263zk_triangle_noarg_phasor-pdlang: golden/libpd-c/p263zk_triangle_noarg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zl_triangle_signal_peak := descriptors
ORACLE_C.p263zl_triangle_signal_peak := triangle_tilde_setup=src/triangle.c
p263zl_triangle_signal_peak-libpd p263zl_triangle_signal_peak-pdlang: golden/libpd-c/p263zl_triangle_signal_peak.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zm_triangle_host_peak := descriptors
ORACLE_C.p263zm_triangle_host_peak := triangle_tilde_setup=src/triangle.c
p263zm_triangle_host_peak-libpd p263zm_triangle_host_peak-pdlang: golden/libpd-c/p263zm_triangle_host_peak.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zn_triangle_noise := descriptors
ORACLE_C.p263zn_triangle_noise := triangle_tilde_setup=src/triangle.c
p263zn_triangle_noise-libpd p263zn_triangle_noise-pdlang: golden/libpd-c/p263zn_triangle_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zo_lrshift_lores := descriptors
ORACLE_C.p263zo_lrshift_lores := lores_tilde_setup=src/lores.c
p263zo_lrshift_lores-libpd p263zo_lrshift_lores-pdlang: golden/libpd-c/p263zo_lrshift_lores.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zp_lrshift_phaseshift := descriptors
ORACLE_C.p263zp_lrshift_phaseshift := phaseshift_tilde_setup=src/phaseshift.c
p263zp_lrshift_phaseshift-libpd p263zp_lrshift_phaseshift-pdlang: golden/libpd-c/p263zp_lrshift_phaseshift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zq_lrshift_cross := descriptors
ORACLE_C.p263zq_lrshift_cross := cross_tilde_setup=src/cross.c
p263zq_lrshift_cross-libpd p263zq_lrshift_cross-pdlang: golden/libpd-c/p263zq_lrshift_cross.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zr_series_onepole_lores := descriptors
ORACLE_C.p263zr_series_onepole_lores := lores_tilde_setup=src/lores.c onepole_tilde_setup=src/onepole.c
p263zr_series_onepole_lores-libpd p263zr_series_onepole_lores-pdlang: golden/libpd-c/p263zr_series_onepole_lores.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zs_series_round_phaseshift := descriptors
ORACLE_C.p263zs_series_round_phaseshift := phaseshift_tilde_setup=src/phaseshift.c round_tilde_setup=src/round.c
p263zs_series_round_phaseshift-libpd p263zs_series_round_phaseshift-pdlang: golden/libpd-c/p263zs_series_round_phaseshift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zt_series_deltaclip_cross := descriptors
ORACLE_C.p263zt_series_deltaclip_cross := cross_tilde_setup=src/cross.c deltaclip_tilde_setup=src/deltaclip.c
p263zt_series_deltaclip_cross-libpd p263zt_series_deltaclip_cross-pdlang: golden/libpd-c/p263zt_series_deltaclip_cross.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zu_series_lores_reson_onepole := descriptors
ORACLE_C.p263zu_series_lores_reson_onepole := lores_tilde_setup=src/lores.c onepole_tilde_setup=src/onepole.c reson_tilde_setup=src/reson.c
p263zu_series_lores_reson_onepole-libpd p263zu_series_lores_reson_onepole-pdlang: golden/libpd-c/p263zu_series_lores_reson_onepole.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zv_host_freq_lores := descriptors
ORACLE_C.p263zv_host_freq_lores := lores_tilde_setup=src/lores.c
p263zv_host_freq_lores-libpd p263zv_host_freq_lores-pdlang: golden/libpd-c/p263zv_host_freq_lores.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zw_host_freq_triangle := descriptors
ORACLE_C.p263zw_host_freq_triangle := triangle_tilde_setup=src/triangle.c
p263zw_host_freq_triangle-libpd p263zw_host_freq_triangle-pdlang: golden/libpd-c/p263zw_host_freq_triangle.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zx_host_freq_onepole := descriptors
ORACLE_C.p263zx_host_freq_onepole := onepole_tilde_setup=src/onepole.c
p263zx_host_freq_onepole-libpd p263zx_host_freq_onepole-pdlang: golden/libpd-c/p263zx_host_freq_onepole.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zy_subpatch_onepole := descriptors
ORACLE_C.p263zy_subpatch_onepole := onepole_tilde_setup=src/onepole.c
p263zy_subpatch_onepole-libpd p263zy_subpatch_onepole-pdlang: golden/libpd-c/p263zy_subpatch_onepole.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zz_subpatch_reson := descriptors
ORACLE_C.p263zz_subpatch_reson := reson_tilde_setup=src/reson.c
p263zz_subpatch_reson-libpd p263zz_subpatch_reson-pdlang: golden/libpd-c/p263zz_subpatch_reson.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zza_subpatch_round := descriptors
ORACLE_C.p263zza_subpatch_round := round_tilde_setup=src/round.c
p263zza_subpatch_round-libpd p263zza_subpatch_round-pdlang: golden/libpd-c/p263zza_subpatch_round.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p263zzb_subpatch_triangle := descriptors
ORACLE_C.p263zzb_subpatch_triangle := triangle_tilde_setup=src/triangle.c
p263zzb_subpatch_triangle-libpd p263zzb_subpatch_triangle-pdlang: golden/libpd-c/p263zzb_subpatch_triangle.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a01_acos_arg_bang := descriptors
ORACLE_C.p264a01_acos_arg_bang := acos_setup=src/control/acos.c
p264a01_acos_arg_bang-libpd p264a01_acos_arg_bang-pdlang: golden/libpd-c/p264a01_acos_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a02_acos_noarg_bang := descriptors
ORACLE_C.p264a02_acos_noarg_bang := acos_setup=src/control/acos.c
p264a02_acos_noarg_bang-libpd p264a02_acos_noarg_bang-pdlang: golden/libpd-c/p264a02_acos_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a03_acos_stream := descriptors
ORACLE_C.p264a03_acos_stream := acos_setup=src/control/acos.c
p264a03_acos_stream-libpd p264a03_acos_stream-pdlang: golden/libpd-c/p264a03_acos_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a04_acos_edges := descriptors
ORACLE_C.p264a04_acos_edges := acos_setup=src/control/acos.c
p264a04_acos_edges-libpd p264a04_acos_edges-pdlang: golden/libpd-c/p264a04_acos_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a05_acos_bang_after_floats := descriptors
ORACLE_C.p264a05_acos_bang_after_floats := acos_setup=src/control/acos.c
p264a05_acos_bang_after_floats-libpd p264a05_acos_bang_after_floats-pdlang: golden/libpd-c/p264a05_acos_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a06_acos_metro_counter := descriptors
ORACLE_C.p264a06_acos_metro_counter := acos_setup=src/control/acos.c
p264a06_acos_metro_counter-libpd p264a06_acos_metro_counter-pdlang: golden/libpd-c/p264a06_acos_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a07_acos_two_boxes := descriptors
ORACLE_C.p264a07_acos_two_boxes := acos_setup=src/control/acos.c
p264a07_acos_two_boxes-libpd p264a07_acos_two_boxes-pdlang: golden/libpd-c/p264a07_acos_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a08_acos_series_cosh := descriptors
ORACLE_C.p264a08_acos_series_cosh := acos_setup=src/control/acos.c cosh_setup=src/control/cosh.c
p264a08_acos_series_cosh-libpd p264a08_acos_series_cosh-pdlang: golden/libpd-c/p264a08_acos_series_cosh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a09_acos_host_float := descriptors
ORACLE_C.p264a09_acos_host_float := acos_setup=src/control/acos.c
p264a09_acos_host_float-libpd p264a09_acos_host_float-pdlang: golden/libpd-c/p264a09_acos_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a10_acos_subpatch := descriptors
ORACLE_C.p264a10_acos_subpatch := acos_setup=src/control/acos.c
p264a10_acos_subpatch-libpd p264a10_acos_subpatch-pdlang: golden/libpd-c/p264a10_acos_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264a11_acos_list := descriptors
ORACLE_C.p264a11_acos_list := acos_setup=src/control/acos.c
p264a11_acos_list-libpd p264a11_acos_list-pdlang: golden/libpd-c/p264a11_acos_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b01_asin_arg_bang := descriptors
ORACLE_C.p264b01_asin_arg_bang := asin_setup=src/control/asin.c
p264b01_asin_arg_bang-libpd p264b01_asin_arg_bang-pdlang: golden/libpd-c/p264b01_asin_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b02_asin_noarg_bang := descriptors
ORACLE_C.p264b02_asin_noarg_bang := asin_setup=src/control/asin.c
p264b02_asin_noarg_bang-libpd p264b02_asin_noarg_bang-pdlang: golden/libpd-c/p264b02_asin_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b03_asin_stream := descriptors
ORACLE_C.p264b03_asin_stream := asin_setup=src/control/asin.c
p264b03_asin_stream-libpd p264b03_asin_stream-pdlang: golden/libpd-c/p264b03_asin_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b04_asin_edges := descriptors
ORACLE_C.p264b04_asin_edges := asin_setup=src/control/asin.c
p264b04_asin_edges-libpd p264b04_asin_edges-pdlang: golden/libpd-c/p264b04_asin_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b05_asin_bang_after_floats := descriptors
ORACLE_C.p264b05_asin_bang_after_floats := asin_setup=src/control/asin.c
p264b05_asin_bang_after_floats-libpd p264b05_asin_bang_after_floats-pdlang: golden/libpd-c/p264b05_asin_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b06_asin_metro_counter := descriptors
ORACLE_C.p264b06_asin_metro_counter := asin_setup=src/control/asin.c
p264b06_asin_metro_counter-libpd p264b06_asin_metro_counter-pdlang: golden/libpd-c/p264b06_asin_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b07_asin_two_boxes := descriptors
ORACLE_C.p264b07_asin_two_boxes := asin_setup=src/control/asin.c
p264b07_asin_two_boxes-libpd p264b07_asin_two_boxes-pdlang: golden/libpd-c/p264b07_asin_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b08_asin_series_sinh := descriptors
ORACLE_C.p264b08_asin_series_sinh := asin_setup=src/control/asin.c sinh_setup=src/control/sinh.c
p264b08_asin_series_sinh-libpd p264b08_asin_series_sinh-pdlang: golden/libpd-c/p264b08_asin_series_sinh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b09_asin_host_float := descriptors
ORACLE_C.p264b09_asin_host_float := asin_setup=src/control/asin.c
p264b09_asin_host_float-libpd p264b09_asin_host_float-pdlang: golden/libpd-c/p264b09_asin_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b10_asin_subpatch := descriptors
ORACLE_C.p264b10_asin_subpatch := asin_setup=src/control/asin.c
p264b10_asin_subpatch-libpd p264b10_asin_subpatch-pdlang: golden/libpd-c/p264b10_asin_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264b11_asin_list := descriptors
ORACLE_C.p264b11_asin_list := asin_setup=src/control/asin.c
p264b11_asin_list-libpd p264b11_asin_list-pdlang: golden/libpd-c/p264b11_asin_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c01_acosh_arg_bang := descriptors
ORACLE_C.p264c01_acosh_arg_bang := acosh_setup=src/control/acosh.c
p264c01_acosh_arg_bang-libpd p264c01_acosh_arg_bang-pdlang: golden/libpd-c/p264c01_acosh_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c02_acosh_noarg_bang := descriptors
ORACLE_C.p264c02_acosh_noarg_bang := acosh_setup=src/control/acosh.c
p264c02_acosh_noarg_bang-libpd p264c02_acosh_noarg_bang-pdlang: golden/libpd-c/p264c02_acosh_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c03_acosh_stream := descriptors
ORACLE_C.p264c03_acosh_stream := acosh_setup=src/control/acosh.c
p264c03_acosh_stream-libpd p264c03_acosh_stream-pdlang: golden/libpd-c/p264c03_acosh_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c04_acosh_edges := descriptors
ORACLE_C.p264c04_acosh_edges := acosh_setup=src/control/acosh.c
p264c04_acosh_edges-libpd p264c04_acosh_edges-pdlang: golden/libpd-c/p264c04_acosh_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c05_acosh_bang_after_floats := descriptors
ORACLE_C.p264c05_acosh_bang_after_floats := acosh_setup=src/control/acosh.c
p264c05_acosh_bang_after_floats-libpd p264c05_acosh_bang_after_floats-pdlang: golden/libpd-c/p264c05_acosh_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c06_acosh_metro_counter := descriptors
ORACLE_C.p264c06_acosh_metro_counter := acosh_setup=src/control/acosh.c
p264c06_acosh_metro_counter-libpd p264c06_acosh_metro_counter-pdlang: golden/libpd-c/p264c06_acosh_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c07_acosh_two_boxes := descriptors
ORACLE_C.p264c07_acosh_two_boxes := acosh_setup=src/control/acosh.c
p264c07_acosh_two_boxes-libpd p264c07_acosh_two_boxes-pdlang: golden/libpd-c/p264c07_acosh_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c08_acosh_series_cosh := descriptors
ORACLE_C.p264c08_acosh_series_cosh := acosh_setup=src/control/acosh.c cosh_setup=src/control/cosh.c
p264c08_acosh_series_cosh-libpd p264c08_acosh_series_cosh-pdlang: golden/libpd-c/p264c08_acosh_series_cosh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c09_acosh_host_float := descriptors
ORACLE_C.p264c09_acosh_host_float := acosh_setup=src/control/acosh.c
p264c09_acosh_host_float-libpd p264c09_acosh_host_float-pdlang: golden/libpd-c/p264c09_acosh_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c10_acosh_subpatch := descriptors
ORACLE_C.p264c10_acosh_subpatch := acosh_setup=src/control/acosh.c
p264c10_acosh_subpatch-libpd p264c10_acosh_subpatch-pdlang: golden/libpd-c/p264c10_acosh_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264c11_acosh_list := descriptors
ORACLE_C.p264c11_acosh_list := acosh_setup=src/control/acosh.c
p264c11_acosh_list-libpd p264c11_acosh_list-pdlang: golden/libpd-c/p264c11_acosh_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d01_asinh_arg_bang := descriptors
ORACLE_C.p264d01_asinh_arg_bang := asinh_setup=src/control/asinh.c
p264d01_asinh_arg_bang-libpd p264d01_asinh_arg_bang-pdlang: golden/libpd-c/p264d01_asinh_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d02_asinh_noarg_bang := descriptors
ORACLE_C.p264d02_asinh_noarg_bang := asinh_setup=src/control/asinh.c
p264d02_asinh_noarg_bang-libpd p264d02_asinh_noarg_bang-pdlang: golden/libpd-c/p264d02_asinh_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d03_asinh_stream := descriptors
ORACLE_C.p264d03_asinh_stream := asinh_setup=src/control/asinh.c
p264d03_asinh_stream-libpd p264d03_asinh_stream-pdlang: golden/libpd-c/p264d03_asinh_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d04_asinh_edges := descriptors
ORACLE_C.p264d04_asinh_edges := asinh_setup=src/control/asinh.c
p264d04_asinh_edges-libpd p264d04_asinh_edges-pdlang: golden/libpd-c/p264d04_asinh_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d05_asinh_bang_after_floats := descriptors
ORACLE_C.p264d05_asinh_bang_after_floats := asinh_setup=src/control/asinh.c
p264d05_asinh_bang_after_floats-libpd p264d05_asinh_bang_after_floats-pdlang: golden/libpd-c/p264d05_asinh_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d06_asinh_metro_counter := descriptors
ORACLE_C.p264d06_asinh_metro_counter := asinh_setup=src/control/asinh.c
p264d06_asinh_metro_counter-libpd p264d06_asinh_metro_counter-pdlang: golden/libpd-c/p264d06_asinh_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d07_asinh_two_boxes := descriptors
ORACLE_C.p264d07_asinh_two_boxes := asinh_setup=src/control/asinh.c
p264d07_asinh_two_boxes-libpd p264d07_asinh_two_boxes-pdlang: golden/libpd-c/p264d07_asinh_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d08_asinh_series_atanh := descriptors
ORACLE_C.p264d08_asinh_series_atanh := atanh_setup=src/control/atanh.c asinh_setup=src/control/asinh.c
p264d08_asinh_series_atanh-libpd p264d08_asinh_series_atanh-pdlang: golden/libpd-c/p264d08_asinh_series_atanh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d09_asinh_host_float := descriptors
ORACLE_C.p264d09_asinh_host_float := asinh_setup=src/control/asinh.c
p264d09_asinh_host_float-libpd p264d09_asinh_host_float-pdlang: golden/libpd-c/p264d09_asinh_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d10_asinh_subpatch := descriptors
ORACLE_C.p264d10_asinh_subpatch := asinh_setup=src/control/asinh.c
p264d10_asinh_subpatch-libpd p264d10_asinh_subpatch-pdlang: golden/libpd-c/p264d10_asinh_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264d11_asinh_list := descriptors
ORACLE_C.p264d11_asinh_list := asinh_setup=src/control/asinh.c
p264d11_asinh_list-libpd p264d11_asinh_list-pdlang: golden/libpd-c/p264d11_asinh_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e01_atanh_arg_bang := descriptors
ORACLE_C.p264e01_atanh_arg_bang := atanh_setup=src/control/atanh.c
p264e01_atanh_arg_bang-libpd p264e01_atanh_arg_bang-pdlang: golden/libpd-c/p264e01_atanh_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e02_atanh_noarg_bang := descriptors
ORACLE_C.p264e02_atanh_noarg_bang := atanh_setup=src/control/atanh.c
p264e02_atanh_noarg_bang-libpd p264e02_atanh_noarg_bang-pdlang: golden/libpd-c/p264e02_atanh_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e03_atanh_stream := descriptors
ORACLE_C.p264e03_atanh_stream := atanh_setup=src/control/atanh.c
p264e03_atanh_stream-libpd p264e03_atanh_stream-pdlang: golden/libpd-c/p264e03_atanh_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e04_atanh_edges := descriptors
ORACLE_C.p264e04_atanh_edges := atanh_setup=src/control/atanh.c
p264e04_atanh_edges-libpd p264e04_atanh_edges-pdlang: golden/libpd-c/p264e04_atanh_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e05_atanh_bang_after_floats := descriptors
ORACLE_C.p264e05_atanh_bang_after_floats := atanh_setup=src/control/atanh.c
p264e05_atanh_bang_after_floats-libpd p264e05_atanh_bang_after_floats-pdlang: golden/libpd-c/p264e05_atanh_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e06_atanh_metro_counter := descriptors
ORACLE_C.p264e06_atanh_metro_counter := atanh_setup=src/control/atanh.c
p264e06_atanh_metro_counter-libpd p264e06_atanh_metro_counter-pdlang: golden/libpd-c/p264e06_atanh_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e07_atanh_two_boxes := descriptors
ORACLE_C.p264e07_atanh_two_boxes := atanh_setup=src/control/atanh.c
p264e07_atanh_two_boxes-libpd p264e07_atanh_two_boxes-pdlang: golden/libpd-c/p264e07_atanh_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e08_atanh_series_sinh := descriptors
ORACLE_C.p264e08_atanh_series_sinh := atanh_setup=src/control/atanh.c sinh_setup=src/control/sinh.c
p264e08_atanh_series_sinh-libpd p264e08_atanh_series_sinh-pdlang: golden/libpd-c/p264e08_atanh_series_sinh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e09_atanh_host_float := descriptors
ORACLE_C.p264e09_atanh_host_float := atanh_setup=src/control/atanh.c
p264e09_atanh_host_float-libpd p264e09_atanh_host_float-pdlang: golden/libpd-c/p264e09_atanh_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e10_atanh_subpatch := descriptors
ORACLE_C.p264e10_atanh_subpatch := atanh_setup=src/control/atanh.c
p264e10_atanh_subpatch-libpd p264e10_atanh_subpatch-pdlang: golden/libpd-c/p264e10_atanh_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264e11_atanh_list := descriptors
ORACLE_C.p264e11_atanh_list := atanh_setup=src/control/atanh.c
p264e11_atanh_list-libpd p264e11_atanh_list-pdlang: golden/libpd-c/p264e11_atanh_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f01_cosh_arg_bang := descriptors
ORACLE_C.p264f01_cosh_arg_bang := cosh_setup=src/control/cosh.c
p264f01_cosh_arg_bang-libpd p264f01_cosh_arg_bang-pdlang: golden/libpd-c/p264f01_cosh_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f02_cosh_noarg_bang := descriptors
ORACLE_C.p264f02_cosh_noarg_bang := cosh_setup=src/control/cosh.c
p264f02_cosh_noarg_bang-libpd p264f02_cosh_noarg_bang-pdlang: golden/libpd-c/p264f02_cosh_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f03_cosh_stream := descriptors
ORACLE_C.p264f03_cosh_stream := cosh_setup=src/control/cosh.c
p264f03_cosh_stream-libpd p264f03_cosh_stream-pdlang: golden/libpd-c/p264f03_cosh_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f04_cosh_edges := descriptors
ORACLE_C.p264f04_cosh_edges := cosh_setup=src/control/cosh.c
p264f04_cosh_edges-libpd p264f04_cosh_edges-pdlang: golden/libpd-c/p264f04_cosh_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f05_cosh_bang_after_floats := descriptors
ORACLE_C.p264f05_cosh_bang_after_floats := cosh_setup=src/control/cosh.c
p264f05_cosh_bang_after_floats-libpd p264f05_cosh_bang_after_floats-pdlang: golden/libpd-c/p264f05_cosh_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f06_cosh_metro_counter := descriptors
ORACLE_C.p264f06_cosh_metro_counter := cosh_setup=src/control/cosh.c
p264f06_cosh_metro_counter-libpd p264f06_cosh_metro_counter-pdlang: golden/libpd-c/p264f06_cosh_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f07_cosh_two_boxes := descriptors
ORACLE_C.p264f07_cosh_two_boxes := cosh_setup=src/control/cosh.c
p264f07_cosh_two_boxes-libpd p264f07_cosh_two_boxes-pdlang: golden/libpd-c/p264f07_cosh_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f08_cosh_series_acosh := descriptors
ORACLE_C.p264f08_cosh_series_acosh := acosh_setup=src/control/acosh.c cosh_setup=src/control/cosh.c
p264f08_cosh_series_acosh-libpd p264f08_cosh_series_acosh-pdlang: golden/libpd-c/p264f08_cosh_series_acosh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f09_cosh_host_float := descriptors
ORACLE_C.p264f09_cosh_host_float := cosh_setup=src/control/cosh.c
p264f09_cosh_host_float-libpd p264f09_cosh_host_float-pdlang: golden/libpd-c/p264f09_cosh_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f10_cosh_subpatch := descriptors
ORACLE_C.p264f10_cosh_subpatch := cosh_setup=src/control/cosh.c
p264f10_cosh_subpatch-libpd p264f10_cosh_subpatch-pdlang: golden/libpd-c/p264f10_cosh_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264f11_cosh_list := descriptors
ORACLE_C.p264f11_cosh_list := cosh_setup=src/control/cosh.c
p264f11_cosh_list-libpd p264f11_cosh_list-pdlang: golden/libpd-c/p264f11_cosh_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g01_sinh_arg_bang := descriptors
ORACLE_C.p264g01_sinh_arg_bang := sinh_setup=src/control/sinh.c
p264g01_sinh_arg_bang-libpd p264g01_sinh_arg_bang-pdlang: golden/libpd-c/p264g01_sinh_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g02_sinh_noarg_bang := descriptors
ORACLE_C.p264g02_sinh_noarg_bang := sinh_setup=src/control/sinh.c
p264g02_sinh_noarg_bang-libpd p264g02_sinh_noarg_bang-pdlang: golden/libpd-c/p264g02_sinh_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g03_sinh_stream := descriptors
ORACLE_C.p264g03_sinh_stream := sinh_setup=src/control/sinh.c
p264g03_sinh_stream-libpd p264g03_sinh_stream-pdlang: golden/libpd-c/p264g03_sinh_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g04_sinh_edges := descriptors
ORACLE_C.p264g04_sinh_edges := sinh_setup=src/control/sinh.c
p264g04_sinh_edges-libpd p264g04_sinh_edges-pdlang: golden/libpd-c/p264g04_sinh_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g05_sinh_bang_after_floats := descriptors
ORACLE_C.p264g05_sinh_bang_after_floats := sinh_setup=src/control/sinh.c
p264g05_sinh_bang_after_floats-libpd p264g05_sinh_bang_after_floats-pdlang: golden/libpd-c/p264g05_sinh_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g06_sinh_metro_counter := descriptors
ORACLE_C.p264g06_sinh_metro_counter := sinh_setup=src/control/sinh.c
p264g06_sinh_metro_counter-libpd p264g06_sinh_metro_counter-pdlang: golden/libpd-c/p264g06_sinh_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g07_sinh_two_boxes := descriptors
ORACLE_C.p264g07_sinh_two_boxes := sinh_setup=src/control/sinh.c
p264g07_sinh_two_boxes-libpd p264g07_sinh_two_boxes-pdlang: golden/libpd-c/p264g07_sinh_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g08_sinh_series_asinh := descriptors
ORACLE_C.p264g08_sinh_series_asinh := asinh_setup=src/control/asinh.c sinh_setup=src/control/sinh.c
p264g08_sinh_series_asinh-libpd p264g08_sinh_series_asinh-pdlang: golden/libpd-c/p264g08_sinh_series_asinh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g09_sinh_host_float := descriptors
ORACLE_C.p264g09_sinh_host_float := sinh_setup=src/control/sinh.c
p264g09_sinh_host_float-libpd p264g09_sinh_host_float-pdlang: golden/libpd-c/p264g09_sinh_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g10_sinh_subpatch := descriptors
ORACLE_C.p264g10_sinh_subpatch := sinh_setup=src/control/sinh.c
p264g10_sinh_subpatch-libpd p264g10_sinh_subpatch-pdlang: golden/libpd-c/p264g10_sinh_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264g11_sinh_list := descriptors
ORACLE_C.p264g11_sinh_list := sinh_setup=src/control/sinh.c
p264g11_sinh_list-libpd p264g11_sinh_list-pdlang: golden/libpd-c/p264g11_sinh_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h01_rdiv_arg_bang := descriptors
ORACLE_C.p264h01_rdiv_arg_bang := rdiv_setup=src/control/rdiv.c
p264h01_rdiv_arg_bang-libpd p264h01_rdiv_arg_bang-pdlang: golden/libpd-c/p264h01_rdiv_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h02_rdiv_noarg_bang := descriptors
ORACLE_C.p264h02_rdiv_noarg_bang := rdiv_setup=src/control/rdiv.c
p264h02_rdiv_noarg_bang-libpd p264h02_rdiv_noarg_bang-pdlang: golden/libpd-c/p264h02_rdiv_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h03_rdiv_stream := descriptors
ORACLE_C.p264h03_rdiv_stream := rdiv_setup=src/control/rdiv.c
p264h03_rdiv_stream-libpd p264h03_rdiv_stream-pdlang: golden/libpd-c/p264h03_rdiv_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h04_rdiv_edges := descriptors
ORACLE_C.p264h04_rdiv_edges := rdiv_setup=src/control/rdiv.c
p264h04_rdiv_edges-libpd p264h04_rdiv_edges-pdlang: golden/libpd-c/p264h04_rdiv_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h05_rdiv_bang_after_floats := descriptors
ORACLE_C.p264h05_rdiv_bang_after_floats := rdiv_setup=src/control/rdiv.c
p264h05_rdiv_bang_after_floats-libpd p264h05_rdiv_bang_after_floats-pdlang: golden/libpd-c/p264h05_rdiv_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h06_rdiv_metro_counter := descriptors
ORACLE_C.p264h06_rdiv_metro_counter := rdiv_setup=src/control/rdiv.c
p264h06_rdiv_metro_counter-libpd p264h06_rdiv_metro_counter-pdlang: golden/libpd-c/p264h06_rdiv_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h07_rdiv_two_boxes := descriptors
ORACLE_C.p264h07_rdiv_two_boxes := rdiv_setup=src/control/rdiv.c
p264h07_rdiv_two_boxes-libpd p264h07_rdiv_two_boxes-pdlang: golden/libpd-c/p264h07_rdiv_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h08_rdiv_series_rminus := descriptors
ORACLE_C.p264h08_rdiv_series_rminus := rminus_setup=src/control/rminus.c rdiv_setup=src/control/rdiv.c
p264h08_rdiv_series_rminus-libpd p264h08_rdiv_series_rminus-pdlang: golden/libpd-c/p264h08_rdiv_series_rminus.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h09_rdiv_host_float := descriptors
ORACLE_C.p264h09_rdiv_host_float := rdiv_setup=src/control/rdiv.c
p264h09_rdiv_host_float-libpd p264h09_rdiv_host_float-pdlang: golden/libpd-c/p264h09_rdiv_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h10_rdiv_subpatch := descriptors
ORACLE_C.p264h10_rdiv_subpatch := rdiv_setup=src/control/rdiv.c
p264h10_rdiv_subpatch-libpd p264h10_rdiv_subpatch-pdlang: golden/libpd-c/p264h10_rdiv_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h11_rdiv_zero_arg := descriptors
ORACLE_C.p264h11_rdiv_zero_arg := rdiv_setup=src/control/rdiv.c
p264h11_rdiv_zero_arg-libpd p264h11_rdiv_zero_arg-pdlang: golden/libpd-c/p264h11_rdiv_zero_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264h12_rdiv_stored_left := descriptors
ORACLE_C.p264h12_rdiv_stored_left := rdiv_setup=src/control/rdiv.c
p264h12_rdiv_stored_left-libpd p264h12_rdiv_stored_left-pdlang: golden/libpd-c/p264h12_rdiv_stored_left.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i01_rminus_arg_bang := descriptors
ORACLE_C.p264i01_rminus_arg_bang := rminus_setup=src/control/rminus.c
p264i01_rminus_arg_bang-libpd p264i01_rminus_arg_bang-pdlang: golden/libpd-c/p264i01_rminus_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i02_rminus_noarg_bang := descriptors
ORACLE_C.p264i02_rminus_noarg_bang := rminus_setup=src/control/rminus.c
p264i02_rminus_noarg_bang-libpd p264i02_rminus_noarg_bang-pdlang: golden/libpd-c/p264i02_rminus_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i03_rminus_stream := descriptors
ORACLE_C.p264i03_rminus_stream := rminus_setup=src/control/rminus.c
p264i03_rminus_stream-libpd p264i03_rminus_stream-pdlang: golden/libpd-c/p264i03_rminus_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i04_rminus_edges := descriptors
ORACLE_C.p264i04_rminus_edges := rminus_setup=src/control/rminus.c
p264i04_rminus_edges-libpd p264i04_rminus_edges-pdlang: golden/libpd-c/p264i04_rminus_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i05_rminus_bang_after_floats := descriptors
ORACLE_C.p264i05_rminus_bang_after_floats := rminus_setup=src/control/rminus.c
p264i05_rminus_bang_after_floats-libpd p264i05_rminus_bang_after_floats-pdlang: golden/libpd-c/p264i05_rminus_bang_after_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i06_rminus_metro_counter := descriptors
ORACLE_C.p264i06_rminus_metro_counter := rminus_setup=src/control/rminus.c
p264i06_rminus_metro_counter-libpd p264i06_rminus_metro_counter-pdlang: golden/libpd-c/p264i06_rminus_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i07_rminus_two_boxes := descriptors
ORACLE_C.p264i07_rminus_two_boxes := rminus_setup=src/control/rminus.c
p264i07_rminus_two_boxes-libpd p264i07_rminus_two_boxes-pdlang: golden/libpd-c/p264i07_rminus_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i08_rminus_series_rdiv := descriptors
ORACLE_C.p264i08_rminus_series_rdiv := rminus_setup=src/control/rminus.c rdiv_setup=src/control/rdiv.c
p264i08_rminus_series_rdiv-libpd p264i08_rminus_series_rdiv-pdlang: golden/libpd-c/p264i08_rminus_series_rdiv.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i09_rminus_host_float := descriptors
ORACLE_C.p264i09_rminus_host_float := rminus_setup=src/control/rminus.c
p264i09_rminus_host_float-libpd p264i09_rminus_host_float-pdlang: golden/libpd-c/p264i09_rminus_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i10_rminus_subpatch := descriptors
ORACLE_C.p264i10_rminus_subpatch := rminus_setup=src/control/rminus.c
p264i10_rminus_subpatch-libpd p264i10_rminus_subpatch-pdlang: golden/libpd-c/p264i10_rminus_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i11_rminus_zero_arg := descriptors
ORACLE_C.p264i11_rminus_zero_arg := rminus_setup=src/control/rminus.c
p264i11_rminus_zero_arg-libpd p264i11_rminus_zero_arg-pdlang: golden/libpd-c/p264i11_rminus_zero_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p264i12_rminus_stored_left := descriptors
ORACLE_C.p264i12_rminus_stored_left := rminus_setup=src/control/rminus.c
p264i12_rminus_stored_left-libpd p264i12_rminus_stored_left-pdlang: golden/libpd-c/p264i12_rminus_stored_left.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a01_mean_floats := descriptors
ORACLE_C.p265a01_mean_floats := mean_setup=src/control/mean.c
p265a01_mean_floats-libpd p265a01_mean_floats-pdlang: golden/libpd-c/p265a01_mean_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a02_mean_bang_first := descriptors
ORACLE_C.p265a02_mean_bang_first := mean_setup=src/control/mean.c
p265a02_mean_bang_first-libpd p265a02_mean_bang_first-pdlang: golden/libpd-c/p265a02_mean_bang_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a03_mean_clear_then_floats := descriptors
ORACLE_C.p265a03_mean_clear_then_floats := mean_setup=src/control/mean.c
p265a03_mean_clear_then_floats-libpd p265a03_mean_clear_then_floats-pdlang: golden/libpd-c/p265a03_mean_clear_then_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a04_mean_list_floats := descriptors
ORACLE_C.p265a04_mean_list_floats := mean_setup=src/control/mean.c
p265a04_mean_list_floats-libpd p265a04_mean_list_floats-pdlang: golden/libpd-c/p265a04_mean_list_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a05_mean_empty_list := descriptors
ORACLE_C.p265a05_mean_empty_list := mean_setup=src/control/mean.c
p265a05_mean_empty_list-libpd p265a05_mean_empty_list-pdlang: golden/libpd-c/p265a05_mean_empty_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a06_mean_list_then_floats := descriptors
ORACLE_C.p265a06_mean_list_then_floats := mean_setup=src/control/mean.c
p265a06_mean_list_then_floats-libpd p265a06_mean_list_then_floats-pdlang: golden/libpd-c/p265a06_mean_list_then_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a07_mean_extra_argument := descriptors
ORACLE_C.p265a07_mean_extra_argument := mean_setup=src/control/mean.c
p265a07_mean_extra_argument-libpd p265a07_mean_extra_argument-pdlang: golden/libpd-c/p265a07_mean_extra_argument.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a08_mean_clear_bang := descriptors
ORACLE_C.p265a08_mean_clear_bang := mean_setup=src/control/mean.c
p265a08_mean_clear_bang-libpd p265a08_mean_clear_bang-pdlang: golden/libpd-c/p265a08_mean_clear_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a09_mean_metro_counter := descriptors
ORACLE_C.p265a09_mean_metro_counter := mean_setup=src/control/mean.c
p265a09_mean_metro_counter-libpd p265a09_mean_metro_counter-pdlang: golden/libpd-c/p265a09_mean_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a10_mean_host_float := descriptors
ORACLE_C.p265a10_mean_host_float := mean_setup=src/control/mean.c
p265a10_mean_host_float-libpd p265a10_mean_host_float-pdlang: golden/libpd-c/p265a10_mean_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a11_mean_subpatch := descriptors
ORACLE_C.p265a11_mean_subpatch := mean_setup=src/control/mean.c
p265a11_mean_subpatch-libpd p265a11_mean_subpatch-pdlang: golden/libpd-c/p265a11_mean_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a12_mean_series_mean := descriptors
ORACLE_C.p265a12_mean_series_mean := mean_setup=src/control/mean.c
p265a12_mean_series_mean-libpd p265a12_mean_series_mean-pdlang: golden/libpd-c/p265a12_mean_series_mean.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a13_mean_two_boxes := descriptors
ORACLE_C.p265a13_mean_two_boxes := mean_setup=src/control/mean.c
p265a13_mean_two_boxes-libpd p265a13_mean_two_boxes-pdlang: golden/libpd-c/p265a13_mean_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265a14_mean_double_accumulation := descriptors
ORACLE_C.p265a14_mean_double_accumulation := mean_setup=src/control/mean.c
p265a14_mean_double_accumulation-libpd p265a14_mean_double_accumulation-pdlang: golden/libpd-c/p265a14_mean_double_accumulation.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b01_accum_arg_bang := descriptors
ORACLE_C.p265b01_accum_arg_bang := accum_setup=src/control/accum.c
p265b01_accum_arg_bang-libpd p265b01_accum_arg_bang-pdlang: golden/libpd-c/p265b01_accum_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b02_accum_noarg_bang := descriptors
ORACLE_C.p265b02_accum_noarg_bang := accum_setup=src/control/accum.c
p265b02_accum_noarg_bang-libpd p265b02_accum_noarg_bang-pdlang: golden/libpd-c/p265b02_accum_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b03_accum_floats := descriptors
ORACLE_C.p265b03_accum_floats := accum_setup=src/control/accum.c
p265b03_accum_floats-libpd p265b03_accum_floats-pdlang: golden/libpd-c/p265b03_accum_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b04_accum_set_bang := descriptors
ORACLE_C.p265b04_accum_set_bang := accum_setup=src/control/accum.c
p265b04_accum_set_bang-libpd p265b04_accum_set_bang-pdlang: golden/libpd-c/p265b04_accum_set_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b05_accum_ft1_add := descriptors
ORACLE_C.p265b05_accum_ft1_add := accum_setup=src/control/accum.c
p265b05_accum_ft1_add-libpd p265b05_accum_ft1_add-pdlang: golden/libpd-c/p265b05_accum_ft1_add.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b06_accum_ft2_multiply := descriptors
ORACLE_C.p265b06_accum_ft2_multiply := accum_setup=src/control/accum.c
p265b06_accum_ft2_multiply-libpd p265b06_accum_ft2_multiply-pdlang: golden/libpd-c/p265b06_accum_ft2_multiply.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b07_accum_add_multiply_set := descriptors
ORACLE_C.p265b07_accum_add_multiply_set := accum_setup=src/control/accum.c
p265b07_accum_add_multiply_set-libpd p265b07_accum_add_multiply_set-pdlang: golden/libpd-c/p265b07_accum_add_multiply_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b08_accum_metro_counter_ft1 := descriptors
ORACLE_C.p265b08_accum_metro_counter_ft1 := accum_setup=src/control/accum.c
p265b08_accum_metro_counter_ft1-libpd p265b08_accum_metro_counter_ft1-pdlang: golden/libpd-c/p265b08_accum_metro_counter_ft1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b09_accum_metro_counter_float := descriptors
ORACLE_C.p265b09_accum_metro_counter_float := accum_setup=src/control/accum.c
p265b09_accum_metro_counter_float-libpd p265b09_accum_metro_counter_float-pdlang: golden/libpd-c/p265b09_accum_metro_counter_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b10_accum_host_float := descriptors
ORACLE_C.p265b10_accum_host_float := accum_setup=src/control/accum.c
p265b10_accum_host_float-libpd p265b10_accum_host_float-pdlang: golden/libpd-c/p265b10_accum_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b11_accum_host_ft1 := descriptors
ORACLE_C.p265b11_accum_host_ft1 := accum_setup=src/control/accum.c
p265b11_accum_host_ft1-libpd p265b11_accum_host_ft1-pdlang: golden/libpd-c/p265b11_accum_host_ft1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b12_accum_subpatch := descriptors
ORACLE_C.p265b12_accum_subpatch := accum_setup=src/control/accum.c
p265b12_accum_subpatch-libpd p265b12_accum_subpatch-pdlang: golden/libpd-c/p265b12_accum_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b13_accum_series_accum := descriptors
ORACLE_C.p265b13_accum_series_accum := accum_setup=src/control/accum.c
p265b13_accum_series_accum-libpd p265b13_accum_series_accum-pdlang: golden/libpd-c/p265b13_accum_series_accum.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b14_accum_two_boxes := descriptors
ORACLE_C.p265b14_accum_two_boxes := accum_setup=src/control/accum.c
p265b14_accum_two_boxes-libpd p265b14_accum_two_boxes-pdlang: golden/libpd-c/p265b14_accum_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b15_accum_negative_arg := descriptors
ORACLE_C.p265b15_accum_negative_arg := accum_setup=src/control/accum.c
p265b15_accum_negative_arg-libpd p265b15_accum_negative_arg-pdlang: golden/libpd-c/p265b15_accum_negative_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265b16_accum_list_of_one_float := descriptors
ORACLE_C.p265b16_accum_list_of_one_float := accum_setup=src/control/accum.c
p265b16_accum_list_of_one_float-libpd p265b16_accum_list_of_one_float-pdlang: golden/libpd-c/p265b16_accum_list_of_one_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c01_peak_arg_bang := descriptors
ORACLE_C.p265c01_peak_arg_bang := peak_setup=src/control/peak.c
p265c01_peak_arg_bang-libpd p265c01_peak_arg_bang-pdlang: golden/libpd-c/p265c01_peak_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c02_peak_noarg_bang := descriptors
ORACLE_C.p265c02_peak_noarg_bang := peak_setup=src/control/peak.c
p265c02_peak_noarg_bang-libpd p265c02_peak_noarg_bang-pdlang: golden/libpd-c/p265c02_peak_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c03_peak_always_beats := descriptors
ORACLE_C.p265c03_peak_always_beats := peak_setup=src/control/peak.c
p265c03_peak_always_beats-libpd p265c03_peak_always_beats-pdlang: golden/libpd-c/p265c03_peak_always_beats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c04_peak_never_beats := descriptors
ORACLE_C.p265c04_peak_never_beats := peak_setup=src/control/peak.c
p265c04_peak_never_beats-libpd p265c04_peak_never_beats-pdlang: golden/libpd-c/p265c04_peak_never_beats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c05_peak_equal_values := descriptors
ORACLE_C.p265c05_peak_equal_values := peak_setup=src/control/peak.c
p265c05_peak_equal_values-libpd p265c05_peak_equal_values-pdlang: golden/libpd-c/p265c05_peak_equal_values.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c06_peak_negative_arg := descriptors
ORACLE_C.p265c06_peak_negative_arg := peak_setup=src/control/peak.c
p265c06_peak_negative_arg-libpd p265c06_peak_negative_arg-pdlang: golden/libpd-c/p265c06_peak_negative_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c07_peak_default_value := descriptors
ORACLE_C.p265c07_peak_default_value := peak_setup=src/control/peak.c
p265c07_peak_default_value-libpd p265c07_peak_default_value-pdlang: golden/libpd-c/p265c07_peak_default_value.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c08_peak_ft1_then_bang := descriptors
ORACLE_C.p265c08_peak_ft1_then_bang := peak_setup=src/control/peak.c
p265c08_peak_ft1_then_bang-libpd p265c08_peak_ft1_then_bang-pdlang: golden/libpd-c/p265c08_peak_ft1_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c09_peak_bang_first := descriptors
ORACLE_C.p265c09_peak_bang_first := peak_setup=src/control/peak.c
p265c09_peak_bang_first-libpd p265c09_peak_bang_first-pdlang: golden/libpd-c/p265c09_peak_bang_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c10_peak_second_atom := descriptors
ORACLE_C.p265c10_peak_second_atom := peak_setup=src/control/peak.c
p265c10_peak_second_atom-libpd p265c10_peak_second_atom-pdlang: golden/libpd-c/p265c10_peak_second_atom.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c11_peak_metro_counter := descriptors
ORACLE_C.p265c11_peak_metro_counter := peak_setup=src/control/peak.c
p265c11_peak_metro_counter-libpd p265c11_peak_metro_counter-pdlang: golden/libpd-c/p265c11_peak_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c12_peak_host_float := descriptors
ORACLE_C.p265c12_peak_host_float := peak_setup=src/control/peak.c
p265c12_peak_host_float-libpd p265c12_peak_host_float-pdlang: golden/libpd-c/p265c12_peak_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c13_peak_subpatch := descriptors
ORACLE_C.p265c13_peak_subpatch := peak_setup=src/control/peak.c
p265c13_peak_subpatch-libpd p265c13_peak_subpatch-pdlang: golden/libpd-c/p265c13_peak_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c14_peak_series_trough := descriptors
ORACLE_C.p265c14_peak_series_trough := peak_setup=src/control/peak.c trough_setup=src/control/trough.c
p265c14_peak_series_trough-libpd p265c14_peak_series_trough-pdlang: golden/libpd-c/p265c14_peak_series_trough.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c15_peak_two_boxes := descriptors
ORACLE_C.p265c15_peak_two_boxes := peak_setup=src/control/peak.c
p265c15_peak_two_boxes-libpd p265c15_peak_two_boxes-pdlang: golden/libpd-c/p265c15_peak_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265c16_peak_ft1_message := descriptors
ORACLE_C.p265c16_peak_ft1_message := peak_setup=src/control/peak.c
p265c16_peak_ft1_message-libpd p265c16_peak_ft1_message-pdlang: golden/libpd-c/p265c16_peak_ft1_message.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d01_trough_arg_bang := descriptors
ORACLE_C.p265d01_trough_arg_bang := trough_setup=src/control/trough.c
p265d01_trough_arg_bang-libpd p265d01_trough_arg_bang-pdlang: golden/libpd-c/p265d01_trough_arg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d02_trough_noarg_bang := descriptors
ORACLE_C.p265d02_trough_noarg_bang := trough_setup=src/control/trough.c
p265d02_trough_noarg_bang-libpd p265d02_trough_noarg_bang-pdlang: golden/libpd-c/p265d02_trough_noarg_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d03_trough_always_beats := descriptors
ORACLE_C.p265d03_trough_always_beats := trough_setup=src/control/trough.c
p265d03_trough_always_beats-libpd p265d03_trough_always_beats-pdlang: golden/libpd-c/p265d03_trough_always_beats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d04_trough_never_beats := descriptors
ORACLE_C.p265d04_trough_never_beats := trough_setup=src/control/trough.c
p265d04_trough_never_beats-libpd p265d04_trough_never_beats-pdlang: golden/libpd-c/p265d04_trough_never_beats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d05_trough_equal_values := descriptors
ORACLE_C.p265d05_trough_equal_values := trough_setup=src/control/trough.c
p265d05_trough_equal_values-libpd p265d05_trough_equal_values-pdlang: golden/libpd-c/p265d05_trough_equal_values.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d06_trough_negative_arg := descriptors
ORACLE_C.p265d06_trough_negative_arg := trough_setup=src/control/trough.c
p265d06_trough_negative_arg-libpd p265d06_trough_negative_arg-pdlang: golden/libpd-c/p265d06_trough_negative_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d07_trough_default_value := descriptors
ORACLE_C.p265d07_trough_default_value := trough_setup=src/control/trough.c
p265d07_trough_default_value-libpd p265d07_trough_default_value-pdlang: golden/libpd-c/p265d07_trough_default_value.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d08_trough_ft1_then_bang := descriptors
ORACLE_C.p265d08_trough_ft1_then_bang := trough_setup=src/control/trough.c
p265d08_trough_ft1_then_bang-libpd p265d08_trough_ft1_then_bang-pdlang: golden/libpd-c/p265d08_trough_ft1_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d09_trough_bang_first := descriptors
ORACLE_C.p265d09_trough_bang_first := trough_setup=src/control/trough.c
p265d09_trough_bang_first-libpd p265d09_trough_bang_first-pdlang: golden/libpd-c/p265d09_trough_bang_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d10_trough_second_atom := descriptors
ORACLE_C.p265d10_trough_second_atom := trough_setup=src/control/trough.c
p265d10_trough_second_atom-libpd p265d10_trough_second_atom-pdlang: golden/libpd-c/p265d10_trough_second_atom.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d11_trough_metro_counter := descriptors
ORACLE_C.p265d11_trough_metro_counter := trough_setup=src/control/trough.c
p265d11_trough_metro_counter-libpd p265d11_trough_metro_counter-pdlang: golden/libpd-c/p265d11_trough_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d12_trough_host_float := descriptors
ORACLE_C.p265d12_trough_host_float := trough_setup=src/control/trough.c
p265d12_trough_host_float-libpd p265d12_trough_host_float-pdlang: golden/libpd-c/p265d12_trough_host_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d13_trough_subpatch := descriptors
ORACLE_C.p265d13_trough_subpatch := trough_setup=src/control/trough.c
p265d13_trough_subpatch-libpd p265d13_trough_subpatch-pdlang: golden/libpd-c/p265d13_trough_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d14_trough_series_peak := descriptors
ORACLE_C.p265d14_trough_series_peak := peak_setup=src/control/peak.c trough_setup=src/control/trough.c
p265d14_trough_series_peak-libpd p265d14_trough_series_peak-pdlang: golden/libpd-c/p265d14_trough_series_peak.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d15_trough_two_boxes := descriptors
ORACLE_C.p265d15_trough_two_boxes := trough_setup=src/control/trough.c
p265d15_trough_two_boxes-libpd p265d15_trough_two_boxes-pdlang: golden/libpd-c/p265d15_trough_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p265d16_trough_ft1_message := descriptors
ORACLE_C.p265d16_trough_ft1_message := trough_setup=src/control/trough.c
p265d16_trough_ft1_message-libpd p265d16_trough_ft1_message-pdlang: golden/libpd-c/p265d16_trough_ft1_message.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a01_poltocar_bang_first := descriptors
ORACLE_C.p266a01_poltocar_bang_first := poltocar_setup=src/control/poltocar.c
p266a01_poltocar_bang_first-libpd p266a01_poltocar_bang_first-pdlang: golden/libpd-c/p266a01_poltocar_bang_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a02_poltocar_floats := descriptors
ORACLE_C.p266a02_poltocar_floats := poltocar_setup=src/control/poltocar.c
p266a02_poltocar_floats-libpd p266a02_poltocar_floats-pdlang: golden/libpd-c/p266a02_poltocar_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a03_poltocar_right_then_floats := descriptors
ORACLE_C.p266a03_poltocar_right_then_floats := poltocar_setup=src/control/poltocar.c
p266a03_poltocar_right_then_floats-libpd p266a03_poltocar_right_then_floats-pdlang: golden/libpd-c/p266a03_poltocar_right_then_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a04_poltocar_right_then_bang := descriptors
ORACLE_C.p266a04_poltocar_right_then_bang := poltocar_setup=src/control/poltocar.c
p266a04_poltocar_right_then_bang-libpd p266a04_poltocar_right_then_bang-pdlang: golden/libpd-c/p266a04_poltocar_right_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a05_poltocar_sweep := descriptors
ORACLE_C.p266a05_poltocar_sweep := poltocar_setup=src/control/poltocar.c
p266a05_poltocar_sweep-libpd p266a05_poltocar_sweep-pdlang: golden/libpd-c/p266a05_poltocar_sweep.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a06_poltocar_negative_fraction := descriptors
ORACLE_C.p266a06_poltocar_negative_fraction := poltocar_setup=src/control/poltocar.c
p266a06_poltocar_negative_fraction-libpd p266a06_poltocar_negative_fraction-pdlang: golden/libpd-c/p266a06_poltocar_negative_fraction.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a07_poltocar_axes := descriptors
ORACLE_C.p266a07_poltocar_axes := poltocar_setup=src/control/poltocar.c
p266a07_poltocar_axes-libpd p266a07_poltocar_axes-pdlang: golden/libpd-c/p266a07_poltocar_axes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a08_poltocar_two_boxes := descriptors
ORACLE_C.p266a08_poltocar_two_boxes := poltocar_setup=src/control/poltocar.c
p266a08_poltocar_two_boxes-libpd p266a08_poltocar_two_boxes-pdlang: golden/libpd-c/p266a08_poltocar_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a09_poltocar_series_cartopol := descriptors
ORACLE_C.p266a09_poltocar_series_cartopol := poltocar_setup=src/control/poltocar.c cartopol_setup=src/control/cartopol.c
p266a09_poltocar_series_cartopol-libpd p266a09_poltocar_series_cartopol-pdlang: golden/libpd-c/p266a09_poltocar_series_cartopol.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a10_poltocar_metro_counter := descriptors
ORACLE_C.p266a10_poltocar_metro_counter := poltocar_setup=src/control/poltocar.c
p266a10_poltocar_metro_counter-libpd p266a10_poltocar_metro_counter-pdlang: golden/libpd-c/p266a10_poltocar_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a11_poltocar_host_main := descriptors
ORACLE_C.p266a11_poltocar_host_main := poltocar_setup=src/control/poltocar.c
p266a11_poltocar_host_main-libpd p266a11_poltocar_host_main-pdlang: golden/libpd-c/p266a11_poltocar_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a12_poltocar_host_right := descriptors
ORACLE_C.p266a12_poltocar_host_right := poltocar_setup=src/control/poltocar.c
p266a12_poltocar_host_right-libpd p266a12_poltocar_host_right-pdlang: golden/libpd-c/p266a12_poltocar_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a13_poltocar_subpatch := descriptors
ORACLE_C.p266a13_poltocar_subpatch := poltocar_setup=src/control/poltocar.c
p266a13_poltocar_subpatch-libpd p266a13_poltocar_subpatch-pdlang: golden/libpd-c/p266a13_poltocar_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266a14_poltocar_write_twice := descriptors
ORACLE_C.p266a14_poltocar_write_twice := poltocar_setup=src/control/poltocar.c
p266a14_poltocar_write_twice-libpd p266a14_poltocar_write_twice-pdlang: golden/libpd-c/p266a14_poltocar_write_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b01_cartopol_bang_first := descriptors
ORACLE_C.p266b01_cartopol_bang_first := cartopol_setup=src/control/cartopol.c
p266b01_cartopol_bang_first-libpd p266b01_cartopol_bang_first-pdlang: golden/libpd-c/p266b01_cartopol_bang_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b02_cartopol_floats := descriptors
ORACLE_C.p266b02_cartopol_floats := cartopol_setup=src/control/cartopol.c
p266b02_cartopol_floats-libpd p266b02_cartopol_floats-pdlang: golden/libpd-c/p266b02_cartopol_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b03_cartopol_right_then_floats := descriptors
ORACLE_C.p266b03_cartopol_right_then_floats := cartopol_setup=src/control/cartopol.c
p266b03_cartopol_right_then_floats-libpd p266b03_cartopol_right_then_floats-pdlang: golden/libpd-c/p266b03_cartopol_right_then_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b04_cartopol_right_then_bang := descriptors
ORACLE_C.p266b04_cartopol_right_then_bang := cartopol_setup=src/control/cartopol.c
p266b04_cartopol_right_then_bang-libpd p266b04_cartopol_right_then_bang-pdlang: golden/libpd-c/p266b04_cartopol_right_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b05_cartopol_sweep := descriptors
ORACLE_C.p266b05_cartopol_sweep := cartopol_setup=src/control/cartopol.c
p266b05_cartopol_sweep-libpd p266b05_cartopol_sweep-pdlang: golden/libpd-c/p266b05_cartopol_sweep.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b06_cartopol_negative_fraction := descriptors
ORACLE_C.p266b06_cartopol_negative_fraction := cartopol_setup=src/control/cartopol.c
p266b06_cartopol_negative_fraction-libpd p266b06_cartopol_negative_fraction-pdlang: golden/libpd-c/p266b06_cartopol_negative_fraction.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b07_cartopol_axes := descriptors
ORACLE_C.p266b07_cartopol_axes := cartopol_setup=src/control/cartopol.c
p266b07_cartopol_axes-libpd p266b07_cartopol_axes-pdlang: golden/libpd-c/p266b07_cartopol_axes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b08_cartopol_two_boxes := descriptors
ORACLE_C.p266b08_cartopol_two_boxes := cartopol_setup=src/control/cartopol.c
p266b08_cartopol_two_boxes-libpd p266b08_cartopol_two_boxes-pdlang: golden/libpd-c/p266b08_cartopol_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b09_cartopol_series_poltocar := descriptors
ORACLE_C.p266b09_cartopol_series_poltocar := poltocar_setup=src/control/poltocar.c cartopol_setup=src/control/cartopol.c
p266b09_cartopol_series_poltocar-libpd p266b09_cartopol_series_poltocar-pdlang: golden/libpd-c/p266b09_cartopol_series_poltocar.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b10_cartopol_metro_counter := descriptors
ORACLE_C.p266b10_cartopol_metro_counter := cartopol_setup=src/control/cartopol.c
p266b10_cartopol_metro_counter-libpd p266b10_cartopol_metro_counter-pdlang: golden/libpd-c/p266b10_cartopol_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b11_cartopol_host_main := descriptors
ORACLE_C.p266b11_cartopol_host_main := cartopol_setup=src/control/cartopol.c
p266b11_cartopol_host_main-libpd p266b11_cartopol_host_main-pdlang: golden/libpd-c/p266b11_cartopol_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b12_cartopol_host_right := descriptors
ORACLE_C.p266b12_cartopol_host_right := cartopol_setup=src/control/cartopol.c
p266b12_cartopol_host_right-libpd p266b12_cartopol_host_right-pdlang: golden/libpd-c/p266b12_cartopol_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b13_cartopol_subpatch := descriptors
ORACLE_C.p266b13_cartopol_subpatch := cartopol_setup=src/control/cartopol.c
p266b13_cartopol_subpatch-libpd p266b13_cartopol_subpatch-pdlang: golden/libpd-c/p266b13_cartopol_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266b14_cartopol_write_twice := descriptors
ORACLE_C.p266b14_cartopol_write_twice := cartopol_setup=src/control/cartopol.c
p266b14_cartopol_write_twice-libpd p266b14_cartopol_write_twice-pdlang: golden/libpd-c/p266b14_cartopol_write_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c01_split_args := descriptors
ORACLE_C.p266c01_split_args := split_setup=src/control/split.c
p266c01_split_args-libpd p266c01_split_args-pdlang: golden/libpd-c/p266c01_split_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c02_split_noarg := descriptors
ORACLE_C.p266c02_split_noarg := split_setup=src/control/split.c
p266c02_split_noarg-libpd p266c02_split_noarg-pdlang: golden/libpd-c/p266c02_split_noarg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c03_split_one_arg := descriptors
ORACLE_C.p266c03_split_one_arg := split_setup=src/control/split.c
p266c03_split_one_arg-libpd p266c03_split_one_arg-pdlang: golden/libpd-c/p266c03_split_one_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c04_split_swapped_args := descriptors
ORACLE_C.p266c04_split_swapped_args := split_setup=src/control/split.c
p266c04_split_swapped_args-libpd p266c04_split_swapped_args-pdlang: golden/libpd-c/p266c04_split_swapped_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c05_split_write_min_max := descriptors
ORACLE_C.p266c05_split_write_min_max := split_setup=src/control/split.c
p266c05_split_write_min_max-libpd p266c05_split_write_min_max-pdlang: golden/libpd-c/p266c05_split_write_min_max.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c06_split_min_above_max := descriptors
ORACLE_C.p266c06_split_min_above_max := split_setup=src/control/split.c
p266c06_split_min_above_max-libpd p266c06_split_min_above_max-pdlang: golden/libpd-c/p266c06_split_min_above_max.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c07_split_each_bound := descriptors
ORACLE_C.p266c07_split_each_bound := split_setup=src/control/split.c
p266c07_split_each_bound-libpd p266c07_split_each_bound-pdlang: golden/libpd-c/p266c07_split_each_bound.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c08_split_negative_range := descriptors
ORACLE_C.p266c08_split_negative_range := split_setup=src/control/split.c
p266c08_split_negative_range-libpd p266c08_split_negative_range-pdlang: golden/libpd-c/p266c08_split_negative_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c09_split_two_boxes := descriptors
ORACLE_C.p266c09_split_two_boxes := split_setup=src/control/split.c
p266c09_split_two_boxes-libpd p266c09_split_two_boxes-pdlang: golden/libpd-c/p266c09_split_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c10_split_series_rminus := descriptors
ORACLE_C.p266c10_split_series_rminus := rminus_setup=src/control/rminus.c split_setup=src/control/split.c
p266c10_split_series_rminus-libpd p266c10_split_series_rminus-pdlang: golden/libpd-c/p266c10_split_series_rminus.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c11_split_metro_counter := descriptors
ORACLE_C.p266c11_split_metro_counter := split_setup=src/control/split.c
p266c11_split_metro_counter-libpd p266c11_split_metro_counter-pdlang: golden/libpd-c/p266c11_split_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c12_split_host_main := descriptors
ORACLE_C.p266c12_split_host_main := split_setup=src/control/split.c
p266c12_split_host_main-libpd p266c12_split_host_main-pdlang: golden/libpd-c/p266c12_split_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c13_split_host_min := descriptors
ORACLE_C.p266c13_split_host_min := split_setup=src/control/split.c
p266c13_split_host_min-libpd p266c13_split_host_min-pdlang: golden/libpd-c/p266c13_split_host_min.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c14_split_host_max := descriptors
ORACLE_C.p266c14_split_host_max := split_setup=src/control/split.c
p266c14_split_host_max-libpd p266c14_split_host_max-pdlang: golden/libpd-c/p266c14_split_host_max.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c15_split_subpatch := descriptors
ORACLE_C.p266c15_split_subpatch := split_setup=src/control/split.c
p266c15_split_subpatch-libpd p266c15_split_subpatch-pdlang: golden/libpd-c/p266c15_split_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266c16_split_big_integers := descriptors
ORACLE_C.p266c16_split_big_integers := split_setup=src/control/split.c
p266c16_split_big_integers-libpd p266c16_split_big_integers-pdlang: golden/libpd-c/p266c16_split_big_integers.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d01_rdiv_write_then_bang := descriptors
ORACLE_C.p266d01_rdiv_write_then_bang := rdiv_setup=src/control/rdiv.c
p266d01_rdiv_write_then_bang-libpd p266d01_rdiv_write_then_bang-pdlang: golden/libpd-c/p266d01_rdiv_write_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d02_rdiv_write_then_float := descriptors
ORACLE_C.p266d02_rdiv_write_then_float := rdiv_setup=src/control/rdiv.c
p266d02_rdiv_write_then_float-libpd p266d02_rdiv_write_then_float-pdlang: golden/libpd-c/p266d02_rdiv_write_then_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d03_rdiv_write_zero := descriptors
ORACLE_C.p266d03_rdiv_write_zero := rdiv_setup=src/control/rdiv.c
p266d03_rdiv_write_zero-libpd p266d03_rdiv_write_zero-pdlang: golden/libpd-c/p266d03_rdiv_write_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d04_rdiv_write_twice := descriptors
ORACLE_C.p266d04_rdiv_write_twice := rdiv_setup=src/control/rdiv.c
p266d04_rdiv_write_twice-libpd p266d04_rdiv_write_twice-pdlang: golden/libpd-c/p266d04_rdiv_write_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d05_rdiv_list_one_float := descriptors
ORACLE_C.p266d05_rdiv_list_one_float := rdiv_setup=src/control/rdiv.c
p266d05_rdiv_list_one_float-libpd p266d05_rdiv_list_one_float-pdlang: golden/libpd-c/p266d05_rdiv_list_one_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d06_rdiv_float_message := descriptors
ORACLE_C.p266d06_rdiv_float_message := rdiv_setup=src/control/rdiv.c
p266d06_rdiv_float_message-libpd p266d06_rdiv_float_message-pdlang: golden/libpd-c/p266d06_rdiv_float_message.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d07_rdiv_host_right := descriptors
ORACLE_C.p266d07_rdiv_host_right := rdiv_setup=src/control/rdiv.c
p266d07_rdiv_host_right-libpd p266d07_rdiv_host_right-pdlang: golden/libpd-c/p266d07_rdiv_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d08_rdiv_metro_counter := descriptors
ORACLE_C.p266d08_rdiv_metro_counter := rdiv_setup=src/control/rdiv.c
p266d08_rdiv_metro_counter-libpd p266d08_rdiv_metro_counter-pdlang: golden/libpd-c/p266d08_rdiv_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d09_rdiv_subpatch := descriptors
ORACLE_C.p266d09_rdiv_subpatch := rdiv_setup=src/control/rdiv.c
p266d09_rdiv_subpatch-libpd p266d09_rdiv_subpatch-pdlang: golden/libpd-c/p266d09_rdiv_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266d10_rdiv_series_rminus := descriptors
ORACLE_C.p266d10_rdiv_series_rminus := rminus_setup=src/control/rminus.c rdiv_setup=src/control/rdiv.c
p266d10_rdiv_series_rminus-libpd p266d10_rdiv_series_rminus-pdlang: golden/libpd-c/p266d10_rdiv_series_rminus.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e01_rminus_write_then_bang := descriptors
ORACLE_C.p266e01_rminus_write_then_bang := rminus_setup=src/control/rminus.c
p266e01_rminus_write_then_bang-libpd p266e01_rminus_write_then_bang-pdlang: golden/libpd-c/p266e01_rminus_write_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e02_rminus_write_then_float := descriptors
ORACLE_C.p266e02_rminus_write_then_float := rminus_setup=src/control/rminus.c
p266e02_rminus_write_then_float-libpd p266e02_rminus_write_then_float-pdlang: golden/libpd-c/p266e02_rminus_write_then_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e03_rminus_write_zero := descriptors
ORACLE_C.p266e03_rminus_write_zero := rminus_setup=src/control/rminus.c
p266e03_rminus_write_zero-libpd p266e03_rminus_write_zero-pdlang: golden/libpd-c/p266e03_rminus_write_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e04_rminus_write_twice := descriptors
ORACLE_C.p266e04_rminus_write_twice := rminus_setup=src/control/rminus.c
p266e04_rminus_write_twice-libpd p266e04_rminus_write_twice-pdlang: golden/libpd-c/p266e04_rminus_write_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e05_rminus_list_one_float := descriptors
ORACLE_C.p266e05_rminus_list_one_float := rminus_setup=src/control/rminus.c
p266e05_rminus_list_one_float-libpd p266e05_rminus_list_one_float-pdlang: golden/libpd-c/p266e05_rminus_list_one_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e06_rminus_float_message := descriptors
ORACLE_C.p266e06_rminus_float_message := rminus_setup=src/control/rminus.c
p266e06_rminus_float_message-libpd p266e06_rminus_float_message-pdlang: golden/libpd-c/p266e06_rminus_float_message.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e07_rminus_host_right := descriptors
ORACLE_C.p266e07_rminus_host_right := rminus_setup=src/control/rminus.c
p266e07_rminus_host_right-libpd p266e07_rminus_host_right-pdlang: golden/libpd-c/p266e07_rminus_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e08_rminus_metro_counter := descriptors
ORACLE_C.p266e08_rminus_metro_counter := rminus_setup=src/control/rminus.c
p266e08_rminus_metro_counter-libpd p266e08_rminus_metro_counter-pdlang: golden/libpd-c/p266e08_rminus_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e09_rminus_subpatch := descriptors
ORACLE_C.p266e09_rminus_subpatch := rminus_setup=src/control/rminus.c
p266e09_rminus_subpatch-libpd p266e09_rminus_subpatch-pdlang: golden/libpd-c/p266e09_rminus_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p266e10_rminus_series_rdiv := descriptors
ORACLE_C.p266e10_rminus_series_rdiv := rminus_setup=src/control/rminus.c rdiv_setup=src/control/rdiv.c
p266e10_rminus_series_rdiv-libpd p266e10_rminus_series_rdiv-pdlang: golden/libpd-c/p266e10_rminus_series_rdiv.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a01_maximum_noarg_floats := descriptors
ORACLE_C.p267a01_maximum_noarg_floats := maximum_setup=src/control/maximum.c
p267a01_maximum_noarg_floats-libpd p267a01_maximum_noarg_floats-pdlang: golden/libpd-c/p267a01_maximum_noarg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a02_maximum_pos_arg_floats := descriptors
ORACLE_C.p267a02_maximum_pos_arg_floats := maximum_setup=src/control/maximum.c
p267a02_maximum_pos_arg_floats-libpd p267a02_maximum_pos_arg_floats-pdlang: golden/libpd-c/p267a02_maximum_pos_arg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a03_maximum_neg_arg_floats := descriptors
ORACLE_C.p267a03_maximum_neg_arg_floats := maximum_setup=src/control/maximum.c
p267a03_maximum_neg_arg_floats-libpd p267a03_maximum_neg_arg_floats-pdlang: golden/libpd-c/p267a03_maximum_neg_arg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a04_maximum_bang_around_stream := descriptors
ORACLE_C.p267a04_maximum_bang_around_stream := maximum_setup=src/control/maximum.c
p267a04_maximum_bang_around_stream-libpd p267a04_maximum_bang_around_stream-pdlang: golden/libpd-c/p267a04_maximum_bang_around_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a05_maximum_short_lists := descriptors
ORACLE_C.p267a05_maximum_short_lists := maximum_setup=src/control/maximum.c
p267a05_maximum_short_lists-libpd p267a05_maximum_short_lists-pdlang: golden/libpd-c/p267a05_maximum_short_lists.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a06_maximum_floats_after_list := descriptors
ORACLE_C.p267a06_maximum_floats_after_list := maximum_setup=src/control/maximum.c
p267a06_maximum_floats_after_list-libpd p267a06_maximum_floats_after_list-pdlang: golden/libpd-c/p267a06_maximum_floats_after_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a07_maximum_write_then_floats := descriptors
ORACLE_C.p267a07_maximum_write_then_floats := maximum_setup=src/control/maximum.c
p267a07_maximum_write_then_floats-libpd p267a07_maximum_write_then_floats-pdlang: golden/libpd-c/p267a07_maximum_write_then_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a08_maximum_write_forms_bang := descriptors
ORACLE_C.p267a08_maximum_write_forms_bang := maximum_setup=src/control/maximum.c
p267a08_maximum_write_forms_bang-libpd p267a08_maximum_write_forms_bang-pdlang: golden/libpd-c/p267a08_maximum_write_forms_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a09_maximum_list_64 := descriptors
ORACLE_C.p267a09_maximum_list_64 := maximum_setup=src/control/maximum.c
p267a09_maximum_list_64-libpd p267a09_maximum_list_64-pdlang: golden/libpd-c/p267a09_maximum_list_64.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a10_maximum_list_65 := descriptors
ORACLE_C.p267a10_maximum_list_65 := maximum_setup=src/control/maximum.c
p267a10_maximum_list_65-libpd p267a10_maximum_list_65-pdlang: golden/libpd-c/p267a10_maximum_list_65.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a11_maximum_list_128 := descriptors
ORACLE_C.p267a11_maximum_list_128 := maximum_setup=src/control/maximum.c
p267a11_maximum_list_128-libpd p267a11_maximum_list_128-pdlang: golden/libpd-c/p267a11_maximum_list_128.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a12_maximum_list_256 := descriptors
ORACLE_C.p267a12_maximum_list_256 := maximum_setup=src/control/maximum.c
p267a12_maximum_list_256-libpd p267a12_maximum_list_256-pdlang: golden/libpd-c/p267a12_maximum_list_256.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a13_maximum_two_boxes := descriptors
ORACLE_C.p267a13_maximum_two_boxes := maximum_setup=src/control/maximum.c
p267a13_maximum_two_boxes-libpd p267a13_maximum_two_boxes-pdlang: golden/libpd-c/p267a13_maximum_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a14_maximum_host_main := descriptors
ORACLE_C.p267a14_maximum_host_main := maximum_setup=src/control/maximum.c
p267a14_maximum_host_main-libpd p267a14_maximum_host_main-pdlang: golden/libpd-c/p267a14_maximum_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a15_maximum_host_right := descriptors
ORACLE_C.p267a15_maximum_host_right := maximum_setup=src/control/maximum.c
p267a15_maximum_host_right-libpd p267a15_maximum_host_right-pdlang: golden/libpd-c/p267a15_maximum_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a16_maximum_subpatch := descriptors
ORACLE_C.p267a16_maximum_subpatch := maximum_setup=src/control/maximum.c
p267a16_maximum_subpatch-libpd p267a16_maximum_subpatch-pdlang: golden/libpd-c/p267a16_maximum_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a17_maximum_metro_counter := descriptors
ORACLE_C.p267a17_maximum_metro_counter := maximum_setup=src/control/maximum.c
p267a17_maximum_metro_counter-libpd p267a17_maximum_metro_counter-pdlang: golden/libpd-c/p267a17_maximum_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a18_maximum_series_minimum := descriptors
ORACLE_C.p267a18_maximum_series_minimum := maximum_setup=src/control/maximum.c minimum_setup=src/control/minimum.c
p267a18_maximum_series_minimum-libpd p267a18_maximum_series_minimum-pdlang: golden/libpd-c/p267a18_maximum_series_minimum.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267a19_maximum_host_direct := descriptors
ORACLE_C.p267a19_maximum_host_direct := maximum_setup=src/control/maximum.c
p267a19_maximum_host_direct-libpd p267a19_maximum_host_direct-pdlang: golden/libpd-c/p267a19_maximum_host_direct.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b01_minimum_noarg_floats := descriptors
ORACLE_C.p267b01_minimum_noarg_floats := minimum_setup=src/control/minimum.c
p267b01_minimum_noarg_floats-libpd p267b01_minimum_noarg_floats-pdlang: golden/libpd-c/p267b01_minimum_noarg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b02_minimum_pos_arg_floats := descriptors
ORACLE_C.p267b02_minimum_pos_arg_floats := minimum_setup=src/control/minimum.c
p267b02_minimum_pos_arg_floats-libpd p267b02_minimum_pos_arg_floats-pdlang: golden/libpd-c/p267b02_minimum_pos_arg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b03_minimum_neg_arg_floats := descriptors
ORACLE_C.p267b03_minimum_neg_arg_floats := minimum_setup=src/control/minimum.c
p267b03_minimum_neg_arg_floats-libpd p267b03_minimum_neg_arg_floats-pdlang: golden/libpd-c/p267b03_minimum_neg_arg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b04_minimum_bang_around_stream := descriptors
ORACLE_C.p267b04_minimum_bang_around_stream := minimum_setup=src/control/minimum.c
p267b04_minimum_bang_around_stream-libpd p267b04_minimum_bang_around_stream-pdlang: golden/libpd-c/p267b04_minimum_bang_around_stream.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b05_minimum_short_lists := descriptors
ORACLE_C.p267b05_minimum_short_lists := minimum_setup=src/control/minimum.c
p267b05_minimum_short_lists-libpd p267b05_minimum_short_lists-pdlang: golden/libpd-c/p267b05_minimum_short_lists.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b06_minimum_floats_after_list := descriptors
ORACLE_C.p267b06_minimum_floats_after_list := minimum_setup=src/control/minimum.c
p267b06_minimum_floats_after_list-libpd p267b06_minimum_floats_after_list-pdlang: golden/libpd-c/p267b06_minimum_floats_after_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b07_minimum_write_then_floats := descriptors
ORACLE_C.p267b07_minimum_write_then_floats := minimum_setup=src/control/minimum.c
p267b07_minimum_write_then_floats-libpd p267b07_minimum_write_then_floats-pdlang: golden/libpd-c/p267b07_minimum_write_then_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b08_minimum_write_forms_bang := descriptors
ORACLE_C.p267b08_minimum_write_forms_bang := minimum_setup=src/control/minimum.c
p267b08_minimum_write_forms_bang-libpd p267b08_minimum_write_forms_bang-pdlang: golden/libpd-c/p267b08_minimum_write_forms_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b09_minimum_list_64 := descriptors
ORACLE_C.p267b09_minimum_list_64 := minimum_setup=src/control/minimum.c
p267b09_minimum_list_64-libpd p267b09_minimum_list_64-pdlang: golden/libpd-c/p267b09_minimum_list_64.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b10_minimum_list_65 := descriptors
ORACLE_C.p267b10_minimum_list_65 := minimum_setup=src/control/minimum.c
p267b10_minimum_list_65-libpd p267b10_minimum_list_65-pdlang: golden/libpd-c/p267b10_minimum_list_65.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b11_minimum_list_128 := descriptors
ORACLE_C.p267b11_minimum_list_128 := minimum_setup=src/control/minimum.c
p267b11_minimum_list_128-libpd p267b11_minimum_list_128-pdlang: golden/libpd-c/p267b11_minimum_list_128.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b12_minimum_list_256 := descriptors
ORACLE_C.p267b12_minimum_list_256 := minimum_setup=src/control/minimum.c
p267b12_minimum_list_256-libpd p267b12_minimum_list_256-pdlang: golden/libpd-c/p267b12_minimum_list_256.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b13_minimum_two_boxes := descriptors
ORACLE_C.p267b13_minimum_two_boxes := minimum_setup=src/control/minimum.c
p267b13_minimum_two_boxes-libpd p267b13_minimum_two_boxes-pdlang: golden/libpd-c/p267b13_minimum_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b14_minimum_host_main := descriptors
ORACLE_C.p267b14_minimum_host_main := minimum_setup=src/control/minimum.c
p267b14_minimum_host_main-libpd p267b14_minimum_host_main-pdlang: golden/libpd-c/p267b14_minimum_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b15_minimum_host_right := descriptors
ORACLE_C.p267b15_minimum_host_right := minimum_setup=src/control/minimum.c
p267b15_minimum_host_right-libpd p267b15_minimum_host_right-pdlang: golden/libpd-c/p267b15_minimum_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b16_minimum_subpatch := descriptors
ORACLE_C.p267b16_minimum_subpatch := minimum_setup=src/control/minimum.c
p267b16_minimum_subpatch-libpd p267b16_minimum_subpatch-pdlang: golden/libpd-c/p267b16_minimum_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b17_minimum_metro_counter := descriptors
ORACLE_C.p267b17_minimum_metro_counter := minimum_setup=src/control/minimum.c
p267b17_minimum_metro_counter-libpd p267b17_minimum_metro_counter-pdlang: golden/libpd-c/p267b17_minimum_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b18_minimum_series_maximum := descriptors
ORACLE_C.p267b18_minimum_series_maximum := maximum_setup=src/control/maximum.c minimum_setup=src/control/minimum.c
p267b18_minimum_series_maximum-libpd p267b18_minimum_series_maximum-pdlang: golden/libpd-c/p267b18_minimum_series_maximum.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p267b19_minimum_host_direct := descriptors
ORACLE_C.p267b19_minimum_host_direct := minimum_setup=src/control/minimum.c
p267b19_minimum_host_direct-libpd p267b19_minimum_host_direct-pdlang: golden/libpd-c/p267b19_minimum_host_direct.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a01_linedrive_noarg_floats := descriptors
ORACLE_C.p268a01_linedrive_noarg_floats := linedrive_setup=src/control/linedrive.c
p268a01_linedrive_noarg_floats-libpd p268a01_linedrive_noarg_floats-pdlang: golden/libpd-c/p268a01_linedrive_noarg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a02_linedrive_10_20_exp := descriptors
ORACLE_C.p268a02_linedrive_10_20_exp := linedrive_setup=src/control/linedrive.c
p268a02_linedrive_10_20_exp-libpd p268a02_linedrive_10_20_exp-pdlang: golden/libpd-c/p268a02_linedrive_10_20_exp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a03_linedrive_10_20_1_linear := descriptors
ORACLE_C.p268a03_linedrive_10_20_1_linear := linedrive_setup=src/control/linedrive.c
p268a03_linedrive_10_20_1_linear-libpd p268a03_linedrive_10_20_1_linear-pdlang: golden/libpd-c/p268a03_linedrive_10_20_1_linear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a04_linedrive_curve_and_delay := descriptors
ORACLE_C.p268a04_linedrive_curve_and_delay := linedrive_setup=src/control/linedrive.c
p268a04_linedrive_curve_and_delay-libpd p268a04_linedrive_curve_and_delay-pdlang: golden/libpd-c/p268a04_linedrive_curve_and_delay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a05_linedrive_neg_maxin := descriptors
ORACLE_C.p268a05_linedrive_neg_maxin := linedrive_setup=src/control/linedrive.c
p268a05_linedrive_neg_maxin-libpd p268a05_linedrive_neg_maxin-pdlang: golden/libpd-c/p268a05_linedrive_neg_maxin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a06_linedrive_neg_maxout := descriptors
ORACLE_C.p268a06_linedrive_neg_maxout := linedrive_setup=src/control/linedrive.c
p268a06_linedrive_neg_maxout-libpd p268a06_linedrive_neg_maxout-pdlang: golden/libpd-c/p268a06_linedrive_neg_maxout.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a07_linedrive_zero_maxin := descriptors
ORACLE_C.p268a07_linedrive_zero_maxin := linedrive_setup=src/control/linedrive.c
p268a07_linedrive_zero_maxin-libpd p268a07_linedrive_zero_maxin-pdlang: golden/libpd-c/p268a07_linedrive_zero_maxin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a08_linedrive_zero_maxin_curve := descriptors
ORACLE_C.p268a08_linedrive_zero_maxin_curve := linedrive_setup=src/control/linedrive.c
p268a08_linedrive_zero_maxin_curve-libpd p268a08_linedrive_zero_maxin_curve-pdlang: golden/libpd-c/p268a08_linedrive_zero_maxin_curve.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a09_linedrive_write_floats := descriptors
ORACLE_C.p268a09_linedrive_write_floats := linedrive_setup=src/control/linedrive.c
p268a09_linedrive_write_floats-libpd p268a09_linedrive_write_floats-pdlang: golden/libpd-c/p268a09_linedrive_write_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a10_linedrive_one_float_list := descriptors
ORACLE_C.p268a10_linedrive_one_float_list := linedrive_setup=src/control/linedrive.c
p268a10_linedrive_one_float_list-libpd p268a10_linedrive_one_float_list-pdlang: golden/libpd-c/p268a10_linedrive_one_float_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a11_linedrive_two_boxes := descriptors
ORACLE_C.p268a11_linedrive_two_boxes := linedrive_setup=src/control/linedrive.c
p268a11_linedrive_two_boxes-libpd p268a11_linedrive_two_boxes-pdlang: golden/libpd-c/p268a11_linedrive_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a12_linedrive_host_main := descriptors
ORACLE_C.p268a12_linedrive_host_main := linedrive_setup=src/control/linedrive.c
p268a12_linedrive_host_main-libpd p268a12_linedrive_host_main-pdlang: golden/libpd-c/p268a12_linedrive_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a13_linedrive_host_right := descriptors
ORACLE_C.p268a13_linedrive_host_right := linedrive_setup=src/control/linedrive.c
p268a13_linedrive_host_right-libpd p268a13_linedrive_host_right-pdlang: golden/libpd-c/p268a13_linedrive_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a14_linedrive_subpatch := descriptors
ORACLE_C.p268a14_linedrive_subpatch := linedrive_setup=src/control/linedrive.c
p268a14_linedrive_subpatch-libpd p268a14_linedrive_subpatch-pdlang: golden/libpd-c/p268a14_linedrive_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a15_linedrive_metro_counter := descriptors
ORACLE_C.p268a15_linedrive_metro_counter := linedrive_setup=src/control/linedrive.c
p268a15_linedrive_metro_counter-libpd p268a15_linedrive_metro_counter-pdlang: golden/libpd-c/p268a15_linedrive_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a16_linedrive_unpack_prints := descriptors
ORACLE_C.p268a16_linedrive_unpack_prints := linedrive_setup=src/control/linedrive.c
p268a16_linedrive_unpack_prints-libpd p268a16_linedrive_unpack_prints-pdlang: golden/libpd-c/p268a16_linedrive_unpack_prints.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a17_linedrive_into_pack := descriptors
ORACLE_C.p268a17_linedrive_into_pack := linedrive_setup=src/control/linedrive.c
p268a17_linedrive_into_pack-libpd p268a17_linedrive_into_pack-pdlang: golden/libpd-c/p268a17_linedrive_into_pack.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a18_linedrive_into_plus := descriptors
ORACLE_C.p268a18_linedrive_into_plus := linedrive_setup=src/control/linedrive.c
p268a18_linedrive_into_plus-libpd p268a18_linedrive_into_plus-pdlang: golden/libpd-c/p268a18_linedrive_into_plus.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a19_linedrive_into_route := descriptors
ORACLE_C.p268a19_linedrive_into_route := linedrive_setup=src/control/linedrive.c
p268a19_linedrive_into_route-libpd p268a19_linedrive_into_route-pdlang: golden/libpd-c/p268a19_linedrive_into_route.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a20_linedrive_into_line := descriptors
ORACLE_C.p268a20_linedrive_into_line := linedrive_setup=src/control/linedrive.c
p268a20_linedrive_into_line-libpd p268a20_linedrive_into_line-pdlang: golden/libpd-c/p268a20_linedrive_into_line.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a21_linedrive_into_t_f_f := descriptors
ORACLE_C.p268a21_linedrive_into_t_f_f := linedrive_setup=src/control/linedrive.c
p268a21_linedrive_into_t_f_f-libpd p268a21_linedrive_into_t_f_f-pdlang: golden/libpd-c/p268a21_linedrive_into_t_f_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a22_linedrive_series_linedrive := descriptors
ORACLE_C.p268a22_linedrive_series_linedrive := linedrive_setup=src/control/linedrive.c
p268a22_linedrive_series_linedrive-libpd p268a22_linedrive_series_linedrive-pdlang: golden/libpd-c/p268a22_linedrive_series_linedrive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a23_linedrive_curve_edges := descriptors
ORACLE_C.p268a23_linedrive_curve_edges := linedrive_setup=src/control/linedrive.c
p268a23_linedrive_curve_edges-libpd p268a23_linedrive_curve_edges-pdlang: golden/libpd-c/p268a23_linedrive_curve_edges.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p268a24_linedrive_large_values := descriptors
ORACLE_C.p268a24_linedrive_large_values := linedrive_setup=src/control/linedrive.c
p268a24_linedrive_large_values-libpd p268a24_linedrive_large_values-pdlang: golden/libpd-c/p268a24_linedrive_large_values.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269a_svf_lowpass_noise := descriptors
ORACLE_C.p269a_svf_lowpass_noise := svf_tilde_setup=src/svf.c
p269a_svf_lowpass_noise-libpd p269a_svf_lowpass_noise-pdlang: golden/libpd-c/p269a_svf_lowpass_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269b_svf_highpass_osc := descriptors
ORACLE_C.p269b_svf_highpass_osc := svf_tilde_setup=src/svf.c
p269b_svf_highpass_osc-libpd p269b_svf_highpass_osc-pdlang: golden/libpd-c/p269b_svf_highpass_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269c_svf_bandpass_noise := descriptors
ORACLE_C.p269c_svf_bandpass_noise := svf_tilde_setup=src/svf.c
p269c_svf_bandpass_noise-libpd p269c_svf_bandpass_noise-pdlang: golden/libpd-c/p269c_svf_bandpass_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269d_svf_notch_osc := descriptors
ORACLE_C.p269d_svf_notch_osc := svf_tilde_setup=src/svf.c
p269d_svf_notch_osc-libpd p269d_svf_notch_osc-pdlang: golden/libpd-c/p269d_svf_notch_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269e_svf_noarg_osc := descriptors
ORACLE_C.p269e_svf_noarg_osc := svf_tilde_setup=src/svf.c
p269e_svf_noarg_osc-libpd p269e_svf_noarg_osc-pdlang: golden/libpd-c/p269e_svf_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269f_svf_noarg_noise := descriptors
ORACLE_C.p269f_svf_noarg_noise := svf_tilde_setup=src/svf.c
p269f_svf_noarg_noise-libpd p269f_svf_noarg_noise-pdlang: golden/libpd-c/p269f_svf_noarg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269g_svf_signal_freq_q := descriptors
ORACLE_C.p269g_svf_signal_freq_q := svf_tilde_setup=src/svf.c
p269g_svf_signal_freq_q-libpd p269g_svf_signal_freq_q-pdlang: golden/libpd-c/p269g_svf_signal_freq_q.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269h_svf_signal_freq_band := descriptors
ORACLE_C.p269h_svf_signal_freq_band := svf_tilde_setup=src/svf.c
p269h_svf_signal_freq_band-libpd p269h_svf_signal_freq_band-pdlang: golden/libpd-c/p269h_svf_signal_freq_band.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269i_svf_loadbang_freq := descriptors
ORACLE_C.p269i_svf_loadbang_freq := svf_tilde_setup=src/svf.c
p269i_svf_loadbang_freq-libpd p269i_svf_loadbang_freq-pdlang: golden/libpd-c/p269i_svf_loadbang_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269j_svf_loadbang_q := descriptors
ORACLE_C.p269j_svf_loadbang_q := svf_tilde_setup=src/svf.c
p269j_svf_loadbang_q-libpd p269j_svf_loadbang_q-pdlang: golden/libpd-c/p269j_svf_loadbang_q.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269k_svf_host_freq := descriptors
ORACLE_C.p269k_svf_host_freq := svf_tilde_setup=src/svf.c
p269k_svf_host_freq-libpd p269k_svf_host_freq-pdlang: golden/libpd-c/p269k_svf_host_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269l_svf_host_q := descriptors
ORACLE_C.p269l_svf_host_q := svf_tilde_setup=src/svf.c
p269l_svf_host_q-libpd p269l_svf_host_q-pdlang: golden/libpd-c/p269l_svf_host_q.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269m_svf_stopped := descriptors
ORACLE_C.p269m_svf_stopped := svf_tilde_setup=src/svf.c
p269m_svf_stopped-libpd p269m_svf_stopped-pdlang: golden/libpd-c/p269m_svf_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269n_svf_all_outlets_noise := descriptors
ORACLE_C.p269n_svf_all_outlets_noise := svf_tilde_setup=src/svf.c
p269n_svf_all_outlets_noise-libpd p269n_svf_all_outlets_noise-pdlang: golden/libpd-c/p269n_svf_all_outlets_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269o_svf_q_low := descriptors
ORACLE_C.p269o_svf_q_low := svf_tilde_setup=src/svf.c
p269o_svf_q_low-libpd p269o_svf_q_low-pdlang: golden/libpd-c/p269o_svf_q_low.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269p_svf_q_moderate := descriptors
ORACLE_C.p269p_svf_q_moderate := svf_tilde_setup=src/svf.c
p269p_svf_q_moderate-libpd p269p_svf_q_moderate-pdlang: golden/libpd-c/p269p_svf_q_moderate.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269q_svf_lrshift_osc := descriptors
ORACLE_C.p269q_svf_lrshift_osc := svf_tilde_setup=src/svf.c
p269q_svf_lrshift_osc-libpd p269q_svf_lrshift_osc-pdlang: golden/libpd-c/p269q_svf_lrshift_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269r_svf_series_svf := descriptors
ORACLE_C.p269r_svf_series_svf := svf_tilde_setup=src/svf.c
p269r_svf_series_svf-libpd p269r_svf_series_svf-pdlang: golden/libpd-c/p269r_svf_series_svf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269s_scale_linear_phasor := descriptors
ORACLE_C.p269s_scale_linear_phasor := scale_tilde_setup=src/scale.c
p269s_scale_linear_phasor-libpd p269s_scale_linear_phasor-pdlang: golden/libpd-c/p269s_scale_linear_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269t_scale_exp2_osc := descriptors
ORACLE_C.p269t_scale_exp2_osc := scale_tilde_setup=src/scale.c
p269t_scale_exp2_osc-libpd p269t_scale_exp2_osc-pdlang: golden/libpd-c/p269t_scale_exp2_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269u_scale_exp_half_osc := descriptors
ORACLE_C.p269u_scale_exp_half_osc := scale_tilde_setup=src/scale.c
p269u_scale_exp_half_osc-libpd p269u_scale_exp_half_osc-pdlang: golden/libpd-c/p269u_scale_exp_half_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269v_scale_exp3_signed_range := descriptors
ORACLE_C.p269v_scale_exp3_signed_range := scale_tilde_setup=src/scale.c
p269v_scale_exp3_signed_range-libpd p269v_scale_exp3_signed_range-pdlang: golden/libpd-c/p269v_scale_exp3_signed_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269w_scale_noarg_osc := descriptors
ORACLE_C.p269w_scale_noarg_osc := scale_tilde_setup=src/scale.c
p269w_scale_noarg_osc-libpd p269w_scale_noarg_osc-pdlang: golden/libpd-c/p269w_scale_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269x_scale_exp0_osc := descriptors
ORACLE_C.p269x_scale_exp0_osc := scale_tilde_setup=src/scale.c
p269x_scale_exp0_osc-libpd p269x_scale_exp0_osc-pdlang: golden/libpd-c/p269x_scale_exp0_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269y_scale_exp_negative := descriptors
ORACLE_C.p269y_scale_exp_negative := scale_tilde_setup=src/scale.c
p269y_scale_exp_negative-libpd p269y_scale_exp_negative-pdlang: golden/libpd-c/p269y_scale_exp_negative.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269z_scale_reversed_range := descriptors
ORACLE_C.p269z_scale_reversed_range := scale_tilde_setup=src/scale.c
p269z_scale_reversed_range-libpd p269z_scale_reversed_range-pdlang: golden/libpd-c/p269z_scale_reversed_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269za_scale_noise_past_range := descriptors
ORACLE_C.p269za_scale_noise_past_range := scale_tilde_setup=src/scale.c
p269za_scale_noise_past_range-libpd p269za_scale_noise_past_range-pdlang: golden/libpd-c/p269za_scale_noise_past_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zb_scale_signal_in_range := descriptors
ORACLE_C.p269zb_scale_signal_in_range := scale_tilde_setup=src/scale.c
p269zb_scale_signal_in_range-libpd p269zb_scale_signal_in_range-pdlang: golden/libpd-c/p269zb_scale_signal_in_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zc_scale_signal_out_range := descriptors
ORACLE_C.p269zc_scale_signal_out_range := scale_tilde_setup=src/scale.c
p269zc_scale_signal_out_range-libpd p269zc_scale_signal_out_range-pdlang: golden/libpd-c/p269zc_scale_signal_out_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zd_scale_loadbang_exponent := descriptors
ORACLE_C.p269zd_scale_loadbang_exponent := scale_tilde_setup=src/scale.c
p269zd_scale_loadbang_exponent-libpd p269zd_scale_loadbang_exponent-pdlang: golden/libpd-c/p269zd_scale_loadbang_exponent.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269ze_scale_host_out_high := descriptors
ORACLE_C.p269ze_scale_host_out_high := scale_tilde_setup=src/scale.c
p269ze_scale_host_out_high-libpd p269ze_scale_host_out_high-pdlang: golden/libpd-c/p269ze_scale_host_out_high.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zf_scale_stopped := descriptors
ORACLE_C.p269zf_scale_stopped := scale_tilde_setup=src/scale.c
p269zf_scale_stopped-libpd p269zf_scale_stopped-pdlang: golden/libpd-c/p269zf_scale_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zg_scale_lrshift_phasor := descriptors
ORACLE_C.p269zg_scale_lrshift_phasor := scale_tilde_setup=src/scale.c
p269zg_scale_lrshift_phasor-libpd p269zg_scale_lrshift_phasor-pdlang: golden/libpd-c/p269zg_scale_lrshift_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zh_scale_series_scale := descriptors
ORACLE_C.p269zh_scale_series_scale := scale_tilde_setup=src/scale.c
p269zh_scale_series_scale-libpd p269zh_scale_series_scale-pdlang: golden/libpd-c/p269zh_scale_series_scale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zi_trap_args_phasor := descriptors
ORACLE_C.p269zi_trap_args_phasor := trapezoid_tilde_setup=src/trapezoid.c
p269zi_trap_args_phasor-libpd p269zi_trap_args_phasor-pdlang: golden/libpd-c/p269zi_trap_args_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zj_trap_noarg_phasor := descriptors
ORACLE_C.p269zj_trap_noarg_phasor := trapezoid_tilde_setup=src/trapezoid.c
p269zj_trap_noarg_phasor-libpd p269zj_trap_noarg_phasor-pdlang: golden/libpd-c/p269zj_trap_noarg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zk_trap_equal_fractions := descriptors
ORACLE_C.p269zk_trap_equal_fractions := trapezoid_tilde_setup=src/trapezoid.c
p269zk_trap_equal_fractions-libpd p269zk_trap_equal_fractions-pdlang: golden/libpd-c/p269zk_trap_equal_fractions.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zl_trap_zero_one := descriptors
ORACLE_C.p269zl_trap_zero_one := trapezoid_tilde_setup=src/trapezoid.c
p269zl_trap_zero_one-libpd p269zl_trap_zero_one-pdlang: golden/libpd-c/p269zl_trap_zero_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zm_trap_one_zero_osc := descriptors
ORACLE_C.p269zm_trap_one_zero_osc := trapezoid_tilde_setup=src/trapezoid.c
p269zm_trap_one_zero_osc-libpd p269zm_trap_one_zero_osc-pdlang: golden/libpd-c/p269zm_trap_one_zero_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zn_trap_fall_below_rise := descriptors
ORACLE_C.p269zn_trap_fall_below_rise := trapezoid_tilde_setup=src/trapezoid.c
p269zn_trap_fall_below_rise-libpd p269zn_trap_fall_below_rise-pdlang: golden/libpd-c/p269zn_trap_fall_below_rise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zo_trap_past_unit := descriptors
ORACLE_C.p269zo_trap_past_unit := trapezoid_tilde_setup=src/trapezoid.c
p269zo_trap_past_unit-libpd p269zo_trap_past_unit-pdlang: golden/libpd-c/p269zo_trap_past_unit.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zp_trap_osc_wrapped := descriptors
ORACLE_C.p269zp_trap_osc_wrapped := trapezoid_tilde_setup=src/trapezoid.c
p269zp_trap_osc_wrapped-libpd p269zp_trap_osc_wrapped-pdlang: golden/libpd-c/p269zp_trap_osc_wrapped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zq_trap_noise_phase := descriptors
ORACLE_C.p269zq_trap_noise_phase := trapezoid_tilde_setup=src/trapezoid.c
p269zq_trap_noise_phase-libpd p269zq_trap_noise_phase-pdlang: golden/libpd-c/p269zq_trap_noise_phase.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zr_trap_signal_fractions := descriptors
ORACLE_C.p269zr_trap_signal_fractions := trapezoid_tilde_setup=src/trapezoid.c
p269zr_trap_signal_fractions-libpd p269zr_trap_signal_fractions-pdlang: golden/libpd-c/p269zr_trap_signal_fractions.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zs_trap_loadbang_rise := descriptors
ORACLE_C.p269zs_trap_loadbang_rise := trapezoid_tilde_setup=src/trapezoid.c
p269zs_trap_loadbang_rise-libpd p269zs_trap_loadbang_rise-pdlang: golden/libpd-c/p269zs_trap_loadbang_rise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zt_trap_host_fall := descriptors
ORACLE_C.p269zt_trap_host_fall := trapezoid_tilde_setup=src/trapezoid.c
p269zt_trap_host_fall-libpd p269zt_trap_host_fall-pdlang: golden/libpd-c/p269zt_trap_host_fall.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zu_trap_stopped := descriptors
ORACLE_C.p269zu_trap_stopped := trapezoid_tilde_setup=src/trapezoid.c
p269zu_trap_stopped-libpd p269zu_trap_stopped-pdlang: golden/libpd-c/p269zu_trap_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zv_trap_lrshift_phasor := descriptors
ORACLE_C.p269zv_trap_lrshift_phasor := trapezoid_tilde_setup=src/trapezoid.c
p269zv_trap_lrshift_phasor-libpd p269zv_trap_lrshift_phasor-pdlang: golden/libpd-c/p269zv_trap_lrshift_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zw_trap_series_scale := descriptors
ORACLE_C.p269zw_trap_series_scale := scale_tilde_setup=src/scale.c trapezoid_tilde_setup=src/trapezoid.c
p269zw_trap_series_scale-libpd p269zw_trap_series_scale-pdlang: golden/libpd-c/p269zw_trap_series_scale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zx_series_trap_scale_svf := descriptors
ORACLE_C.p269zx_series_trap_scale_svf := scale_tilde_setup=src/scale.c svf_tilde_setup=src/svf.c trapezoid_tilde_setup=src/trapezoid.c
p269zx_series_trap_scale_svf-libpd p269zx_series_trap_scale_svf-pdlang: golden/libpd-c/p269zx_series_trap_scale_svf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zy_host_freq_svf := descriptors
ORACLE_C.p269zy_host_freq_svf := svf_tilde_setup=src/svf.c
p269zy_host_freq_svf-libpd p269zy_host_freq_svf-pdlang: golden/libpd-c/p269zy_host_freq_svf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zza_host_freq_trapezoid := descriptors
ORACLE_C.p269zza_host_freq_trapezoid := trapezoid_tilde_setup=src/trapezoid.c
p269zza_host_freq_trapezoid-libpd p269zza_host_freq_trapezoid-pdlang: golden/libpd-c/p269zza_host_freq_trapezoid.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zzb_subpatch_svf := descriptors
ORACLE_C.p269zzb_subpatch_svf := svf_tilde_setup=src/svf.c
p269zzb_subpatch_svf-libpd p269zzb_subpatch_svf-pdlang: golden/libpd-c/p269zzb_subpatch_svf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zzc_subpatch_scale := descriptors
ORACLE_C.p269zzc_subpatch_scale := scale_tilde_setup=src/scale.c
p269zzc_subpatch_scale-libpd p269zzc_subpatch_scale-pdlang: golden/libpd-c/p269zzc_subpatch_scale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p269zzd_subpatch_trapezoid := descriptors
ORACLE_C.p269zzd_subpatch_trapezoid := trapezoid_tilde_setup=src/trapezoid.c
p269zzd_subpatch_trapezoid-libpd p269zzd_subpatch_trapezoid-pdlang: golden/libpd-c/p269zzd_subpatch_trapezoid.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_a_svf_args_noise := descriptors
ORACLE_C.p270_a_svf_args_noise := svf_tilde_setup=src/svf.c
p270_a_svf_args_noise-libpd p270_a_svf_args_noise-pdlang: golden/libpd-c/p270_a_svf_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_b_svf_high_osc := descriptors
ORACLE_C.p270_b_svf_high_osc := svf_tilde_setup=src/svf.c
p270_b_svf_high_osc-libpd p270_b_svf_high_osc-pdlang: golden/libpd-c/p270_b_svf_high_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_c_svf_band_noise := descriptors
ORACLE_C.p270_c_svf_band_noise := svf_tilde_setup=src/svf.c
p270_c_svf_band_noise-libpd p270_c_svf_band_noise-pdlang: golden/libpd-c/p270_c_svf_band_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_d_svf_notch_osc := descriptors
ORACLE_C.p270_d_svf_notch_osc := svf_tilde_setup=src/svf.c
p270_d_svf_notch_osc-libpd p270_d_svf_notch_osc-pdlang: golden/libpd-c/p270_d_svf_notch_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_e_svf_noarg_osc := descriptors
ORACLE_C.p270_e_svf_noarg_osc := svf_tilde_setup=src/svf.c
p270_e_svf_noarg_osc-libpd p270_e_svf_noarg_osc-pdlang: golden/libpd-c/p270_e_svf_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_f_svf_signal_over_arg := descriptors
ORACLE_C.p270_f_svf_signal_over_arg := svf_tilde_setup=src/svf.c
p270_f_svf_signal_over_arg-libpd p270_f_svf_signal_over_arg-pdlang: golden/libpd-c/p270_f_svf_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_g_svf_float_freq := descriptors
ORACLE_C.p270_g_svf_float_freq := svf_tilde_setup=src/svf.c
p270_g_svf_float_freq-libpd p270_g_svf_float_freq-pdlang: golden/libpd-c/p270_g_svf_float_freq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_h_svf_float_q := descriptors
ORACLE_C.p270_h_svf_float_q := svf_tilde_setup=src/svf.c
p270_h_svf_float_q-libpd p270_h_svf_float_q-pdlang: golden/libpd-c/p270_h_svf_float_q.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_i_svf_stopped_source := descriptors
ORACLE_C.p270_i_svf_stopped_source := svf_tilde_setup=src/svf.c
p270_i_svf_stopped_source-libpd p270_i_svf_stopped_source-pdlang: golden/libpd-c/p270_i_svf_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_j_svf_all_outlets_noise := descriptors
ORACLE_C.p270_j_svf_all_outlets_noise := svf_tilde_setup=src/svf.c
p270_j_svf_all_outlets_noise-libpd p270_j_svf_all_outlets_noise-pdlang: golden/libpd-c/p270_j_svf_all_outlets_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_k_scale_args_phasor := descriptors
ORACLE_C.p270_k_scale_args_phasor := scale_tilde_setup=src/scale.c
p270_k_scale_args_phasor-libpd p270_k_scale_args_phasor-pdlang: golden/libpd-c/p270_k_scale_args_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_l_scale_exp2_osc := descriptors
ORACLE_C.p270_l_scale_exp2_osc := scale_tilde_setup=src/scale.c
p270_l_scale_exp2_osc-libpd p270_l_scale_exp2_osc-pdlang: golden/libpd-c/p270_l_scale_exp2_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_m_scale_noarg_osc := descriptors
ORACLE_C.p270_m_scale_noarg_osc := scale_tilde_setup=src/scale.c
p270_m_scale_noarg_osc-libpd p270_m_scale_noarg_osc-pdlang: golden/libpd-c/p270_m_scale_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_n_scale_signal_over_arg := descriptors
ORACLE_C.p270_n_scale_signal_over_arg := scale_tilde_setup=src/scale.c
p270_n_scale_signal_over_arg-libpd p270_n_scale_signal_over_arg-pdlang: golden/libpd-c/p270_n_scale_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_o_scale_float_exponent := descriptors
ORACLE_C.p270_o_scale_float_exponent := scale_tilde_setup=src/scale.c
p270_o_scale_float_exponent-libpd p270_o_scale_float_exponent-pdlang: golden/libpd-c/p270_o_scale_float_exponent.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_p_scale_float_range := descriptors
ORACLE_C.p270_p_scale_float_range := scale_tilde_setup=src/scale.c
p270_p_scale_float_range-libpd p270_p_scale_float_range-pdlang: golden/libpd-c/p270_p_scale_float_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_q_scale_noise_past_range := descriptors
ORACLE_C.p270_q_scale_noise_past_range := scale_tilde_setup=src/scale.c
p270_q_scale_noise_past_range-libpd p270_q_scale_noise_past_range-pdlang: golden/libpd-c/p270_q_scale_noise_past_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_r_scale_stopped_source := descriptors
ORACLE_C.p270_r_scale_stopped_source := scale_tilde_setup=src/scale.c
p270_r_scale_stopped_source-libpd p270_r_scale_stopped_source-pdlang: golden/libpd-c/p270_r_scale_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_s_trapezoid_args_phasor := descriptors
ORACLE_C.p270_s_trapezoid_args_phasor := trapezoid_tilde_setup=src/trapezoid.c
p270_s_trapezoid_args_phasor-libpd p270_s_trapezoid_args_phasor-pdlang: golden/libpd-c/p270_s_trapezoid_args_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_t_trapezoid_noarg_phasor := descriptors
ORACLE_C.p270_t_trapezoid_noarg_phasor := trapezoid_tilde_setup=src/trapezoid.c
p270_t_trapezoid_noarg_phasor-libpd p270_t_trapezoid_noarg_phasor-pdlang: golden/libpd-c/p270_t_trapezoid_noarg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_u_trapezoid_signal_over_arg := descriptors
ORACLE_C.p270_u_trapezoid_signal_over_arg := trapezoid_tilde_setup=src/trapezoid.c
p270_u_trapezoid_signal_over_arg-libpd p270_u_trapezoid_signal_over_arg-pdlang: golden/libpd-c/p270_u_trapezoid_signal_over_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_v_trapezoid_float_up := descriptors
ORACLE_C.p270_v_trapezoid_float_up := trapezoid_tilde_setup=src/trapezoid.c
p270_v_trapezoid_float_up-libpd p270_v_trapezoid_float_up-pdlang: golden/libpd-c/p270_v_trapezoid_float_up.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_w_trapezoid_float_down := descriptors
ORACLE_C.p270_w_trapezoid_float_down := trapezoid_tilde_setup=src/trapezoid.c
p270_w_trapezoid_float_down-libpd p270_w_trapezoid_float_down-pdlang: golden/libpd-c/p270_w_trapezoid_float_down.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_x_trapezoid_equal_fractions := descriptors
ORACLE_C.p270_x_trapezoid_equal_fractions := trapezoid_tilde_setup=src/trapezoid.c
p270_x_trapezoid_equal_fractions-libpd p270_x_trapezoid_equal_fractions-pdlang: golden/libpd-c/p270_x_trapezoid_equal_fractions.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_y_trapezoid_zero_one_noise := descriptors
ORACLE_C.p270_y_trapezoid_zero_one_noise := trapezoid_tilde_setup=src/trapezoid.c
p270_y_trapezoid_zero_one_noise-libpd p270_y_trapezoid_zero_one_noise-pdlang: golden/libpd-c/p270_y_trapezoid_zero_one_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_za_trapezoid_stopped_source := descriptors
ORACLE_C.p270_za_trapezoid_stopped_source := trapezoid_tilde_setup=src/trapezoid.c
p270_za_trapezoid_stopped_source-libpd p270_za_trapezoid_stopped_source-pdlang: golden/libpd-c/p270_za_trapezoid_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p270_zb_series_trapezoid_scale_svf := descriptors
ORACLE_C.p270_zb_series_trapezoid_scale_svf := scale_tilde_setup=src/scale.c svf_tilde_setup=src/svf.c trapezoid_tilde_setup=src/trapezoid.c
p270_zb_series_trapezoid_scale_svf-libpd p270_zb_series_trapezoid_scale_svf-pdlang: golden/libpd-c/p270_zb_series_trapezoid_scale_svf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271a_change_phasor_rising := descriptors
ORACLE_C.p271a_change_phasor_rising := change_tilde_setup=src/change.c
p271a_change_phasor_rising-libpd p271a_change_phasor_rising-pdlang: golden/libpd-c/p271a_change_phasor_rising.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271b_change_osc := descriptors
ORACLE_C.p271b_change_osc := change_tilde_setup=src/change.c
p271b_change_osc-libpd p271b_change_osc-pdlang: golden/libpd-c/p271b_change_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271c_change_noise := descriptors
ORACLE_C.p271c_change_noise := change_tilde_setup=src/change.c
p271c_change_noise-libpd p271c_change_noise-pdlang: golden/libpd-c/p271c_change_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271d_change_constant := descriptors
ORACLE_C.p271d_change_constant := change_tilde_setup=src/change.c
p271d_change_constant-libpd p271d_change_constant-pdlang: golden/libpd-c/p271d_change_constant.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271e_change_falling_wrap := descriptors
ORACLE_C.p271e_change_falling_wrap := change_tilde_setup=src/change.c
p271e_change_falling_wrap-libpd p271e_change_falling_wrap-pdlang: golden/libpd-c/p271e_change_falling_wrap.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271f_change_stopped := descriptors
ORACLE_C.p271f_change_stopped := change_tilde_setup=src/change.c
p271f_change_stopped-libpd p271f_change_stopped-pdlang: golden/libpd-c/p271f_change_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271g_change_lrshift_osc := descriptors
ORACLE_C.p271g_change_lrshift_osc := change_tilde_setup=src/change.c
p271g_change_lrshift_osc-libpd p271g_change_lrshift_osc-pdlang: golden/libpd-c/p271g_change_lrshift_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271h_host_freq_change := descriptors
ORACLE_C.p271h_host_freq_change := change_tilde_setup=src/change.c
p271h_host_freq_change-libpd p271h_host_freq_change-pdlang: golden/libpd-c/p271h_host_freq_change.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271i_subpatch_change := descriptors
ORACLE_C.p271i_subpatch_change := change_tilde_setup=src/change.c
p271i_subpatch_change-libpd p271i_subpatch_change-pdlang: golden/libpd-c/p271i_subpatch_change.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271j_overdrive_arg_noise := descriptors
ORACLE_C.p271j_overdrive_arg_noise := overdrive_tilde_setup=src/overdrive.c
p271j_overdrive_arg_noise-libpd p271j_overdrive_arg_noise-pdlang: golden/libpd-c/p271j_overdrive_arg_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271k_overdrive_half_osc := descriptors
ORACLE_C.p271k_overdrive_half_osc := overdrive_tilde_setup=src/overdrive.c
p271k_overdrive_half_osc-libpd p271k_overdrive_half_osc-pdlang: golden/libpd-c/p271k_overdrive_half_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271l_overdrive_three_osc := descriptors
ORACLE_C.p271l_overdrive_three_osc := overdrive_tilde_setup=src/overdrive.c
p271l_overdrive_three_osc-libpd p271l_overdrive_three_osc-pdlang: golden/libpd-c/p271l_overdrive_three_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271m_overdrive_noarg_osc := descriptors
ORACLE_C.p271m_overdrive_noarg_osc := overdrive_tilde_setup=src/overdrive.c
p271m_overdrive_noarg_osc-libpd p271m_overdrive_noarg_osc-pdlang: golden/libpd-c/p271m_overdrive_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271n_overdrive_negative_drive := descriptors
ORACLE_C.p271n_overdrive_negative_drive := overdrive_tilde_setup=src/overdrive.c
p271n_overdrive_negative_drive-libpd p271n_overdrive_negative_drive-pdlang: golden/libpd-c/p271n_overdrive_negative_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271o_overdrive_past_range := descriptors
ORACLE_C.p271o_overdrive_past_range := overdrive_tilde_setup=src/overdrive.c
p271o_overdrive_past_range-libpd p271o_overdrive_past_range-pdlang: golden/libpd-c/p271o_overdrive_past_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271p_overdrive_signal_drive := descriptors
ORACLE_C.p271p_overdrive_signal_drive := overdrive_tilde_setup=src/overdrive.c
p271p_overdrive_signal_drive-libpd p271p_overdrive_signal_drive-pdlang: golden/libpd-c/p271p_overdrive_signal_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271q_overdrive_loadbang_drive := descriptors
ORACLE_C.p271q_overdrive_loadbang_drive := overdrive_tilde_setup=src/overdrive.c
p271q_overdrive_loadbang_drive-libpd p271q_overdrive_loadbang_drive-pdlang: golden/libpd-c/p271q_overdrive_loadbang_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271r_overdrive_host_drive := descriptors
ORACLE_C.p271r_overdrive_host_drive := overdrive_tilde_setup=src/overdrive.c
p271r_overdrive_host_drive-libpd p271r_overdrive_host_drive-pdlang: golden/libpd-c/p271r_overdrive_host_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271s_overdrive_stopped := descriptors
ORACLE_C.p271s_overdrive_stopped := overdrive_tilde_setup=src/overdrive.c
p271s_overdrive_stopped-libpd p271s_overdrive_stopped-pdlang: golden/libpd-c/p271s_overdrive_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271t_overdrive_lrshift_osc := descriptors
ORACLE_C.p271t_overdrive_lrshift_osc := overdrive_tilde_setup=src/overdrive.c
p271t_overdrive_lrshift_osc-libpd p271t_overdrive_lrshift_osc-pdlang: golden/libpd-c/p271t_overdrive_lrshift_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271u_subpatch_overdrive := descriptors
ORACLE_C.p271u_subpatch_overdrive := overdrive_tilde_setup=src/overdrive.c
p271u_subpatch_overdrive-libpd p271u_subpatch_overdrive-pdlang: golden/libpd-c/p271u_subpatch_overdrive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271v_series_overdrive_twice := descriptors
ORACLE_C.p271v_series_overdrive_twice := overdrive_tilde_setup=src/overdrive.c
p271v_series_overdrive_twice-libpd p271v_series_overdrive_twice-pdlang: golden/libpd-c/p271v_series_overdrive_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271w_mstosamps_osc := descriptors
ORACLE_C.p271w_mstosamps_osc := mstosamps_tilde_setup=src/mstosamps.c
p271w_mstosamps_osc-libpd p271w_mstosamps_osc-pdlang: golden/libpd-c/p271w_mstosamps_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271x_mstosamps_noise := descriptors
ORACLE_C.p271x_mstosamps_noise := mstosamps_tilde_setup=src/mstosamps.c
p271x_mstosamps_noise-libpd p271x_mstosamps_noise-pdlang: golden/libpd-c/p271x_mstosamps_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271y_mstosamps_phasor := descriptors
ORACLE_C.p271y_mstosamps_phasor := mstosamps_tilde_setup=src/mstosamps.c
p271y_mstosamps_phasor-libpd p271y_mstosamps_phasor-pdlang: golden/libpd-c/p271y_mstosamps_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271z_mstosamps_stopped := descriptors
ORACLE_C.p271z_mstosamps_stopped := mstosamps_tilde_setup=src/mstosamps.c
p271z_mstosamps_stopped-libpd p271z_mstosamps_stopped-pdlang: golden/libpd-c/p271z_mstosamps_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271za_mstosamps_lrshift_osc := descriptors
ORACLE_C.p271za_mstosamps_lrshift_osc := mstosamps_tilde_setup=src/mstosamps.c
p271za_mstosamps_lrshift_osc-libpd p271za_mstosamps_lrshift_osc-pdlang: golden/libpd-c/p271za_mstosamps_lrshift_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zb_subpatch_mstosamps := descriptors
ORACLE_C.p271zb_subpatch_mstosamps := mstosamps_tilde_setup=src/mstosamps.c
p271zb_subpatch_mstosamps-libpd p271zb_subpatch_mstosamps-pdlang: golden/libpd-c/p271zb_subpatch_mstosamps.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zc_sampstoms_osc := descriptors
ORACLE_C.p271zc_sampstoms_osc := sampstoms_tilde_setup=src/sampstoms.c
p271zc_sampstoms_osc-libpd p271zc_sampstoms_osc-pdlang: golden/libpd-c/p271zc_sampstoms_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zd_sampstoms_noise := descriptors
ORACLE_C.p271zd_sampstoms_noise := sampstoms_tilde_setup=src/sampstoms.c
p271zd_sampstoms_noise-libpd p271zd_sampstoms_noise-pdlang: golden/libpd-c/p271zd_sampstoms_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271ze_sampstoms_phasor := descriptors
ORACLE_C.p271ze_sampstoms_phasor := sampstoms_tilde_setup=src/sampstoms.c
p271ze_sampstoms_phasor-libpd p271ze_sampstoms_phasor-pdlang: golden/libpd-c/p271ze_sampstoms_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zf_sampstoms_stopped := descriptors
ORACLE_C.p271zf_sampstoms_stopped := sampstoms_tilde_setup=src/sampstoms.c
p271zf_sampstoms_stopped-libpd p271zf_sampstoms_stopped-pdlang: golden/libpd-c/p271zf_sampstoms_stopped.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zg_sampstoms_lrshift_osc := descriptors
ORACLE_C.p271zg_sampstoms_lrshift_osc := sampstoms_tilde_setup=src/sampstoms.c
p271zg_sampstoms_lrshift_osc-libpd p271zg_sampstoms_lrshift_osc-pdlang: golden/libpd-c/p271zg_sampstoms_lrshift_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zh_subpatch_sampstoms := descriptors
ORACLE_C.p271zh_subpatch_sampstoms := sampstoms_tilde_setup=src/sampstoms.c
p271zh_subpatch_sampstoms-libpd p271zh_subpatch_sampstoms-pdlang: golden/libpd-c/p271zh_subpatch_sampstoms.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zi_series_samps_ms_samps := descriptors
ORACLE_C.p271zi_series_samps_ms_samps := mstosamps_tilde_setup=src/mstosamps.c sampstoms_tilde_setup=src/sampstoms.c
p271zi_series_samps_ms_samps-libpd p271zi_series_samps_ms_samps-pdlang: golden/libpd-c/p271zi_series_samps_ms_samps.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zj_series_mstosamps_change := descriptors
ORACLE_C.p271zj_series_mstosamps_change := change_tilde_setup=src/change.c mstosamps_tilde_setup=src/mstosamps.c
p271zj_series_mstosamps_change-libpd p271zj_series_mstosamps_change-pdlang: golden/libpd-c/p271zj_series_mstosamps_change.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p271zk_series_change_overdrive := descriptors
ORACLE_C.p271zk_series_change_overdrive := change_tilde_setup=src/change.c overdrive_tilde_setup=src/overdrive.c
p271zk_series_change_overdrive-libpd p271zk_series_change_overdrive-pdlang: golden/libpd-c/p271zk_series_change_overdrive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_a_change_noise := descriptors
ORACLE_C.p272_a_change_noise := change_tilde_setup=src/change.c
p272_a_change_noise-libpd p272_a_change_noise-pdlang: golden/libpd-c/p272_a_change_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_b_change_osc := descriptors
ORACLE_C.p272_b_change_osc := change_tilde_setup=src/change.c
p272_b_change_osc-libpd p272_b_change_osc-pdlang: golden/libpd-c/p272_b_change_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_c_change_phasor_wrap := descriptors
ORACLE_C.p272_c_change_phasor_wrap := change_tilde_setup=src/change.c
p272_c_change_phasor_wrap-libpd p272_c_change_phasor_wrap-pdlang: golden/libpd-c/p272_c_change_phasor_wrap.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_d_change_stopped_source := descriptors
ORACLE_C.p272_d_change_stopped_source := change_tilde_setup=src/change.c
p272_d_change_stopped_source-libpd p272_d_change_stopped_source-pdlang: golden/libpd-c/p272_d_change_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_e_overdrive_args_noise := descriptors
ORACLE_C.p272_e_overdrive_args_noise := overdrive_tilde_setup=src/overdrive.c
p272_e_overdrive_args_noise-libpd p272_e_overdrive_args_noise-pdlang: golden/libpd-c/p272_e_overdrive_args_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_f_overdrive_noarg_osc := descriptors
ORACLE_C.p272_f_overdrive_noarg_osc := overdrive_tilde_setup=src/overdrive.c
p272_f_overdrive_noarg_osc-libpd p272_f_overdrive_noarg_osc-pdlang: golden/libpd-c/p272_f_overdrive_noarg_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_g_overdrive_signal_drive := descriptors
ORACLE_C.p272_g_overdrive_signal_drive := overdrive_tilde_setup=src/overdrive.c
p272_g_overdrive_signal_drive-libpd p272_g_overdrive_signal_drive-pdlang: golden/libpd-c/p272_g_overdrive_signal_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_h_overdrive_float_drive := descriptors
ORACLE_C.p272_h_overdrive_float_drive := overdrive_tilde_setup=src/overdrive.c
p272_h_overdrive_float_drive-libpd p272_h_overdrive_float_drive-pdlang: golden/libpd-c/p272_h_overdrive_float_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_i_overdrive_past_range := descriptors
ORACLE_C.p272_i_overdrive_past_range := overdrive_tilde_setup=src/overdrive.c
p272_i_overdrive_past_range-libpd p272_i_overdrive_past_range-pdlang: golden/libpd-c/p272_i_overdrive_past_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_j_overdrive_stopped_source := descriptors
ORACLE_C.p272_j_overdrive_stopped_source := overdrive_tilde_setup=src/overdrive.c
p272_j_overdrive_stopped_source-libpd p272_j_overdrive_stopped_source-pdlang: golden/libpd-c/p272_j_overdrive_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_k_mstosamps_osc := descriptors
ORACLE_C.p272_k_mstosamps_osc := mstosamps_tilde_setup=src/mstosamps.c
p272_k_mstosamps_osc-libpd p272_k_mstosamps_osc-pdlang: golden/libpd-c/p272_k_mstosamps_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_l_mstosamps_noise := descriptors
ORACLE_C.p272_l_mstosamps_noise := mstosamps_tilde_setup=src/mstosamps.c
p272_l_mstosamps_noise-libpd p272_l_mstosamps_noise-pdlang: golden/libpd-c/p272_l_mstosamps_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_m_mstosamps_stopped_source := descriptors
ORACLE_C.p272_m_mstosamps_stopped_source := mstosamps_tilde_setup=src/mstosamps.c
p272_m_mstosamps_stopped_source-libpd p272_m_mstosamps_stopped_source-pdlang: golden/libpd-c/p272_m_mstosamps_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_n_sampstoms_noise := descriptors
ORACLE_C.p272_n_sampstoms_noise := sampstoms_tilde_setup=src/sampstoms.c
p272_n_sampstoms_noise-libpd p272_n_sampstoms_noise-pdlang: golden/libpd-c/p272_n_sampstoms_noise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_o_sampstoms_osc := descriptors
ORACLE_C.p272_o_sampstoms_osc := sampstoms_tilde_setup=src/sampstoms.c
p272_o_sampstoms_osc-libpd p272_o_sampstoms_osc-pdlang: golden/libpd-c/p272_o_sampstoms_osc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_p_sampstoms_stopped_source := descriptors
ORACLE_C.p272_p_sampstoms_stopped_source := sampstoms_tilde_setup=src/sampstoms.c
p272_p_sampstoms_stopped_source-libpd p272_p_sampstoms_stopped_source-pdlang: golden/libpd-c/p272_p_sampstoms_stopped_source.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_q_series_change_overdrive := descriptors
ORACLE_C.p272_q_series_change_overdrive := change_tilde_setup=src/change.c overdrive_tilde_setup=src/overdrive.c
p272_q_series_change_overdrive-libpd p272_q_series_change_overdrive-pdlang: golden/libpd-c/p272_q_series_change_overdrive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_r_series_sampstoms_mstosamps := descriptors
ORACLE_C.p272_r_series_sampstoms_mstosamps := mstosamps_tilde_setup=src/mstosamps.c sampstoms_tilde_setup=src/sampstoms.c
p272_r_series_sampstoms_mstosamps-libpd p272_r_series_sampstoms_mstosamps-pdlang: golden/libpd-c/p272_r_series_sampstoms_mstosamps.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p272_zz_four_float_method_classes := descriptors
ORACLE_C.p272_zz_four_float_method_classes := change_tilde_setup=src/change.c mstosamps_tilde_setup=src/mstosamps.c sampstoms_tilde_setup=src/sampstoms.c overdrive_tilde_setup=src/overdrive.c
p272_zz_four_float_method_classes-libpd p272_zz_four_float_method_classes-pdlang: golden/libpd-c/p272_zz_four_float_method_classes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a01_scale_noarg_floats := descriptors
ORACLE_C.p273a01_scale_noarg_floats := scale_setup=src/control/scale.c
p273a01_scale_noarg_floats-libpd p273a01_scale_noarg_floats-pdlang: golden/libpd-c/p273a01_scale_noarg_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a02_scale_linear_0_10_0_100 := descriptors
ORACLE_C.p273a02_scale_linear_0_10_0_100 := scale_setup=src/control/scale.c
p273a02_scale_linear_0_10_0_100-libpd p273a02_scale_linear_0_10_0_100-pdlang: golden/libpd-c/p273a02_scale_linear_0_10_0_100.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a03_scale_exp2 := descriptors
ORACLE_C.p273a03_scale_exp2 := scale_setup=src/control/scale.c
p273a03_scale_exp2-libpd p273a03_scale_exp2-pdlang: golden/libpd-c/p273a03_scale_exp2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a04_scale_exp_half := descriptors
ORACLE_C.p273a04_scale_exp_half := scale_setup=src/control/scale.c
p273a04_scale_exp_half-libpd p273a04_scale_exp_half-pdlang: golden/libpd-c/p273a04_scale_exp_half.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a05_scale_exp0 := descriptors
ORACLE_C.p273a05_scale_exp0 := scale_setup=src/control/scale.c
p273a05_scale_exp0-libpd p273a05_scale_exp0-pdlang: golden/libpd-c/p273a05_scale_exp0.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a06_scale_neg_exp_creation := descriptors
ORACLE_C.p273a06_scale_neg_exp_creation := scale_setup=src/control/scale.c
p273a06_scale_neg_exp_creation-libpd p273a06_scale_neg_exp_creation-pdlang: golden/libpd-c/p273a06_scale_neg_exp_creation.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a07_scale_exp_written := descriptors
ORACLE_C.p273a07_scale_exp_written := scale_setup=src/control/scale.c
p273a07_scale_exp_written-libpd p273a07_scale_exp_written-pdlang: golden/libpd-c/p273a07_scale_exp_written.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a08_scale_reversed_out := descriptors
ORACLE_C.p273a08_scale_reversed_out := scale_setup=src/control/scale.c
p273a08_scale_reversed_out-libpd p273a08_scale_reversed_out-pdlang: golden/libpd-c/p273a08_scale_reversed_out.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a09_scale_reversed_out_exp := descriptors
ORACLE_C.p273a09_scale_reversed_out_exp := scale_setup=src/control/scale.c
p273a09_scale_reversed_out_exp-libpd p273a09_scale_reversed_out_exp-pdlang: golden/libpd-c/p273a09_scale_reversed_out_exp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a10_scale_reversed_in := descriptors
ORACLE_C.p273a10_scale_reversed_in := scale_setup=src/control/scale.c
p273a10_scale_reversed_in-libpd p273a10_scale_reversed_in-pdlang: golden/libpd-c/p273a10_scale_reversed_in.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a11_scale_input_at_minin := descriptors
ORACLE_C.p273a11_scale_input_at_minin := scale_setup=src/control/scale.c
p273a11_scale_input_at_minin-libpd p273a11_scale_input_at_minin-pdlang: golden/libpd-c/p273a11_scale_input_at_minin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a12_scale_zero_range := descriptors
ORACLE_C.p273a12_scale_zero_range := scale_setup=src/control/scale.c
p273a12_scale_zero_range-libpd p273a12_scale_zero_range-pdlang: golden/libpd-c/p273a12_scale_zero_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a13_scale_zero_range_exp := descriptors
ORACLE_C.p273a13_scale_zero_range_exp := scale_setup=src/control/scale.c
p273a13_scale_zero_range_exp-libpd p273a13_scale_zero_range_exp-pdlang: golden/libpd-c/p273a13_scale_zero_range_exp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a14_scale_bang_first := descriptors
ORACLE_C.p273a14_scale_bang_first := scale_setup=src/control/scale.c
p273a14_scale_bang_first-libpd p273a14_scale_bang_first-pdlang: golden/libpd-c/p273a14_scale_bang_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a15_scale_bang_after_input := descriptors
ORACLE_C.p273a15_scale_bang_after_input := scale_setup=src/control/scale.c
p273a15_scale_bang_after_input-libpd p273a15_scale_bang_after_input-pdlang: golden/libpd-c/p273a15_scale_bang_after_input.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a16_scale_one_float_list := descriptors
ORACLE_C.p273a16_scale_one_float_list := scale_setup=src/control/scale.c
p273a16_scale_one_float_list-libpd p273a16_scale_one_float_list-pdlang: golden/libpd-c/p273a16_scale_one_float_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a17_scale_write_range := descriptors
ORACLE_C.p273a17_scale_write_range := scale_setup=src/control/scale.c
p273a17_scale_write_range-libpd p273a17_scale_write_range-pdlang: golden/libpd-c/p273a17_scale_write_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a18_scale_write_then_bang := descriptors
ORACLE_C.p273a18_scale_write_then_bang := scale_setup=src/control/scale.c
p273a18_scale_write_then_bang-libpd p273a18_scale_write_then_bang-pdlang: golden/libpd-c/p273a18_scale_write_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a19_scale_two_boxes := descriptors
ORACLE_C.p273a19_scale_two_boxes := scale_setup=src/control/scale.c
p273a19_scale_two_boxes-libpd p273a19_scale_two_boxes-pdlang: golden/libpd-c/p273a19_scale_two_boxes.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a20_scale_host_main := descriptors
ORACLE_C.p273a20_scale_host_main := scale_setup=src/control/scale.c
p273a20_scale_host_main-libpd p273a20_scale_host_main-pdlang: golden/libpd-c/p273a20_scale_host_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a21_scale_host_right := descriptors
ORACLE_C.p273a21_scale_host_right := scale_setup=src/control/scale.c
p273a21_scale_host_right-libpd p273a21_scale_host_right-pdlang: golden/libpd-c/p273a21_scale_host_right.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a22_scale_subpatch := descriptors
ORACLE_C.p273a22_scale_subpatch := scale_setup=src/control/scale.c
p273a22_scale_subpatch-libpd p273a22_scale_subpatch-pdlang: golden/libpd-c/p273a22_scale_subpatch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a23_scale_metro_counter := descriptors
ORACLE_C.p273a23_scale_metro_counter := scale_setup=src/control/scale.c
p273a23_scale_metro_counter-libpd p273a23_scale_metro_counter-pdlang: golden/libpd-c/p273a23_scale_metro_counter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a24_scale_unpack_print := descriptors
ORACLE_C.p273a24_scale_unpack_print := scale_setup=src/control/scale.c
p273a24_scale_unpack_print-libpd p273a24_scale_unpack_print-pdlang: golden/libpd-c/p273a24_scale_unpack_print.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a25_scale_into_pack := descriptors
ORACLE_C.p273a25_scale_into_pack := scale_setup=src/control/scale.c
p273a25_scale_into_pack-libpd p273a25_scale_into_pack-pdlang: golden/libpd-c/p273a25_scale_into_pack.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a26_scale_into_plus := descriptors
ORACLE_C.p273a26_scale_into_plus := scale_setup=src/control/scale.c
p273a26_scale_into_plus-libpd p273a26_scale_into_plus-pdlang: golden/libpd-c/p273a26_scale_into_plus.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a27_scale_into_route := descriptors
ORACLE_C.p273a27_scale_into_route := scale_setup=src/control/scale.c
p273a27_scale_into_route-libpd p273a27_scale_into_route-pdlang: golden/libpd-c/p273a27_scale_into_route.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a28_scale_into_line := descriptors
ORACLE_C.p273a28_scale_into_line := scale_setup=src/control/scale.c
p273a28_scale_into_line-libpd p273a28_scale_into_line-pdlang: golden/libpd-c/p273a28_scale_into_line.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a29_scale_into_t_f_f := descriptors
ORACLE_C.p273a29_scale_into_t_f_f := scale_setup=src/control/scale.c
p273a29_scale_into_t_f_f-libpd p273a29_scale_into_t_f_f-pdlang: golden/libpd-c/p273a29_scale_into_t_f_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a30_scale_series_scale := descriptors
ORACLE_C.p273a30_scale_series_scale := scale_setup=src/control/scale.c
p273a30_scale_series_scale-libpd p273a30_scale_series_scale-pdlang: golden/libpd-c/p273a30_scale_series_scale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a31_scale_large_values := descriptors
ORACLE_C.p273a31_scale_large_values := scale_setup=src/control/scale.c
p273a31_scale_large_values-libpd p273a31_scale_large_values-pdlang: golden/libpd-c/p273a31_scale_large_values.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a32_scale_exp_near_one := descriptors
ORACLE_C.p273a32_scale_exp_near_one := scale_setup=src/control/scale.c
p273a32_scale_exp_near_one-libpd p273a32_scale_exp_near_one-pdlang: golden/libpd-c/p273a32_scale_exp_near_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p273a33_scale_classic := descriptors
ORACLE_C.p273a33_scale_classic := scale_setup=src/control/scale.c
p273a33_scale_classic-libpd p273a33_scale_classic-pdlang: golden/libpd-c/p273a33_scale_classic.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p274_a_delta_bang := descriptors
ORACLE_C.p274_a_delta_bang := delta_tilde_setup=src/delta.c
p274_a_delta_bang-libpd p274_a_delta_bang-pdlang: golden/libpd-c/p274_a_delta_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p274_b_phasewrap_set := descriptors
ORACLE_C.p274_b_phasewrap_set := phasewrap_tilde_setup=src/phasewrap.c
p274_b_phasewrap_set-libpd p274_b_phasewrap_set-pdlang: golden/libpd-c/p274_b_phasewrap_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p274_c_zerox_set := descriptors
ORACLE_C.p274_c_zerox_set := zerox_tilde_setup=src/zerox.c
p274_c_zerox_set-libpd p274_c_zerox_set-pdlang: golden/libpd-c/p274_c_zerox_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p274_d_onepole_clear := descriptors
ORACLE_C.p274_d_onepole_clear := onepole_tilde_setup=src/onepole.c
p274_d_onepole_clear-libpd p274_d_onepole_clear-pdlang: golden/libpd-c/p274_d_onepole_clear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p274_e_triangle_lo := descriptors
ORACLE_C.p274_e_triangle_lo := triangle_tilde_setup=src/triangle.c
p274_e_triangle_lo-libpd p274_e_triangle_lo-pdlang: golden/libpd-c/p274_e_triangle_lo.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p275_a_trunc_metro_float := descriptors
ORACLE_C.p275_a_trunc_metro_float := trunc_tilde_setup=src/trunc.c
p275_a_trunc_metro_float-libpd p275_a_trunc_metro_float-pdlang: golden/libpd-c/p275_a_trunc_metro_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p275_b_avg_float_then_bang := descriptors
ORACLE_C.p275_b_avg_float_then_bang := avg_tilde_setup=src/avg.c
p275_b_avg_float_then_bang-libpd p275_b_avg_float_then_bang-pdlang: golden/libpd-c/p275_b_avg_float_then_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p275_c_maximum_float_main := descriptors
ORACLE_C.p275_c_maximum_float_main := maximum_tilde_setup=src/maximum.c
p275_c_maximum_float_main-libpd p275_c_maximum_float_main-pdlang: golden/libpd-c/p275_c_maximum_float_main.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p360a_lores_switch := descriptors
ORACLE_C.p360a_lores_switch := lores_tilde_setup=src/lores.c
p360a_lores_switch-libpd p360a_lores_switch-pdlang: golden/libpd-c/p360a_lores_switch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p360b_rampsmooth_switch := descriptors
ORACLE_C.p360b_rampsmooth_switch := rampsmooth_tilde_setup=src/rampsmooth.c
p360b_rampsmooth_switch-libpd p360b_rampsmooth_switch-pdlang: golden/libpd-c/p360b_rampsmooth_switch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362a_pak_floats := descriptors
ORACLE_C.p362a_pak_floats := pak_setup=src/control/pak.c
p362a_pak_floats-libpd p362a_pak_floats-pdlang: golden/libpd-c/p362a_pak_floats.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362b_pak_list := descriptors
ORACLE_C.p362b_pak_list := pak_setup=src/control/pak.c
p362b_pak_list-libpd p362b_pak_list-pdlang: golden/libpd-c/p362b_pak_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362c_pak_metro := descriptors
ORACLE_C.p362c_pak_metro := pak_setup=src/control/pak.c
p362c_pak_metro-libpd p362c_pak_metro-pdlang: golden/libpd-c/p362c_pak_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362d_onebang_left := descriptors
ORACLE_C.p362d_onebang_left := onebang_setup=src/control/onebang.c
p362d_onebang_left-libpd p362d_onebang_left-pdlang: golden/libpd-c/p362d_onebang_left.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362e_onebang_open := descriptors
ORACLE_C.p362e_onebang_open := onebang_setup=src/control/onebang.c
p362e_onebang_open-libpd p362e_onebang_open-pdlang: golden/libpd-c/p362e_onebang_open.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362f_onebang_bang1_stop := descriptors
ORACLE_C.p362f_onebang_bang1_stop := onebang_setup=src/control/onebang.c
p362f_onebang_bang1_stop-libpd p362f_onebang_bang1_stop-pdlang: golden/libpd-c/p362f_onebang_bang1_stop.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p362g_onebang_refused_right := descriptors
p362g_onebang_refused_right-libpd p362g_onebang_refused_right-pdlang:
	refused $@ $^ "is not lowered in libpd / pdlang mode"

EXT_PATH.p363a_pak_two_args := descriptors
ORACLE_C.p363a_pak_two_args := pak_setup=src/control/pak.c
p363a_pak_two_args-libpd p363a_pak_two_args-pdlang: golden/libpd-c/p363a_pak_two_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p363b_pak_refused_three_args := descriptors
p363b_pak_refused_three_args-libpd p363b_pak_refused_three_args-pdlang:
	refused $@ $^ "table): a C external with lets other than its"

EXT_PATH.p363c_pak_refused_one_arg := descriptors
p363c_pak_refused_one_arg-libpd p363c_pak_refused_one_arg-pdlang:
	refused $@ $^ "creation arguments (1) are not covered by the descriptor of"

EXT_PATH.p382a_index_read := descriptors
ORACLE_C.p382a_index_read := index_tilde_setup=src/index.c
ORACLE_SHARED.p382a_index_read := src/shared/signal/cybuf.c
p382a_index_read-libpd p382a_index_read-pdlang: golden/libpd-c/p382a_index_read.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382b_index_chan_arg := descriptors
ORACLE_C.p382b_index_chan_arg := index_tilde_setup=src/index.c
ORACLE_SHARED.p382b_index_chan_arg := src/shared/signal/cybuf.c
p382b_index_chan_arg-libpd p382b_index_chan_arg-pdlang: golden/libpd-c/p382b_index_chan_arg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382c_lookup_read := descriptors
ORACLE_C.p382c_lookup_read := lookup_tilde_setup=src/lookup.c
ORACLE_SHARED.p382c_lookup_read := src/shared/signal/cybuf.c
p382c_lookup_read-libpd p382c_lookup_read-pdlang: golden/libpd-c/p382c_lookup_read.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382d_buffir_fir := descriptors
ORACLE_C.p382d_buffir_fir := buffir_tilde_setup=src/buffir.c
ORACLE_SHARED.p382d_buffir_fir := src/shared/signal/cybuf.c
p382d_buffir_fir-libpd p382d_buffir_fir-pdlang: golden/libpd-c/p382d_buffir_fir.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382e_wave_read := descriptors
ORACLE_C.p382e_wave_read := wave_tilde_setup=src/wave.c
ORACLE_SHARED.p382e_wave_read := src/shared/signal/cybuf.c
p382e_wave_read-libpd p382e_wave_read-pdlang: golden/libpd-c/p382e_wave_read.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382f_cycle_table := descriptors
ORACLE_C.p382f_cycle_table := cycle_tilde_setup=src/cycle.c
p382f_cycle_table-libpd p382f_cycle_table-pdlang: golden/libpd-c/p382f_cycle_table.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382g_abs := descriptors
ORACLE_C.p382g_abs := index_tilde_setup=src/index.c lookup_tilde_setup=src/lookup.c buffir_tilde_setup=src/buffir.c wave_tilde_setup=src/wave.c cycle_tilde_setup=src/cycle.c
ORACLE_SHARED.p382g_abs := src/shared/signal/cybuf.c
p382g_abs-libpd p382g_abs-pdlang: golden/libpd-c/p382g_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382h_lib_lookup := descriptors
ORACLE_C.p382h_lib_lookup := lookup_tilde_setup=src/lookup.c
ORACLE_SHARED.p382h_lib_lookup := src/shared/signal/cybuf.c
EXT_LIB.p382h_lib_lookup := 1
p382h_lib_lookup-libpd p382h_lib_lookup-pdlang: golden/libpd-c/p382h_lib_lookup.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382j_buffir_refused_set := descriptors
p382j_buffir_refused_set-libpd p382j_buffir_refused_set-pdlang:
	refused $@ $^ "is not lowered in libpd / pdlang mode"

EXT_PATH.p382k_cycle_refused_set := descriptors
p382k_cycle_refused_set-libpd p382k_cycle_refused_set-pdlang:
	refused $@ $^ "is not lowered in libpd / pdlang mode"

EXT_PATH.p382l_wave_refused_outs := descriptors
p382l_wave_refused_outs-libpd p382l_wave_refused_outs-pdlang:
	refused $@ $^ "table): a C external with lets other than its"

EXT_PATH.p382m_lookup_refused_noname := descriptors
p382m_lookup_refused_noname-libpd p382m_lookup_refused_noname-pdlang:
	refused $@ $^ "which no table of the patch is"

EXT_PATH.p382n_index_refused_channel := descriptors
p382n_index_refused_channel-libpd p382n_index_refused_channel-pdlang:
	refused $@ $^ "may name its table at run time, which is not built"

EXT_PATH.p382o_lookup_refused_set := descriptors
p382o_lookup_refused_set-libpd p382o_lookup_refused_set-pdlang:
	refused $@ $^ "names its table at run time, which is not built"

EXT_PATH.p382p_index_noname := descriptors
ORACLE_C.p382p_index_noname := index_tilde_setup=src/index.c
ORACLE_SHARED.p382p_index_noname := src/shared/signal/cybuf.c
p382p_index_noname-libpd p382p_index_noname-pdlang: golden/libpd-c/p382p_index_noname.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p382q_index_refused_set := descriptors
p382q_index_refused_set-libpd p382q_index_refused_set-pdlang:
	refused $@ $^ "the float method of a C external is not lowered yet"

EXT_PATH.p384a_onebang_sym := descriptors
ORACLE_C.p384a_onebang_sym := onebang_setup=src/control/onebang.c
p384a_onebang_sym-libpd p384a_onebang_sym-pdlang: golden/libpd-c/p384a_onebang_sym.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p384b_onebang_any := descriptors
ORACLE_C.p384b_onebang_any := onebang_setup=src/control/onebang.c
p384b_onebang_any-libpd p384b_onebang_any-pdlang: golden/libpd-c/p384b_onebang_any.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p384c_onebang_refused_runsym := descriptors
p384c_onebang_refused_runsym-libpd p384c_onebang_refused_runsym-pdlang:
	refused $@ $^ "into this object is not lowered by the run-time queue"

EXT_PATH.p386a_listfunnel_mix := descriptors
ORACLE_C.p386a_listfunnel_mix := listfunnel_setup=src/control/listfunnel.c
EXT_LIB.p386a_listfunnel_mix := 1
p386a_listfunnel_mix-libpd p386a_listfunnel_mix-pdlang: golden/libpd-c/p386a_listfunnel_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p386b_listfunnel_any := descriptors
ORACLE_C.p386b_listfunnel_any := listfunnel_setup=src/control/listfunnel.c
p386b_listfunnel_any-libpd p386b_listfunnel_any-pdlang: golden/libpd-c/p386b_listfunnel_any.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p386c_listfunnel_off := descriptors
ORACLE_C.p386c_listfunnel_off := listfunnel_setup=src/control/listfunnel.c
p386c_listfunnel_off-libpd p386c_listfunnel_off-pdlang: golden/libpd-c/p386c_listfunnel_off.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p386d_listfunnel_route := descriptors
ORACLE_C.p386d_listfunnel_route := listfunnel_setup=src/control/listfunnel.c
p386d_listfunnel_route-libpd p386d_listfunnel_route-pdlang: golden/libpd-c/p386d_listfunnel_route.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p386e_listfunnel_float := descriptors
ORACLE_C.p386e_listfunnel_float := listfunnel_setup=src/control/listfunnel.c
p386e_listfunnel_float-libpd p386e_listfunnel_float-pdlang: golden/libpd-c/p386e_listfunnel_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p386f_listfunnel_refused_runsym := descriptors
p386f_listfunnel_refused_runsym-libpd p386f_listfunnel_refused_runsym-pdlang:
	refused $@ $^ "into this object is not lowered by the run-time queue"

EXT_PATH.p386g_listfunnel_refused_names := descriptors
p386g_listfunnel_refused_names-libpd p386g_listfunnel_refused_names-pdlang:
	refused $@ $^ "for which an outlet would need more than 64 arms, is not lowered in libpd / pdlang mode"

EXT_PATH.pextlib_a_avg_phasor := descriptors
ORACLE_C.pextlib_a_avg_phasor := avg_tilde_setup=src/avg.c
EXT_LIB.pextlib_a_avg_phasor := 1
pextlib_a_avg_phasor-libpd pextlib_a_avg_phasor-pdlang: golden/libpd-c/pextlib_a_avg_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pextlib_b_avg_noise := descriptors
ORACLE_C.pextlib_b_avg_noise := avg_tilde_setup=src/avg.c
EXT_LIB.pextlib_b_avg_noise := 1
pextlib_b_avg_noise-libpd pextlib_b_avg_noise-pdlang: golden/libpd-c/pextlib_b_avg_noise.out
	exact $@ $^
	trace $@ $^
