within Buildings.Templates.Components.HeatPumps;
model AirToWater
  "Air-to-water heat pump"
  extends
    Buildings.Templates.Components.BaseClasses.PartialHeatPumpTableData2DLoadDep(
    redeclare final package MediumSou = MediumAir,
    final typ=Buildings.Templates.Components.Types.HeatPump.AirToWater,
    final allowFlowReversalSou=false,
    hp(use_intSafCtr=false),
    break connect(bus.THeaWatSet, hp.THwSet),
    break connect(bus.THeaWatSet, php.THwSet),
    break connect(php.port_b1, THeaWatLvg.port_a),
    break connect(hp.port_b1, THeaWatLvg.port_a));

  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter mAir_flow(
    final k=mSouHea_flow_nominal)
    "Air mass flow rate"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},rotation=-90,
      origin={60,-60})));
  Buildings.Controls.OBC.CDL.Conversions.BooleanToReal y1Rea
    "Convert on/off command into real"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},rotation=-90,
      origin={60,20})));
  Fluid.Movers.BaseClasses.IdealSource floSou(
    redeclare final package Medium=MediumAir,
    final m_flow_small=1E-4 * mSouHea_flow_nominal,
    final allowFlowReversal=allowFlowReversalSou,
    final control_m_flow=true,
    final control_dp=false)
    "Air flow source"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},rotation=90,
      origin={80,-90})));
  Fluid.HeatExchangers.SensibleCooler_T coo(redeclare package Medium = Medium,
    m_flow_nominal=dat.mHeaWat_flow_nominal,
    dp_nominal=0)
    annotation (Placement(transformation(extent={{24,-10},{44,10}})));
  Buildings.Controls.OBC.CDL.Reals.Switch swi
    annotation (Placement(transformation(extent={{-12,20},{8,40}})));
  Buildings.Controls.OBC.CDL.Reals.AddParameter addPar(p=-10)
    annotation (Placement(transformation(extent={{-60,90},{-40,110}})));
equation
  connect(y1Rea.y, mAir_flow.u)
    annotation (Line(points={{60,8},{60,-48}}, color={0,0,127}));
  connect(floSou.port_b, TSouEnt.port_a)
    annotation (Line(points={{80,-80},{80,-40},{40,-40}},color={0,127,255}));
  connect(port_aSou, floSou.port_a)
    annotation (Line(points={{80,-140},{80,-100}},color={0,127,255}));
  connect(mAir_flow.y, floSou.m_flow_in)
    annotation (Line(points={{60,-72},{60,-96},{72,-96}},color={0,0,127}));
  connect(hp.on, y1Rea.u) annotation (Line(points={{-12,-8},{-14,-8},{-14,12},{40,
          12},{40,40},{60,40},{60,32}},     color={255,0,255}));
  connect(onHeaOrCoo.y, y1Rea.u)
    annotation (Line(points={{10,100},{60,100},{60,32}}, color={255,0,255}));
  connect(bus.THeaWatSet, php.THwSet) annotation (Line(
      points={{0,160},{0,140},{-30,140},{-30,70},{-14,70}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  connect(bus.THeaWatSet, hp.THwSet) annotation (Line(
      points={{0,160},{0,140},{-30,140},{-30,-2},{-12,-2}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  connect(hp.port_b1, coo.port_a)
    annotation (Line(points={{10,0},{24,0}}, color={0,0,127}));
  connect(coo.port_b, THeaWatLvg.port_a)
    annotation (Line(points={{44,0},{70,0}}, color={0,127,255}));
  connect(php.port_b1, coo.port_a) annotation (Line(points={{8,72},{14,72},{14,0},
          {24,0}}, color={0,127,255}));
  connect(swi.y, coo.TSet)
    annotation (Line(points={{10,30},{22,30},{22,8}}, color={0,0,127}));
  connect(bus.y1Override, swi.u2) annotation (Line(
      points={{0,160},{0,136},{-32,136},{-32,30},{-14,30}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-3,6},{-3,6}},
      horizontalAlignment=TextAlignment.Right));
  connect(addPar.y, swi.u1) annotation (Line(points={{-38,100},{-22,100},{-22,
          38},{-14,38}}, color={0,0,127}));
  connect(THeaWatEnt.T, addPar.u) annotation (Line(points={{-50,11},{-50,86},{
          -72,86},{-72,100},{-62,100}}, color={0,0,127}));
  connect(bus.THeaWatSet, swi.u3) annotation (Line(
      points={{0,160},{0,140},{-30,140},{-30,22},{-14,22}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  annotation (
    defaultComponentName="hp",
    Documentation(
      info="<html>
<p>
This is a model for an air-to-water heat pump where the capacity
and input power are computed by interpolating manufacturer data
along the condenser entering or leaving temperature, the
evaporator entering or leaving temperature and the part load ratio.
The model can be configured to represent either a non-reversible
(heating-only) heat pump (<code>is_rev=false</code>) or a
reversible heat pump (<code>is_rev=true</code>).
</p>
<p>
This model is a wrapper for
<a href=\"modelica://Buildings.Fluid.HeatPumps.ModularReversible.TableData2DLoadDep\">
Buildings.Fluid.HeatPumps.ModularReversible.TableData2DLoadDep</a>,
which the user may refer to for the modeling assumptions.
Note that, by default, internal safeties in this model are disabled.
</p>
<h4>Control points</h4>
<p>
Refer to the documentation of the base class
<a href=\"modelica://Buildings.Templates.Components.BaseClasses.PartialHeatPumpTableData2DLoadDep\">
Buildings.Templates.Components.BaseClasses.PartialHeatPumpTableData2DLoadDep</a>
for a description of the available control input and output variables.
</p>
</html>", revisions="<html>
<ul>
<li>
July 10, 2026, by Antoine Gautier:<br/>
Added connection to enable heating-only or cooling-only mode for polyvalent heat pumps.<br/>
This is for <a href=\"https://github.com/lbl-srg/modelica-buildings/issues/4512\">#4512</a>.
</li>
<li>
August 21, 2025, by Antoine Gautier:<br/>
Refactored with load-dependent 2D table data heat pump model.<br/>
This is for
<a href=\"https://github.com/lbl-srg/modelica-buildings/issues/4152\">#4152</a>.
</li>
<li>
March 29, 2024, by Antoine Gautier:<br/>
First implementation.
</li>
</ul>
</html>"));
end AirToWater;
