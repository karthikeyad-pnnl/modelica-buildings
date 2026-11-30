within Buildings.Templates.Plants.Experimental.Validation;
model HybridAirToWater_wThermalStorage_101926
  extends Buildings.Templates.Plants.Experimental.Validation.HybridAirToWater_wThermalStorage (
                                                                                              break
      primaryWarmup,
      redeclare BestInClass.ExperimentsFY26Q4.Controls.TankCharging_improved_102126 tankCharging,
    break or2,
    break connect(senVolFlo.V_flow, tankCharging.VTan_flow),
    break connect(conPID.y, reaScaRep.u),
    res(res_init=1));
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
  Buildings.Controls.OBC.CDL.Logical.Or or1
    annotation (Placement(transformation(extent={{-120,-260},{-100,-240}})));
  Buildings.Controls.OBC.CDL.Reals.LessThreshold lesThr(
    t=0.1,
    h=0.025,
    pre_y_start=true)
    annotation (Placement(transformation(extent={{-160,-260},{-140,-240}})));
equation
  connect(busPla.y1PlaEnaHea, staPumSecHea.u1Pla) annotation (Line(
      points={{-180,0},{-180,-28},{-192,-28},{-192,-88},{-176,-88},{-176,-142},
          {-42,-142}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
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
  connect(tankCharging.yPumHeaPriOve, or1.u2) annotation (Line(points={{242,-168},
          {256,-168},{256,-412},{-130,-412},{-130,-258},{-122,-258}}, color={255,
          0,255}));
  connect(lesThr.y, or1.u1)
    annotation (Line(points={{-138,-250},{-122,-250}}, color={255,0,255}));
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
      points={{40,-180},{0,-180},{0,-216},{-172,-216},{-172,-250},{-162,-250}},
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
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end HybridAirToWater_wThermalStorage_101926;
