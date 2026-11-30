within Buildings.Templates.Plants.Experimental.Validation;
model TankCharging_small
  Fluid.Storage.Stratified           tanSim(
    redeclare package Medium = Buildings.Media.Water "Water",
    VTan=VTan,
    hTan=hTan,
    dIns=0.3,
    nSeg=20,
    T_start=323.15,
    TFlu_start={tanSim.T_start + ((i - 1)/(tanSim.nSeg - 1))*(273.15 + 40 -
        tanSim.T_start) for i in 1:tanSim.nSeg},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{-10,-16},{-30,4}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc(
    VTan=VTan,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{46,-16},{66,4}})));
  Fluid.Sensors.Temperature senTemTop(redeclare package Medium =
        Buildings.Media.Water "Water")
    annotation (Placement(transformation(extent={{2,8},{22,28}})));
  Fluid.Sensors.Temperature senTemMid(redeclare package Medium =
        Buildings.Media.Water "Water")
    annotation (Placement(transformation(extent={{2,-22},{22,-2}})));
  Fluid.Sensors.Temperature senTemBot(redeclare package Medium =
        Buildings.Media.Water "Water")
    annotation (Placement(transformation(extent={{2,-52},{22,-32}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con(k=273.15 + 50)
    annotation (Placement(transformation(extent={{-2,44},{18,64}})));
  Fluid.Sources.MassFlowSource_T boundary(
    redeclare package Medium = Buildings.Media.Water "Water",
    m_flow=0.5,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{-58,34},{-38,54}})));
  Fluid.Sources.Boundary_pT bou(redeclare package Medium =
        Buildings.Media.Water "Water", nPorts=1)
    annotation (Placement(transformation(extent={{-56,-46},{-36,-26}})));
  Fluid.Storage.Stratified           tanSim1(
    redeclare package Medium = Media.Water "Water",
    VTan=VTan,
    hTan=hTan,
    dIns=0.3,
    nSeg=20,
    T_start=328.15,
    m_flow_nominal=0.6,
    TFlu_start={tanSim1.T_start + ((i - 1)/(tanSim1.nSeg - 1))*(273.15 + 47.5
         - tanSim1.T_start) for i in 1:tanSim1.nSeg})
            "Tank"
    annotation (Placement(transformation(extent={{94,-130},{74,-110}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc1(
    VTan=VTan,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{150,-130},{170,-110}})));
  Fluid.Sensors.Temperature senTemTop1(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{106,-106},{126,-86}})));
  Fluid.Sensors.Temperature senTemMid1(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{106,-136},{126,-116}})));
  Fluid.Sensors.Temperature senTemBot1(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{106,-166},{126,-146}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con1(k=273.15 + 50)
    annotation (Placement(transformation(extent={{102,-70},{122,-50}})));
  Fluid.Sources.MassFlowSource_T boundary1(
    redeclare package Medium = Media.Water "Water",
    m_flow=0.5,
    use_T_in=true,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{48,-164},{68,-144}})));
  Fluid.Sources.Boundary_pT bou1(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{52,-94},{72,-74}})));
  Fluid.Sensors.TemperatureTwoPort senTem(redeclare package Medium =
        Buildings.Media.Water "Water", m_flow_nominal=0.6) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={84,-96})));
  Buildings.Controls.OBC.CDL.Reals.AddParameter addPar(p=-10)
    annotation (Placement(transformation(extent={{40,-110},{20,-90}})));
  Buildings.Controls.OBC.CDL.Reals.Max max1
    annotation (Placement(transformation(extent={{0,-110},{-20,-90}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con2(k=273.15 + 40)
    annotation (Placement(transformation(extent={{40,-140},{20,-120}})));
  Fluid.Storage.Stratified           tanSim6(
    redeclare package Medium = Media.Water "Water",
    VTan=VTan,
    hTan=hTan,
    dIns=0.3,
    nSeg=20,
    T_start=313.15,
    TFlu_start={tanSim6.T_start + ((i - 1)/(tanSim6.nSeg - 1))*(tanSim6.T_start
         - tanSim6.T_start) for i in 1:tanSim6.nSeg},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{-126,92},{-146,112}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc6(
    VTan=VTan,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{-70,92},{-50,112}})));
  Fluid.Sensors.Temperature senTemTop6(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{-114,116},{-94,136}})));
  Fluid.Sensors.Temperature senTemMid6(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{-114,86},{-94,106}})));
  Fluid.Sensors.Temperature senTemBot6(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{-114,56},{-94,76}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con7(k=273.15 + 50)
    annotation (Placement(transformation(extent={{-118,152},{-98,172}})));
  Fluid.Sources.MassFlowSource_T boundary6(
    redeclare package Medium = Media.Water "Water",
    m_flow=0.5,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{-174,142},{-154,162}})));
  Fluid.Sources.Boundary_pT bou6(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{-172,62},{-152,82}})));
  parameter Modelica.Units.SI.Volume VTan=13 "Tank volume";
  parameter Modelica.Units.SI.Length hTan=4.15
    "Height of tank (without insulation)";
