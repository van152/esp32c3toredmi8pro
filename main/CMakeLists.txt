set(TC "$ENV{IDF_PATH}/components/bt/host/nimble/nimble/ext/tinycrypt")
idf_component_register(SRCS "h4.c" "radio.c" "iso.c" "${TC}/src/ccm_mode.c" "${TC}/src/aes_encrypt.c" "${TC}/src/utils.c"
    INCLUDE_DIRS "." "${TC}/include" PRIV_REQUIRES bt esp_timer esp_hw_support esp_driver_usb_serial_jtag esp_hal_usb esp_rom esp_security esp_hal_security)

# Keep TinyCrypt CCM formatting. Only its block primitive uses the locked C3 AES engine.
set_source_files_properties("${TC}/src/ccm_mode.c" PROPERTIES COMPILE_DEFINITIONS "tc_aes_encrypt=cis_aes_block")

target_link_options(${COMPONENT_LIB} INTERFACE
    "LINKER:--wrap=r_lld_con_tx_prog_new_packet_hack"
    "LINKER:--wrap=r_ble_util_buf_llcp_tx_free"
    "LINKER:--wrap=r_llm_le_features_get_hack"
    "LINKER:--wrap=r_lld_llcp_rx_ind_handler_hack" "LINKER:--wrap=r_sch_prog_ble_push_hack")
