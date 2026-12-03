var DEVICE_CONFIG = {"id": "eightfold", "kind": "attractor", "defaults": {"oscA": 0, "oscB": 5, "blend": 0.2, "ratio": 1, "chaos": 0.26, "fold": 0.2, "bite": 0.25, "output": -3, "cutoff": 4200, "resonance": 0.2, "attack": 0.002, "release": 1.3, "sub": 0.12, "travel": 0.4, "glide": 0.065, "playmode": 0, "velocityCurve": 1, "pressureCurve": 1, "pressureAmp": 0.2, "pressureLag": 2, "bendLag": 1, "slideLag": 3, "bendrange": 48, "zone": 0, "pressureTarget": 1, "pressureDepth": 0.65, "slideTarget": 2, "slideDepth": 0.65, "velocityTarget": 1, "velocityDepth": 0.15, "lfoTarget": 6, "lfoDepth": 0, "lfoShape": 0, "lfoSync": 1, "lfoBeats": 3, "lfoHz": 5, "lfoRetrigger": 0, "lfoSpread": 0, "drift": 0.14, "masterrange": 2, "pairFM": 0.18, "groupFM": 0.08, "coupling": 0.25}, "pages": {"oscA": 0, "oscB": 0, "blend": 0, "ratio": 0, "chaos": 0, "fold": 0, "bite": 0, "output": 0, "cutoff": 1, "resonance": 1, "attack": 1, "release": 1, "sub": 1, "travel": 1, "glide": 1, "playmode": 1, "velocityCurve": 2, "pressureCurve": 2, "pressureAmp": 2, "pressureLag": 2, "bendLag": 2, "slideLag": 2, "bendrange": 2, "zone": 2, "mpe_note": 2, "pressureTarget": 3, "pressureDepth": 3, "slideTarget": 3, "slideDepth": 3, "velocityTarget": 3, "velocityDepth": 3, "lfoTarget": 3, "lfoDepth": 3, "mod_note": 3, "lfoShape": 4, "lfoSync": 4, "lfoBeats": 4, "lfoHz": 4, "lfoRetrigger": 4, "lfoSpread": 4, "drift": 4, "masterrange": 4, "lfo_note": 4, "pairFM": 5, "groupFM": 5, "coupling": 5}, "maps": {"lfoBeats": [0.125, 0.25, 0.5, 1, 2, -1, -2, -4, -8]}, "presets": [{"name": "01  Organismic touch", "values": {"output": -3, "pressureAmp": 0.2}}, {"name": "02  Slow network", "values": {"pairFM": 0.42, "groupFM": 0.25, "attack": 0.05, "release": 4, "chaos": 0.35, "output": -3, "pressureAmp": 0.2}}, {"name": "03  Glass pairs", "values": {"pairFM": 0.16, "groupFM": 0.12, "oscA": 11, "oscB": 5, "blend": 0.2, "release": 2, "output": -3, "pressureAmp": 0.2}}, {"name": "04  Tight pulses", "values": {"pairFM": 0.08, "groupFM": 0.08, "oscA": 8, "oscB": 6, "attack": 0.001, "release": 0.2, "output": -3, "pressureAmp": 0.2}}, {"name": "05  Broken chorus", "values": {"pairFM": 0.55, "groupFM": 0.4, "drift": 0.45, "cutoff": 2500, "output": -3, "pressureAmp": 0.2}}]};
autowatch=0; inlets=1; outlets=3;
var C=DEVICE_CONFIG, values={}, api=null, poll=null, activePage=0;
var intervals=[0,2,4,5,7,9,11], root=0, lastScale='', initialized=false, applyingPreset=false;
function named(n){return this.patcher.getnamed(n);}
var nsDspKeys={"attack": 1, "autobend": 1, "barbeats": 1, "bend0": 1, "bend1": 1, "bend2": 1, "bend3": 1, "bend4": 1, "bend5": 1, "bend6": 1, "bend7": 1, "bendLag": 1, "bendrange": 1, "bite": 1, "blend": 1, "chaos": 1, "coupling": 1, "cutoff": 1, "drift": 1, "fold": 1, "gate0": 1, "gate1": 1, "gate2": 1, "gate3": 1, "gate4": 1, "gate5": 1, "gate6": 1, "gate7": 1, "glide": 1, "groupFM": 1, "lfoBeats": 1, "lfoDepth": 1, "lfoHz": 1, "lfoRetrigger": 1, "lfoShape": 1, "lfoSpread": 1, "lfoSync": 1, "lfoTarget": 1, "masterbend": 1, "masterrange": 1, "note0": 1, "note1": 1, "note2": 1, "note3": 1, "note4": 1, "note5": 1, "note6": 1, "note7": 1, "oscA": 1, "oscB": 1, "output": 1, "pairFM": 1, "panic": 1, "playmode": 1, "pressure0": 1, "pressure1": 1, "pressure2": 1, "pressure3": 1, "pressure4": 1, "pressure5": 1, "pressure6": 1, "pressure7": 1, "pressureAmp": 1, "pressureCurve": 1, "pressureDepth": 1, "pressureLag": 1, "pressureTarget": 1, "ratio": 1, "release": 1, "resonance": 1, "running": 1, "s0": 1, "s1": 1, "s10": 1, "s11": 1, "s2": 1, "s3": 1, "s4": 1, "s5": 1, "s6": 1, "s7": 1, "s8": 1, "s9": 1, "scalecount": 1, "scalehost": 1, "slide0": 1, "slide1": 1, "slide2": 1, "slide3": 1, "slide4": 1, "slide5": 1, "slide6": 1, "slide7": 1, "slideDepth": 1, "slideLag": 1, "slideTarget": 1, "sub": 1, "tempo": 1, "travel": 1, "trigger0": 1, "trigger1": 1, "trigger2": 1, "trigger3": 1, "trigger4": 1, "trigger5": 1, "trigger6": 1, "trigger7": 1, "velocity0": 1, "velocity1": 1, "velocity2": 1, "velocity3": 1, "velocity4": 1, "velocity5": 1, "velocity6": 1, "velocity7": 1, "velocityCurve": 1, "velocityDepth": 1, "velocityTarget": 1, "zone": 1};
function emit(k,v){if(nsDspKeys[k])outlet(0,k,v);}
function ui(k,v){var o=named(k);if(o)o.message('set',v);}
function param(k,v){
    var pulse=k==='sample_capture'||k==='captureA'||k==='captureB';
    if(pulse&&v===undefined)v=1;
    values[k]=v;
    if(initialized&&!applyingPreset&&k!=='transport'&&k!=='follow')ui('presets',0);
    if(k==='transport'){nsTransportClick();return;}
    if(k==='follow'){lastScale='';if(v)readscale();else emit('scalehost',0);if(C.kind)outlet(2,'follow',v);return;}
    var map=C.maps&&C.maps[k];
    emit(k,map?map[Math.max(0,Math.min(map.length-1,Math.round(v)))]:v);
    if(C.kind)outlet(2,k,map?map[Math.max(0,Math.min(map.length-1,Math.round(v)))]:v);
    if(pulse&&v>0){values[k]=0;ui(k,0);}
}
function preset(n){
    if(!initialized||n<=0)return;var p=C.presets&&C.presets[n-1];if(!p)return;
    applyingPreset=true;
    var all={},k;for(k in C.defaults)all[k]=C.defaults[k];for(k in p.values)all[k]=p.values[k];
    for(k in all){var o=named(k);if(o)o.message(typeof all[k]==='number'?'float':'symbol',all[k]);}
    applyingPreset=false;ui('presets',n);
}
function page(n){
    activePage=n;
    for(var k in C.pages){var hide=C.pages[k]!==n;var o=named(k);if(o)o.hidden=hide?1:0;
        o=named('label_'+k);if(o)o.hidden=hide?1:0;}
}
function tempo(v){values.tempo=v;emit('tempo',v);if(C.kind)outlet(2,'tempo',v);}
function running(v){emit('running',v);}
function readscale(){
    if(!api||api.id<=0)return;
    try{
        root=Number(api.get('root_note')[0]);
        var name=api.get('scale_name').join(' '), a=api.get('scale_intervals');
        if(!a.length)return;intervals=a.map(Number);
        var key=root+':'+name+':'+intervals.join(',');
        if(values.follow && key!==lastScale){
            emit('scalehost',1);emit('scalecount',intervals.length);
            for(var i=0;i<12;i++)emit('s'+i,intervals[i%intervals.length]);
            outlet(2,'scale',root,intervals.length,intervals.join(' '));
            lastScale=key;
        }
        var notes=['C','C#','D','Eb','E','F','F#','G','Ab','A','Bb','B'];
        var label=named('scale_status');if(label)label.message('set',notes[root]+' '+name+(values.follow?' / following':''));var followButton=named('follow');if(followButton){followButton.message('text','Live scale');followButton.message('texton',notes[root]+' '+name);}
    }catch(e){var label=named('scale_status');if(label)label.message('set','Live scale unavailable');}
}
function tick(){
    if(!api||api.id<=0){try{api=new LiveAPI(null,'live_set');}catch(e){}if(!api||api.id<=0)return;}
    try{nsTransportDisplay();emit('barbeats',Number(api.get('signature_numerator')[0])*4/Number(api.get('signature_denominator')[0]));
        if(values.follow)readscale();
    }catch(e){}
}
function ready(){
    if(initialized)return;initialized=true;
    for(var k in C.defaults){var o=named(k);try{values[k]=o?Number(o.getvalueof()):C.defaults[k];}catch(e){values[k]=C.defaults[k];}}
    for(var k in values)if(k==='sample_capture'||k==='captureA'||k==='captureB'){values[k]=0;var button=named(k);if(button)button.message('mode',1);ui(k,0);}
    try{values.follow=Number(named('follow').getvalueof());}catch(e){values.follow=1;}
    page(0);
    try{api=new LiveAPI(null,'live_set');poll=new Task(tick,this);poll.interval=400;poll.repeat();readscale();}catch(e){}
    for(var k in C.defaults)param(k,values[k]);
    param('follow',values.follow);if(C.kind)outlet(2,'ready');if(nsDefaultBankTask)nsDefaultBankTask.schedule(1800);
}
function notifydeleted(){if(poll)poll.cancel();if(nsDefaultBankTask)nsDefaultBankTask.cancel();nsDisposeClip();}
// Initialization is driven by live.thisdevice, after Live is ready.

