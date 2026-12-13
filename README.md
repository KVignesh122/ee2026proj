# FPGA-Based Real-Time Audio Visualizer

This Verilog design samples a microphone at **20 kHz** on a **Basys 3 (Artix-7)**. It displays sound levels on a **96×64 RGB OLED**, 16 LEDs and a multiplexed seven-segment display.

![Simulated OLED menu, stacked meter, flag, rising bars and circle](sim/oled-views.png)

*RTL simulation of the menu and four RGB565 views at level 10.*

## Signal path

```text
MIC3 (JB) ──SPI──► 12-bit ADC samples ──► 200 ms peak ──► Level 0–15
                                                              ├─► OLED (JC)
                                                              ├─► LED bar
                                                              └─► Seven-segment display
```

Every 4,000 samples, the [peak detector](rtl/getMax.v) reports the largest absolute deviation from a fixed bias of 1,920 ADC counts. The [meter](rtl/ledDisplay.v) maps each 128 counts to one step, saturating at 15.

[Clock dividers](rtl/timers.v) derive sampling, OLED (6.25 MHz), button debounce (50 Hz) and digit scan (~381 Hz) clocks from the 100 MHz oscillator.

## Run on the Basys 3

1. Connect the Pmod MIC3 to **JB** and Pmod OLEDrgb to **JC**.
2. In Vivado, target `xc7a35tcpg236-1`, add `rtl/*.v` and [the constraints](constraints/Basys3_Master.xdc), and set [Top_Student](rtl/Top_Student.v) as top.
3. Generate the bitstream and program the board in Hardware Manager.
4. Turn on **SW4, SW12 and SW0** only. Speak into the microphone and compare the three displays.

| Control | Function |
| --- | --- |
| SW4 | Off for welcome, on for menu or selected view |
| SW12–15 | Stacked meter, flag, rising bars, circle respectively. Lowest active switch wins. |
| SW0 | Off for raw ADC bits on LEDs, on for level indicators |
| SW1 | With SW0 on, toggle numeric and low/medium/high readings |
| SW2 / SW3 | Stacked meter border / thickness |
| SW5–6 / SW8–9 | Colours for stacked meter / rising bars and circle |
| Left/right / centre | Move stacked meter / reset OLED from menu |

## Verification

The [testbench](sim/tb_audio_level.v) passed on Icarus Verilog 13, covering peak windows, saturation, all 16 levels, LEDs, digits and OLED pixels.

```sh
iverilog -g2012 -s tb_audio_level -o audio.vvp rtl/*.v sim/tb_audio_level.v
vvp audio.vvp
```

Yosys 0.71 estimated **780 logic cells and 5 DSP48E1 blocks** for Xilinx 7-series.

```sh
yosys -p 'read_verilog rtl/*.v; synth_xilinx -family xc7 -top Top_Student; check -assert'
```

Vivado timing and board measurements for this revision remain unverified.

## Credits

EE2026 project by Vignesh Kumaravel and Kishor Kumar Haribaskar. The course supplied [Audio_Capture](rtl/Audio_Capture.v) and [Oled_Display](rtl/Oled_Display.v). The OLED driver derives from [Joel Holdsworth’s Pmod OLED demo](https://github.com/jhol/otl-icoboard-pmodoledrgb-demo).
