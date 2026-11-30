within Buildings.Templates.Plants.Experimental.Validation;
model HybridAirToWater_wThermalStorage_debugging
  extends Buildings.Templates.Plants.Experimental.Validation.HybridAirToWater_wThermalStorage(
                                                                                              break
      primaryWarmup,
      redeclare BestInClass.ExperimentsFY26Q4.Controls.TankCharging_improved tankCharging,
    break or2,
    break connect(ctlDpSecHea.y, busPumSecHea.y),
    break connect(senVolFlo.V_flow, tankCharging.VTan_flow),
    break connect(conPID.y, reaScaRep.u),
    break connect(tankCharging.yValTan, gai.u),
    break connect(tankCharging.yValTan, val1.y),
    break connect(tankCharging.nReqResHea, busPla.tankReqRes),
    break connect(tankCharging.nReqPlaHea, busPla.tankReq),
    break connect(reaScaRep.y, busPla.pumHeaWatPri.y),
    break connect(pla.port_bHeaWat, senTemHeaWatPriSup.port_a),
    break connect(pla.port_aHeaWat, senTemHeaWatPriRet.port_a),
    break connect(junHWBypSup.port_2, pumHeaWatSecInl.port_a),
    break connect(pumHeaWatSecOut.port_b, senTemHeaWatSecSup.port_a));
  Buildings.Controls.OBC.CDL.Reals.Multiply mul
    annotation (Placement(transformation(extent={{-40,-250},{-20,-230}})));
  Buildings.Controls.OBC.CDL.Conversions.BooleanToReal booToRea(realTrue=0,
      realFalse=1)
    annotation (Placement(transformation(extent={{-100,-260},{-80,-240}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Pulse pul(
    amplitude=0.95,
    period=1200,
    offset=0.025)
    annotation (Placement(transformation(extent={{-100,-330},{-80,-310}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Pulse pul1(
    amplitude=0.9,
    period=2400,
    offset=0.1)
    annotation (Placement(transformation(extent={{-180,-296},{-160,-276}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Pulse pul2(
    amplitude=0.7,
    period=4800,
    offset=0.3)
    annotation (Placement(transformation(extent={{-180,-250},{-160,-230}})));
  Buildings.Controls.OBC.CDL.Integers.Sources.Constant conInt(k=4)
    annotation (Placement(transformation(extent={{-232,-120},{-212,-100}})));
  Buildings.Controls.OBC.CDL.Integers.Sources.Constant conInt1(k=7)
    annotation (Placement(transformation(extent={{-232,-150},{-212,-130}})));
  Buildings.Controls.OBC.CDL.Logical.Sources.Constant con3(k=true)
    annotation (Placement(transformation(extent={{-220,-220},{-200,-200}})));
  Fluid.Sources.MassFlowSource_T boundary(
    redeclare package Medium = Medium,
    use_m_flow_in=true,
    T=323.15,
    nPorts=1)
    annotation (Placement(transformation(extent={{-120,-90},{-100,-70}})));
  Fluid.Sources.Boundary_pT bou(redeclare package Medium = Medium, nPorts=1)
    annotation (Placement(transformation(extent={{-120,-130},{-100,-110}})));
  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter gai1(k=pla.mHeaWat_flow_nominal)
    annotation (Placement(transformation(extent={{-140,-250},{-120,-230}})));
  Fluid.Movers.Preconfigured.FlowControlled_m_flow mov(
    redeclare package Medium = Medium,
    m_flow_nominal=pla.mHeaWat_flow_nominal/1.4,
    dp_nominal=120000)
    annotation (Placement(transformation(extent={{26,-62},{46,-42}})));
  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter gai2(k=pla.mHeaWat_flow_nominal
        /1.4)
    annotation (Placement(transformation(extent={{-140,-296},{-120,-276}})));
  Fluid.Sources.Boundary_pT bou1(redeclare package Medium = Medium, nPorts=1)
    annotation (Placement(transformation(extent={{-34,-98},{-14,-78}})));
  Fluid.Sources.Boundary_pT bou2(redeclare package Medium = Medium, nPorts=1)
    annotation (Placement(transformation(extent={{-20,-120},{0,-100}})));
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
  connect(booToRea.y, mul.u2) annotation (Line(points={{-78,-250},{-52,-250},{
          -52,-246},{-42,-246}}, color={0,0,127}));
  connect(tankCharging.yPumHeaPriOve, booToRea.u) annotation (Line(points={{242,
          -168},{248,-168},{248,-368},{-112,-368},{-112,-250},{-102,-250}},
        color={255,0,255}));
  connect(conPID.y, mul.u1) annotation (Line(points={{162,-160},{172,-160},{172,
          -250},{-8,-250},{-8,-224},{-52,-224},{-52,-234},{-42,-234}},
                       color={0,0,127}));
  connect(val1.y, gai.u) annotation (Line(points={{138,-308},{52,-308},{52,-326},
          {58,-326}}, color={0,0,127}));
  connect(pul.y, gai.u) annotation (Line(points={{-78,-320},{52,-320},{52,-326},
          {58,-326}}, color={0,0,127}));
  connect(boundary.ports[1], senTemHeaWatPriSup.port_a)
    annotation (Line(points={{-100,-80},{-84,-80}}, color={0,127,255}));
  connect(senTemHeaWatPriRet.port_a, bou.ports[1])
    annotation (Line(points={{-82,-120},{-100,-120}}, color={0,127,255}));
  connect(gai1.y, boundary.m_flow_in) annotation (Line(points={{-118,-240},{-112,
          -240},{-112,-140},{-128,-140},{-128,-72},{-122,-72}}, color={0,0,127}));
  connect(mov.port_b, senTemHeaWatSecSup.port_a)
    annotation (Line(points={{46,-52},{74,-52},{74,-80}},
                                                 color={0,127,255}));
  connect(junHWBypSup.port_2, mov.port_a) annotation (Line(points={{160,-180},{
          168,-180},{168,-144},{108,-144},{108,-140},{22,-140},{22,-52},{26,-52}},
                                                         color={0,127,255}));
  connect(pul1.y, gai2.u)
    annotation (Line(points={{-158,-286},{-142,-286}}, color={0,0,127}));
  connect(gai2.y, mov.m_flow_in) annotation (Line(points={{-118,-286},{-60,-286},
          {-60,-212},{12,-212},{12,-108},{68,-108},{68,-72},{56,-72},{56,-68},{
          36,-68},{36,-40}},         color={0,0,127}));
  connect(mul.y, reaScaRep.u) annotation (Line(points={{-18,-240},{4,-240},{4,-248},
          {176,-248},{176,-160},{178,-160}}, color={0,0,127}));
  connect(bou1.ports[1], pumHeaWatSecInl.port_a) annotation (Line(points={{-14,
          -88},{-12,-88},{-12,-80},{-8,-80}}, color={0,127,255}));
  connect(pumHeaWatSecOut.port_b, bou2.ports[1]) annotation (Line(points={{66,
          -80},{72,-80},{72,-100},{8,-100},{8,-110},{0,-110}}, color={0,127,255}));
  connect(TDum.y, gai1.u) annotation (Line(points={{-212,10},{-212,28},{-240,28},
          {-240,-188},{-184,-188},{-184,-224},{-152,-224},{-152,-240},{-142,
          -240}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end HybridAirToWater_wThermalStorage_debugging;