// Saved controller banks: resolve against the device's real parameter names.
var nsDefaultBankSpec=[{"name": "Perform", "parameters": ["Cutoff Hz", "Resonance", "Osc blend", "Chaos", "Release sec", "LFO depth", "Fold", "Output dB"]}, {"name": "Oscillators", "parameters": ["Oscillator A", "Oscillator B", "Osc blend", "B ratio", "Sub", "Width", "Fold", "Bite"]}, {"name": "Envelope", "parameters": ["Attack sec", "Release sec", "Glide sec", "Playing", "Velocity curve", "Strike velocity depth", "Pressure to amp", "Output dB"]}, {"name": "LFO", "parameters": ["LFO shape", "LFO timing", "LFO cycle", "Free rate Hz", "LFO start", "Voice phase", "LFO to", "LFO depth"]}, {"name": "Network", "parameters": ["Pair FM", "Group cross FM", "Group energy", "Chaos", "B ratio", "Osc drift", "Fold", "Output dB"]}, {"name": "MPE touch", "parameters": ["Pressure / Z to", "Pressure / Z depth", "Slide / Y to", "Slide / Y depth", "Strike velocity to", "Strike velocity depth", "Pressure curve", "Pressure to amp"]}, {"name": "MPE setup", "parameters": ["MPE zone", "Note bend st", "Main bend st", "Bend lag ms", "Slide lag ms", "Pressure lag ms", "Global scale", "Panic"]}];
var nsDefaultBankOwner=this;
function nsEnsureDefaultBanks(){
 try{
  var d=new LiveAPI(null,'this_device'),count=Number(d.call('get_bank_count')),same=count===nsDefaultBankSpec.length;
  for(var i=0;same&&i<count;i++){
   if(String(d.call('get_bank_name',i))!==nsDefaultBankSpec[i].name){same=false;break;}
   var ids=d.call('get_bank_parameters',i);
   for(var j=0;j<8;j++){var actual=Number(ids[j])<0?'-':String(new LiveAPI(null,'this_device parameters '+ids[j]).get('name'));if(actual!==nsDefaultBankSpec[i].parameters[j]){same=false;break;}}
  }
  if(same)return;
  var b=nsDefaultBankOwner.patcher.getnamed('nsDefaultBanks');
  if(!b){b=nsDefaultBankOwner.patcher.newdefault(1740,1740,'live.banks');b.varname='nsDefaultBanks';}
  for(var i=count-1;i>=0;i--)b.message('delete',i);
  for(var i=0;i<nsDefaultBankSpec.length;i++){var args=['new',i,nsDefaultBankSpec[i].name].concat(nsDefaultBankSpec[i].parameters);b.message.apply(b,args);}
 }catch(e){post('Controller banks: '+e+'\n');}
}
var nsDefaultBankTask=new Task(nsEnsureDefaultBanks,this);

