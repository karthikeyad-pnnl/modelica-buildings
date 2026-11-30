within Buildings.Templates.Plants.Experimental.Validation;
model HybridAirToWater_wThermalStorage "Validation of AWHP plant template"
  extends Modelica.Icons.Example;
  extends Buildings.Templates.Plants.Experimental.Validation.HybridAirToWater_PlantOnly(
    break junHWBypSup,
    break junHWBypRet,
    break connect(busPla.y1PlaEnaHea, staPumSecHea.u1Pla),
    break res2,
    pumHeaWatSec(dat(m_flow_nominal=fill(pla.mHeaWat_flow_nominal/(1.4*
            pumHeaWatSec.dat.nPum), pumHeaWatSec.dat.nPum))),
    senTemHeaWatSecSup(m_flow_nominal=pla.mHeaWat_flow_nominal/1.4),
    volHeaWat(m_flow_nominal=pla.mHeaWat_flow_nominal/1.4),
    VHeaWatSec_flow(m_flow_nominal=pla.mHeaWat_flow_nominal/1.4),
    senTemHeaWatSecRet(m_flow_nominal=pla.mHeaWat_flow_nominal/1.4),
    pipHeaWat(m_flow_nominal=pla.mHeaWat_flow_nominal/1.4));
  replaceable package Medium=Buildings.Media.Water
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Main medium (common for CHW and HW)";
  parameter Boolean have_chiWat=true
    "Set to true if the plant provides CHW"
    annotation (Evaluate=true,
    Dialog(group="Configuration"));
  parameter Modelica.Units.SI.PressureDifference dpTer_nominal(
    displayUnit="Pa")=3E4
    "Liquid pressure drop across terminal unit at design conditions";
  parameter Modelica.Units.SI.PressureDifference dpValve_nominal(
    displayUnit="Pa")=dpTer_nominal
    "Terminal unit control valve pressure drop at design conditions";
  parameter Boolean allowFlowReversal=true
    "= true to allow flow reversal, false restricts to design direction (port_a -> port_b)"
    annotation (Dialog(tab="Assumptions"),
    Evaluate=true);
  parameter Modelica.Fluid.Types.Dynamics energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial
    "Type of energy balance: dynamic (3 initialization options) or steady state"
    annotation (Evaluate=true,
    Dialog(tab="Dynamics",group="Conservation equations"));
  Fluid.Storage.Stratified           tanSim(
    redeclare package Medium = Medium,
    hTan=3,
    dIns=0.3,
    nSeg=10,
    m_flow_nominal=pla.mHeaWat_flow_nominal*2/7,
    VTan=9.5)
            "Tank"
    annotation (Placement(transformation(extent={{160,-350},{140,-330}})));
  Fluid.FixedResistances.Junction junHWBypSup(
    redeclare package Medium = Medium,
    energyDynamics=energyDynamics,
    m_flow_nominal={pla.mHeaWat_flow_nominal,-pla.mHeaWat_flow_nominal/1.4,-pla.mHeaWat_flow_nominal
        *2/7},
    dp_nominal={0,0,0})
    "HW supply bypass leg junction"
    annotation (Placement(transformation(extent={{140,-190},{160,-170}})));
  Fluid.FixedResistances.Junction junHWBypRet(
    redeclare package Medium = Medium,
    energyDynamics=energyDynamics,
    m_flow_nominal={pla.mHeaWat_flow_nominal/1.4,-pla.mHeaWat_flow_nominal,pla.mHeaWat_flow_nominal
        *2/7},
    dp_nominal={0,0,0})
    "HW return bypass leg junction"
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={150,-390})));
  BestInClass.ExperimentsFY26Q4.Controls.PrimaryWarmup primaryWarmup
    annotation (Placement(transformation(extent={{-160,-270},{-140,-250}})));
  Fluid.Sensors.Temperature senTem(redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{200,-400},{220,-380}})));
  BestInClass.ExperimentsFY26Q4.Controls.TankCharging tankCharging(VHys_flow=
        pla.mHeaWat_flow_nominal*1e-5)
    annotation (Placement(transformation(extent={{220,-170},{240,-150}})));
  Fluid.Sensors.TemperatureTwoPort senTem1(redeclare package Medium = Medium,
      m_flow_nominal=pla.mHeaWat_flow_nominal*2/7)
                                               annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={150,-230})));
  Fluid.Actuators.Valves.TwoWayLinear val1(
    redeclare package Medium = Medium,
    m_flow_nominal=pla.mHeaWat_flow_nominal*2/7,
    dpValve_nominal=1000,
    dpFixed_nominal=0)    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={150,-308})));
  Fluid.Actuators.Valves.TwoWayLinear val2(
    redeclare package Medium = Medium,
    m_flow_nominal=pla.mHeaWat_flow_nominal*2/7,
    dpValve_nominal=1000,
    dpFixed_nominal=0)    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={174,-302})));
  Buildings.Controls.OBC.CDL.Reals.AddParameter addPar1(p=1) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={110,-326})));
  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter gai(k=-1)
    annotation (Placement(transformation(extent={{60,-336},{80,-316}})));
  Fluid.Sensors.VolumeFlowRate senVolFlo(redeclare package Medium = Medium,
      m_flow_nominal=pla.mHeaWat_flow_nominal*2/7)
                                               annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={150,-206})));
  Fluid.Sensors.Temperature senTem2(redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{200,-340},{220,-320}})));
  Buildings.Controls.OBC.CDL.Logical.Or or2
    annotation (Placement(transformation(extent={{-212,-130},{-192,-110}})));
  Fluid.FixedResistances.Junction junHWTanBypRet(
    redeclare package Medium = Medium,
    energyDynamics=energyDynamics,
    m_flow_nominal={pla.mHeaWat_flow_nominal*2/7,-pla.mHeaWat_flow_nominal*2/7,
        pla.mHeaWat_flow_nominal*2/7},
    dp_nominal={0,0,0}) "HW tank return bypass leg junction" annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={150,-364})));
  Fluid.FixedResistances.Junction junHWTanBypSup(
    redeclare package Medium = Medium,
    energyDynamics=energyDynamics,
    m_flow_nominal={pla.mHeaWat_flow_nominal*2/7,-pla.mHeaWat_flow_nominal*2/7,-
        pla.mHeaWat_flow_nominal*2/7},
    dp_nominal={0,0,0}) "HW tank supply bypass leg junction" annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={150,-268})));
  Fluid.Sensors.Temperature senTem3(redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{200,-370},{220,-350}})));
