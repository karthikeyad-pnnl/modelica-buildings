within Buildings.Templates.Plants.Experimental.Validation;
model TankCharging_demo
  Fluid.Storage.Stratified           tanSim(
    redeclare package Medium = Buildings.Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=323.15,
    TFlu_start={tanSim.T_start + ((i - 1)/(tanSim.nSeg - 1))*(273.15 + 40 -
        tanSim.T_start) for i in 1:tanSim.nSeg},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{-18,-10},{-38,10}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{38,-10},{58,10}})));
  Fluid.Sensors.Temperature senTemTop(redeclare package Medium =
        Buildings.Media.Water "Water")
    annotation (Placement(transformation(extent={{-6,14},{14,34}})));
  Fluid.Sensors.Temperature senTemMid(redeclare package Medium =
        Buildings.Media.Water "Water")
    annotation (Placement(transformation(extent={{-6,-16},{14,4}})));
  Fluid.Sensors.Temperature senTemBot(redeclare package Medium =
        Buildings.Media.Water "Water")
    annotation (Placement(transformation(extent={{-6,-46},{14,-26}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con(k=273.15 + 50)
    annotation (Placement(transformation(extent={{-10,50},{10,70}})));
  Fluid.Sources.MassFlowSource_T boundary(
    redeclare package Medium = Buildings.Media.Water "Water",
    m_flow=0.5,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{-66,40},{-46,60}})));
  Fluid.Sources.Boundary_pT bou(redeclare package Medium =
        Buildings.Media.Water "Water", nPorts=1)
    annotation (Placement(transformation(extent={{-64,-40},{-44,-20}})));
  Fluid.Storage.Stratified           tanSim1(
    redeclare package Medium = Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=328.15,
    m_flow_nominal=0.6,
    TFlu_start={tanSim1.T_start + ((i - 1)/(tanSim1.nSeg - 1))*(273.15 + 47.5
         - tanSim1.T_start) for i in 1:tanSim1.nSeg})
            "Tank"
    annotation (Placement(transformation(extent={{232,-28},{212,-8}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc1(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{288,-28},{308,-8}})));
  Fluid.Sensors.Temperature senTemTop1(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{244,-4},{264,16}})));
  Fluid.Sensors.Temperature senTemMid1(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{244,-34},{264,-14}})));
  Fluid.Sensors.Temperature senTemBot1(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{244,-64},{264,-44}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con1(k=273.15 + 50)
    annotation (Placement(transformation(extent={{240,32},{260,52}})));
  Fluid.Sources.MassFlowSource_T boundary1(
    redeclare package Medium = Media.Water "Water",
    m_flow=0.5,
    use_T_in=true,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{186,-62},{206,-42}})));
  Fluid.Sources.Boundary_pT bou1(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{190,8},{210,28}})));
  Fluid.Sensors.TemperatureTwoPort senTem(redeclare package Medium =
        Buildings.Media.Water "Water", m_flow_nominal=0.6) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={222,6})));
  Buildings.Controls.OBC.CDL.Reals.AddParameter addPar(p=-10)
    annotation (Placement(transformation(extent={{178,-8},{158,12}})));
  Buildings.Controls.OBC.CDL.Reals.Max max1
    annotation (Placement(transformation(extent={{138,-8},{118,12}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con2(k=273.15 + 40)
    annotation (Placement(transformation(extent={{178,-38},{158,-18}})));
  Fluid.Storage.Stratified           tanSim2(
    redeclare package Medium = Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=313.15,
    TFlu_start={325.15,324.6,323.85,322.98,322.02,320.99,319.91,318.86,317.88,317.02,
        316.33,315.83,315.51,315.35,315.3,315.28,315.17,314.65,312.56,306.45},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{12,-240},{-8,-220}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc2(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{68,-240},{88,-220}})));
  Fluid.Sensors.Temperature senTemTop2(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{24,-216},{44,-196}})));
  Fluid.Sensors.Temperature senTemMid2(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{24,-246},{44,-226}})));
  Fluid.Sensors.Temperature senTemBot2(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{24,-276},{44,-256}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con3(k=273.15 + 50)
    annotation (Placement(transformation(extent={{20,-180},{40,-160}})));
  Fluid.Sources.MassFlowSource_T boundary2(
    redeclare package Medium = Media.Water "Water",
    use_m_flow_in=true,
    m_flow=0.5,
    use_T_in=true,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{-40,-190},{-20,-170}})));
  Fluid.Sources.Boundary_pT bou2(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{-34,-270},{-14,-250}})));
  Fluid.Storage.Stratified           tanSim3(
    redeclare package Medium = Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=313.15,
    TFlu_start={325.16,324.48,323.69,322.85,321.96,321.04,320.11,319.17,318.26,317.41,
        316.66,316.06,315.66,315.47,315.41,315.37,315.25,314.98,314.61,314.24},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{32,-370},{12,-350}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc3(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{88,-370},{108,-350}})));
  Fluid.Sensors.Temperature senTemTop3(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{44,-346},{64,-326}})));
  Fluid.Sensors.Temperature senTemMid3(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{44,-376},{64,-356}})));
  Fluid.Sensors.Temperature senTemBot3(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{44,-406},{64,-386}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con4(k=273.15 + 50)
    annotation (Placement(transformation(extent={{40,-310},{60,-290}})));
  Fluid.Sources.MassFlowSource_T boundary3(
    redeclare package Medium = Media.Water "Water",
    use_m_flow_in=true,
    m_flow=0.5,
    use_T_in=true,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{-16,-320},{4,-300}})));
  Fluid.Sources.Boundary_pT bou3(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{-14,-400},{6,-380}})));
  Fluid.Storage.Stratified           tanSim4(
    redeclare package Medium = Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=313.15,
    TFlu_start={325.15,324.6,323.85,322.98,322.02,320.99,319.91,318.86,317.88,317.02,
        316.33,315.83,315.51,315.35,315.3,315.28,315.17,314.65,312.56,306.45},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{196,-236},{176,-216}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc4(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{252,-236},{272,-216}})));
  Fluid.Sensors.Temperature senTemTop4(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{208,-212},{228,-192}})));
  Fluid.Sensors.Temperature senTemMid4(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{208,-242},{228,-222}})));
  Fluid.Sensors.Temperature senTemBot4(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{208,-272},{228,-252}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con5(k=273.15 + 50)
    annotation (Placement(transformation(extent={{204,-176},{224,-156}})));
  Fluid.Sources.MassFlowSource_T boundary4(
    redeclare package Medium = Media.Water "Water",
    use_m_flow_in=true,
    m_flow=1,
    use_T_in=true,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{148,-186},{168,-166}})));
  Fluid.Sources.Boundary_pT bou4(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{150,-266},{170,-246}})));
  Fluid.Storage.Stratified           tanSim5(
    redeclare package Medium = Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=313.15,
    TFlu_start={325.16,324.48,323.69,322.85,321.96,321.04,320.11,319.17,318.26,317.41,
        316.66,316.06,315.66,315.47,315.41,315.37,315.25,314.98,314.61,314.24},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{216,-366},{196,-346}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc5(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{272,-366},{292,-346}})));
  Fluid.Sensors.Temperature senTemTop5(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{228,-342},{248,-322}})));
  Fluid.Sensors.Temperature senTemMid5(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{228,-372},{248,-352}})));
  Fluid.Sensors.Temperature senTemBot5(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{228,-402},{248,-382}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con6(k=273.15 + 50)
    annotation (Placement(transformation(extent={{224,-306},{244,-286}})));
  Fluid.Sources.MassFlowSource_T boundary5(
    redeclare package Medium = Media.Water "Water",
    use_m_flow_in=true,
    m_flow=1,
    use_T_in=true,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{168,-316},{188,-296}})));
  Fluid.Sources.Boundary_pT bou5(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{170,-396},{190,-376}})));
  Modelica.Blocks.Sources.CombiTimeTable hpSta(
    table=[0,24.96,0.133; 1,26.37,0.240; 2,31.84,0.368; 3,41.37,0.516;
           4,45.86,0.624; 5,45.00,0.637; 7,46.50,0.637; 9,48.47,0.637;
           12,49.44,0.637; 15,50.05,0.637; 16,50.22,1.087; 17,47.11,1.111;
           18,49.52,1.121; 19,51.84,1.130; 20,52.48,1.139; 24,53.07,1.174;
           27,53.85,1.130; 29,54.72,1.079; 31,54.99,1.012; 32,54.97,1.017;
           33,50.39,0.972; 34,51.87,0.919; 35,53.62,0.874; 37,54.75,0.798;
           40,54.98,0.696; 50,55.00,0.705],
    timeScale=60,
    offset={273.15,0},
    extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint)
    "Day-4 plant charge start: col 2 = tank inlet temperature (degC), col 3 = mass flow (kg/s)"
    annotation (Placement(transformation(extent={{-92,-190},{-72,-170}})));
  Fluid.Storage.Stratified           tanSim6(
    redeclare package Medium = Media.Water "Water",
    VTan=20,
    hTan=4.79,
    dIns=0.3,
    nSeg=20,
    T_start=313.15,
    TFlu_start={tanSim6.T_start + ((i - 1)/(tanSim6.nSeg - 1))*(tanSim6.T_start
         - tanSim6.T_start) for i in 1:tanSim6.nSeg},
    m_flow_nominal=0.6)
            "Tank"
    annotation (Placement(transformation(extent={{-216,-22},{-236,-2}})));
  BestInClass.ExperimentsFY26Q4.Controls.SOCEstimation
                tanSoc6(
    VTan=20,
    TLow=313.15,
    THig=328.15,
    TRet=313.15,
    EEna=0.1*tanSoc.VTan*1000*4200*15,
    ERes=0.2*tanSoc.EEna)
    annotation (Placement(transformation(extent={{-160,-22},{-140,-2}})));
  Fluid.Sensors.Temperature senTemTop6(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{-204,2},{-184,22}})));
  Fluid.Sensors.Temperature senTemMid6(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{-204,-28},{-184,-8}})));
  Fluid.Sensors.Temperature senTemBot6(redeclare package Medium = Media.Water
      "Water")
    annotation (Placement(transformation(extent={{-204,-58},{-184,-38}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con7(k=273.15 + 50)
    annotation (Placement(transformation(extent={{-208,38},{-188,58}})));
  Fluid.Sources.MassFlowSource_T boundary6(
    redeclare package Medium = Media.Water "Water",
    m_flow=0.5,
    T=328.15,
    nPorts=1) annotation (Placement(transformation(extent={{-264,28},{-244,48}})));
  Fluid.Sources.Boundary_pT bou6(redeclare package Medium = Media.Water "Water",
      nPorts=1)
    annotation (Placement(transformation(extent={{-262,-52},{-242,-32}})));
equation
  connect(senTemTop.port, tanSim.fluPorVol[2]) annotation (Line(points={{4,14},{
          4,8},{-12,8},{-12,-1.7},{-23,-1.7}}, color={0,127,255}));
  connect(senTemMid.port, tanSim.fluPorVol[10]) annotation (Line(points={{4,-16},
          {4,-20},{-14,-20},{-14,-2},{-23,-2},{-23,-0.1}}, color={0,127,255}));
  connect(senTemBot.T, tanSoc.TTan[1]) annotation (Line(points={{11,-36},{26,-36},
          {26,-4.66667},{36,-4.66667}}, color={0,0,127}));
  connect(senTemMid.T, tanSoc.TTan[2]) annotation (Line(points={{11,-6},{26,-6},
          {26,-4},{36,-4}}, color={0,0,127}));
  connect(senTemTop.T, tanSoc.TTan[3]) annotation (Line(points={{11,24},{26,24},
          {26,-3.33333},{36,-3.33333}}, color={0,0,127}));
  connect(con.y, tanSoc.TSupSet) annotation (Line(points={{12,60},{30,60},{30,12},
          {28,12},{28,4},{36,4}}, color={0,0,127}));
  connect(boundary.ports[1], tanSim.port_a)
    annotation (Line(points={{-46,50},{-28,50},{-28,10}}, color={0,127,255}));
  connect(bou.ports[1], tanSim.port_b) annotation (Line(points={{-44,-30},{-28,-30},
          {-28,-10}}, color={0,127,255}));
  connect(senTemTop1.port, tanSim1.fluPorVol[2]) annotation (Line(points={{254,-4},
          {254,-10},{238,-10},{238,-19.7},{227,-19.7}}, color={0,127,255}));
  connect(senTemMid1.port, tanSim1.fluPorVol[10]) annotation (Line(points={{254,-34},
          {254,-38},{236,-38},{236,-20},{227,-20},{227,-18.1}}, color={0,127,255}));
  connect(senTemBot1.T, tanSoc1.TTan[1]) annotation (Line(points={{261,-54},{
          276,-54},{276,-22.6667},{286,-22.6667}},
                                                color={0,0,127}));
  connect(senTemMid1.T, tanSoc1.TTan[2]) annotation (Line(points={{261,-24},{
          276,-24},{276,-22},{286,-22}},color={0,0,127}));
  connect(senTemTop1.T, tanSoc1.TTan[3]) annotation (Line(points={{261,6},{276,
          6},{276,-21.3333},{286,-21.3333}},   color={0,0,127}));
  connect(con1.y, tanSoc1.TSupSet) annotation (Line(points={{262,42},{280,42},{
          280,-6},{278,-6},{278,-14},{286,-14}},      color={0,0,127}));
  connect(boundary1.ports[1], tanSim1.port_b) annotation (Line(points={{206,-52},
          {222,-52},{222,-28}}, color={0,127,255}));
  connect(bou1.ports[1], senTem.port_b)
    annotation (Line(points={{210,18},{222,18},{222,16}}, color={0,127,255}));
  connect(senTem.port_a, tanSim1.port_a)
    annotation (Line(points={{222,-4},{222,-8}},  color={0,127,255}));
  connect(senTem.T, addPar.u) annotation (Line(points={{211,6},{208,6},{208,2},
          {180,2}},  color={0,0,127}));
  connect(addPar.y, max1.u1) annotation (Line(points={{156,2},{148,2},{148,8},{
          140,8}},    color={0,0,127}));
  connect(con2.y, max1.u2) annotation (Line(points={{156,-28},{140,-28},{140,-4}},
        color={0,0,127}));
  connect(max1.y, boundary1.T_in) annotation (Line(points={{116,2},{108,2},{108,
          -48},{184,-48}},      color={0,0,127}));
  connect(senTemTop2.port, tanSim2.fluPorVol[2]) annotation (Line(points={{34,-216},
          {34,-222},{18,-222},{18,-231.7},{7,-231.7}}, color={0,127,255}));
  connect(senTemMid2.port, tanSim2.fluPorVol[10]) annotation (Line(points={{34,-246},
          {34,-250},{16,-250},{16,-232},{7,-232},{7,-230.1}}, color={0,127,255}));
  connect(senTemBot2.T, tanSoc2.TTan[1]) annotation (Line(points={{41,-266},{56,
          -266},{56,-234.667},{66,-234.667}}, color={0,0,127}));
  connect(senTemMid2.T, tanSoc2.TTan[2]) annotation (Line(points={{41,-236},{56,
          -236},{56,-234},{66,-234}}, color={0,0,127}));
  connect(senTemTop2.T, tanSoc2.TTan[3]) annotation (Line(points={{41,-206},{56,
          -206},{56,-233.333},{66,-233.333}}, color={0,0,127}));
  connect(con3.y, tanSoc2.TSupSet) annotation (Line(points={{42,-170},{60,-170},
          {60,-218},{58,-218},{58,-226},{66,-226}}, color={0,0,127}));
  connect(boundary2.ports[1], tanSim2.port_a) annotation (Line(points={{-20,-180},
          {2,-180},{2,-220}}, color={0,127,255}));
  connect(bou2.ports[1], tanSim2.port_b) annotation (Line(points={{-14,-260},{2,
          -260},{2,-240}}, color={0,127,255}));
  connect(senTemTop3.port, tanSim3.fluPorVol[2]) annotation (Line(points={{54,-346},
          {54,-352},{38,-352},{38,-361.7},{27,-361.7}}, color={0,127,255}));
  connect(senTemMid3.port, tanSim3.fluPorVol[10]) annotation (Line(points={{54,-376},
          {54,-380},{36,-380},{36,-362},{27,-362},{27,-360.1}}, color={0,127,255}));
  connect(senTemBot3.T, tanSoc3.TTan[1]) annotation (Line(points={{61,-396},{76,
          -396},{76,-364.667},{86,-364.667}}, color={0,0,127}));
  connect(senTemMid3.T, tanSoc3.TTan[2]) annotation (Line(points={{61,-366},{76,
          -366},{76,-364},{86,-364}}, color={0,0,127}));
  connect(senTemTop3.T, tanSoc3.TTan[3]) annotation (Line(points={{61,-336},{76,
          -336},{76,-363.333},{86,-363.333}}, color={0,0,127}));
  connect(con4.y, tanSoc3.TSupSet) annotation (Line(points={{62,-300},{80,-300},
          {80,-348},{78,-348},{78,-356},{86,-356}}, color={0,0,127}));
  connect(boundary3.ports[1], tanSim3.port_a) annotation (Line(points={{4,-310},
          {22,-310},{22,-350}}, color={0,127,255}));
  connect(bou3.ports[1], tanSim3.port_b) annotation (Line(points={{6,-390},{22,-390},
          {22,-370}}, color={0,127,255}));
  connect(senTemTop4.port, tanSim4.fluPorVol[2]) annotation (Line(points={{218,-212},
          {218,-218},{202,-218},{202,-227.7},{191,-227.7}}, color={0,127,255}));
  connect(senTemMid4.port, tanSim4.fluPorVol[10]) annotation (Line(points={{218,
          -242},{218,-246},{200,-246},{200,-228},{191,-228},{191,-226.1}},
        color={0,127,255}));
  connect(senTemBot4.T, tanSoc4.TTan[1]) annotation (Line(points={{225,-262},{
          240,-262},{240,-230.667},{250,-230.667}},
                                                color={0,0,127}));
  connect(senTemMid4.T, tanSoc4.TTan[2]) annotation (Line(points={{225,-232},{240,
          -232},{240,-230},{250,-230}}, color={0,0,127}));
  connect(senTemTop4.T, tanSoc4.TTan[3]) annotation (Line(points={{225,-202},{
          240,-202},{240,-229.333},{250,-229.333}},
                                                color={0,0,127}));
  connect(con5.y, tanSoc4.TSupSet) annotation (Line(points={{226,-166},{244,-166},
          {244,-214},{242,-214},{242,-222},{250,-222}}, color={0,0,127}));
  connect(boundary4.ports[1], tanSim4.port_a) annotation (Line(points={{168,-176},
          {186,-176},{186,-216}}, color={0,127,255}));
  connect(bou4.ports[1], tanSim4.port_b) annotation (Line(points={{170,-256},{186,
          -256},{186,-236}}, color={0,127,255}));
  connect(senTemTop5.port, tanSim5.fluPorVol[2]) annotation (Line(points={{238,-342},
          {238,-348},{222,-348},{222,-357.7},{211,-357.7}}, color={0,127,255}));
  connect(senTemMid5.port, tanSim5.fluPorVol[10]) annotation (Line(points={{238,
          -372},{238,-376},{220,-376},{220,-358},{211,-358},{211,-356.1}},
        color={0,127,255}));
  connect(senTemBot5.T, tanSoc5.TTan[1]) annotation (Line(points={{245,-392},{
          260,-392},{260,-360.667},{270,-360.667}},
                                                color={0,0,127}));
  connect(senTemMid5.T, tanSoc5.TTan[2]) annotation (Line(points={{245,-362},{260,
          -362},{260,-360},{270,-360}}, color={0,0,127}));
  connect(senTemTop5.T, tanSoc5.TTan[3]) annotation (Line(points={{245,-332},{
          260,-332},{260,-359.333},{270,-359.333}},
                                                color={0,0,127}));
  connect(con6.y, tanSoc5.TSupSet) annotation (Line(points={{246,-296},{264,-296},
          {264,-344},{262,-344},{262,-352},{270,-352}}, color={0,0,127}));
  connect(boundary5.ports[1], tanSim5.port_a) annotation (Line(points={{188,-306},
          {206,-306},{206,-346}}, color={0,127,255}));
  connect(bou5.ports[1], tanSim5.port_b) annotation (Line(points={{190,-386},{206,
          -386},{206,-366}}, color={0,127,255}));
  connect(senTemBot2.port, tanSim2.fluPorVol[18]) annotation (Line(points={{34,-276},
          {34,-282},{18,-282},{18,-244},{16,-244},{16,-232},{7,-232},{7,-228.5}},
        color={0,127,255}));
  connect(senTemBot4.port, tanSim4.fluPorVol[18]) annotation (Line(points={{218,
          -272},{218,-278},{202,-278},{202,-240},{200,-240},{200,-228},{191,-228},
          {191,-224.5}}, color={0,127,255}));
  connect(senTemBot3.port, tanSim3.fluPorVol[18]) annotation (Line(points={{54,-406},
          {54,-412},{38,-412},{38,-374},{36,-374},{36,-362},{27,-362},{27,-358.5}},
        color={0,127,255}));
  connect(senTemBot5.port, tanSim5.fluPorVol[18]) annotation (Line(points={{238,
          -402},{238,-408},{222,-408},{222,-370},{220,-370},{220,-358},{211,-358},
          {211,-354.5}}, color={0,127,255}));
  connect(senTemBot.port, tanSim.fluPorVol[18]) annotation (Line(points={{4,-46},
          {4,-54},{-18,-54},{-18,1.5},{-23,1.5}},                   color={0,127,
          255}));
  connect(senTemBot1.port, tanSim1.fluPorVol[18]) annotation (Line(points={{254,-64},
          {254,-70},{238,-70},{238,-32},{236,-32},{236,-20},{227,-20},{227,
          -16.5}},
        color={0,127,255}));
  connect(hpSta.y[1], boundary2.T_in) annotation (Line(points={{-71,-180},{-52,
          -180},{-52,-176},{-42,-176}}, color={0,0,127}));
  connect(hpSta.y[1], boundary4.T_in) annotation (Line(points={{-71,-180},{-50,
          -180},{-50,-196},{18,-196},{18,-186},{138,-186},{138,-172},{146,-172}},
        color={0,0,127}));
  connect(hpSta.y[1], boundary3.T_in) annotation (Line(points={{-71,-180},{-50,
          -180},{-50,-196},{-40,-196},{-40,-306},{-18,-306}}, color={0,0,127}));
  connect(hpSta.y[1], boundary5.T_in) annotation (Line(points={{-71,-180},{-50,
          -180},{-50,-196},{-40,-196},{-40,-286},{34,-286},{34,-284},{156,-284},
          {156,-302},{166,-302}}, color={0,0,127}));
  connect(hpSta.y[2], boundary2.m_flow_in) annotation (Line(points={{-71,-180},
          {-52,-180},{-52,-176},{-50,-176},{-50,-172},{-42,-172}}, color={0,0,
          127}));
  connect(hpSta.y[2], boundary4.m_flow_in) annotation (Line(points={{-71,-180},
          {-50,-180},{-50,-196},{18,-196},{18,-186},{138,-186},{138,-168},{146,
          -168}}, color={0,0,127}));
  connect(hpSta.y[2], boundary3.m_flow_in) annotation (Line(points={{-71,-180},
          {-50,-180},{-50,-196},{-40,-196},{-40,-306},{-26,-306},{-26,-302},{
          -18,-302}}, color={0,0,127}));
  connect(hpSta.y[2], boundary5.m_flow_in) annotation (Line(points={{-71,-180},
          {-50,-180},{-50,-196},{-40,-196},{-40,-286},{34,-286},{34,-284},{156,
          -284},{156,-298},{166,-298}}, color={0,0,127}));
  connect(senTemTop6.port, tanSim6.fluPorVol[2]) annotation (Line(points={{-194,
          2},{-194,-4},{-210,-4},{-210,-13.7},{-221,-13.7}}, color={0,127,255}));
  connect(senTemMid6.port, tanSim6.fluPorVol[10]) annotation (Line(points={{
          -194,-28},{-194,-32},{-212,-32},{-212,-14},{-221,-14},{-221,-12.1}},
        color={0,127,255}));
  connect(senTemBot6.T, tanSoc6.TTan[1]) annotation (Line(points={{-187,-48},{
          -172,-48},{-172,-16.6667},{-162,-16.6667}}, color={0,0,127}));
  connect(senTemMid6.T, tanSoc6.TTan[2]) annotation (Line(points={{-187,-18},{
          -172,-18},{-172,-16},{-162,-16}}, color={0,0,127}));
  connect(senTemTop6.T, tanSoc6.TTan[3]) annotation (Line(points={{-187,12},{
          -172,12},{-172,-15.3333},{-162,-15.3333}}, color={0,0,127}));
  connect(con7.y, tanSoc6.TSupSet) annotation (Line(points={{-186,48},{-168,48},
          {-168,0},{-170,0},{-170,-8},{-162,-8}}, color={0,0,127}));
  connect(boundary6.ports[1], tanSim6.port_a) annotation (Line(points={{-244,38},
          {-226,38},{-226,-2}}, color={0,127,255}));
  connect(bou6.ports[1], tanSim6.port_b) annotation (Line(points={{-242,-42},{
          -226,-42},{-226,-22}}, color={0,127,255}));
  connect(senTemBot6.port, tanSim6.fluPorVol[18]) annotation (Line(points={{
          -194,-58},{-194,-66},{-216,-66},{-216,-10.5},{-221,-10.5}}, color={0,
          127,255}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-80},{100,
            100}})),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}})),
    experiment(
      StopTime=86400,
      Tolerance=1e-05,
      __Dymola_Algorithm="Cvode"));
end TankCharging_demo;