// Clip control is strictly local. Starting Live belongs to Live/Push.
// Keep a bounded set of API handles. The display must never discover a
// selected clip or rebuild the device/track parent chain every 400 ms.
var nsLastTransportClick=0, nsLastClipId=0, nsTrackCache=null;
var nsOwnerChecked=false, nsWatchClip=null, nsWatchSlot=-999, nsSong=null;
var nsProbe=null, nsSlotProbe=null, nsClipProbe=null, nsLastClipUI='';
var nsTrackPath='', nsHasSession=false;
function nsNumber(a){return Number(a instanceof Array?a[0]:a);}
function nsObjectId(a){return Number(a instanceof Array?a[a.length-1]:a)||0;}
function nsTrack(refresh){
 if(!refresh&&nsOwnerChecked)return nsTrackCache;
 nsOwnerChecked=true;
 if(!nsProbe)nsProbe=new LiveAPI(null,'this_device');else nsProbe.path='this_device';
 for(var i=0;i<16&&nsProbe.id>0;i++){
  if(nsProbe.type==='Track'){
   var id=Number(nsProbe.id);
   if(!nsSong)nsSong=new LiveAPI(null,'live_set');
   var ids=nsSong.get('tracks'),index=-1,count=0;
   for(var j=0;j<ids.length;j++)if(ids[j]!=='id'){if(Number(ids[j])===id)index=count;count++;}
   var path=index>=0?'live_set tracks '+index:'';
   if(path!==nsTrackPath){nsWatchSlot=-999;nsLastClipId=0;if(nsWatchClip)nsWatchClip.id=0;}
   nsTrackPath=path;nsHasSession=index>=0;
   if(!nsTrackCache)nsTrackCache=new LiveAPI(null,'id '+id);
   else if(Number(nsTrackCache.id)!==id){nsTrackCache.id=id;nsWatchSlot=-999;nsLastClipId=0;if(nsWatchClip)nsWatchClip.id=0;}
   return nsTrackCache;
  }
  var id=nsObjectId(nsProbe.get('canonical_parent'));if(!id)break;nsProbe.id=id;
 }
 nsTrackCache=null;return null;
}
function nsWatchPlaying(t,i){
 if(i<0)return null;
 if(!nsWatchClip)nsWatchClip=new LiveAPI(null,nsTrackPath+' clip_slots '+i+' clip');
 else if(i!==nsWatchSlot)nsWatchClip.path=nsTrackPath+' clip_slots '+i+' clip';
 nsWatchSlot=i;
 if(nsWatchClip.id>0){nsLastClipId=Number(nsWatchClip.id);return nsWatchClip;}
 return null;
}
function nsOwnSessionClip(c,t){
 if(!c||c.id<=0||nsNumber(c.get('is_arrangement_clip')))return false;
 if(!nsSlotProbe)nsSlotProbe=new LiveAPI(null,'id '+nsObjectId(c.get('canonical_parent')));
 else nsSlotProbe.id=nsObjectId(c.get('canonical_parent'));
 return nsSlotProbe.id>0&&nsObjectId(nsSlotProbe.get('canonical_parent'))===Number(t.id);
}
function nsClipTarget(){
 var t=nsTrack(true);if(!t||!nsHasSession)return null;
 var i=nsNumber(t.get('playing_slot_index'));
 if(i>=0){var c=nsWatchPlaying(t,i);if(c)return c;}
 if(!nsSlotProbe)nsSlotProbe=new LiveAPI(null,'live_set view highlighted_clip_slot');else nsSlotProbe.path='live_set view highlighted_clip_slot';
 var s=nsSlotProbe;
 if(s.id>0&&nsObjectId(s.get('canonical_parent'))===Number(t.id)&&nsNumber(s.get('has_clip'))){
  var id=nsObjectId(s.get('clip'));
  if(!nsClipProbe)nsClipProbe=new LiveAPI(null,'id '+id);else nsClipProbe.id=id;
  if(nsOwnSessionClip(nsClipProbe,t)){nsLastClipId=id;return nsClipProbe;}
 }
 if(nsLastClipId){
  if(!nsClipProbe)nsClipProbe=new LiveAPI(null,'id '+nsLastClipId);else nsClipProbe.id=nsLastClipId;
  if(nsOwnSessionClip(nsClipProbe,t))return nsClipProbe;
 }
 return null;
}
function nsTransportClick(){try{
 var now=Date.now();if(now-nsLastTransportClick<180)return;nsLastTransportClick=now;
 var c=nsClipTarget();if(c){
  if(nsNumber(c.get('is_playing')))c.call('stop');
  else{if(!nsSong)nsSong=new LiveAPI(null,'live_set');if(nsNumber(nsSong.get('is_playing')))c.call('fire');}
 }
 nsTransportDisplay();
}catch(e){post('Local clip: '+e+'\n');}}
function nsClipUI(label,playing){
 var key=label+':'+playing;if(key===nsLastClipUI)return;
 var o=named('transport');if(o){o.message('text',label);o.message('texton',label);o.message('set',playing?1:0);nsLastClipUI=key;}
}
function nsTransportDisplay(){try{
 var t=nsTrack(false),label='No clip',playing=0;
 if(t&&nsHasSession){
  var slot=nsNumber(t.get('playing_slot_index'));
  if(slot>=0)nsWatchPlaying(t,slot);
  if(nsWatchClip&&nsWatchClip.id>0)playing=nsNumber(nsWatchClip.get('is_playing'));
  if(!nsSong)nsSong=new LiveAPI(null,'live_set');
  label=playing?'Stop':nsNumber(nsSong.get('is_playing'))?'Clip':'Host off';
 }
 nsClipUI(label,playing);
}catch(e){nsClipUI('Clip',0);}}
function nsDisposeClip(){
 var handles=[nsTrackCache,nsProbe,nsSlotProbe,nsClipProbe,nsWatchClip,nsSong];
 for(var i=0;i<handles.length;i++)if(handles[i])try{handles[i].id=0;}catch(e){}
 nsTrackCache=nsProbe=nsSlotProbe=nsClipProbe=nsWatchClip=nsSong=null;
 nsOwnerChecked=false;nsLastClipUI='';nsTrackPath='';nsHasSession=false;
}
