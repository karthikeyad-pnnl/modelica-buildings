within Buildings.Templates.Plants.Experimental.Validation;
model HybridAirToWater_wThermalStorage_102226
  extends Buildings.Templates.Plants.Experimental.Validation.HybridAirToWater_wThermalStorage (
                                                                                              break
      primaryWarmup,
      redeclare BestInClass.ExperimentsFY26Q4.Controls.TankCharging_improved_ThermoclineProtection tankCharging(
        TRet_nominal=273.15 + 47),
    break or2,
    break connect(senVolFlo.V_flow, tankCharging.VTan_flow),
    break connect(conPID.y, reaScaRep.u),
    res(res_init=1),
    tanSim(
      VTan=10,
      hTan=3.8,
      dIns=0.3,
      nSeg=20,
      T_start=313.15,
      TFlu_start={tanSim.T_start + ((i - 1)/(tanSim.nSeg - 1))*(tanSim.T_start
           - tanSim.T_start) for i in 1:tanSim.nSeg}),
    datAll(pla(ctl(
          capHeaHp_nominal=30e3,
          capCooHp_nominal=30e3,
          capHeaPhp_nominal=30e3,
          capHeaShcPhp_nominal=30e3,
          capCooPhp_nominal=30e3,
          capCooShcPhp_nominal=30e3), hp(
          capHeaHp_nominal=datAll.pla.ctl.capHeaHp_nominal,
          capCooHp_nominal=datAll.pla.ctl.capCooHp_nominal,
          redeclare
            Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119
            perHeaHp,
          redeclare
            Buildings.Fluid.Chillers.ModularReversible.Data.TableData2DLoadDep.Viessmann61AQ070P119
            perCooHp,
          PHp_min=0,
          redeclare
            Buildings.Fluid.HeatPumps.ModularReversible.Data.TableData2DLoadDepSHC.Viessmann61AQ070P119
            perPhp,
          PPhp_min=0))),
    break connect(busPla.y1PlaEnaHea, res.u1Ena),
    break connect(busAirHan[1].reqPlaHeaWat, tankCharging.nReqHeaPla),
    con1(k=0),
    break connect(con1.y, conPID.u_m));
  Buildings.Controls.OBC.CDL.Reals.Multiply mul
    annotation (Placement(transformation(extent={{-40,-250},{-20,-230}})));
  Buildings.Controls.OBC.CDL.Conversions.BooleanToReal booToRea(realTrue=0,
      realFalse=1)
    annotation (Placement(transformation(extent={{-80,-260},{-60,-240}})));
  Buildings.Controls.OBC.CDL.Reals.PID conPID2(
    k=0.1,
    Ti=120,
    r=0.01*pla.mHeaWat_flow_nominal/(1.4*1000),
    yMin=0.01)
    annotation (Placement(transformation(extent={{320,-70},{340,-50}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con3(k=0.1*pla.mHeaWat_flow_nominal
        /(1.4*1000))
    annotation (Placement(transformation(extent={{280,-70},{300,-50}})));
  Fluid.Actuators.Valves.TwoWayLinear           val(
    redeclare package Medium = Medium,
    m_flow_nominal=0.1*pla.mHeaWat_flow_nominal/1.4,
    dpValve_nominal=40000,
    dpFixed_nominal=20000)
                          annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={240,-100})));
  Buildings.Controls.OBC.CDL.Logical.MultiOr
                                        or1(nin=2)
    annotation (Placement(transformation(extent={{-120,-260},{-100,-240}})));
  Buildings.Controls.OBC.CDL.Reals.LessThreshold lesThr(
    t=0.1,
    h=0.025,
    pre_y_start=true)
    annotation (Placement(transformation(extent={{-200,-260},{-180,-240}})));
  HeatTransfer.Sources.PrescribedTemperature preTem
    annotation (Placement(transformation(extent={{-20,-350},{0,-330}})));
  HeatTransfer.Sources.PrescribedTemperature preTem1
    annotation (Placement(transformation(extent={{-20,-380},{0,-360}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con4(k=0.0005)
    annotation (Placement(transformation(extent={{-100,-290},{-80,-270}})));
  Buildings.Controls.OBC.CDL.Reals.Switch swi
    annotation (Placement(transformation(extent={{-60,-300},{-40,-280}})));
  Buildings.Controls.OBC.CDL.Logical.Not not1
    annotation (Placement(transformation(extent={{-200,-300},{-180,-280}})));
  Buildings.Controls.OBC.CDL.Logical.And and2
    annotation (Placement(transformation(extent={{-160,-280},{-140,-260}})));
  Buildings.Controls.OBC.CDL.Logical.And and1
    annotation (Placement(transformation(extent={{-160,-130},{-140,-110}})));
  Buildings.Controls.OBC.CDL.Integers.GreaterThreshold intGreThr
    annotation (Placement(transformation(extent={{-300,-110},{-280,-90}})));
  Buildings.Controls.OBC.CDL.Logical.Not not2
    annotation (Placement(transformation(extent={{-286,-150},{-266,-130}})));
  Buildings.Controls.OBC.CDL.Logical.And and3
    annotation (Placement(transformation(extent={{-248,-150},{-228,-130}})));
  Buildings.Controls.OBC.CDL.Logical.Or or4
    annotation (Placement(transformation(extent={{-220,-130},{-200,-110}})));
equation
  connect(booToRea.y, mul.u2) annotation (Line(points={{-58,-250},{-56,-246},{-42,
          -246}},                color={0,0,127}));
  connect(conPID.y, mul.u1) annotation (Line(points={{162,-160},{172,-160},{172,
          -236},{168,-236},{168,-248},{-8,-248},{-8,-224},{-52,-224},{-52,-234},
          {-42,-234}}, color={0,0,127}));
  connect(mul.y, reaScaRep.u) annotation (Line(points={{-18,-240},{88,-240},{88,
          -186},{128,-186},{128,-170},{132,-170},{132,-146},{178,-146},{178,-160}},
                  color={0,0,127}));
  connect(val.port_a, VHeaWatSec_flow.port_b) annotation (Line(points={{240,-90},
          {240,-80},{214,-80}}, color={0,127,255}));
  connect(val.port_b, pipHeaWat.port_a) annotation (Line(points={{240,-110},{240,
          -120},{140,-120}}, color={0,127,255}));
  connect(con3.y, conPID2.u_s)
    annotation (Line(points={{302,-60},{318,-60}}, color={0,0,127}));
  connect(VHeaWatSec_flow.V_flow, conPID2.u_m) annotation (Line(points={{204,-69},
          {204,-64},{180,-64},{180,-132},{330,-132},{330,-72}}, color={0,0,127}));
  connect(conPID2.y, val.y) annotation (Line(points={{342,-60},{348,-60},{348,-100},
          {252,-100}}, color={0,0,127}));
  connect(or1.y, booToRea.u)
    annotation (Line(points={{-98,-250},{-82,-250}}, color={255,0,255}));
  connect(busPumSecHea.y_actual, tankCharging.yPumSecHeaWat_actual) annotation
    (Line(
      points={{40,-180},{92,-180},{92,-288},{180,-288},{180,-236},{218,-236},{
          218,-170}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(busPumSecHea.y_actual, lesThr.u) annotation (Line(
      points={{40,-180},{0,-180},{0,-216},{-212,-216},{-212,-250},{-202,-250}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  connect(or1.y, busPla.uPriLooDis) annotation (Line(points={{-98,-250},{-92,-250},
          {-92,-232},{-188,-232},{-188,-96},{-212,-96},{-212,-84},{-188,-84},{-188,
          -36},{-176,-36},{-176,-24},{-180,-24},{-180,0}}, color={255,0,255}),
      Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(senTemHeaWatSecRet.T, tankCharging.TSecRet) annotation (Line(points={
          {86,-109},{148,-109},{148,-110},{208,-110},{208,-174},{218,-174}},
        color={0,0,127}));
  connect(preTem.port, tanSim.heaPorTop) annotation (Line(points={{0,-340},{128,
          -340},{128,-332.6},{148,-332.6}}, color={191,0,0}));
  connect(preTem1.port, tanSim.heaPorSid) annotation (Line(points={{0,-370},{0,
          -372},{12,-372},{12,-396},{120,-396},{120,-348},{132,-348},{132,-340},
          {144.4,-340}}, color={191,0,0}));
  connect(busWea.TDryBul, preTem.T) annotation (Line(
      points={{-99.9,180.1},{-258,180.1},{-258,-340},{-22,-340}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(busWea.TDryBul, preTem1.T) annotation (Line(
      points={{-99.9,180.1},{-260,180.1},{-260,-340},{-32,-340},{-32,-370},{-22,
          -370}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(busPla.THeaWatSupSet, tankCharging.TSupSet) annotation (Line(
      points={{-180,0},{-180,32},{192,32},{192,-60},{194,-60},{194,-142},{218,
          -142}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(senTem3.T, tankCharging.TTanMid) annotation (Line(points={{217,-360},
          {240,-360},{240,-190},{214,-190},{214,-146},{218,-146}}, color={0,0,
          127}));
  connect(busPla.y1PlaEnaHea, tankCharging.uPlaEnaHea) annotation (Line(
      points={{-180,0},{20,0},{20,-166},{218,-166}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(tankCharging.yCharging, busPla.uCharging) annotation (Line(points={{
          242,-148},{242,-124},{184,-124},{184,36},{-180,36},{-180,0}}, color={
          255,0,255}), Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(enaLoa.y, res1.uCharging) annotation (Line(points={{-138,140},{-96,
          140},{-96,152},{-78,152},{-78,142}}, color={255,0,255}));
  connect(con.y, res.uCharging) annotation (Line(points={{-198,-170},{-156,-170},
          {-156,-158},{-138,-158}}, color={255,0,255}));
  connect(con4.y, swi.u1) annotation (Line(points={{-78,-280},{-76,-282},{-62,
          -282}}, color={0,0,127}));
  connect(con1.y, swi.u3) annotation (Line(points={{122,-200},{128,-200},{128,
          -306},{-12,-306},{-12,-308},{-62,-308},{-62,-298}}, color={0,0,127}));
  connect(tankCharging.yCharging, swi.u2) annotation (Line(points={{242,-148},{
          280,-148},{280,-420},{-112,-420},{-112,-300},{-72,-300},{-72,-290},{
          -62,-290}}, color={255,0,255}));
  connect(swi.y, conPID.u_m) annotation (Line(points={{-38,-290},{56,-290},{56,
          -172},{150,-172}}, color={0,0,127}));
  connect(tankCharging.yPumHeaPriOve, or1.u[1]) annotation (Line(points={{242,-168},
          {250,-168},{250,-416},{-130,-416},{-130,-251.75},{-122,-251.75}},
        color={255,0,255}));
  connect(and2.y, or1.u[2]) annotation (Line(points={{-138,-270},{-132,-270},{-132,
          -252},{-122,-252},{-122,-248.25}}, color={255,0,255}));
  connect(lesThr.y, and2.u1) annotation (Line(points={{-178,-250},{-172,-250},{-172,
          -270},{-162,-270}}, color={255,0,255}));
  connect(not1.y, and2.u2) annotation (Line(points={{-178,-290},{-176,-290},{-176,
          -278},{-162,-278}}, color={255,0,255}));
  connect(tankCharging.yCharging, not1.u) annotation (Line(points={{242,-148},{280,
          -148},{280,-420},{-214,-420},{-214,-290},{-202,-290}}, color={255,0,255}));
  connect(and1.y, staPumSecHea.u1Pla) annotation (Line(points={{-138,-120},{-124,
          -120},{-124,-142},{-42,-142}}, color={255,0,255}));
  connect(busPla.y1PlaEnaHea, and1.u1) annotation (Line(
      points={{-180,0},{-180,-28},{-192,-28},{-192,-88},{-176,-88},{-176,-120},{
          -162,-120}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-3,6},{-3,6}},
      horizontalAlignment=TextAlignment.Right));
  connect(busAirHan[1].reqPlaHeaWat, intGreThr.u) annotation (Line(
      points={{-40,180},{-12,180},{-12,212},{-312,212},{-312,-100},{-302,-100}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-3,6},{-3,6}},
      horizontalAlignment=TextAlignment.Right));
  connect(and1.y, res.u1Ena) annotation (Line(points={{-138,-120},{-124,-120},{
          -124,-146},{-146,-146},{-146,-170},{-142,-170}}, color={255,0,255}));
  connect(or4.y, and1.u2) annotation (Line(points={{-198,-120},{-184,-120},{
          -184,-128},{-162,-128}}, color={255,0,255}));
  connect(intGreThr.y, or4.u1) annotation (Line(points={{-278,-100},{-236,-100},
          {-236,-120},{-222,-120}}, color={255,0,255}));
  connect(intGreThr.y, not2.u) annotation (Line(points={{-278,-100},{-272,-100},
          {-272,-124},{-296,-124},{-296,-140},{-288,-140}}, color={255,0,255}));
  connect(not2.y, and3.u1)
    annotation (Line(points={{-264,-140},{-250,-140}}, color={255,0,255}));
  connect(not1.y, and3.u2) annotation (Line(points={{-178,-290},{-172,-290},{
          -172,-288},{-176,-288},{-176,-268},{-252,-268},{-252,-160},{-256,-160},
          {-256,-148},{-250,-148}}, color={255,0,255}));
  connect(and3.y, or4.u2) annotation (Line(points={{-226,-140},{-222,-140},{
          -222,-128}}, color={255,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end HybridAirToWater_wThermalStorage_102226;
