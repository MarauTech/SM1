<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="7.7.0">
  <drawing>
    <settings />
    <grid distance="1" unitdist="mm" unit="mm" style="lines" multiple="1" display="no" altdistance="0.1" altunitdist="mm" altunit="mm" />
    <layers>
      <layer number="1" name="Top" color="4" fill="1" visible="yes" active="yes" />
      <layer number="16" name="Bottom" color="1" fill="1" visible="yes" active="yes" />
      <layer number="17" name="Pads" color="7" fill="1" visible="yes" active="yes" />
      <layer number="18" name="Vias" color="7" fill="1" visible="yes" active="yes" />
      <layer number="19" name="Unrouted" color="7" fill="1" visible="yes" active="yes" />
      <layer number="20" name="Dimension" color="7" fill="1" visible="yes" active="yes" />
      <layer number="21" name="tPlace" color="7" fill="1" visible="yes" active="yes" />
      <layer number="22" name="bPlace" color="7" fill="1" visible="yes" active="yes" />
      <layer number="25" name="tNames" color="7" fill="1" visible="yes" active="yes" />
      <layer number="27" name="tValues" color="7" fill="1" visible="yes" active="yes" />
      <layer number="29" name="tStop" color="7" fill="1" visible="yes" active="yes" />
      <layer number="30" name="bStop" color="7" fill="1" visible="yes" active="yes" />
      <layer number="31" name="tCream" color="7" fill="1" visible="yes" active="yes" />
      <layer number="32" name="bCream" color="7" fill="1" visible="yes" active="yes" />
      <layer number="44" name="Drills" color="7" fill="1" visible="yes" active="yes" />
      <layer number="45" name="Holes" color="7" fill="1" visible="yes" active="yes" />
      <layer number="51" name="tDocu" color="7" fill="1" visible="yes" active="yes" />
      <layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes" />
      <layer number="92" name="Busses" color="7" fill="1" visible="yes" active="yes" />
      <layer number="93" name="Pins" color="7" fill="1" visible="yes" active="yes" />
      <layer number="94" name="Symbols" color="7" fill="1" visible="yes" active="yes" />
      <layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes" />
      <layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes" />
    </layers>
    <schematic>
      <libraries>
        <library name="SM1">
          <packages>
            <package name="TERM">
              <wire x1="-2.54" y1="-4.191" x2="7.62" y2="-4.191" width="0.15" layer="21" />
              <wire x1="7.62" y1="-4.191" x2="7.62" y2="4.191" width="0.15" layer="21" />
              <wire x1="7.62" y1="4.191" x2="-2.54" y2="4.191" width="0.15" layer="21" />
              <wire x1="-2.54" y1="4.191" x2="-2.54" y2="-4.191" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1.3" diameter="2.6" shape="round" />
              <pad name="2" x="5.08" y="0.0" drill="1.3" diameter="2.6" shape="round" />
            </package>
            <package name="FUSE">
              <wire x1="-2.54" y1="-1.651" x2="7.62" y2="-1.651" width="0.15" layer="21" />
              <wire x1="7.62" y1="-1.651" x2="7.62" y2="1.651" width="0.15" layer="21" />
              <wire x1="7.62" y1="1.651" x2="-2.54" y2="1.651" width="0.15" layer="21" />
              <wire x1="-2.54" y1="1.651" x2="-2.54" y2="-1.651" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1" diameter="2" shape="round" />
              <pad name="2" x="5.08" y="0.0" drill="1" diameter="2" shape="round" />
            </package>
            <package name="DO41">
              <wire x1="-1.27" y1="-1.778" x2="13.97" y2="-1.778" width="0.15" layer="21" />
              <wire x1="13.97" y1="-1.778" x2="13.97" y2="1.778" width="0.15" layer="21" />
              <wire x1="13.97" y1="1.778" x2="-1.27" y2="1.778" width="0.15" layer="21" />
              <wire x1="-1.27" y1="1.778" x2="-1.27" y2="-1.778" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1.1" diameter="2.15" shape="round" />
              <pad name="2" x="12.7" y="0.0" drill="1.1" diameter="2.15" shape="round" />
              <wire x1="2" y1="-1.7" x2="2" y2="1.7" width="0.45" layer="21" />
            </package>
            <package name="SOLAR">
              <wire x1="-5.715" y1="-2.54" x2="23.495" y2="-2.54" width="0.15" layer="21" />
              <wire x1="23.495" y1="-2.54" x2="23.495" y2="17.78" width="0.15" layer="21" />
              <wire x1="23.495" y1="17.78" x2="-5.715" y2="17.78" width="0.15" layer="21" />
              <wire x1="-5.715" y1="17.78" x2="-5.715" y2="-2.54" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="2" x="2.54" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="3" x="5.08" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="4" x="7.62" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="5" x="10.16" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="6" x="12.7" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="7" x="15.24" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="8" x="17.78" y="0.0" drill="1" diameter="1.8" shape="round" />
            </package>
            <package name="SENSE">
              <wire x1="-6.35" y1="-2.54" x2="19.05" y2="-2.54" width="0.15" layer="21" />
              <wire x1="19.05" y1="-2.54" x2="19.05" y2="17.78" width="0.15" layer="21" />
              <wire x1="19.05" y1="17.78" x2="-6.35" y2="17.78" width="0.15" layer="21" />
              <wire x1="-6.35" y1="17.78" x2="-6.35" y2="-2.54" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="2" x="2.54" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="3" x="5.08" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="4" x="7.62" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="5" x="10.16" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="6" x="12.7" y="0.0" drill="1" diameter="1.8" shape="round" />
            </package>
            <package name="HDR2">
              <wire x1="-1.27" y1="-1.27" x2="3.81" y2="-1.27" width="0.15" layer="21" />
              <wire x1="3.81" y1="-1.27" x2="3.81" y2="1.27" width="0.15" layer="21" />
              <wire x1="3.81" y1="1.27" x2="-1.27" y2="1.27" width="0.15" layer="21" />
              <wire x1="-1.27" y1="1.27" x2="-1.27" y2="-1.27" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="2" x="2.54" y="0.0" drill="1" diameter="1.8" shape="round" />
            </package>
            <package name="AXIAL">
              <wire x1="-1.27" y1="-1.27" x2="11.43" y2="-1.27" width="0.15" layer="21" />
              <wire x1="11.43" y1="-1.27" x2="11.43" y2="1.27" width="0.15" layer="21" />
              <wire x1="11.43" y1="1.27" x2="-1.27" y2="1.27" width="0.15" layer="21" />
              <wire x1="-1.27" y1="1.27" x2="-1.27" y2="-1.27" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="0.85" diameter="1.7" shape="round" />
              <pad name="2" x="10.16" y="0.0" drill="0.85" diameter="1.7" shape="round" />
            </package>
            <package name="CAP">
              <wire x1="-1.651" y1="-1.27" x2="4.191" y2="-1.27" width="0.15" layer="21" />
              <wire x1="4.191" y1="-1.27" x2="4.191" y2="1.27" width="0.15" layer="21" />
              <wire x1="4.191" y1="1.27" x2="-1.651" y2="1.27" width="0.15" layer="21" />
              <wire x1="-1.651" y1="1.27" x2="-1.651" y2="-1.27" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="0.85" diameter="1.7" shape="round" />
              <pad name="2" x="2.54" y="0.0" drill="0.85" diameter="1.7" shape="round" />
            </package>
            <package name="POLAR">
              <wire x1="-2.0955" y1="-3.3655" x2="4.6355" y2="-3.3655" width="0.15" layer="21" />
              <wire x1="4.6355" y1="-3.3655" x2="4.6355" y2="3.3655" width="0.15" layer="21" />
              <wire x1="4.6355" y1="3.3655" x2="-2.0955" y2="3.3655" width="0.15" layer="21" />
              <wire x1="-2.0955" y1="3.3655" x2="-2.0955" y2="-3.3655" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1" diameter="1.85" shape="round" />
              <pad name="2" x="2.54" y="0.0" drill="1" diameter="1.85" shape="round" />
              <text layer="21" x="-0.5" y="1.55" size="1" ratio="12">+</text>
            </package>
            <package name="HDR4">
              <wire x1="-1.27" y1="-1.27" x2="8.89" y2="-1.27" width="0.15" layer="21" />
              <wire x1="8.89" y1="-1.27" x2="8.89" y2="1.27" width="0.15" layer="21" />
              <wire x1="8.89" y1="1.27" x2="-1.27" y2="1.27" width="0.15" layer="21" />
              <wire x1="-1.27" y1="1.27" x2="-1.27" y2="-1.27" width="0.15" layer="21" />
              <pad name="1" x="0.0" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="2" x="2.54" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="3" x="5.08" y="0.0" drill="1" diameter="1.8" shape="round" />
              <pad name="4" x="7.62" y="0.0" drill="1" diameter="1.8" shape="round" />
            </package>
          </packages>
          <symbols>
            <symbol name="TERM">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="GND" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="POS" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="FUSE">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="1" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="2" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="DO41">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="K" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="A" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="SOLAR">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-20.32" width="0.15" layer="94" />
              <wire x1="20.32" y1="-20.32" x2="0" y2="-20.32" width="0.15" layer="94" />
              <wire x1="0" y1="-20.32" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-22.86" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="VIN" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="VUSB" x="-5.08" y="-2.54" length="middle" direction="pas" />
              <pin name="DM" x="-5.08" y="-5.08" length="middle" direction="pas" />
              <pin name="DP" x="-5.08" y="-7.62" length="middle" direction="pas" />
              <pin name="GND" x="-5.08" y="-10.16" length="middle" direction="pas" />
              <pin name="BAT" x="-5.08" y="-12.7" length="middle" direction="pas" />
              <pin name="3V3" x="-5.08" y="-15.24" length="middle" direction="pas" />
              <pin name="EN" x="-5.08" y="-17.78" length="middle" direction="pas" />
            </symbol>
            <symbol name="SENSE">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-15.24" width="0.15" layer="94" />
              <wire x1="20.32" y1="-15.24" x2="0" y2="-15.24" width="0.15" layer="94" />
              <wire x1="0" y1="-15.24" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-17.78" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="VCC" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="GND" x="-5.08" y="-2.54" length="middle" direction="pas" />
              <pin name="SCL" x="-5.08" y="-5.08" length="middle" direction="pas" />
              <pin name="SDA" x="-5.08" y="-7.62" length="middle" direction="pas" />
              <pin name="IN-" x="-5.08" y="-10.16" length="middle" direction="pas" />
              <pin name="IN+" x="-5.08" y="-12.7" length="middle" direction="pas" />
            </symbol>
            <symbol name="HDR2">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="1" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="2" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="AXIAL">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="1" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="2" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="CAP">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="1" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="2" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="POLAR">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-5.08" width="0.15" layer="94" />
              <wire x1="20.32" y1="-5.08" x2="0" y2="-5.08" width="0.15" layer="94" />
              <wire x1="0" y1="-5.08" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-7.62" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="+" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="-" x="-5.08" y="-2.54" length="middle" direction="pas" />
            </symbol>
            <symbol name="HDR4">
              <wire x1="0" y1="2.54" x2="20.32" y2="2.54" width="0.15" layer="94" />
              <wire x1="20.32" y1="2.54" x2="20.32" y2="-10.16" width="0.15" layer="94" />
              <wire x1="20.32" y1="-10.16" x2="0" y2="-10.16" width="0.15" layer="94" />
              <wire x1="0" y1="-10.16" x2="0" y2="2.54" width="0.15" layer="94" />
              <text layer="95" x="0" y="3.2" size="1.6" ratio="12">&gt;NAME</text>
              <text layer="96" x="0" y="-12.7" size="1.4" ratio="12">&gt;VALUE</text>
              <pin name="GND" x="-5.08" y="0.0" length="middle" direction="pas" />
              <pin name="ADC" x="-5.08" y="-2.54" length="middle" direction="pas" />
              <pin name="SCL" x="-5.08" y="-5.08" length="middle" direction="pas" />
              <pin name="SDA" x="-5.08" y="-7.62" length="middle" direction="pas" />
            </symbol>
          </symbols>
          <devicesets>
            <deviceset name="TERM" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="TERM" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="TERM">
                  <connects>
                    <connect gate="G$1" pin="GND" pad="1" />
                    <connect gate="G$1" pin="POS" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="FUSE" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="FUSE" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="FUSE">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1" />
                    <connect gate="G$1" pin="2" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="DO41" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="DO41" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="DO41">
                  <connects>
                    <connect gate="G$1" pin="K" pad="1" />
                    <connect gate="G$1" pin="A" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="SOLAR" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SOLAR" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="SOLAR">
                  <connects>
                    <connect gate="G$1" pin="VIN" pad="1" />
                    <connect gate="G$1" pin="VUSB" pad="2" />
                    <connect gate="G$1" pin="DM" pad="3" />
                    <connect gate="G$1" pin="DP" pad="4" />
                    <connect gate="G$1" pin="GND" pad="5" />
                    <connect gate="G$1" pin="BAT" pad="6" />
                    <connect gate="G$1" pin="3V3" pad="7" />
                    <connect gate="G$1" pin="EN" pad="8" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="SENSE" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SENSE" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="SENSE">
                  <connects>
                    <connect gate="G$1" pin="VCC" pad="1" />
                    <connect gate="G$1" pin="GND" pad="2" />
                    <connect gate="G$1" pin="SCL" pad="3" />
                    <connect gate="G$1" pin="SDA" pad="4" />
                    <connect gate="G$1" pin="IN-" pad="5" />
                    <connect gate="G$1" pin="IN+" pad="6" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="HDR2" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="HDR2" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="HDR2">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1" />
                    <connect gate="G$1" pin="2" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="AXIAL" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="AXIAL" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="AXIAL">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1" />
                    <connect gate="G$1" pin="2" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="CAP" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="CAP" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="CAP">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1" />
                    <connect gate="G$1" pin="2" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="POLAR" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="POLAR" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="POLAR">
                  <connects>
                    <connect gate="G$1" pin="+" pad="1" />
                    <connect gate="G$1" pin="-" pad="2" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
            <deviceset name="HDR4" prefix="X" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="HDR4" x="0" y="0" />
              </gates>
              <devices>
                <device name="" package="HDR4">
                  <connects>
                    <connect gate="G$1" pin="GND" pad="1" />
                    <connect gate="G$1" pin="ADC" pad="2" />
                    <connect gate="G$1" pin="SCL" pad="3" />
                    <connect gate="G$1" pin="SDA" pad="4" />
                  </connects>
                  <technologies>
                    <technology name="" />
                  </technologies>
                </device>
              </devices>
            </deviceset>
          </devicesets>
        </library>
      </libraries>
      <attributes />
      <variantdefs />
      <classes>
        <class number="0" name="default" width="0" drill="0" />
      </classes>
      <parts>
        <part name="J1" library="SM1" deviceset="TERM" device="" value="PV 6V" />
        <part name="F1" library="SM1" deviceset="FUSE" device="" value="PTC 1A hold" />
        <part name="D1" library="SM1" deviceset="DO41" device="" value="1N5819" />
        <part name="U1" library="SM1" deviceset="SOLAR" device="" value="BQ25185 3V BUCK" />
        <part name="U2" library="SM1" deviceset="SENSE" device="" value="INA219 QT OPT" />
        <part name="JP1" library="SM1" deviceset="HDR2" device="" value="BYPASS" />
        <part name="JP2" library="SM1" deviceset="HDR2" device="" value="SHUTDOWN" />
        <part name="C2" library="SM1" deviceset="POLAR" device="" value="47u 10V" />
        <part name="J2" library="SM1" deviceset="TERM" device="" value="NODE 3V3" />
        <part name="R1" library="SM1" deviceset="AXIAL" device="" value="1M 1%" />
        <part name="R2" library="SM1" deviceset="AXIAL" device="" value="1M 1%" />
        <part name="C1" library="SM1" deviceset="CAP" device="" value="100n X7R" />
        <part name="J3" library="SM1" deviceset="HDR4" device="" value="TELEMETRY" />
      </parts>
      <sheets>
        <sheet>
          <plain>
            <text layer="94" x="5" y="205" size="3" ratio="12">MARAU TECH   /   SM1      •      SOLAR MESH      /      REV B</text>
            <text layer="94" x="7.62" y="190.5" size="2" ratio="12">SOLAR INPUT</text>
            <text layer="94" x="55.88" y="190.5" size="2" ratio="12">NODE POWER</text>
            <text layer="94" x="104.14" y="190.5" size="2" ratio="12">TELEMETRY</text>
          </plain>
          <instances>
            <instance part="J1" gate="G$1" x="25.4" y="177.8" />
            <instance part="F1" gate="G$1" x="25.4" y="157.48" />
            <instance part="D1" gate="G$1" x="25.4" y="137.16" />
            <instance part="U1" gate="G$1" x="25.4" y="116.84" />
            <instance part="U2" gate="G$1" x="73.66" y="177.8" />
            <instance part="JP1" gate="G$1" x="73.66" y="147.32" />
            <instance part="JP2" gate="G$1" x="73.66" y="127.0" />
            <instance part="C2" gate="G$1" x="73.66" y="106.68" />
            <instance part="J2" gate="G$1" x="73.66" y="86.36" />
            <instance part="R1" gate="G$1" x="121.92" y="177.8" />
            <instance part="R2" gate="G$1" x="121.92" y="157.48" />
            <instance part="C1" gate="G$1" x="121.92" y="137.16" />
            <instance part="J3" gate="G$1" x="121.92" y="116.84" />
          </instances>
          <busses />
          <nets>
            <net name="GND" class="0">
              <segment>
                <pinref part="J1" gate="G$1" pin="GND" />
                <wire x1="20.32" y1="177.8" x2="7.62" y2="177.8" width="0.1524" layer="91" />
                <label x="7.62" y="177.8" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="U1" gate="G$1" pin="GND" />
                <wire x1="20.32" y1="106.68" x2="7.62" y2="106.68" width="0.1524" layer="91" />
                <label x="7.62" y="106.68" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="U2" gate="G$1" pin="GND" />
                <wire x1="68.58" y1="175.26" x2="55.88" y2="175.26" width="0.1524" layer="91" />
                <label x="55.88" y="175.26" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="JP2" gate="G$1" pin="2" />
                <wire x1="68.58" y1="124.46" x2="55.88" y2="124.46" width="0.1524" layer="91" />
                <label x="55.88" y="124.46" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="R2" gate="G$1" pin="1" />
                <wire x1="116.84" y1="157.48" x2="104.14" y2="157.48" width="0.1524" layer="91" />
                <label x="104.14" y="157.48" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="C1" gate="G$1" pin="2" />
                <wire x1="116.84" y1="134.62" x2="104.14" y2="134.62" width="0.1524" layer="91" />
                <label x="104.14" y="134.62" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="C2" gate="G$1" pin="-" />
                <wire x1="68.58" y1="104.14" x2="55.88" y2="104.14" width="0.1524" layer="91" />
                <label x="55.88" y="104.14" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="J2" gate="G$1" pin="GND" />
                <wire x1="68.58" y1="86.36" x2="55.88" y2="86.36" width="0.1524" layer="91" />
                <label x="55.88" y="86.36" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="J3" gate="G$1" pin="GND" />
                <wire x1="116.84" y1="116.84" x2="104.14" y2="116.84" width="0.1524" layer="91" />
                <label x="104.14" y="116.84" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="PV" class="0">
              <segment>
                <pinref part="J1" gate="G$1" pin="POS" />
                <wire x1="20.32" y1="175.26" x2="7.62" y2="175.26" width="0.1524" layer="91" />
                <label x="7.62" y="175.26" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="F1" gate="G$1" pin="1" />
                <wire x1="20.32" y1="157.48" x2="7.62" y2="157.48" width="0.1524" layer="91" />
                <label x="7.62" y="157.48" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="FUSED" class="0">
              <segment>
                <pinref part="F1" gate="G$1" pin="2" />
                <wire x1="20.32" y1="154.94" x2="7.62" y2="154.94" width="0.1524" layer="91" />
                <label x="7.62" y="154.94" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="D1" gate="G$1" pin="A" />
                <wire x1="20.32" y1="134.62" x2="7.62" y2="134.62" width="0.1524" layer="91" />
                <label x="7.62" y="134.62" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="VIN" class="0">
              <segment>
                <pinref part="D1" gate="G$1" pin="K" />
                <wire x1="20.32" y1="137.16" x2="7.62" y2="137.16" width="0.1524" layer="91" />
                <label x="7.62" y="137.16" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="U1" gate="G$1" pin="VIN" />
                <wire x1="20.32" y1="116.84" x2="7.62" y2="116.84" width="0.1524" layer="91" />
                <label x="7.62" y="116.84" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="VUSB" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="VUSB" />
                <wire x1="20.32" y1="114.3" x2="7.62" y2="114.3" width="0.1524" layer="91" />
                <label x="7.62" y="114.3" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="DM" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="DM" />
                <wire x1="20.32" y1="111.76" x2="7.62" y2="111.76" width="0.1524" layer="91" />
                <label x="7.62" y="111.76" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="DP" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="DP" />
                <wire x1="20.32" y1="109.22" x2="7.62" y2="109.22" width="0.1524" layer="91" />
                <label x="7.62" y="109.22" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="BAT" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="BAT" />
                <wire x1="20.32" y1="104.14" x2="7.62" y2="104.14" width="0.1524" layer="91" />
                <label x="7.62" y="104.14" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="R1" gate="G$1" pin="1" />
                <wire x1="116.84" y1="177.8" x2="104.14" y2="177.8" width="0.1524" layer="91" />
                <label x="104.14" y="177.8" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="V33" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="3V3" />
                <wire x1="20.32" y1="101.6" x2="7.62" y2="101.6" width="0.1524" layer="91" />
                <label x="7.62" y="101.6" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="U2" gate="G$1" pin="VCC" />
                <wire x1="68.58" y1="177.8" x2="55.88" y2="177.8" width="0.1524" layer="91" />
                <label x="55.88" y="177.8" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="U2" gate="G$1" pin="IN+" />
                <wire x1="68.58" y1="165.1" x2="55.88" y2="165.1" width="0.1524" layer="91" />
                <label x="55.88" y="165.1" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="JP1" gate="G$1" pin="2" />
                <wire x1="68.58" y1="144.78" x2="55.88" y2="144.78" width="0.1524" layer="91" />
                <label x="55.88" y="144.78" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="EN" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="EN" />
                <wire x1="20.32" y1="99.06" x2="7.62" y2="99.06" width="0.1524" layer="91" />
                <label x="7.62" y="99.06" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="JP2" gate="G$1" pin="1" />
                <wire x1="68.58" y1="127.0" x2="55.88" y2="127.0" width="0.1524" layer="91" />
                <label x="55.88" y="127.0" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="SCL" class="0">
              <segment>
                <pinref part="U2" gate="G$1" pin="SCL" />
                <wire x1="68.58" y1="172.72" x2="55.88" y2="172.72" width="0.1524" layer="91" />
                <label x="55.88" y="172.72" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="J3" gate="G$1" pin="SCL" />
                <wire x1="116.84" y1="111.76" x2="104.14" y2="111.76" width="0.1524" layer="91" />
                <label x="104.14" y="111.76" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="SDA" class="0">
              <segment>
                <pinref part="U2" gate="G$1" pin="SDA" />
                <wire x1="68.58" y1="170.18" x2="55.88" y2="170.18" width="0.1524" layer="91" />
                <label x="55.88" y="170.18" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="J3" gate="G$1" pin="SDA" />
                <wire x1="116.84" y1="109.22" x2="104.14" y2="109.22" width="0.1524" layer="91" />
                <label x="104.14" y="109.22" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="NODE" class="0">
              <segment>
                <pinref part="U2" gate="G$1" pin="IN-" />
                <wire x1="68.58" y1="167.64" x2="55.88" y2="167.64" width="0.1524" layer="91" />
                <label x="55.88" y="167.64" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="JP1" gate="G$1" pin="1" />
                <wire x1="68.58" y1="147.32" x2="55.88" y2="147.32" width="0.1524" layer="91" />
                <label x="55.88" y="147.32" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="C2" gate="G$1" pin="+" />
                <wire x1="68.58" y1="106.68" x2="55.88" y2="106.68" width="0.1524" layer="91" />
                <label x="55.88" y="106.68" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="J2" gate="G$1" pin="POS" />
                <wire x1="68.58" y1="83.82" x2="55.88" y2="83.82" width="0.1524" layer="91" />
                <label x="55.88" y="83.82" size="1.27" layer="95" />
              </segment>
            </net>
            <net name="ADC" class="0">
              <segment>
                <pinref part="R1" gate="G$1" pin="2" />
                <wire x1="116.84" y1="175.26" x2="104.14" y2="175.26" width="0.1524" layer="91" />
                <label x="104.14" y="175.26" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="R2" gate="G$1" pin="2" />
                <wire x1="116.84" y1="154.94" x2="104.14" y2="154.94" width="0.1524" layer="91" />
                <label x="104.14" y="154.94" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="C1" gate="G$1" pin="1" />
                <wire x1="116.84" y1="137.16" x2="104.14" y2="137.16" width="0.1524" layer="91" />
                <label x="104.14" y="137.16" size="1.27" layer="95" />
              </segment>
              <segment>
                <pinref part="J3" gate="G$1" pin="ADC" />
                <wire x1="116.84" y1="114.3" x2="104.14" y2="114.3" width="0.1524" layer="91" />
                <label x="104.14" y="114.3" size="1.27" layer="95" />
              </segment>
            </net>
          </nets>
        </sheet>
      </sheets>
    </schematic>
  </drawing>
</eagle>