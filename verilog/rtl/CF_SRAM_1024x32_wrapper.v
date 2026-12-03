// SPDX-FileCopyrightText: 2025 Umbralogic Technologies LLC d/b/a ChipFoundry and its Licensors, All Rights Reserved
// ========================================================================================
//
// This software is proprietary and protected by copyright and other intellectual property
// rights. Any reproduction, modification, translation, compilation, or representation
// beyond expressly permitted use is strictly prohibited.
//
// Access and use of this software are granted solely for integration into semiconductor
// chip designs created by you as part of ChipFoundry shuttles or ChipFoundry managed
// production programs. It is exclusively for Umbralogic Technologies LLC d/b/a ChipFoundry production purposes, and you may
// not modify or convey the software for any other purpose.
//
// DISCLAIMER: UMBRALOGIC TECHNOLOGIES LLC D/B/A CHIPFOUNDRY AND ITS LICENSORS PROVIDE THIS MATERIAL "AS IS," WITHOUT
// WARRANTIES OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.
// Umbralogic Technologies LLC d/b/a ChipFoundry reserves the right to make changes without notice. Neither Umbralogic Technologies LLC d/b/a ChipFoundry nor its
// licensors assume any liability arising from the application or use of any product or
// circuit described herein. Umbralogic Technologies LLC d/b/a ChipFoundry products are not authorized for use as components
// in life-support devices.
//
// This license is subject to the terms of any separate agreement you have with Umbralogic Technologies LLC d/b/a ChipFoundry
// concerning the use of this software, which shall control in case of conflict.

// CF_SRAM_1024x32_wrapper.v
// This module instantiates a 1024x32 SRAM macro with direct connections,

`ifdef USE_POWER_PINS
    `define USE_PG_PIN
`endif

module CF_SRAM_1024x32_wrapper #(parameter WIDTH = 12) (
`ifdef USE_POWER_PINS
    inout VPWR,
    inout VGND,
`endif

    output [31:0] sram_do,    // Data output from SRAM to controller
    input [31:0] sram_di,    // Data input from controller to SRAM
    input [31:0] sram_ben,   // Byte enable from controller to SRAM (32-bit, derived from wbs_sel_i)
    input [WIDTH-3:0] sram_ad,  // Address from controller to SRAM (word-aligned address), now using WIDTH
    input sram_en,          // Chip enable from controller to SRAM (active high)
    input sram_r_wb,        // Read/Write bar from controller to SRAM (1=Read, 0=Write)
    input sram_clk_in,      // Clock signal for SRAM, directly from Wishbone clock

    // New wires for the CF_SRAM_1024x32 module's additional pins
    output sram_scan_out_cc  // Scan chain output
);

    // Instantiate the CF_SRAM_1024x32 macro
    // This is where your actual SRAM IP or memory block would be placed.
    // The dummy module definition has been removed as per your request.
    CF_SRAM_1024x32 i_sram (
        .DO         (sram_do),
        .AD         (sram_ad),
        .BEN        (sram_ben),
        .CLKin      (sram_clk_in),
        .DI         (sram_di),
        .EN         (sram_en),
        .R_WB       (sram_r_wb),
        // Connect new pins based on the provided list
        .ScanOutCC  (sram_scan_out_cc), // Output from SRAM
        .ScanInCC   (1'b0),             // Tie to 0 for unused scan input (example)
        .ScanInDL   (1'b0),             // Tie to 0 for unused scan input (example)
        .ScanInDR   (1'b0),             // Tie to 0 for unused scan input (example)
        .SM         (1'b0),             // Tie to 0 (example)
        .TM         (1'b0),             // Tie to 0 (example)
        .WLBI       (1'b0),             // Tie to 0 (example)
        .WLOFF      (1'b0),             // Tie to 0 (example)
    `ifdef USE_PG_PIN
        .vgnd       (1'b0),             // Tie to ground
        .vnb        (1'b0),             // Tie to ground (body bias)
        .vpb        (1'b1),             // Tie to VDD (body bias)
        .vpwra      (1'b1),             // Tie to VDD
    `endif
        .vpwrac     (1'b1),             // Tie to VDD
    `ifdef USE_PG_PIN
        .vpwrm      (1'b1),             // Tie to VDD
        .vpwrp      (1'b1),             // Tie to VDD
    `endif
        .vpwrpc     (1'b1)              // Tie to VDD
    );

endmodule

