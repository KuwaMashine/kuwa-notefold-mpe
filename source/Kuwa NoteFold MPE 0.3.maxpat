{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 1,
      "revision": 2,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      80,
      80,
      1250,
      850
    ],
    "openrect": [
      0,
      0,
      720,
      169
    ],
    "bglocked": 0,
    "openinpresentation": 1,
    "default_fontsize": 10,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      8.0,
      8.0
    ],
    "gridsnaponopen": 1,
    "objectsnaponopen": 1,
    "statusbarvisible": 2,
    "toolbarvisible": 1,
    "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0,
    "righttoolbarpinned": 0,
    "bottomtoolbarpinned": 0,
    "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0,
    "boxanimatetime": 500,
    "enablehscroll": 1,
    "enablevscroll": 1,
    "devicewidth": 720,
    "description": "",
    "digest": "",
    "tags": "",
    "style": "",
    "subpatcher_template": "",
    "title": "Max Instrument",
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 0,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "dsp.gen",
            "rect": [
              80,
              80,
              1000,
              700
            ],
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "codebox",
                  "patching_rect": [
                    100,
                    70,
                    850,
                    540
                  ],
                  "code": "\nblep(t,dt) { a=t/dt; b=(t-1)/dt; return t<dt ? a+a-a*a-1 : (t>1-dt ? b*b+b+b+1 : 0); }\nosc(mode,p,q,z,fold,chaos,dt) {\n    sine=sin(p*twopi); tri=1-4*abs(p-0.5);\n    saw=2*p-1-blep(p,dt); width=0.15+fold*0.7;\n    pulse=(p<width?1:-1)+blep(p,dt)-blep(wrap(p-width,0,1),dt);\n    value=z;\n    if(mode==1){value=sin(p*twopi+z*chaos*8);}\n    if(mode==2){value=sin(p*twopi+sin(q*twopi)*chaos*6);}\n    if(mode==3){value=saw*(0.85-fold*0.5)+pulse*(0.15+fold*0.5);}\n    if(mode==4){value=sin(p*twopi+sin(p*twopi*2)*(fold*2+chaos))*0.85;}\n    if(mode==5){value=sine;}\n    if(mode==6){value=tri;}\n    if(mode==7){value=saw;}\n    if(mode==8){value=pulse;}\n    if(mode==9){value=sin(p*twopi+sin(q*twopi)*(fold*6+chaos*3));}\n    if(mode==10){value=sin(p*twopi+sin(q*twopi*1.41421356)*(fold*4+chaos*5));}\n    if(mode==11){value=sin(p*twopi)*sin(q*twopi*2.71828);}\n    return value;\n}\n\n\n// Bounded 5 ms note transitions, 2026-11-17.\nHistory previousL0(0),previousR0(0),handoverL0(0),handoverR0(0),handoverPhase0(1),handoverSeen0(0);\nHistory previousL1(0),previousR1(0),handoverL1(0),handoverR1(0),handoverPhase1(1),handoverSeen1(0);\nHistory previousL2(0),previousR2(0),handoverL2(0),handoverR2(0),handoverPhase2(1),handoverSeen2(0);\nHistory previousL3(0),previousR3(0),handoverL3(0),handoverR3(0),handoverPhase3(1),handoverSeen3(0);\nHistory previousL4(0),previousR4(0),handoverL4(0),handoverR4(0),handoverPhase4(1),handoverSeen4(0);\nHistory previousL5(0),previousR5(0),handoverL5(0),handoverR5(0),handoverPhase5(1),handoverSeen5(0);\nHistory previousL6(0),previousR6(0),handoverL6(0),handoverR6(0),handoverPhase6(1),handoverSeen6(0);\nHistory previousL7(0),previousR7(0),handoverL7(0),handoverR7(0),handoverPhase7(1),handoverSeen7(0);\nParam oscA(0),oscB(5),blend(0.2),ratio(1),chaos(0.26),fold(0.2),coupling(0.25),drift(0.14);\nParam attack(0.002),release(1.3),cutoff(4200),resonance(0.2),sub(0.12),bite(0.25);\nParam pressureDepth(0.65),slideDepth(0.65),glide(0.065),playmode(0),travel(0.4),output(-12),panic(0),masterbend(0);\nParam velocityCurve(1),pressureCurve(1),pressureAmp(.45),pressureLag(2),bendLag(1),slideLag(3),zone(0),autobend(1);\nParam pressureTarget(1),slideTarget(2),velocityTarget(1),velocityDepth(.15),lfoTarget(6),lfoDepth(0);\nParam lfoShape(0),lfoSync(1),lfoBeats(.5),lfoHz(5),lfoRetrigger(0),lfoSpread(0);\nParam tempo(120),running(0),barbeats(4),bendrange(48),masterrange(2),scalehost(0),scalecount(7);\nParam s0(0),s1(2),s2(4),s3(5),s4(7),s5(9),s6(11),s7(0),s8(0),s9(0),s10(0),s11(0);\nParam pairFM(.18),groupFM(.08);\nHistory slow(0),gain(0.25),mutegain(1),globalLfo(0);\n\nParam note0(60),velocity0(0),gate0(0),bend0(0),pressure0(0),slide0(0.5),trigger0(0);\nHistory p0(0),q0(0),c0(0),z0(0.01),env0(0),filterOne0(0),filterTwo0(0),smNote0(60),smBend0(0),smP0(0),smS0(0.5),subP0(0),noteLfo0(0),lastTrigger0(0);\n\nParam note1(60),velocity1(0),gate1(0),bend1(0),pressure1(0),slide1(0.5),trigger1(0);\nHistory p1(0),q1(0),c1(0),z1(0.01),env1(0),filterOne1(0),filterTwo1(0),smNote1(60),smBend1(0),smP1(0),smS1(0.5),subP1(0),noteLfo1(0),lastTrigger1(0);\n\nParam note2(60),velocity2(0),gate2(0),bend2(0),pressure2(0),slide2(0.5),trigger2(0);\nHistory p2(0),q2(0),c2(0),z2(0.01),env2(0),filterOne2(0),filterTwo2(0),smNote2(60),smBend2(0),smP2(0),smS2(0.5),subP2(0),noteLfo2(0),lastTrigger2(0);\n\nParam note3(60),velocity3(0),gate3(0),bend3(0),pressure3(0),slide3(0.5),trigger3(0);\nHistory p3(0),q3(0),c3(0),z3(0.01),env3(0),filterOne3(0),filterTwo3(0),smNote3(60),smBend3(0),smP3(0),smS3(0.5),subP3(0),noteLfo3(0),lastTrigger3(0);\n\nParam note4(60),velocity4(0),gate4(0),bend4(0),pressure4(0),slide4(0.5),trigger4(0);\nHistory p4(0),q4(0),c4(0),z4(0.01),env4(0),filterOne4(0),filterTwo4(0),smNote4(60),smBend4(0),smP4(0),smS4(0.5),subP4(0),noteLfo4(0),lastTrigger4(0);\n\nParam note5(60),velocity5(0),gate5(0),bend5(0),pressure5(0),slide5(0.5),trigger5(0);\nHistory p5(0),q5(0),c5(0),z5(0.01),env5(0),filterOne5(0),filterTwo5(0),smNote5(60),smBend5(0),smP5(0),smS5(0.5),subP5(0),noteLfo5(0),lastTrigger5(0);\n\nParam note6(60),velocity6(0),gate6(0),bend6(0),pressure6(0),slide6(0.5),trigger6(0);\nHistory p6(0),q6(0),c6(0),z6(0.01),env6(0),filterOne6(0),filterTwo6(0),smNote6(60),smBend6(0),smP6(0),smS6(0.5),subP6(0),noteLfo6(0),lastTrigger6(0);\n\nParam note7(60),velocity7(0),gate7(0),bend7(0),pressure7(0),slide7(0.5),trigger7(0);\nHistory p7(0),q7(0),c7(0),z7(0.01),env7(0),filterOne7(0),filterTwo7(0),smNote7(60),smBend7(0),smP7(0),smS7(0.5),subP7(0),noteLfo7(0),lastTrigger7(0);\nHistory prior0(0);\nHistory prior1(0);\nHistory prior2(0);\nHistory prior3(0);\nHistory prior4(0);\nHistory prior5(0);\nHistory prior6(0);\nHistory prior7(0);\nslow=wrap(slow+0.071/samplerate,0,1); gain+=(pow(10,output/20)-gain)*(1-exp(-1/(samplerate*.02)));\nmutegain+=((panic>0?0:1)-mutegain)*(1-exp(-1/(samplerate*.003)));l=0;r=0;\nlfoFrequency=lfoSync>0 ? clamp(tempo,30,300)/(60*max(.0625,lfoBeats<0?abs(lfoBeats)*barbeats:lfoBeats)) : clamp(lfoHz,.02,30);\nglobalLfo=wrap(globalLfo+lfoFrequency/samplerate,0,1);\n\n\n// QUIET VOICE SLEEP\nif(gate0>0||env0>.00001){\nif(trigger0!=lastTrigger0){if(playmode<=0||env0<.001){smNote0=note0;env0=0;smP0=pressure0;smS0=slide0;smBend0=bend0+masterbend;noteLfo0=0;}lastTrigger0=trigger0;}\nsmP0+=(pressure0-smP0)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS0+=(slide0-smS0)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend0+=(bend0+masterbend-smBend0)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote0+=(note0-smNote0)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo0=wrap(noteLfo0+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo0:globalLfo)+lfoSpread*0/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP0,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS0-.5)*2*slideDepth;vv=pow(clamp(velocity0,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote0+smBend0+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+0*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np0=wrap(p0+dt*(1+clamp(prior1*pairFM*(.5+coupling*2)+prior2*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q0=wrap(q0+bdt,0,1);\nc0+=(sin(q0*twopi+z0*ch*4)-c0)*min(.3,dt*4);\nz0=tanh(sin(p0*twopi+c0*ch*5)+z0*ch*.7);\na=osc(floor(oscA),p0,q0,z0,fl,ch,dt);b=osc(floor(oscB),q0,p0,z0,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP0=wrap(subP0+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP0*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne0+g*(raw-filterTwo0));v2=filterTwo0+g*v1;filterOne0=2*v1-filterOne0;filterTwo0=2*v2-filterTwo0;\ntarget=gate0>0?1:0;env0+=(target-env0)*(1-exp(-1/(samplerate*(target>env0?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note0%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP0,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env0*pow(clamp(velocity0,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger0!=handoverSeen0){handoverL0=previousL0;handoverR0=previousR0;handoverPhase0=0;handoverSeen0=trigger0;}\nhandoverMix0=handoverPhase0*handoverPhase0*(3-2*handoverPhase0);\nnextL0=mix(handoverL0,value*sqrt((1-pan)/2),handoverMix0);nextR0=mix(handoverR0,value*sqrt((1+pan)/2),handoverMix0);\nhandoverPhase0=min(1,handoverPhase0+1/(samplerate*.005));\npreviousL0=nextL0;previousR0=nextR0;l+=nextL0;r+=nextR0;\n\n\n}else{env0=0;previousL0=0;previousR0=0;}\nif(gate1>0||env1>.00001){\nif(trigger1!=lastTrigger1){if(playmode<=0||env1<.001){smNote1=note1;env1=0;smP1=pressure1;smS1=slide1;smBend1=bend1+masterbend;noteLfo1=0;}lastTrigger1=trigger1;}\nsmP1+=(pressure1-smP1)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS1+=(slide1-smS1)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend1+=(bend1+masterbend-smBend1)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote1+=(note1-smNote1)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo1=wrap(noteLfo1+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo1:globalLfo)+lfoSpread*1/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP1,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS1-.5)*2*slideDepth;vv=pow(clamp(velocity1,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote1+smBend1+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+1*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np1=wrap(p1+dt*(1+clamp(prior0*pairFM*(.5+coupling*2)+prior3*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q1=wrap(q1+bdt,0,1);\nc1+=(sin(q1*twopi+z1*ch*4)-c1)*min(.3,dt*4);\nz1=tanh(sin(p1*twopi+c1*ch*5)+z1*ch*.7);\na=osc(floor(oscA),p1,q1,z1,fl,ch,dt);b=osc(floor(oscB),q1,p1,z1,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP1=wrap(subP1+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP1*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne1+g*(raw-filterTwo1));v2=filterTwo1+g*v1;filterOne1=2*v1-filterOne1;filterTwo1=2*v2-filterTwo1;\ntarget=gate1>0?1:0;env1+=(target-env1)*(1-exp(-1/(samplerate*(target>env1?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note1%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP1,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env1*pow(clamp(velocity1,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger1!=handoverSeen1){handoverL1=previousL1;handoverR1=previousR1;handoverPhase1=0;handoverSeen1=trigger1;}\nhandoverMix1=handoverPhase1*handoverPhase1*(3-2*handoverPhase1);\nnextL1=mix(handoverL1,value*sqrt((1-pan)/2),handoverMix1);nextR1=mix(handoverR1,value*sqrt((1+pan)/2),handoverMix1);\nhandoverPhase1=min(1,handoverPhase1+1/(samplerate*.005));\npreviousL1=nextL1;previousR1=nextR1;l+=nextL1;r+=nextR1;\n\n\n}else{env1=0;previousL1=0;previousR1=0;}\nif(gate2>0||env2>.00001){\nif(trigger2!=lastTrigger2){if(playmode<=0||env2<.001){smNote2=note2;env2=0;smP2=pressure2;smS2=slide2;smBend2=bend2+masterbend;noteLfo2=0;}lastTrigger2=trigger2;}\nsmP2+=(pressure2-smP2)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS2+=(slide2-smS2)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend2+=(bend2+masterbend-smBend2)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote2+=(note2-smNote2)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo2=wrap(noteLfo2+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo2:globalLfo)+lfoSpread*2/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP2,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS2-.5)*2*slideDepth;vv=pow(clamp(velocity2,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote2+smBend2+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+2*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np2=wrap(p2+dt*(1+clamp(prior3*pairFM*(.5+coupling*2)+prior4*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q2=wrap(q2+bdt,0,1);\nc2+=(sin(q2*twopi+z2*ch*4)-c2)*min(.3,dt*4);\nz2=tanh(sin(p2*twopi+c2*ch*5)+z2*ch*.7);\na=osc(floor(oscA),p2,q2,z2,fl,ch,dt);b=osc(floor(oscB),q2,p2,z2,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP2=wrap(subP2+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP2*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne2+g*(raw-filterTwo2));v2=filterTwo2+g*v1;filterOne2=2*v1-filterOne2;filterTwo2=2*v2-filterTwo2;\ntarget=gate2>0?1:0;env2+=(target-env2)*(1-exp(-1/(samplerate*(target>env2?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note2%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP2,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env2*pow(clamp(velocity2,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger2!=handoverSeen2){handoverL2=previousL2;handoverR2=previousR2;handoverPhase2=0;handoverSeen2=trigger2;}\nhandoverMix2=handoverPhase2*handoverPhase2*(3-2*handoverPhase2);\nnextL2=mix(handoverL2,value*sqrt((1-pan)/2),handoverMix2);nextR2=mix(handoverR2,value*sqrt((1+pan)/2),handoverMix2);\nhandoverPhase2=min(1,handoverPhase2+1/(samplerate*.005));\npreviousL2=nextL2;previousR2=nextR2;l+=nextL2;r+=nextR2;\n\n\n}else{env2=0;previousL2=0;previousR2=0;}\nif(gate3>0||env3>.00001){\nif(trigger3!=lastTrigger3){if(playmode<=0||env3<.001){smNote3=note3;env3=0;smP3=pressure3;smS3=slide3;smBend3=bend3+masterbend;noteLfo3=0;}lastTrigger3=trigger3;}\nsmP3+=(pressure3-smP3)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS3+=(slide3-smS3)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend3+=(bend3+masterbend-smBend3)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote3+=(note3-smNote3)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo3=wrap(noteLfo3+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo3:globalLfo)+lfoSpread*3/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP3,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS3-.5)*2*slideDepth;vv=pow(clamp(velocity3,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote3+smBend3+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+3*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np3=wrap(p3+dt*(1+clamp(prior2*pairFM*(.5+coupling*2)+prior5*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q3=wrap(q3+bdt,0,1);\nc3+=(sin(q3*twopi+z3*ch*4)-c3)*min(.3,dt*4);\nz3=tanh(sin(p3*twopi+c3*ch*5)+z3*ch*.7);\na=osc(floor(oscA),p3,q3,z3,fl,ch,dt);b=osc(floor(oscB),q3,p3,z3,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP3=wrap(subP3+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP3*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne3+g*(raw-filterTwo3));v2=filterTwo3+g*v1;filterOne3=2*v1-filterOne3;filterTwo3=2*v2-filterTwo3;\ntarget=gate3>0?1:0;env3+=(target-env3)*(1-exp(-1/(samplerate*(target>env3?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note3%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP3,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env3*pow(clamp(velocity3,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger3!=handoverSeen3){handoverL3=previousL3;handoverR3=previousR3;handoverPhase3=0;handoverSeen3=trigger3;}\nhandoverMix3=handoverPhase3*handoverPhase3*(3-2*handoverPhase3);\nnextL3=mix(handoverL3,value*sqrt((1-pan)/2),handoverMix3);nextR3=mix(handoverR3,value*sqrt((1+pan)/2),handoverMix3);\nhandoverPhase3=min(1,handoverPhase3+1/(samplerate*.005));\npreviousL3=nextL3;previousR3=nextR3;l+=nextL3;r+=nextR3;\n\n\n}else{env3=0;previousL3=0;previousR3=0;}\nif(gate4>0||env4>.00001){\nif(trigger4!=lastTrigger4){if(playmode<=0||env4<.001){smNote4=note4;env4=0;smP4=pressure4;smS4=slide4;smBend4=bend4+masterbend;noteLfo4=0;}lastTrigger4=trigger4;}\nsmP4+=(pressure4-smP4)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS4+=(slide4-smS4)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend4+=(bend4+masterbend-smBend4)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote4+=(note4-smNote4)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo4=wrap(noteLfo4+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo4:globalLfo)+lfoSpread*4/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP4,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS4-.5)*2*slideDepth;vv=pow(clamp(velocity4,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote4+smBend4+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+4*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np4=wrap(p4+dt*(1+clamp(prior5*pairFM*(.5+coupling*2)+prior6*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q4=wrap(q4+bdt,0,1);\nc4+=(sin(q4*twopi+z4*ch*4)-c4)*min(.3,dt*4);\nz4=tanh(sin(p4*twopi+c4*ch*5)+z4*ch*.7);\na=osc(floor(oscA),p4,q4,z4,fl,ch,dt);b=osc(floor(oscB),q4,p4,z4,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP4=wrap(subP4+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP4*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne4+g*(raw-filterTwo4));v2=filterTwo4+g*v1;filterOne4=2*v1-filterOne4;filterTwo4=2*v2-filterTwo4;\ntarget=gate4>0?1:0;env4+=(target-env4)*(1-exp(-1/(samplerate*(target>env4?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note4%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP4,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env4*pow(clamp(velocity4,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger4!=handoverSeen4){handoverL4=previousL4;handoverR4=previousR4;handoverPhase4=0;handoverSeen4=trigger4;}\nhandoverMix4=handoverPhase4*handoverPhase4*(3-2*handoverPhase4);\nnextL4=mix(handoverL4,value*sqrt((1-pan)/2),handoverMix4);nextR4=mix(handoverR4,value*sqrt((1+pan)/2),handoverMix4);\nhandoverPhase4=min(1,handoverPhase4+1/(samplerate*.005));\npreviousL4=nextL4;previousR4=nextR4;l+=nextL4;r+=nextR4;\n\n\n}else{env4=0;previousL4=0;previousR4=0;}\nif(gate5>0||env5>.00001){\nif(trigger5!=lastTrigger5){if(playmode<=0||env5<.001){smNote5=note5;env5=0;smP5=pressure5;smS5=slide5;smBend5=bend5+masterbend;noteLfo5=0;}lastTrigger5=trigger5;}\nsmP5+=(pressure5-smP5)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS5+=(slide5-smS5)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend5+=(bend5+masterbend-smBend5)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote5+=(note5-smNote5)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo5=wrap(noteLfo5+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo5:globalLfo)+lfoSpread*5/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP5,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS5-.5)*2*slideDepth;vv=pow(clamp(velocity5,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote5+smBend5+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+5*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np5=wrap(p5+dt*(1+clamp(prior4*pairFM*(.5+coupling*2)+prior7*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q5=wrap(q5+bdt,0,1);\nc5+=(sin(q5*twopi+z5*ch*4)-c5)*min(.3,dt*4);\nz5=tanh(sin(p5*twopi+c5*ch*5)+z5*ch*.7);\na=osc(floor(oscA),p5,q5,z5,fl,ch,dt);b=osc(floor(oscB),q5,p5,z5,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP5=wrap(subP5+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP5*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne5+g*(raw-filterTwo5));v2=filterTwo5+g*v1;filterOne5=2*v1-filterOne5;filterTwo5=2*v2-filterTwo5;\ntarget=gate5>0?1:0;env5+=(target-env5)*(1-exp(-1/(samplerate*(target>env5?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note5%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP5,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env5*pow(clamp(velocity5,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger5!=handoverSeen5){handoverL5=previousL5;handoverR5=previousR5;handoverPhase5=0;handoverSeen5=trigger5;}\nhandoverMix5=handoverPhase5*handoverPhase5*(3-2*handoverPhase5);\nnextL5=mix(handoverL5,value*sqrt((1-pan)/2),handoverMix5);nextR5=mix(handoverR5,value*sqrt((1+pan)/2),handoverMix5);\nhandoverPhase5=min(1,handoverPhase5+1/(samplerate*.005));\npreviousL5=nextL5;previousR5=nextR5;l+=nextL5;r+=nextR5;\n\n\n}else{env5=0;previousL5=0;previousR5=0;}\nif(gate6>0||env6>.00001){\nif(trigger6!=lastTrigger6){if(playmode<=0||env6<.001){smNote6=note6;env6=0;smP6=pressure6;smS6=slide6;smBend6=bend6+masterbend;noteLfo6=0;}lastTrigger6=trigger6;}\nsmP6+=(pressure6-smP6)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS6+=(slide6-smS6)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend6+=(bend6+masterbend-smBend6)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote6+=(note6-smNote6)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo6=wrap(noteLfo6+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo6:globalLfo)+lfoSpread*6/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP6,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS6-.5)*2*slideDepth;vv=pow(clamp(velocity6,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote6+smBend6+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+6*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np6=wrap(p6+dt*(1+clamp(prior7*pairFM*(.5+coupling*2)+prior0*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q6=wrap(q6+bdt,0,1);\nc6+=(sin(q6*twopi+z6*ch*4)-c6)*min(.3,dt*4);\nz6=tanh(sin(p6*twopi+c6*ch*5)+z6*ch*.7);\na=osc(floor(oscA),p6,q6,z6,fl,ch,dt);b=osc(floor(oscB),q6,p6,z6,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP6=wrap(subP6+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP6*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne6+g*(raw-filterTwo6));v2=filterTwo6+g*v1;filterOne6=2*v1-filterOne6;filterTwo6=2*v2-filterTwo6;\ntarget=gate6>0?1:0;env6+=(target-env6)*(1-exp(-1/(samplerate*(target>env6?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note6%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP6,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env6*pow(clamp(velocity6,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger6!=handoverSeen6){handoverL6=previousL6;handoverR6=previousR6;handoverPhase6=0;handoverSeen6=trigger6;}\nhandoverMix6=handoverPhase6*handoverPhase6*(3-2*handoverPhase6);\nnextL6=mix(handoverL6,value*sqrt((1-pan)/2),handoverMix6);nextR6=mix(handoverR6,value*sqrt((1+pan)/2),handoverMix6);\nhandoverPhase6=min(1,handoverPhase6+1/(samplerate*.005));\npreviousL6=nextL6;previousR6=nextR6;l+=nextL6;r+=nextR6;\n\n\n}else{env6=0;previousL6=0;previousR6=0;}\nif(gate7>0||env7>.00001){\nif(trigger7!=lastTrigger7){if(playmode<=0||env7<.001){smNote7=note7;env7=0;smP7=pressure7;smS7=slide7;smBend7=bend7+masterbend;noteLfo7=0;}lastTrigger7=trigger7;}\nsmP7+=(pressure7-smP7)*(1-exp(-1/(samplerate*max(.0005,pressureLag*.001))));\nsmS7+=(slide7-smS7)*(1-exp(-1/(samplerate*max(.0005,slideLag*.001))));\nsmBend7+=(bend7+masterbend-smBend7)*(1-exp(-1/(samplerate*max(.0005,bendLag*.001))));\nsmNote7+=(note7-smNote7)*(1-exp(-1/(samplerate*(playmode>0?max(glide,.001):.001))));\nnoteLfo7=wrap(noteLfo7+lfoFrequency/samplerate,0,1);\nlfphase=wrap((lfoRetrigger>0?noteLfo7:globalLfo)+lfoSpread*7/8,0,1);\nlf=sin(lfphase*twopi);\nif(lfoShape==1){lf=1-4*abs(lfphase-.5);}\nif(lfoShape==2){lf=2*lfphase-1;}\nif(lfoShape==3){lf=1-2*lfphase;}\nif(lfoShape==4){lf=lfphase<.5?1:-1;}\npv=pow(clamp(smP7,0,1),clamp(pressureCurve,.25,3))*pressureDepth;\nsv=(smS7-.5)*2*slideDepth;vv=pow(clamp(velocity7,0,1),clamp(velocityCurve,.25,3))*velocityDepth;lv=lf*lfoDepth;\nmodCut=(pressureTarget==1?pv:0)+(slideTarget==1?sv:0)+(velocityTarget==1?vv:0)+(lfoTarget==1?lv:0);\nmodFold=(pressureTarget==2?pv:0)+(slideTarget==2?sv:0)+(velocityTarget==2?vv:0)+(lfoTarget==2?lv:0);\nmodChaos=(pressureTarget==3?pv:0)+(slideTarget==3?sv:0)+(velocityTarget==3?vv:0)+(lfoTarget==3?lv:0);\nmodBlend=(pressureTarget==4?pv:0)+(slideTarget==4?sv:0)+(velocityTarget==4?vv:0)+(lfoTarget==4?lv:0);\nmodRatio=(pressureTarget==5?pv:0)+(slideTarget==5?sv:0)+(velocityTarget==5?vv:0)+(lfoTarget==5?lv:0);\nmodPitch=(pressureTarget==6?pv:0)+(slideTarget==6?sv:0)+(velocityTarget==6?vv:0)+(lfoTarget==6?lv:0);\nmodPan=(pressureTarget==7?pv:0)+(slideTarget==7?sv:0)+(velocityTarget==7?vv:0)+(lfoTarget==7?lv:0);\nmodAmp=(pressureTarget==8?pv:0)+(slideTarget==8?sv:0)+(velocityTarget==8?vv:0)+(lfoTarget==8?lv:0);\n\nfreq=min(samplerate*.2,440*pow(2,(smNote7+smBend7+modPitch*2-69)/12));\nfreq*=1+sin(slow*twopi+7*.31)*clamp(drift,0,1)*.002;\ndt=freq/samplerate;ch=clamp(chaos+modChaos,0,1);fl=clamp(fold+modFold*.65,0,1);mixOsc=clamp(blend+modBlend,0,1);\np7=wrap(p7+dt*(1+clamp(prior6*pairFM*(.5+coupling*2)+prior1*groupFM*(.5+coupling*2),-.8,.8)),0,1);bdt=min(.45,dt*clamp(ratio*pow(2,modRatio*2),.125,8)*(1.0006+drift*.003));q7=wrap(q7+bdt,0,1);\nc7+=(sin(q7*twopi+z7*ch*4)-c7)*min(.3,dt*4);\nz7=tanh(sin(p7*twopi+c7*ch*5)+z7*ch*.7);\na=osc(floor(oscA),p7,q7,z7,fl,ch,dt);b=osc(floor(oscB),q7,p7,z7,fl,ch,bdt);\nraw=a*(1-mixOsc)+b*mixOsc;\nsubP7=wrap(subP7+dt*.5,0,1); raw=raw*(1-sub*.45)+sin(subP7*twopi)*sub;\nraw=tanh(raw*(1+bite*5))/(1+bite*1.8);\ncut=clamp(cutoff*pow(2,modCut*4),40,min(16000,samplerate*.3));\ng=tan(pi*cut/samplerate);k=2-1.8*clamp(resonance,0,.95);a1=1/(1+g*(g+k));\nv1=a1*(filterOne7+g*(raw-filterTwo7));v2=filterTwo7+g*v1;filterOne7=2*v1-filterOne7;filterTwo7=2*v2-filterTwo7;\ntarget=gate7>0?1:0;env7+=(target-env7)*(1-exp(-1/(samplerate*(target>env7?max(.0005,attack):max(.025,release)))));\npan=clamp((playmode>0?0:((note7%12)/11-.5)*travel)+modPan,-.95,.95);\ntouchGain=(1-pressureAmp)+pressureAmp*pow(clamp(smP7,0,1),clamp(pressureCurve,.25,3));\nvalue=tanh(v2)*env7*pow(clamp(velocity7,0,1),clamp(velocityCurve,.25,3))*touchGain*clamp(1+modAmp,0,2)*.32;\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger7!=handoverSeen7){handoverL7=previousL7;handoverR7=previousR7;handoverPhase7=0;handoverSeen7=trigger7;}\nhandoverMix7=handoverPhase7*handoverPhase7*(3-2*handoverPhase7);\nnextL7=mix(handoverL7,value*sqrt((1-pan)/2),handoverMix7);nextR7=mix(handoverR7,value*sqrt((1+pan)/2),handoverMix7);\nhandoverPhase7=min(1,handoverPhase7+1/(samplerate*.005));\npreviousL7=nextL7;previousR7=nextR7;l+=nextL7;r+=nextR7;\n\n}else{env7=0;previousL7=0;previousR7=0;}\nprior0=z0*env0;\nprior1=z1*env1;\nprior2=z2*env2;\nprior3=z3*env3;\nprior4=z4*env4;\nprior5=z5*env5;\nprior6=z6*env6;\nprior7=z7*env7;\nout1=clamp(tanh(l*12)*gain*mutegain,-.891251,.891251);out2=clamp(tanh(r*12)*gain*mutegain,-.891251,.891251);out3=0;",
                  "numinlets": 0,
                  "numoutlets": 3
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    100,
                    650,
                    60,
                    22
                  ],
                  "text": "out 1"
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "patching_rect": [
                    190,
                    650,
                    60,
                    22
                  ],
                  "text": "out 2"
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    280,
                    650,
                    60,
                    22
                  ],
                  "text": "out 3"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    0
                  ],
                  "destination": [
                    "obj-2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    1
                  ],
                  "destination": [
                    "obj-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    2
                  ],
                  "destination": [
                    "obj-4",
                    0
                  ]
                }
              }
            ]
          },
          "varname": "dsp",
          "numinlets": 1,
          "numoutlets": 3,
          "text": "gen~"
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "plugout~"
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "live.menu",
          "patching_rect": [
            40,
            350,
            110,
            55
          ],
          "varname": "oscA",
          "presentation": 1,
          "presentation_rect": [
            15,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Oscillator A",
              "parameter_shortname": "Osc A",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 11,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Coupled",
                "Turbulent",
                "Pendulum",
                "Razor",
                "Reed",
                "Sine",
                "Triangle",
                "Saw",
                "Pulse",
                "FM",
                "Metal",
                "Glass"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Coupled",
            "Turbulent",
            "Pendulum",
            "Razor",
            "Reed",
            "Sine",
            "Triangle",
            "Saw",
            "Pulse",
            "FM",
            "Metal",
            "Glass"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_oscA",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Osc A",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "live.menu",
          "patching_rect": [
            185,
            350,
            110,
            55
          ],
          "varname": "oscB",
          "presentation": 1,
          "presentation_rect": [
            105,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Oscillator B",
              "parameter_shortname": "Osc B",
              "parameter_initial": [
                5
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 11,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Coupled",
                "Turbulent",
                "Pendulum",
                "Razor",
                "Reed",
                "Sine",
                "Triangle",
                "Saw",
                "Pulse",
                "FM",
                "Metal",
                "Glass"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Coupled",
            "Turbulent",
            "Pendulum",
            "Razor",
            "Reed",
            "Sine",
            "Triangle",
            "Saw",
            "Pulse",
            "FM",
            "Metal",
            "Glass"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_oscB",
          "presentation": 1,
          "presentation_rect": [
            105,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Osc B",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "live.dial",
          "patching_rect": [
            330,
            350,
            110,
            55
          ],
          "varname": "blend",
          "presentation": 1,
          "presentation_rect": [
            195,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Osc blend",
              "parameter_shortname": "Osc blend",
              "parameter_initial": [
                0.2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            350,
            110,
            55
          ],
          "varname": "ratio",
          "presentation": 1,
          "presentation_rect": [
            285,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "B ratio",
              "parameter_shortname": "B ratio",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.125,
              "parameter_mmax": 8,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "live.dial",
          "patching_rect": [
            620,
            350,
            110,
            55
          ],
          "varname": "chaos",
          "presentation": 1,
          "presentation_rect": [
            375,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Chaos",
              "parameter_shortname": "Chaos",
              "parameter_initial": [
                0.26
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "live.dial",
          "patching_rect": [
            765,
            350,
            110,
            55
          ],
          "varname": "fold",
          "presentation": 1,
          "presentation_rect": [
            465,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Fold",
              "parameter_shortname": "Fold",
              "parameter_initial": [
                0.2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "live.dial",
          "patching_rect": [
            910,
            350,
            110,
            55
          ],
          "varname": "bite",
          "presentation": 1,
          "presentation_rect": [
            555,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Bite",
              "parameter_shortname": "Bite",
              "parameter_initial": [
                0.25
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "live.dial",
          "patching_rect": [
            1055,
            350,
            110,
            55
          ],
          "varname": "output",
          "presentation": 1,
          "presentation_rect": [
            630,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Output dB",
              "parameter_shortname": "Output dB",
              "parameter_initial": [
                -3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": -36,
              "parameter_mmax": 0,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "live.dial",
          "patching_rect": [
            40,
            435,
            110,
            55
          ],
          "varname": "cutoff",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Cutoff Hz",
              "parameter_shortname": "Cutoff Hz",
              "parameter_initial": [
                4200
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 40,
              "parameter_mmax": 16000,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "live.dial",
          "patching_rect": [
            185,
            435,
            110,
            55
          ],
          "varname": "resonance",
          "presentation": 1,
          "presentation_rect": [
            105,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Resonance",
              "parameter_shortname": "Resonance",
              "parameter_initial": [
                0.2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 0.95,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "live.dial",
          "patching_rect": [
            330,
            435,
            110,
            55
          ],
          "varname": "attack",
          "presentation": 1,
          "presentation_rect": [
            195,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Attack sec",
              "parameter_shortname": "Attack",
              "parameter_initial": [
                0.002
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.0005,
              "parameter_mmax": 5,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            435,
            110,
            55
          ],
          "varname": "release",
          "presentation": 1,
          "presentation_rect": [
            285,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Release sec",
              "parameter_shortname": "Release",
              "parameter_initial": [
                1.3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.025,
              "parameter_mmax": 12,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "live.dial",
          "patching_rect": [
            620,
            435,
            110,
            55
          ],
          "varname": "sub",
          "presentation": 1,
          "presentation_rect": [
            375,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Sub",
              "parameter_shortname": "Sub",
              "parameter_initial": [
                0.12
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "live.dial",
          "patching_rect": [
            765,
            435,
            110,
            55
          ],
          "varname": "travel",
          "presentation": 1,
          "presentation_rect": [
            465,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Width",
              "parameter_shortname": "Width",
              "parameter_initial": [
                0.4
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "live.dial",
          "patching_rect": [
            910,
            435,
            110,
            55
          ],
          "varname": "glide",
          "presentation": 1,
          "presentation_rect": [
            555,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Glide sec",
              "parameter_shortname": "Glide sec",
              "parameter_initial": [
                0.065
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.001,
              "parameter_mmax": 2,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "live.menu",
          "patching_rect": [
            1055,
            435,
            110,
            55
          ],
          "varname": "playmode",
          "presentation": 1,
          "presentation_rect": [
            630,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Playing",
              "parameter_shortname": "Playing",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Poly",
                "Lead"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Poly",
            "Lead"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_playmode",
          "presentation": 1,
          "presentation_rect": [
            630,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Playing",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "live.dial",
          "patching_rect": [
            40,
            520,
            110,
            55
          ],
          "varname": "velocityCurve",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Velocity curve",
              "parameter_shortname": "V curve",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.25,
              "parameter_mmax": 3,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "live.dial",
          "patching_rect": [
            185,
            520,
            110,
            55
          ],
          "varname": "pressureCurve",
          "presentation": 1,
          "presentation_rect": [
            105,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pressure curve",
              "parameter_shortname": "Z curve",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.25,
              "parameter_mmax": 3,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "live.dial",
          "patching_rect": [
            330,
            520,
            110,
            55
          ],
          "varname": "pressureAmp",
          "presentation": 1,
          "presentation_rect": [
            195,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pressure to amp",
              "parameter_shortname": "Pressure to amp",
              "parameter_initial": [
                0.2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            520,
            110,
            55
          ],
          "varname": "pressureLag",
          "presentation": 1,
          "presentation_rect": [
            285,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pressure lag ms",
              "parameter_shortname": "Pressure lag ms",
              "parameter_initial": [
                2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.5,
              "parameter_mmax": 30,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "live.dial",
          "patching_rect": [
            620,
            520,
            110,
            55
          ],
          "varname": "bendLag",
          "presentation": 1,
          "presentation_rect": [
            375,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Bend lag ms",
              "parameter_shortname": "Bend lag ms",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.5,
              "parameter_mmax": 20,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "live.dial",
          "patching_rect": [
            765,
            520,
            110,
            55
          ],
          "varname": "slideLag",
          "presentation": 1,
          "presentation_rect": [
            465,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Slide lag ms",
              "parameter_shortname": "Slide lag ms",
              "parameter_initial": [
                3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.5,
              "parameter_mmax": 40,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "live.dial",
          "patching_rect": [
            910,
            520,
            110,
            55
          ],
          "varname": "bendrange",
          "presentation": 1,
          "presentation_rect": [
            555,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Note bend st",
              "parameter_shortname": "Note bend st",
              "parameter_initial": [
                48
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 1,
              "parameter_mmax": 96,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "live.menu",
          "patching_rect": [
            1055,
            520,
            110,
            55
          ],
          "varname": "zone",
          "presentation": 1,
          "presentation_rect": [
            630,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "MPE zone",
              "parameter_shortname": "MPE zone",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Lower / Ch 1",
                "Upper / Ch 16"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Lower / Ch 1",
            "Upper / Ch 16"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_zone",
          "presentation": 1,
          "presentation_rect": [
            630,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "MPE zone",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "mpe_note",
          "presentation": 1,
          "presentation_rect": [
            15,
            143,
            532,
            18
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "X = pitch / Y = CC74 / Z = pressure. Curve 1 is linear; below 1 lifts light touches. Attack is on TONE.",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "live.menu",
          "patching_rect": [
            40,
            605,
            110,
            55
          ],
          "varname": "pressureTarget",
          "presentation": 1,
          "presentation_rect": [
            15,
            78,
            105,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pressure / Z to",
              "parameter_shortname": "Pressure / Z to",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 8,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Off",
                "Cutoff",
                "Fold",
                "Chaos",
                "Osc blend",
                "B ratio",
                "Pitch",
                "Pan",
                "Amp"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Off",
            "Cutoff",
            "Fold",
            "Chaos",
            "Osc blend",
            "B ratio",
            "Pitch",
            "Pan",
            "Amp"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_pressureTarget",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            105,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Pressure / Z to",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "live.dial",
          "patching_rect": [
            185,
            605,
            110,
            55
          ],
          "varname": "pressureDepth",
          "presentation": 1,
          "presentation_rect": [
            124,
            52,
            56,
            70
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pressure / Z depth",
              "parameter_shortname": "Pressure / Z depth",
              "parameter_initial": [
                0.65
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": -1,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "live.menu",
          "patching_rect": [
            330,
            605,
            110,
            55
          ],
          "varname": "slideTarget",
          "presentation": 1,
          "presentation_rect": [
            188,
            78,
            105,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Slide / Y to",
              "parameter_shortname": "Slide / Y to",
              "parameter_initial": [
                2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 8,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Off",
                "Cutoff",
                "Fold",
                "Chaos",
                "Osc blend",
                "B ratio",
                "Pitch",
                "Pan",
                "Amp"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Off",
            "Cutoff",
            "Fold",
            "Chaos",
            "Osc blend",
            "B ratio",
            "Pitch",
            "Pan",
            "Amp"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_slideTarget",
          "presentation": 1,
          "presentation_rect": [
            188,
            58,
            105,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Slide / Y to",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            605,
            110,
            55
          ],
          "varname": "slideDepth",
          "presentation": 1,
          "presentation_rect": [
            296,
            52,
            56,
            70
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Slide / Y depth",
              "parameter_shortname": "Slide / Y depth",
              "parameter_initial": [
                0.65
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": -1,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "live.menu",
          "patching_rect": [
            620,
            605,
            110,
            55
          ],
          "varname": "velocityTarget",
          "presentation": 1,
          "presentation_rect": [
            360,
            78,
            105,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Strike velocity to",
              "parameter_shortname": "Strike velocity to",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 8,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Off",
                "Cutoff",
                "Fold",
                "Chaos",
                "Osc blend",
                "B ratio",
                "Pitch",
                "Pan",
                "Amp"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Off",
            "Cutoff",
            "Fold",
            "Chaos",
            "Osc blend",
            "B ratio",
            "Pitch",
            "Pan",
            "Amp"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_velocityTarget",
          "presentation": 1,
          "presentation_rect": [
            360,
            58,
            105,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Strike velocity to",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "live.dial",
          "patching_rect": [
            765,
            605,
            110,
            55
          ],
          "varname": "velocityDepth",
          "presentation": 1,
          "presentation_rect": [
            469,
            52,
            56,
            70
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Strike velocity depth",
              "parameter_shortname": "Strike velocity depth",
              "parameter_initial": [
                0.15
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": -1,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "live.menu",
          "patching_rect": [
            910,
            605,
            110,
            55
          ],
          "varname": "lfoTarget",
          "presentation": 1,
          "presentation_rect": [
            532,
            78,
            105,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "LFO to",
              "parameter_shortname": "LFO to",
              "parameter_initial": [
                6
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 8,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Off",
                "Cutoff",
                "Fold",
                "Chaos",
                "Osc blend",
                "B ratio",
                "Pitch",
                "Pan",
                "Amp"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Off",
            "Cutoff",
            "Fold",
            "Chaos",
            "Osc blend",
            "B ratio",
            "Pitch",
            "Pan",
            "Amp"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_lfoTarget",
          "presentation": 1,
          "presentation_rect": [
            532,
            58,
            105,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "LFO to",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "live.dial",
          "patching_rect": [
            1055,
            605,
            110,
            55
          ],
          "varname": "lfoDepth",
          "presentation": 1,
          "presentation_rect": [
            641,
            52,
            56,
            70
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "LFO depth",
              "parameter_shortname": "LFO depth",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": -1,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "mod_note",
          "presentation": 1,
          "presentation_rect": [
            15,
            143,
            525,
            18
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Choose each destination, then its signed depth. Pressure-to-amp remains an independent control on TOUCH.",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "live.menu",
          "patching_rect": [
            40,
            690,
            110,
            55
          ],
          "varname": "lfoShape",
          "presentation": 1,
          "presentation_rect": [
            15,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "LFO shape",
              "parameter_shortname": "LFO shape",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 4,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Sine",
                "Triangle",
                "Saw up",
                "Saw down",
                "Square"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Sine",
            "Triangle",
            "Saw up",
            "Saw down",
            "Square"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_lfoShape",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "LFO shape",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "live.menu",
          "patching_rect": [
            185,
            690,
            110,
            55
          ],
          "varname": "lfoSync",
          "presentation": 1,
          "presentation_rect": [
            105,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "LFO timing",
              "parameter_shortname": "LFO timing",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Free Hz",
                "Tempo sync"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Free Hz",
            "Tempo sync"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_lfoSync",
          "presentation": 1,
          "presentation_rect": [
            105,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "LFO timing",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "live.menu",
          "patching_rect": [
            330,
            690,
            110,
            55
          ],
          "varname": "lfoBeats",
          "presentation": 1,
          "presentation_rect": [
            195,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "LFO cycle",
              "parameter_shortname": "LFO cycle",
              "parameter_initial": [
                3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 8,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "1/32",
                "1/16",
                "1/8",
                "1/4",
                "1/2",
                "1 bar",
                "2 bars",
                "4 bars",
                "8 bars"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "1/32",
            "1/16",
            "1/8",
            "1/4",
            "1/2",
            "1 bar",
            "2 bars",
            "4 bars",
            "8 bars"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_lfoBeats",
          "presentation": 1,
          "presentation_rect": [
            195,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "LFO cycle",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            690,
            110,
            55
          ],
          "varname": "lfoHz",
          "presentation": 1,
          "presentation_rect": [
            285,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Free rate Hz",
              "parameter_shortname": "Free rate Hz",
              "parameter_initial": [
                5
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.02,
              "parameter_mmax": 30,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "live.menu",
          "patching_rect": [
            620,
            690,
            110,
            55
          ],
          "varname": "lfoRetrigger",
          "presentation": 1,
          "presentation_rect": [
            375,
            78,
            78,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "LFO start",
              "parameter_shortname": "LFO start",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Free running",
                "Each note"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Free running",
            "Each note"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_lfoRetrigger",
          "presentation": 1,
          "presentation_rect": [
            375,
            58,
            78,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "LFO start",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "live.dial",
          "patching_rect": [
            765,
            690,
            110,
            55
          ],
          "varname": "lfoSpread",
          "presentation": 1,
          "presentation_rect": [
            465,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Voice phase",
              "parameter_shortname": "Voice phase",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "live.dial",
          "patching_rect": [
            910,
            690,
            110,
            55
          ],
          "varname": "drift",
          "presentation": 1,
          "presentation_rect": [
            555,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Osc drift",
              "parameter_shortname": "Osc drift",
              "parameter_initial": [
                0.14
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "live.dial",
          "patching_rect": [
            1055,
            690,
            110,
            55
          ],
          "varname": "masterrange",
          "presentation": 1,
          "presentation_rect": [
            630,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Main bend st",
              "parameter_shortname": "Main bend st",
              "parameter_initial": [
                2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 1,
              "parameter_mmax": 24,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "lfo_note",
          "presentation": 1,
          "presentation_rect": [
            15,
            143,
            532,
            18
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Set destination and depth on MODS. Voice phase spreads the cycle through the chord; each-note restarts on strikes.",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "performance_status",
          "presentation": 1,
          "presentation_rect": [
            15,
            121,
            525,
            16
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 9,
          "text": "MPE ready / waiting for notes",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "live.dial",
          "patching_rect": [
            40,
            775,
            110,
            55
          ],
          "varname": "pairFM",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pair FM",
              "parameter_shortname": "Pair FM",
              "parameter_initial": [
                0.18
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 0.8,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "live.dial",
          "patching_rect": [
            185,
            775,
            110,
            55
          ],
          "varname": "groupFM",
          "presentation": 1,
          "presentation_rect": [
            128,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Group cross FM",
              "parameter_shortname": "Group cross FM",
              "parameter_initial": [
                0.08
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 0.8,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "live.dial",
          "patching_rect": [
            330,
            775,
            110,
            55
          ],
          "varname": "coupling",
          "presentation": 1,
          "presentation_rect": [
            240,
            58,
            78,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Group energy",
              "parameter_shortname": "Group energy",
              "parameter_initial": [
                0.25
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "live.text",
          "patching_rect": [
            475,
            775,
            110,
            55
          ],
          "varname": "transport",
          "presentation": 1,
          "presentation_rect": [
            8,
            5,
            38,
            22
          ],
          "parameter_enable": 0,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Transport",
              "parameter_shortname": "Transport",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Play",
                "Stop"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Play",
            "Stop"
          ],
          "texton": "Stop",
          "mode": 1,
          "text": "Clip",
          "fontname": "Arial",
          "fontsize": 9,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "annotation": "This track’s Session clip only. Stop/resume its current or selected clip. Live must already be running. Return/Main: no clip."
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "brand",
          "presentation": 1,
          "presentation_rect": [
            54,
            17,
            178,
            17
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 12,
          "text": "Kuwa Mashine",
          "fontname": "Arial",
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "umenu",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "presets",
          "items": [
            "Choose preset...",
            ",",
            "01  Organismic touch",
            ",",
            "02  Slow network",
            ",",
            "03  Glass pairs",
            ",",
            "04  Tight pulses",
            ",",
            "05  Broken chorus"
          ],
          "presentation": 1,
          "presentation_rect": [
            238,
            5,
            160,
            22
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "bgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend preset"
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "tab",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "tabs",
          "tabs": [
            "OSC",
            "TONE",
            "TOUCH",
            "MODS",
            "LFO",
            "COUPLE"
          ],
          "presentation": 1,
          "presentation_rect": [
            412,
            5,
            228,
            22
          ],
          "numinlets": 1,
          "numoutlets": 3,
          "fontname": "Arial",
          "fontsize": 10,
          "bgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "htabcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "htextcolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "tabcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend page"
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "live.text",
          "patching_rect": [
            620,
            775,
            110,
            55
          ],
          "varname": "follow",
          "presentation": 1,
          "presentation_rect": [
            602,
            144,
            110,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Global scale",
              "parameter_shortname": "Global scale",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Manual scale",
                "Live scale"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Use Live scale",
            "Following Live"
          ],
          "texton": "Following Live",
          "mode": 1,
          "text": "Live scale",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "automation": "Manual scale",
          "automationon": "Live scale"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "live.text",
          "patching_rect": [
            765,
            775,
            110,
            55
          ],
          "varname": "panic",
          "presentation": 1,
          "presentation_rect": [
            648,
            5,
            64,
            22
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Panic",
              "parameter_shortname": "Panic",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Ready",
                "Muted"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Mute",
            "MUTED"
          ],
          "texton": "MUTED",
          "mode": 1,
          "text": "Mute",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "automation": "Ready",
          "automationon": "Muted"
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "scale_status",
          "presentation": 0,
          "presentation_rect": [
            553,
            145,
            161,
            16
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Live scale: waiting",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "patching_rect": [
            800,
            230,
            140,
            22
          ],
          "varname": "control",
          "numinlets": 1,
          "numoutlets": 3,
          "text": "js kuwa-eightfold-control-v2-ui3.js"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "patching_rect": [
            800,
            170,
            100,
            22
          ],
          "text": "live.thisdevice"
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "message",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "ready"
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            250,
            90,
            22
          ],
          "numinlets": 1,
          "numoutlets": 9,
          "text": "plugsync~"
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "change"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend running"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "adstatus sr"
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "expr 60. * $f2 / max($f1, 1.)"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "change 0."
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend tempo"
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param oscA"
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param oscB"
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param blend"
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param ratio"
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param chaos"
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param fold"
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param bite"
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param output"
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param cutoff"
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param resonance"
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param attack"
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param release"
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param sub"
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param travel"
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param glide"
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param playmode"
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param velocityCurve"
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pressureCurve"
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pressureAmp"
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pressureLag"
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param bendLag"
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param slideLag"
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param bendrange"
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param zone"
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pressureTarget"
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pressureDepth"
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param slideTarget"
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param slideDepth"
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param velocityTarget"
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param velocityDepth"
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoTarget"
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoDepth"
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoShape"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoSync"
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoBeats"
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoHz"
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoRetrigger"
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param lfoSpread"
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param drift"
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param masterrange"
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pairFM"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param groupFM"
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param coupling"
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param transport"
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param follow"
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param panic"
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "midiin"
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "engine",
          "numinlets": 1,
          "numoutlets": 1,
          "text": "js kuwa-eightfold-midi-ui3.js"
        }
      },
      {
        "box": {
          "id": "obj-901",
          "maxclass": "newobj",
          "text": "live.banks",
          "varname": "nsDefaultBanks",
          "patching_rect": [
            1740,
            1740,
            70,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-2000",
          "varname": "device_identity",
          "maxclass": "comment",
          "patching_rect": [
            20,
            3000,
            130,
            22
          ],
          "presentation": 1,
          "presentation_rect": [
            54,
            0,
            178,
            18
          ],
          "fontname": "Arial",
          "fontface": 1,
          "fontsize": 12,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "text": "NoteFold MPE"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-1",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1",
            1
          ],
          "destination": [
            "obj-2",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-65",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
            0
          ],
          "destination": [
            "obj-67",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            0
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
            0
          ],
          "destination": [
            "obj-74",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-74",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            0
          ],
          "destination": [
            "obj-76",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-76",
            0
          ],
          "destination": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-77",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-79",
            0
          ],
          "destination": [
            "obj-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-78",
            1
          ],
          "destination": [
            "obj-80",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            5
          ],
          "destination": [
            "obj-80",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-80",
            0
          ],
          "destination": [
            "obj-81",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-81",
            0
          ],
          "destination": [
            "obj-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-82",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            0
          ],
          "destination": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-83",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            0
          ],
          "destination": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-84",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-7",
            0
          ],
          "destination": [
            "obj-85",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-85",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-8",
            0
          ],
          "destination": [
            "obj-86",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-86",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            0
          ],
          "destination": [
            "obj-87",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-87",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-88",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-89",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-12",
            0
          ],
          "destination": [
            "obj-90",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-90",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-13",
            0
          ],
          "destination": [
            "obj-91",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-91",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
            0
          ],
          "destination": [
            "obj-92",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-92",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            0
          ],
          "destination": [
            "obj-93",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-93",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-16",
            0
          ],
          "destination": [
            "obj-94",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-94",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            0
          ],
          "destination": [
            "obj-95",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-95",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-18",
            0
          ],
          "destination": [
            "obj-96",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-96",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-19",
            0
          ],
          "destination": [
            "obj-97",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-97",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-20",
            0
          ],
          "destination": [
            "obj-98",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-98",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-22",
            0
          ],
          "destination": [
            "obj-99",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-99",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-23",
            0
          ],
          "destination": [
            "obj-100",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-100",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-24",
            0
          ],
          "destination": [
            "obj-101",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-101",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-25",
            0
          ],
          "destination": [
            "obj-102",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-102",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-103",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-103",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-27",
            0
          ],
          "destination": [
            "obj-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-104",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-28",
            0
          ],
          "destination": [
            "obj-105",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-105",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-29",
            0
          ],
          "destination": [
            "obj-106",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-106",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-32",
            0
          ],
          "destination": [
            "obj-107",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-107",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-34",
            0
          ],
          "destination": [
            "obj-108",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-108",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-35",
            0
          ],
          "destination": [
            "obj-109",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-109",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            0
          ],
          "destination": [
            "obj-110",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-110",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-38",
            0
          ],
          "destination": [
            "obj-111",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-111",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-112",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-112",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-113",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-113",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-114",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-114",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-115",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            0
          ],
          "destination": [
            "obj-116",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            0
          ],
          "destination": [
            "obj-117",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-117",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            0
          ],
          "destination": [
            "obj-118",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-118",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-52",
            0
          ],
          "destination": [
            "obj-119",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-119",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-54",
            0
          ],
          "destination": [
            "obj-120",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-120",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
            0
          ],
          "destination": [
            "obj-121",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-121",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-122",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-122",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            0
          ],
          "destination": [
            "obj-123",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-123",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-124",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-124",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-125",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-125",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            0
          ],
          "destination": [
            "obj-126",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-126",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-68",
            0
          ],
          "destination": [
            "obj-127",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-127",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-69",
            0
          ],
          "destination": [
            "obj-128",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-128",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-129",
            0
          ],
          "destination": [
            "obj-130",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            2
          ],
          "destination": [
            "obj-130",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-130",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "kuwa-eightfold-control-v2-ui3.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "kuwa-eightfold-midi-ui3.js",
        "type": "TEXT",
        "implicit": 1
      }
    ],
    "latency": 0,
    "project": {
      "version": 1,
      "creationdate": 3590052838,
      "modificationdate": 3590052838,
      "viewrect": [
        0.0,
        0.0,
        300.0,
        500.0
      ],
      "autoorganize": 1,
      "hideprojectwindow": 1,
      "showdependencies": 1,
      "autolocalize": 0,
      "contents": {
        "patchers": {}
      },
      "layout": {},
      "searchpath": {},
      "detailsvisible": 0,
      "amxdtype": 1768515945,
      "readonly": 0,
      "devpathtype": 0,
      "devpath": ".",
      "sortmode": 0,
      "viewmode": 0
    },
    "autosave": 0,
    "parameters": {
      "obj-3": [
        "Oscillator A",
        "Oscillator A",
        0
      ],
      "obj-5": [
        "Oscillator B",
        "Oscillator B",
        0
      ],
      "obj-7": [
        "Osc blend",
        "Osc blend",
        0
      ],
      "obj-8": [
        "B ratio",
        "B ratio",
        0
      ],
      "obj-9": [
        "Chaos",
        "Chaos",
        0
      ],
      "obj-10": [
        "Fold",
        "Fold",
        0
      ],
      "obj-11": [
        "Bite",
        "Bite",
        0
      ],
      "obj-12": [
        "Output dB",
        "Output dB",
        0
      ],
      "obj-13": [
        "Cutoff Hz",
        "Cutoff Hz",
        0
      ],
      "obj-14": [
        "Resonance",
        "Resonance",
        0
      ],
      "obj-15": [
        "Attack sec",
        "Attack sec",
        0
      ],
      "obj-16": [
        "Release sec",
        "Release sec",
        0
      ],
      "obj-17": [
        "Sub",
        "Sub",
        0
      ],
      "obj-18": [
        "Width",
        "Width",
        0
      ],
      "obj-19": [
        "Glide sec",
        "Glide sec",
        0
      ],
      "obj-20": [
        "Playing",
        "Playing",
        0
      ],
      "obj-22": [
        "Velocity curve",
        "Velocity curve",
        0
      ],
      "obj-23": [
        "Pressure curve",
        "Pressure curve",
        0
      ],
      "obj-24": [
        "Pressure to amp",
        "Pressure to amp",
        0
      ],
      "obj-25": [
        "Pressure lag ms",
        "Pressure lag ms",
        0
      ],
      "obj-26": [
        "Bend lag ms",
        "Bend lag ms",
        0
      ],
      "obj-27": [
        "Slide lag ms",
        "Slide lag ms",
        0
      ],
      "obj-28": [
        "Note bend st",
        "Note bend st",
        0
      ],
      "obj-29": [
        "MPE zone",
        "MPE zone",
        0
      ],
      "obj-32": [
        "Pressure / Z to",
        "Pressure / Z to",
        0
      ],
      "obj-34": [
        "Pressure / Z depth",
        "Pressure / Z depth",
        0
      ],
      "obj-35": [
        "Slide / Y to",
        "Slide / Y to",
        0
      ],
      "obj-37": [
        "Slide / Y depth",
        "Slide / Y depth",
        0
      ],
      "obj-38": [
        "Strike velocity to",
        "Strike velocity to",
        0
      ],
      "obj-40": [
        "Strike velocity depth",
        "Strike velocity depth",
        0
      ],
      "obj-41": [
        "LFO to",
        "LFO to",
        0
      ],
      "obj-43": [
        "LFO depth",
        "LFO depth",
        0
      ],
      "obj-45": [
        "LFO shape",
        "LFO shape",
        0
      ],
      "obj-47": [
        "LFO timing",
        "LFO timing",
        0
      ],
      "obj-49": [
        "LFO cycle",
        "LFO cycle",
        0
      ],
      "obj-51": [
        "Free rate Hz",
        "Free rate Hz",
        0
      ],
      "obj-52": [
        "LFO start",
        "LFO start",
        0
      ],
      "obj-54": [
        "Voice phase",
        "Voice phase",
        0
      ],
      "obj-55": [
        "Osc drift",
        "Osc drift",
        0
      ],
      "obj-56": [
        "Main bend st",
        "Main bend st",
        0
      ],
      "obj-59": [
        "Pair FM",
        "Pair FM",
        0
      ],
      "obj-60": [
        "Group cross FM",
        "Group cross FM",
        0
      ],
      "obj-61": [
        "Group energy",
        "Group energy",
        0
      ],
      "obj-68": [
        "Global scale",
        "Global scale",
        0
      ],
      "obj-69": [
        "Panic",
        "Panic",
        0
      ],
      "parameterbanks": {
        "0": {
          "index": 0,
          "name": "Perform",
          "parameters": [
            "Cutoff Hz",
            "Resonance",
            "Osc blend",
            "Chaos",
            "Release sec",
            "LFO depth",
            "Fold",
            "Output dB"
          ]
        },
        "1": {
          "index": 1,
          "name": "Oscillators",
          "parameters": [
            "Oscillator A",
            "Oscillator B",
            "Osc blend",
            "B ratio",
            "Sub",
            "Width",
            "Fold",
            "Bite"
          ]
        },
        "2": {
          "index": 2,
          "name": "Envelope",
          "parameters": [
            "Attack sec",
            "Release sec",
            "Glide sec",
            "Playing",
            "Velocity curve",
            "Strike velocity depth",
            "Pressure to amp",
            "Output dB"
          ]
        },
        "3": {
          "index": 3,
          "name": "LFO",
          "parameters": [
            "LFO shape",
            "LFO timing",
            "LFO cycle",
            "Free rate Hz",
            "LFO start",
            "Voice phase",
            "LFO to",
            "LFO depth"
          ]
        },
        "4": {
          "index": 4,
          "name": "Network",
          "parameters": [
            "Pair FM",
            "Group cross FM",
            "Group energy",
            "Chaos",
            "B ratio",
            "Osc drift",
            "Fold",
            "Output dB"
          ]
        },
        "5": {
          "index": 5,
          "name": "MPE touch",
          "parameters": [
            "Pressure / Z to",
            "Pressure / Z depth",
            "Slide / Y to",
            "Slide / Y depth",
            "Strike velocity to",
            "Strike velocity depth",
            "Pressure curve",
            "Pressure to amp"
          ]
        },
        "6": {
          "index": 6,
          "name": "MPE setup",
          "parameters": [
            "MPE zone",
            "Note bend st",
            "Main bend st",
            "Bend lag ms",
            "Slide lag ms",
            "Pressure lag ms",
            "Global scale",
            "Panic"
          ]
        }
      }
    },
    "bgcolor": [
      0.9450980392156862,
      0.9333333333333333,
      0.8941176470588236,
      1
    ],
    "is_mpe": 1,
    "external_mpe_tuning_enabled": 0,
    "editing_bgcolor": [
      0.9450980392156862,
      0.9333333333333333,
      0.8941176470588236,
      1
    ]
  }
}
