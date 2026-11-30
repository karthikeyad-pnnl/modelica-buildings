within Buildings.Fluid.Chillers.ModularReversible.Data.TableData2DLoadDep;
record Viessmann61AQ070P119
  "Air-to-water heat pump Viessmann 61AQ 070P+119 - Cooling mode"
  extends Buildings.Fluid.Chillers.ModularReversible.Data.TableData2DLoadDep.Generic(
    fileName=Modelica.Utilities.Files.loadResource(
      "modelica://Buildings/Resources/Data/Fluid/HeatPumps/ModularReversible/RefrigerantCycle/BaseClasses/Validation/Viessmann61AQ070P119_Cooling.txt"),
    // q@0.38/p@0.38: minimum compressor speed (EN 14825 point D),
    // q@0.69/p@0.69: intermediate speed (EN 14825 point B), q@1.00/p@1.00: full load (point A).
    // PLRCyc_min defaults to min(PLRSup)=0.38: the compressor cycles below minimum speed.
    PLRSup={0.38, 0.69, 1},
    // Rows: CHW leaving temperature; columns: outdoor air entering temperature.
    use_TEvaOutForTab=true,
    use_TConOutForTab=false,
    // PLACEHOLDER - Air flow rate not published.
    // Same ratio as Buildings.Templates.Data.Defaults.ratMFloAirByCapChi (1E-4 kg/s per W).
    mCon_flow_nominal=1E-4 * 50E3,
    // Evaporator (CHW) mass flow rate: EN 14825 rating A35/W12-7, 50 kW, 5 K.
    mEva_flow_nominal=50E3 / 5 / 4184,
    // PLACEHOLDER - Air-side pressure drop: Buildings.Templates.Data.Defaults.dpAirChi.
    dpCon_nominal=500,
    // PLACEHOLDER - Water pressure drop not published. Heating value (30 kPa at 53.5 kW / 5 K)
    // scaled with the square of the flow ratio, as in
    // Buildings.Templates.Plants.HeatPumps.Components.Data.HeatPumpGroup.
    dpEva_nominal=3E4 * (50 / 53.5)^2,
    // PLACEHOLDER - Lower boundary of the operating envelope in cooling: (OAT entering,
    // CHW leaving). NOT published. OAT range borrowed from the default binding in
    // Buildings.Templates.Plants.HeatPumps.Components.Data.HeatPumpGroup
    // (TSouCooHp_nominal - 30 K ... TSouCooHp_nominal + 10 K, with TSouCooHp_nominal = 35 degC);
    // CHW limit set at 5 degC, the lowest row of the performance table.
    tabLowBou=[
      278.15, 278.15;
      318.15, 278.15],
    devIde="Viessmann61AQ070P119");
  annotation (
    defaultComponentPrefixes="parameter",
    defaultComponentName="datCoo",
    Documentation(
      info="<html>
<p>
Performance data of the air-to-water reversible heat pump
Viessmann 61AQ 070P with hydraulic module option 119
(R290, variable-speed scroll compressor) in cooling mode, for use with
<a href=\"modelica://Buildings.Fluid.Chillers.ModularReversible.TableData2DLoadDep\">
Buildings.Fluid.Chillers.ModularReversible.TableData2DLoadDep</a>
or as the cooling-mode record <code>perCooHp</code> of
<a href=\"modelica://Buildings.Templates.Plants.HeatPumps.Components.Data.HeatPumpGroup\">
Buildings.Templates.Plants.HeatPumps.Components.Data.HeatPumpGroup</a>.
The data are for a single unit.
The heating-mode data are in
<a href=\"modelica://Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119\">
Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119</a>.
</p>
<h4>Performance data</h4>
<p>
The tables are fitted to the EN 14825 cooling points of the Eurovent
product performance rating 1792676994-24-7026819a (certificate 26.06.009),
for a CHW leaving temperature of 7&nbsp;&deg;C:
</p>
<ul>
<li>
Point A, A35/W7: 50.0&nbsp;kW, EER 2.51 &ndash; full load (<code>q@1.00</code>, <code>p@1.00</code>).
</li>
<li>
Point B, A30/W7: 36.8&nbsp;kW, EER 3.75 &ndash; intermediate speed (<code>q@0.69</code>, <code>p@0.69</code>).
</li>
<li>
Point D, A20/W7: 22.2&nbsp;kW, EER 6.26 &ndash; minimum speed (<code>q@0.38</code>, <code>p@0.38</code>),
since the declared capacity exceeds the part load.
</li>
<li>
Point C, A25/W7: 23.7&nbsp;kW, EER 5.11 &ndash; validation only.
</li>
</ul>
<p>
Through the interpolation logic of the block, with <code>P_min = 0</code>,
the four points are reproduced within &plusmn;1&nbsp;% and the seasonal
efficiency SEER<sub>on</sub> reconstructed from the tables (4.49) matches the Eurovent value.
</p>
<h4>Extrapolated or missing data</h4>
<ul>
<li>
The variation of the capacity with the outdoor air and CHW temperatures is
not published for this unit.
The relative sensitivities (-1.19&nbsp;%/K for the outdoor air temperature,
+2.42&nbsp;%/K for the CHW leaving temperature) are borrowed from the generic table
<code>Buildings/Resources/Data/Templates/Components/HeatPumps/Validation/AWHP_Cooling.txt</code>.
The part-load tables are constant fractions of the full-load capacity.
</li>
<li>
The variation of the EER with the CHW temperature results from the fitted
Carnot-fraction model. Its EER ratio between the 23/18&nbsp;&deg;C and the
12/7&nbsp;&deg;C ratings at 35&nbsp;&deg;C outdoor air (1.49) is consistent with the
brochure values of the other 61AQ sizes (1.48 to 1.54); the 070P size is listed as
&quot;NA&quot; in the brochure.
</li>
<li>
All rows other than 7&nbsp;&deg;C and the columns outside 20 to 35&nbsp;&deg;C are extrapolated.
</li>
<li>
The air flow rate, the water pressure drop and the operating envelope are not published.
The corresponding parameters are placeholders, see the comments in the record.
</li>
</ul>
<p>
The tables are generated by the script <code>fit_61aq.py</code>
(stored with this record in the <code>prompt2control</code> repository,
folder <code>heat_pump_records/scripts</code>).
</p>
</html>",
      revisions="<html>
<ul>
<li>
October 22, 2026, by Karthikeya Devaprasad:<br/>
First implementation.
</li>
</ul>
</html>"));
end Viessmann61AQ070P119;