equation
  if have_chiWat then
  end if;
  connect(senTem.port, tanSim.fluPorVol[integer(tanSim.nSeg*9/10)]) annotation (Line(points={{210,
          -400},{166,-400},{166,-340},{155,-340}},
        color={0,127,255}));
  connect(senTem.T, tankCharging.TTanBot) annotation (Line(points={{217,-390},{
          226,-390},{226,-178},{200,-178},{200,-154},{218,-154}},
                                                              color={0,0,127}));
  connect(tankCharging.yChaZer, primaryWarmup.uChaZero) annotation (Line(points={{242,
          -160},{250,-160},{250,-318},{-168,-318},{-168,-268},{-162,-268},{-162,
          -267.8}},                                color={255,0,255}));
  connect(addPar1.y, val2.y) annotation (Line(points={{122,-326},{190,-326},{
          190,-302},{186,-302}}, color={0,0,127}));
  connect(gai.y, addPar1.u)
    annotation (Line(points={{82,-326},{98,-326}}, color={0,0,127}));
  connect(val1.port_b, tanSim.port_a)
    annotation (Line(points={{150,-318},{150,-330}}, color={0,127,255}));
  connect(senTem1.port_a, senVolFlo.port_b)
    annotation (Line(points={{150,-220},{150,-216}}, color={0,127,255}));
  connect(senTem2.port, tanSim.fluPorVol[integer(tanSim.nSeg/10)]) annotation (Line(points={{210,
          -340},{168,-340},{168,-340},{155,-340}},          color={0,127,255}));
  connect(senTem1.T, tankCharging.TTanInl) annotation (Line(points={{161,-230},
          {190,-230},{190,-158},{218,-158}}, color={0,0,127}));
  connect(senTem2.T, tankCharging.TTanTop) annotation (Line(points={{217,-330},
          {224,-330},{224,-176},{202,-176},{202,-162},{218,-162}}, color={0,0,
          127}));
  connect(senVolFlo.V_flow, tankCharging.VTan_flow) annotation (Line(points={{161,
          -206},{204,-206},{204,-166.2},{218,-166.2}}, color={0,0,127}));
  connect(tankCharging.yValTan, val1.y) annotation (Line(points={{242,-164},{
          252,-164},{252,-290},{130,-290},{130,-308},{138,-308}}, color={0,0,
          127}));
  connect(tankCharging.yValTan, gai.u) annotation (Line(points={{242,-164},{252,
          -164},{252,-250},{50,-250},{50,-326},{58,-326}}, color={0,0,127}));
  connect(senVolFlo.port_a, junHWBypSup.port_3)
    annotation (Line(points={{150,-196},{150,-190}}, color={0,127,255}));
  connect(VHeaWatPri_flow.port_b, junHWBypSup.port_1) annotation (Line(points={
          {-38,-80},{-38,-90},{-46,-90},{-46,-104},{104,-104},{104,-180},{140,
          -180}}, color={0,127,255}));
  connect(junHWBypSup.port_2, pumHeaWatSecInl.port_a) annotation (Line(points={
          {160,-180},{166,-180},{166,-140},{-14,-140},{-14,-80},{-8,-80}},
        color={0,127,255}));
  connect(senTemHeaWatSecRet.port_a, junHWBypRet.port_1) annotation (Line(
        points={{76,-120},{20,-120},{20,-398},{170,-398},{170,-390},{160,-390}},
        color={0,127,255}));
  connect(busWea.TDryBul, tankCharging.TOut) annotation (Line(
      points={{-99.9,180.1},{-99.9,160},{232,160},{232,-136},{200,-136},{200,
          -150},{218,-150}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-3,6},{-3,6}},
      horizontalAlignment=TextAlignment.Right));
  connect(busPla.y1PlaEnaHea, primaryWarmup.uPlaEna) annotation (Line(
      points={{-180,0},{-180,-26},{-190,-26},{-190,-88},{-176,-88},{-176,-260},
          {-162,-260}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(senTemHeaWatPriSup.T, primaryWarmup.TSup) annotation (Line(points={{
          -74,-69},{-74,-62},{-94,-62},{-94,-126},{-168,-126},{-168,-256},{-162,
          -256}}, color={0,0,127}));
  connect(tankCharging.nReqResHea, busPla.tankReqRes) annotation (Line(points={{242,
          -152},{252,-152},{252,-138},{32,-138},{32,0},{-180,0}},
                                                 color={255,127,0}), Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(tankCharging.nReqPlaHea, busPla.tankReq) annotation (Line(points={{242,
          -156},{252,-156},{252,-138},{32,-138},{32,0},{-180,0}},
                                                color={255,127,0}), Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(busPla.THeaWatSupSet, primaryWarmup.TSupSet) annotation (Line(
      points={{-180,0},{-206,0},{-206,-90},{-166,-90},{-166,-244},{-162,-244},{
          -162,-252}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(junHWBypRet.port_2, senTemHeaWatPriRet.port_b) annotation (Line(
        points={{140,-390},{16,-390},{16,-120},{-62,-120}}, color={0,127,255}));
  connect(busAirHan[1].reqPlaHeaWat, tankCharging.nReqHeaPla) annotation (
      Line(
      points={{-40,180},{90,180},{90,-170},{218,-170}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(or2.y, staPumSecHea.u1Pla) annotation (Line(points={{-190,-120},{-164,
          -120},{-164,-142},{-42,-142}}, color={255,0,255}));
  connect(busPla.y1PlaEnaHea, or2.u1) annotation (Line(
      points={{-180,0},{-180,-26},{-190,-26},{-190,-88},{-176,-88},{-176,-192},{
          -224,-192},{-224,-120},{-214,-120}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  connect(tankCharging.yPumHeaSecEna, or2.u2) annotation (Line(points={{242,
          -168},{246,-168},{246,-246},{-228,-246},{-228,-128},{-214,-128}},
                                            color={255,0,255}));
  connect(junHWBypRet.port_3, junHWTanBypRet.port_2)
    annotation (Line(points={{150,-380},{150,-374}}, color={0,127,255}));
  connect(junHWTanBypRet.port_1, tanSim.port_b)
    annotation (Line(points={{150,-354},{150,-350}}, color={0,127,255}));
  connect(val2.port_b, junHWTanBypRet.port_3) annotation (Line(points={{174,
          -312},{174,-364},{160,-364}},
                                  color={0,127,255}));
  connect(val1.port_a, junHWTanBypSup.port_2)
    annotation (Line(points={{150,-298},{150,-278}}, color={0,127,255}));
  connect(junHWTanBypSup.port_1, senTem1.port_b)
    annotation (Line(points={{150,-258},{150,-240}}, color={0,127,255}));
  connect(junHWTanBypSup.port_3, val2.port_a) annotation (Line(points={{160,
          -268},{174,-268},{174,-292}},
                                  color={0,127,255}));
  connect(tanSim.fluPorVol[integer(tanSim.nSeg/2)], senTem3.port) annotation (
      Line(points={{155,-340},{168,-340},{168,-400},{204,-400},{204,-408},{236,
          -408},{236,-370},{210,-370}}, color={0,127,255}));
  annotation (
    __Dymola_Commands(
      file=
        "modelica://Buildings/Resources/Scripts/Dymola/Templates/Plants/Experimental/Validation/HybridAirToWater.mos"
        "Simulate and plot"),
    experiment(
      Tolerance=1e-6,
      StopTime=86400.0),
    Documentation(
      info="<html>
<p>
This model validates
<a href=\"modelica://Buildings.Templates.Plants.HeatPumps.AirToWater\">
Buildings.Templates.Plants.HeatPumps.AirToWater</a>
by simulating a <i>24</i>-hour period with overlapping heating and
cooling loads.
The heating loads reach their peak value first, the cooling loads reach it last.
</p>
<p>
The plant consists of two 2-pipe air-source heat pumps (ASHPs) combined with a 4-pipe
ASHP. The 2-pipe ASHPs can be lead/lag alternated. The plant uses a constant-primary,
variable-secondary hydronic distribution system.
A unique aggregated load is modeled on each loop using a heat exchanger component
exposed to conditioned space air, and a two-way modulating valve.
An importance multiplier of <i>10</i> is applied to the plant requests
and reset requests generated from the valve position.
</p>
<p>
Some of the advanced equipment and control options can be modified via the parameter
dialog of the plant component.
</p>
<p>
Simulating this model shows how the plant responds to a varying load by
</p>
<ul>
<li>
staging or unstaging the AWHPs with the associated primary pumps,
</li>
<li>
rotating lead/lag alternate equipment to ensure even wear,
</li>
<li>
resetting the supply temperature and remote differential pressure
in both the CHW and HW loops based on the valve position,
</li>
<li>
staging and controlling the secondary pumps to meet the
remote differential pressure setpoint.
</li>
</ul>
<h4>Details</h4>
<p>
By default, all valves within the plant are modeled considering a linear
variation of the pressure drop with the flow rate (<code>pla.linearized=true</code>),
as opposed to the quadratic relationship usually considered for
a turbulent flow regime.
By limiting the size of the system of nonlinear equations, this setting
reduces the risk of solver failure and the time to solution for testing
various plant configurations.
</p>
</html>",
      revisions="<html>
<ul>
<li>
February 18, 2026, by Karthik Devaprasad:<br/>
First implementation.
</li>
</ul>
</html>"),
    Diagram(
      coordinateSystem(
        extent={{-240,-400},{260,180}})),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})));
end HybridAirToWater_wThermalStorage;
