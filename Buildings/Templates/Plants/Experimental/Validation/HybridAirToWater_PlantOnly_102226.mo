within Buildings.Templates.Plants.Experimental.Validation;
model HybridAirToWater_PlantOnly_102226
  extends Buildings.Templates.Plants.Experimental.Validation.HybridAirToWater_PlantOnly (
    break connect(conPID.y, reaScaRep.u),
    res(res_init=1),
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
    con1(k=0),
    pla(ctl(ctl(nReqIgnHeaWat=3))));
  Buildings.Controls.OBC.CDL.Conversions.BooleanToReal booToRea(realTrue=0,
      realFalse=1)
    annotation (Placement(transformation(extent={{-120,-260},{-100,-240}})));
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
  Buildings.Controls.OBC.CDL.Reals.LessThreshold lesThr(
    t=0.1,
    h=0.025,
    pre_y_start=true)
    annotation (Placement(transformation(extent={{-160,-260},{-140,-240}})));
  Buildings.Controls.OBC.CDL.Reals.Multiply mul
    annotation (Placement(transformation(extent={{-80,-260},{-60,-240}})));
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
  connect(busPumSecHea.y_actual, lesThr.u) annotation (Line(
      points={{40,-180},{0,-180},{0,-216},{-172,-216},{-172,-250},{-162,-250}},
      color={255,204,51},
      thickness=0.5), Text(
      string="%first",
      index=-1,
      extent={{6,3},{6,3}},
      horizontalAlignment=TextAlignment.Left));
  connect(lesThr.y, booToRea.u)
    annotation (Line(points={{-138,-250},{-122,-250}}, color={255,0,255}));
  connect(booToRea.y, mul.u1) annotation (Line(points={{-98,-250},{-88,-250},{-88,
          -244},{-82,-244}}, color={0,0,127}));
  connect(conPID.y, mul.u2) annotation (Line(points={{162,-160},{166,-160},{166,
          -280},{-92,-280},{-92,-256},{-82,-256}}, color={0,0,127}));
  connect(mul.y, reaScaRep.u) annotation (Line(points={{-58,-250},{172,-250},{172,
          -160},{178,-160}}, color={0,0,127}));
  connect(con.y, res.uCharging) annotation (Line(points={{-198,-170},{-188,-170},
          {-188,-172},{-156,-172},{-156,-158},{-138,-158}}, color={255,0,255}));
  connect(enaLoa.y, res1.uCharging) annotation (Line(points={{-138,140},{-96,
          140},{-96,152},{-78,152},{-78,142}}, color={255,0,255}));
  connect(TDum.y, res1.TChaSet) annotation (Line(points={{-212,10},{-212,28},{
          -236,28},{-236,208},{-76,208},{-76,204},{-72,204},{-72,148},{-82,148},
          {-82,142}}, color={0,0,127}));
  connect(TDum.y, res.TChaSet) annotation (Line(points={{-212,10},{-212,28},{
          -240,28},{-240,-8},{-212,-8},{-212,-158},{-142,-158}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end HybridAirToWater_PlantOnly_102226;
