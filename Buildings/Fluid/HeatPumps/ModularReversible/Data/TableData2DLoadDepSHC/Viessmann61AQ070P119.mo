within Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDepSHC;
record Viessmann61AQ070P119
  "Air-to-water heat pump Viessmann 61AQ 070P+119 - Heating, cooling and placeholder SHC data"
  extends Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDepSHC.Generic(
    // Same tables as the single-mode records
    // Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119 and
    // Buildings.Fluid.Chillers.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119.
    fileNameHea=Modelica.Utilities.Files.loadResource(
      "modelica://Buildings/Resources/Data/Fluid/HeatPumps/ModularReversible/RefrigerantCycle/BaseClasses/Validation/Denver_Heating.txt"),
    fileNameCoo=Modelica.Utilities.Files.loadResource(
      "modelica://Buildings/Resources/Data/Fluid/HeatPumps/ModularReversible/RefrigerantCycle/BaseClasses/Validation/Viessmann61AQ070P119_Cooling.txt"),
    // PLACEHOLDER - The 61AQ is a 2-pipe reversible unit without simultaneous heating and
    // cooling (no SHC data in the Eurovent rating or the brochure). The SHC table is BORROWED
    // from the generic polyvalent unit used in
    // Buildings.Templates.Plants.HeatPumps.Validation.UserProject.Data.AirToWaterReversiblePolyvalent.
    // The block rescales it to QHeaShc_flow_nominal and QCooShc_flow_nominal.
    fileNameShc=Modelica.Utilities.Files.loadResource(
      "modelica://Buildings/Resources/Data/Fluid/HeatPumps/ModularReversible/RefrigerantCycle/BaseClasses/Validation/AWHP_SHC.txt"),
    PLRHeaSup={0.41, 1},
    PLRCooSup={0.38, 0.69, 1},
    // PLACEHOLDER - The borrowed SHC table only provides full-load data.
    PLRShcSup={1},
    // HW and CHW leaving temperatures are used in all three tables.
    use_TConOutForTab=true,
    use_TEvaOutForTab=true,
    // HW mass flow rate: EN 14511 rating A7/W30-35, 53.5 kW, 5 K.
    mCon_flow_nominal=53.5E3 / 5 / 4184,
    // CHW mass flow rate: EN 14825 rating A35/W12-7, 50 kW, 5 K.
    mEva_flow_nominal=50E3 / 5 / 4184,
    // PLACEHOLDER - Water pressure drop not published (it depends on the optional
    // hydraulic module 119). Same as Buildings.Templates.Data.Defaults.dpHeaWatHp.
    dpCon_nominal=3E4,
    // PLACEHOLDER - Heating value scaled with the square of the flow ratio.
    dpEva_nominal=3E4 * (50 / 53.5)^2,
    devIde="Viessmann61AQ070P119");
  annotation (
    defaultComponentPrefixes="parameter",
    defaultComponentName="dat",
    Documentation(
      info="<html>
<p>
Performance data of the air-to-water reversible heat pump
Viessmann 61AQ 070P with hydraulic module option 119
(R290, variable-speed scroll compressor) for use with
<a href=\"modelica://Buildings.Fluid.HeatPumps.ModularReversible.RefrigerantCycle.TableData2DLoadDepSHC\">
Buildings.Fluid.HeatPumps.ModularReversible.RefrigerantCycle.TableData2DLoadDepSHC</a>,
for instance as the record <code>perPhp</code> of
<a href=\"modelica://Buildings.Templates.Plants.HeatPumps.Components.Data.HeatPumpGroup\">
Buildings.Templates.Plants.HeatPumps.Components.Data.HeatPumpGroup</a>.
The data are for a single module.
</p>
<p>
The heating-only and cooling-only data are the same as in
<a href=\"modelica://Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119\">
Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119</a>
and
<a href=\"modelica://Buildings.Fluid.Chillers.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119\">
Buildings.Fluid.Chillers.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119</a>,
see these records for the data sources and the extrapolated ranges.
</p>
<h4>Placeholder data</h4>
<p>
The Viessmann 61AQ is a reversible (2-pipe) heat pump and cannot operate
in simultaneous heating and cooling mode.
The SHC table is a placeholder borrowed from the generic polyvalent unit
<code>Buildings/Resources/Data/Fluid/HeatPumps/ModularReversible/RefrigerantCycle/BaseClasses/Validation/AWHP_SHC.txt</code>,
which is rescaled by the block to the nominal SHC heat flow rates.
This record should therefore only be used to model a polyvalent unit
whose heating-only and cooling-only performance is similar to the 61AQ,
or in plants where the SHC mode is not used.
</p>
<p>
The water pressure drops are not published and are placeholders,
see the comments in the record.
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
