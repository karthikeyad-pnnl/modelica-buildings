within Buildings.Templates.Plants.Experimental.Validation;
model HybridAirToWater_wThermalStorage_ResetControl_13m3
  extends Buildings.Templates.Plants.Experimental.Validation.HybridAirToWater_wThermalStorage (
                                                                                              break
      primaryWarmup,
      redeclare BestInClass.ExperimentsFY26Q4.Controls.TankCharging_improved_ResetControl_13m3 tankCharging(
        TRet_nominal=tanSim.T_start, VTan=13),
    break or2,
    break connect(senVolFlo.V_flow, tankCharging.VTan_flow),
    break connect(conPID.y, reaScaRep.u),
    res(res_init=1),
    tanSim(
      VTan=13,
      hTan=4.15,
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
    break connect(con1.y, conPID.u_m),
    con1(k=0.0005),
    break connect(tankCharging.yValTan, gai.u),
    break connect(tankCharging.yValTan, val1.y),
    break connect(busPla.y1PlaEnaHea, res.u1Ena),
    break connect(busAirHan[1].reqPlaHeaWat, tankCharging.nReqHeaPla),
    pla(ctl(ctl(nReqIgnHeaWat=2))),
    break connect(busWea.TDryBul, tankCharging.TOut),
    val2(from_dp=true),
    val1(from_dp=true));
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
    from_dp=true,
    dpValve_nominal=40000,
    dpFixed_nominal=20000)
                          annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={240,-100})));
  Buildings.Controls.OBC.CDL.Reals.LessThreshold lesThr(
    t=0.25,
    h=0.025,
    pre_y_start=true)
    annotation (Placement(transformation(extent={{-234,-208},{-214,-188}})));
  HeatTransfer.Sources.PrescribedTemperature preTem
    annotation (Placement(transformation(extent={{-20,-350},{0,-330}})));
  HeatTransfer.Sources.PrescribedTemperature preTem1
    annotation (Placement(transformation(extent={{-20,-380},{0,-360}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con4(k=-pla.mHeaWat_flow_nominal
        /(1.4*1000))
    annotation (Placement(transformation(extent={{-234,-290},{-214,-270}})));
  Buildings.Controls.OBC.CDL.Reals.Switch swi
    annotation (Placement(transformation(extent={{-100,-320},{-80,-300}})));
  Buildings.Controls.OBC.CDL.Reals.Limiter lim(uMax=0.975, uMin=0.025)
    annotation (Placement(transformation(extent={{80,-280},{60,-260}})));
  Buildings.Controls.OBC.CDL.Reals.Line lin
    annotation (Placement(transformation(extent={{-158,-330},{-138,-310}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con5(k=1)
    annotation (Placement(transformation(extent={{-230,-260},{-210,-240}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con6(k=2)
    annotation (Placement(transformation(extent={{-236,-330},{-216,-310}})));
  Buildings.Controls.OBC.CDL.Logical.MultiOr
                                        or1(nin=3)
    annotation (Placement(transformation(extent={{-120,-260},{-100,-240}})));
  Buildings.Controls.OBC.CDL.Reals.LessThreshold lesThr1(t=1, h=0.1)
    annotation (Placement(transformation(extent={{-160,-290},{-140,-270}})));
  Buildings.Controls.OBC.CDL.Logical.And and2
    annotation (Placement(transformation(extent={{-130,-290},{-110,-270}})));
  Buildings.Controls.OBC.CDL.Reals.MultiplyByParameter gai1(k=-0.5)
    annotation (Placement(transformation(extent={{-220,-370},{-200,-350}})));
  Buildings.Controls.OBC.CDL.Reals.Switch swi1
    annotation (Placement(transformation(extent={{-12,-308},{-32,-288}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con7(k=0)
    annotation (Placement(transformation(extent={{44,-302},{24,-282}})));
  Buildings.Controls.OBC.CDL.Logical.And and1
    annotation (Placement(transformation(extent={{-160,-260},{-140,-240}})));
  Buildings.Controls.OBC.CDL.Logical.Not not1
    annotation (Placement(transformation(extent={{-234,-238},{-214,-218}})));
  Buildings.Controls.OBC.CDL.Logical.And and3
    annotation (Placement(transformation(extent={{-168,-120},{-148,-100}})));
  Buildings.Controls.OBC.CDL.Conversions.IntegerToReal intToRea
    annotation (Placement(transformation(extent={{-320,-120},{-300,-100}})));
  Buildings.Controls.OBC.CDL.Logical.Or  and4
    annotation (Placement(transformation(extent={{-240,-140},{-220,-120}})));
  Buildings.Controls.OBC.CDL.Logical.And and5
    annotation (Placement(transformation(extent={{-300,-160},{-280,-140}})));
  Buildings.Controls.OBC.CDL.Logical.Not not2
    annotation (Placement(transformation(extent={{-340,-160},{-320,-140}})));
  Buildings.Controls.OBC.CDL.Reals.Sources.Constant con8(k=0)
    annotation (Placement(transformation(extent={{-340,-200},{-320,-180}})));
  Buildings.Controls.OBC.CDL.Reals.Hysteresis hys(uLow=1, uHigh=3)
    annotation (Placement(transformation(extent={{-290,-120},{-270,-100}})));
  Buildings.Controls.OBC.CDL.Logical.Not not3
    annotation (Placement(transformation(extent={{-100,-290},{-80,-270}})));
  Buildings.Controls.OBC.CDL.Logical.TrueDelay truDel(delayTime=300)
    annotation (Placement(transformation(extent={{-70,-290},{-50,-270}})));
  Buildings.Controls.OBC.CDL.Logical.Not not4
    annotation (Placement(transformation(extent={{-40,-286},{-20,-266}})));
  Buildings.Controls.OBC.CDL.Logical.TrueDelay truDel1(delayTime=180)
    annotation (Placement(transformation(extent={{-210,-140},{-190,-120}})));
equation
  connect(conPID.y, mul.u1) annotation (Line(points={{162,-160},{168,-160},{168,
          -248},{-4,-248},{-4,-224},{-50,-224},{-50,-234},{-42,-234}},
                       color={0,0,127}));
  connect(mul.y, reaScaRep.u) annotation (Line(points={{-18,-240},{174,-240},{174,
          -160},{178,-160}},
                  color={0,0,127}));
  connect(val.port_a, VHeaWatSec_flow.port_b) annotation (Line(points={{240,-90},
          {240,-80},{214,-80}}, color={0,127,255}));
  connect(con3.y, conPID2.u_s)
    annotation (Line(points={{302,-60},{318,-60}}, color={0,0,127}));
  connect(VHeaWatSec_flow.V_flow, conPID2.u_m) annotation (Line(points={{204,-69},
          {204,-64},{180,-64},{180,-132},{330,-132},{330,-72}}, color={0,0,127}));
  connect(conPID2.y, val.y) annotation (Line(points={{342,-60},{348,-60},{348,-100},
          {252,-100}}, color={0,0,127}));
  connect(busPumSecHea.y_actual, tankCharging.yPumSecHeaWat_actual) annotation
    (Line(
      points={{40,-180},{48,-180},{48,-236},{216,-236},{216,-170},{218,-170}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(busPumSecHea.y_actual, lesThr.u) annotation (Line(
      points={{40,-180},{-8,-180},{-8,-172},{-112,-172},{-112,-188},{-176,-188},
          {-176,-196},{-196,-196},{-196,-212},{-208,-212},{-208,-216},{-244,-216},
          {-244,-198},{-236,-198}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  connect(senTemHeaWatSecRet.T, tankCharging.TSecRet) annotation (Line(points={{86,-109},
          {148,-109},{148,-110},{208,-110},{208,-174},{218,-174}},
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
      points={{-180,0},{-180,32},{192,32},{192,-60},{194,-60},{194,-146},{218,
          -146}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(senTem3.T, tankCharging.TTanMid) annotation (Line(points={{217,-360},
          {240,-360},{240,-190},{214,-190},{214,-150},{218,-150}},color={0,0,127}));
  connect(senTemHeaWatSecSup.T, tankCharging.TSupSec) annotation (Line(points={
          {84,-69},{84,-64},{176,-64},{176,-178},{218,-178}}, color={0,0,127}));
  connect(tankCharging.yPumHeaPriOve, swi.u2) annotation (Line(points={{242,-168},
          {248,-168},{248,-408},{-120,-408},{-120,-310},{-102,-310}},
        color={255,0,255}));
  connect(swi.y, conPID.u_m) annotation (Line(points={{-78,-310},{48,-310},{48,
          -288},{172,-288},{172,-176},{162,-176},{162,-172},{150,-172}}, color=
          {0,0,127}));
  connect(lim.y, gai.u) annotation (Line(points={{58,-270},{52,-270},{52,-326},
          {58,-326}}, color={0,0,127}));
  connect(tankCharging.yValTan, lim.u) annotation (Line(points={{242,-164},{256,
          -164},{256,-284},{92,-284},{92,-270},{82,-270}}, color={0,0,127}));
  connect(lin.y, swi.u1) annotation (Line(points={{-136,-320},{-124,-320},{-124,
          -302},{-102,-302}}, color={0,0,127}));
  connect(con5.y, lin.x1) annotation (Line(points={{-208,-250},{-208,-252},{-180,
          -252},{-180,-312},{-160,-312}},
                                   color={0,0,127}));
  connect(con6.y, lin.x2) annotation (Line(points={{-214,-320},{-172,-320},{-172,
          -324},{-160,-324}},      color={0,0,127}));
  connect(tankCharging.yValTan, lin.u) annotation (Line(points={{242,-164},{256,
          -164},{256,-412},{-168,-412},{-168,-320},{-160,-320}}, color={0,0,127}));
  connect(con4.y, lin.f1) annotation (Line(points={{-212,-280},{-172,-280},{-172,
          -316},{-160,-316}},      color={0,0,127}));
  connect(booToRea.y, mul.u2) annotation (Line(points={{-58,-250},{-50,-250},{-50,
          -246},{-42,-246}}, color={0,0,127}));
  connect(or1.y, booToRea.u)
    annotation (Line(points={{-98,-250},{-82,-250}}, color={255,0,255}));
  connect(tankCharging.yValTan, lesThr1.u) annotation (Line(points={{242,-164},{
          256,-164},{256,-412},{-168,-412},{-168,-280},{-162,-280}}, color={0,0,
          127}));
  connect(lim.y, val1.y) annotation (Line(points={{58,-270},{52,-270},{52,-308},
          {138,-308}}, color={0,0,127}));
  connect(tankCharging.yPumHeaPriOve, and2.u2) annotation (Line(points={{242,-168},
          {248,-168},{248,-408},{-120,-408},{-120,-310},{-134,-310},{-134,-288},
          {-132,-288}},                                               color={255,
          0,255}));
  connect(or1.y, busPla.uPriLooDis) annotation (Line(points={{-98,-250},{-92,-250},
          {-92,-232},{-188,-232},{-188,-36},{-176,-36},{-176,-24},{-180,-24},{-180,
          0}}, color={255,0,255}), Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(busPla.y1PlaEnaHea, tankCharging.uPlaEnaHea) annotation (Line(
      points={{-180,0},{-180,-28},{-192,-28},{-192,-88},{-176,-88},{-176,-144},
          {-152,-144},{-152,-220},{52,-220},{52,-252},{196,-252},{196,-184},{
          212,-184},{212,-166},{218,-166}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(tankCharging.yCharging, busPla.uCharging) annotation (Line(points={{
          242,-148},{32,-148},{32,0},{-180,0}}, color={255,0,255}), Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(con.y, res.uCharging) annotation (Line(points={{-198,-170},{-156,-170},
          {-156,-158},{-138,-158}}, color={255,0,255}));
  connect(enaLoa.y, res1.uCharging) annotation (Line(points={{-138,140},{-88,
          140},{-88,142},{-78,142}}, color={255,0,255}));
  connect(gai1.y, lin.f2) annotation (Line(points={{-198,-360},{-188,-360},{
          -188,-328},{-160,-328}}, color={0,0,127}));
  connect(VHeaWatSec_flow.V_flow, gai1.u) annotation (Line(points={{204,-69},{
          204,-36},{244,-36},{244,-24},{352,-24},{352,-416},{-232,-416},{-232,
          -360},{-222,-360}}, color={0,0,127}));
  connect(swi1.y, swi.u3) annotation (Line(points={{-34,-298},{-40,-298},{-40,-326},
          {-110,-326},{-110,-318},{-102,-318}},
                                          color={0,0,127}));
  connect(con7.y, swi1.u3) annotation (Line(points={{22,-292},{4,-292},{4,-306},
          {-10,-306}},
                  color={0,0,127}));
  connect(tankCharging.yCharging, swi1.u2) annotation (Line(points={{242,-148},{
          266,-148},{266,-424},{8,-424},{8,-298},{-10,-298}},  color={255,0,255}));
  connect(val.port_b, pipHeaWat.port_a) annotation (Line(points={{240,-110},{
          240,-120},{140,-120}}, color={0,127,255}));
  connect(tankCharging.yDischargeOnly, or1.u[1]) annotation (Line(points={{242,
          -144},{270,-144},{270,-262},{-128,-262},{-128,-252.333},{-122,
          -252.333}}, color={255,0,255}));
  connect(and1.y, or1.u[2]) annotation (Line(points={{-138,-250},{-138,-250},{-122,
          -250}},           color={255,0,255}));
  connect(lesThr.y, and1.u1) annotation (Line(points={{-212,-198},{-212,-200},{-192,
          -200},{-192,-248},{-172,-248},{-172,-250},{-162,-250}}, color={255,0,255}));
  connect(not1.y, and1.u2) annotation (Line(points={{-212,-228},{-196,-228},{-196,
          -258},{-162,-258}}, color={255,0,255}));
  connect(tankCharging.yCharging, not1.u) annotation (Line(points={{242,-148},{268,
          -148},{268,-424},{-248,-424},{-248,-228},{-236,-228}}, color={255,0,255}));
  connect(busPla.y1PlaEnaHea, and3.u1) annotation (Line(
      points={{-180,0},{-180,-28},{-192,-28},{-192,-88},{-176,-88},{-176,-110},{
          -170,-110}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(and3.y, res.u1Ena) annotation (Line(points={{-146,-110},{-138,-110},{-138,
          -146},{-146,-146},{-146,-170},{-142,-170}}, color={255,0,255}));
  connect(and3.y, staPumSecHea.u1Pla) annotation (Line(points={{-146,-110},{-124,
          -110},{-124,-142},{-42,-142}}, color={255,0,255}));
  connect(busAirHan[1].reqPlaHeaWat, intToRea.u) annotation (Line(
      points={{-40,180},{-40,212},{-332,212},{-332,-110},{-322,-110}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-3,6},{-3,6}},
      horizontalAlignment=TextAlignment.Right));
  connect(and5.y, and4.u2) annotation (Line(points={{-278,-150},{-272,-150},{-272,
          -200},{-252,-200},{-252,-138},{-242,-138}},
                              color={255,0,255}));
  connect(not1.y, and5.u2) annotation (Line(points={{-212,-228},{-196,-228},{-196,
          -300},{-302,-300},{-302,-158}}, color={255,0,255}));
  connect(not2.y, and5.u1)
    annotation (Line(points={{-318,-150},{-302,-150}}, color={255,0,255}));
  connect(busPla.uDef, tankCharging.uDef) annotation (Line(
      points={{-180,0},{-180,36},{148,36},{148,4},{188,4},{188,-124},{236,-124},
          {236,-142},{218,-142}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(tankCharging.TSetCha, busPla.TSetCha) annotation (Line(points={{242,
          -172},{30,-172},{30,0},{-180,0}}, color={0,0,127}), Text(
      string="%second",
      index=1,
      extent={{-6,3},{-6,3}},
      horizontalAlignment=TextAlignment.Right));
  connect(con8.y, res.TChaSet) annotation (Line(points={{-318,-190},{-256,-190},
          {-256,-152},{-142,-152},{-142,-158}}, color={0,0,127}));
  connect(con8.y, res1.TChaSet) annotation (Line(points={{-318,-190},{-308,-190},
          {-308,-192},{-256,-192},{-256,164},{-82,164},{-82,142}}, color={0,0,
          127}));
  connect(intToRea.y, hys.u)
    annotation (Line(points={{-298,-110},{-292,-110}}, color={0,0,127}));
  connect(hys.y, and4.u1) annotation (Line(points={{-268,-110},{-268,-112},{-248,
          -112},{-248,-130},{-242,-130}},      color={255,0,255}));
  connect(hys.y, not2.u) annotation (Line(points={{-268,-110},{-268,-112},{-264,
          -112},{-264,-128},{-356,-128},{-356,-150},{-342,-150}}, color={255,0,
          255}));
  connect(lesThr1.y, and2.u1)
    annotation (Line(points={{-138,-280},{-132,-280}}, color={255,0,255}));
  connect(and2.y, not3.u)
    annotation (Line(points={{-108,-280},{-102,-280}}, color={255,0,255}));
  connect(not3.y, truDel.u)
    annotation (Line(points={{-78,-280},{-72,-280}}, color={255,0,255}));
  connect(truDel.y, not4.u) annotation (Line(points={{-48,-280},{-42,-280},{-42,
          -276}}, color={255,0,255}));
  connect(not4.y, or1.u[3]) annotation (Line(points={{-18,-276},{-12,-276},{-12,
          -216},{-132,-216},{-132,-248},{-122,-248},{-122,-247.667}}, color={255,
          0,255}));
  connect(tankCharging.VSetCha_flow, swi1.u1) annotation (Line(points={{242,-140},
          {282,-140},{282,-244},{-6,-244},{-6,-290},{-10,-290}}, color={0,0,127}));
  connect(and4.y, truDel1.u)
    annotation (Line(points={{-218,-130},{-212,-130}}, color={255,0,255}));
  connect(truDel1.y, and3.u2) annotation (Line(points={{-188,-130},{-172,-130},{
          -172,-118},{-170,-118}}, color={255,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end HybridAirToWater_wThermalStorage_ResetControl_13m3;