equation
  connect(senTemTop.port, tanSim.fluPorVol[2]) annotation (Line(points={{12,8},{
          12,2},{-4,2},{-4,-7.7},{-15,-7.7}},  color={0,127,255}));
  connect(senTemMid.port, tanSim.fluPorVol[10]) annotation (Line(points={{12,-22},
          {12,-26},{-6,-26},{-6,-8},{-15,-8},{-15,-6.1}},  color={0,127,255}));
  connect(senTemBot.T, tanSoc.TTan[1]) annotation (Line(points={{19,-42},{34,
          -42},{34,-10.6667},{44,-10.6667}},
                                        color={0,0,127}));
  connect(senTemMid.T, tanSoc.TTan[2]) annotation (Line(points={{19,-12},{34,
          -12},{34,-10},{44,-10}},
                            color={0,0,127}));
  connect(senTemTop.T, tanSoc.TTan[3]) annotation (Line(points={{19,18},{34,18},
          {34,-9.33333},{44,-9.33333}}, color={0,0,127}));
  connect(con.y, tanSoc.TSupSet) annotation (Line(points={{20,54},{38,54},{38,6},
          {36,6},{36,-2},{44,-2}},color={0,0,127}));
  connect(boundary.ports[1], tanSim.port_a)
    annotation (Line(points={{-38,44},{-20,44},{-20,4}},  color={0,127,255}));
  connect(bou.ports[1], tanSim.port_b) annotation (Line(points={{-36,-36},{-20,
          -36},{-20,-16}},
                      color={0,127,255}));
  connect(senTemTop1.port, tanSim1.fluPorVol[2]) annotation (Line(points={{116,
          -106},{116,-112},{100,-112},{100,-121.7},{89,-121.7}},
                                                        color={0,127,255}));
  connect(senTemMid1.port, tanSim1.fluPorVol[10]) annotation (Line(points={{116,
          -136},{116,-140},{98,-140},{98,-122},{89,-122},{89,-120.1}},
                                                                color={0,127,255}));
  connect(senTemBot1.T, tanSoc1.TTan[1]) annotation (Line(points={{123,-156},{
          138,-156},{138,-124.667},{148,-124.667}},
                                                color={0,0,127}));
  connect(senTemMid1.T, tanSoc1.TTan[2]) annotation (Line(points={{123,-126},{
          138,-126},{138,-124},{148,-124}},
                                        color={0,0,127}));
  connect(senTemTop1.T, tanSoc1.TTan[3]) annotation (Line(points={{123,-96},{
          138,-96},{138,-123.333},{148,-123.333}},
                                               color={0,0,127}));
  connect(con1.y, tanSoc1.TSupSet) annotation (Line(points={{124,-60},{142,-60},
          {142,-108},{140,-108},{140,-116},{148,-116}},
                                                      color={0,0,127}));
  connect(boundary1.ports[1], tanSim1.port_b) annotation (Line(points={{68,-154},
          {84,-154},{84,-130}}, color={0,127,255}));
  connect(bou1.ports[1], senTem.port_b)
    annotation (Line(points={{72,-84},{84,-84},{84,-86}}, color={0,127,255}));
  connect(senTem.port_a, tanSim1.port_a)
    annotation (Line(points={{84,-106},{84,-110}},color={0,127,255}));
  connect(senTem.T, addPar.u) annotation (Line(points={{73,-96},{70,-96},{70,
          -100},{42,-100}},
                     color={0,0,127}));
  connect(addPar.y, max1.u1) annotation (Line(points={{18,-100},{10,-100},{10,
          -94},{2,-94}},
                      color={0,0,127}));
  connect(con2.y, max1.u2) annotation (Line(points={{18,-130},{2,-130},{2,-106}},
        color={0,0,127}));
  connect(max1.y, boundary1.T_in) annotation (Line(points={{-22,-100},{-30,-100},
          {-30,-150},{46,-150}},color={0,0,127}));
  connect(senTemBot.port, tanSim.fluPorVol[18]) annotation (Line(points={{12,-52},
          {12,-60},{-10,-60},{-10,-4.5},{-15,-4.5}},                color={0,127,
          255}));
  connect(senTemBot1.port, tanSim1.fluPorVol[18]) annotation (Line(points={{116,
          -166},{116,-172},{100,-172},{100,-134},{98,-134},{98,-122},{89,-122},
          {89,-118.5}},
        color={0,127,255}));
  connect(senTemTop6.port, tanSim6.fluPorVol[2]) annotation (Line(points={{-104,
          116},{-104,110},{-120,110},{-120,100.3},{-131,100.3}}, color={0,127,
          255}));
  connect(senTemMid6.port, tanSim6.fluPorVol[10]) annotation (Line(points={{
          -104,86},{-104,82},{-122,82},{-122,100},{-131,100},{-131,101.9}},
        color={0,127,255}));
  connect(senTemBot6.T, tanSoc6.TTan[1]) annotation (Line(points={{-97,66},{-82,
          66},{-82,97.3333},{-72,97.3333}}, color={0,0,127}));
  connect(senTemMid6.T, tanSoc6.TTan[2]) annotation (Line(points={{-97,96},{-82,
          96},{-82,98},{-72,98}}, color={0,0,127}));
  connect(senTemTop6.T, tanSoc6.TTan[3]) annotation (Line(points={{-97,126},{
          -82,126},{-82,98.6667},{-72,98.6667}}, color={0,0,127}));
  connect(con7.y, tanSoc6.TSupSet) annotation (Line(points={{-96,162},{-78,162},
          {-78,114},{-80,114},{-80,106},{-72,106}}, color={0,0,127}));
  connect(boundary6.ports[1], tanSim6.port_a) annotation (Line(points={{-154,
          152},{-136,152},{-136,112}}, color={0,127,255}));
  connect(bou6.ports[1], tanSim6.port_b) annotation (Line(points={{-152,72},{
          -136,72},{-136,92}}, color={0,127,255}));
  connect(senTemBot6.port, tanSim6.fluPorVol[18]) annotation (Line(points={{
          -104,56},{-104,48},{-126,48},{-126,103.5},{-131,103.5}}, color={0,127,
          255}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,-180},{180,
            180}})),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-180,-180},{
            180,180}})),
    experiment(
      StopTime=86400,
      Tolerance=1e-05,
      __Dymola_Algorithm="Cvode"));
end TankCharging_small;
