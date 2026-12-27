#!/usr/bin/env python3
"""Makes a blind knockout from a folder of pictures: two at a time, keep one, until one is left.

    python3 tools/knockout.py FOLDER [--title "Which look?"] [--out knockout.html]

FOLDER holds .png, .jpg, .webp, .gif, or .mp4 and .webm for looks that move. Ten to twenty, all of the same scene and size.
Beside them can lie looks.json, shown only at the end. "phone" is yes, cuts or no: could the target phone run it?

    {"a.png": {"name": "Wet clay", "made": "a render in the engine", "phone": "cuts", "note": "needs half the leaves"}}

The page is one file. Open it, send it, or publish it. At the end it has a button that copies the result as text for the AI.
What to put in, and why it's blind: "The blind knockout" in the guide, 2-deciding.md.
"""
import argparse
import base64
import html
import json
import sys
from pathlib import Path

TYPES = {".png": "image/png", ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".webp": "image/webp", ".gif": "image/gif",
         ".mp4": "video/mp4", ".webm": "video/webm"}
KNOWN = {"name", "made", "phone", "note"}
PHONE = {"yes": "Runs on the phone", "cuts": "Runs with cuts", "no": "Only as a still", "": "Not known whether the phone can run it"}

PAGE = r"""<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<title>@TITLE@</title><style>
*{box-sizing:border-box;margin:0}
html,body{height:100%;background:#17191c;color:#f2f1ee;font:17px/1.4 system-ui,sans-serif}
body{display:flex;flex-direction:column;height:100dvh;padding:env(safe-area-inset-top) env(safe-area-inset-right) env(safe-area-inset-bottom) env(safe-area-inset-left)}
[hidden]{display:none!important}
header{display:flex;align-items:center;gap:12px;padding:8px 12px;min-height:60px}
h1{font-size:17px;font-weight:600;flex:1}
button{font:inherit;color:inherit;background:#33383e;border:0;border-radius:10px;min-height:44px;padding:8px 16px;cursor:pointer}
button:disabled{opacity:.4}button:focus-visible{outline:3px solid #9cc7ff;outline-offset:2px}
#pair{flex:1;min-height:0;display:grid;gap:8px;padding:0 8px 8px;grid-template:1fr 1fr/1fr}
@media(orientation:landscape){#pair{grid-template:1fr/1fr 1fr}}
.side{position:relative;min-height:0;min-width:0}
.keep{position:absolute;inset:0;width:100%;height:100%;padding:0;background:#0e0f11;overflow:hidden}
.keep>*,#big>*{width:100%;height:100%;object-fit:contain;display:block;pointer-events:none}
.look{position:absolute;right:8px;bottom:8px;background:#17191ce0}
#big{position:fixed;inset:0;background:#000;border-radius:0;padding:0;width:100%;height:100%;z-index:2}
#end{flex:1;overflow:auto;padding:4px 16px 32px;max-width:720px;width:100%;margin:auto}
.one{padding:14px 0;border-top:1px solid #3b4046}.one:first-of-type{border:0}
.one img,.one video{max-width:100%;max-height:60vh;display:block;border-radius:10px;margin:8px 0}
.few img,.few video{max-height:34vh}p{margin:4px 0}.dim{color:#b5b9be}h2{font-size:20px;margin:22px 0 4px}
#said{width:100%;min-height:90px;font:inherit;border-radius:10px;border:1px solid #555c64;background:#0e0f11;color:inherit;padding:10px;margin:8px 0}
textarea[readonly]{height:200px}
</style></head><body>
<header><h1 id="ask">@TITLE@</h1><span id="count" class="dim" aria-live="polite"></span><button id="undo">Undo</button></header>
<main id="pair"></main><button id="big" hidden aria-label="Close the full view"></button>
<main id="end" hidden></main>
<script id="looks" type="application/json">@LOOKS@</script>
<script>
"use strict";
const LOOKS=JSON.parse(document.getElementById("looks").textContent),PHONE=@PHONE@;
const $=id=>document.getElementById(id),make=(tag,text,cls)=>{const e=document.createElement(tag);if(text)e.textContent=text;if(cls)e.className=cls;return e};
const KEY="knockout:"+LOOKS.map(l=>l.file+l.src.length).join("|");
let picks=[],order=[];
function shuffle(){order=LOOKS.map((_,i)=>i);for(let i=order.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[order[i],order[j]]=[order[j],order[i]]}}
function keep(){try{localStorage.setItem(KEY,JSON.stringify({order,picks}))}catch(e){}}
try{const was=JSON.parse(localStorage.getItem(KEY));if(was&&was.order.length===LOOKS.length){order=was.order;picks=was.picks}}catch(e){}
if(!order.length)shuffle();
// Everything follows from the order and the picks, so Undo takes one pick away and plays the rest again.
function play(){
  let round=order.slice(),next=[],out=[],i=0;const taps=picks.slice();
  for(;;){
    if(round.length-i===1){next.unshift(round[i]);i++}              // The odd one out goes first in the next round.
    if(i>=round.length){if(next.length===1)return{out:out.concat(next).reverse()};round=next;next=[];i=0;continue}
    if(!taps.length)return{pair:[round[i],round[i+1]]};
    const second=taps.shift();next.push(round[i+second]);out.push(round[i+1-second]);i+=2;
  }
}
function show(look){const film=look.src.startsWith("data:video"),e=make(film?"video":"img");if(film){e.muted=e.loop=e.autoplay=true;e.playsInline=true}else e.alt="";e.src=look.src;return e}
function choose(second){picks.push(second);keep();draw()}
function draw(){
  const now=play();$("undo").disabled=!picks.length;$("pair").hidden=!now.pair;$("end").hidden=!!now.pair;
  $("count").textContent=now.pair?(picks.length+1)+" of "+(LOOKS.length-1):"";
  $("pair").replaceChildren();$("end").replaceChildren();
  if(now.pair)now.pair.forEach((n,at)=>{
    const side=make("div","","side"),b=make("button","","keep"),full=make("button","Full view","look");
    b.setAttribute("aria-label","Keep the "+(at?"second":"first"));b.append(show(LOOKS[n]));b.onclick=()=>choose(at);
    full.onclick=()=>{$("big").replaceChildren(show(LOOKS[n]));$("big").hidden=false;$("big").focus()};
    side.append(b,full);$("pair").append(side)});
  else reveal(now.out);
}
const called=l=>l.name||l.file.replace(/\.\w+$/,"");
function about(l){return[l.made&&"Made as: "+l.made,PHONE[l.phone||""],l.note].filter(Boolean)}
function reveal(out){
  const end=$("end"),card=(n,few)=>{const l=LOOKS[n],d=make("div","",few?"one few":"one");d.append(make("strong",called(l)),show(l));about(l).forEach(t=>d.append(make("p",t,"dim")));return d};
  end.append(make("h2","You kept"),card(out[0]),make("h2","The rest of the last four"));out.slice(1,4).forEach(n=>end.append(card(n,true)));
  if(out.length>4)end.append(make("h2","Out before that, last first"),make("p",out.slice(4).map(n=>called(LOOKS[n])).join(", "),"dim"));
  end.append(make("h2","What do you like about it?"));
  const said=make("textarea");said.id="said";said.setAttribute("aria-label","What do you like about it?");
  const copy=make("button","Copy the result"),again=make("button","Start again"),told=make("p","","dim");
  copy.onclick=async()=>{
    const text=[document.title,"Last four, best first:",...out.slice(0,4).map((n,i)=>(i+1)+". "+called(LOOKS[n])+" ("+LOOKS[n].file+"). "+about(LOOKS[n]).join(". ")),
      out.length>4?"Out before that, last first: "+out.slice(4).map(n=>called(LOOKS[n])).join(", "):"",said.value.trim()?"In my words: "+said.value.trim():""].filter(Boolean).join("\n");
    try{await navigator.clipboard.writeText(text);told.textContent="Copied. Paste it to the AI."}
    catch(e){const t=make("textarea");t.id="said";t.readOnly=true;t.value=text;told.replaceChildren(document.createTextNode("Select this and copy it:"),t);t.select()}
  };
  let sure=false;again.onclick=()=>{if(!sure){sure=true;again.textContent="Forget these picks?";return}picks=[];shuffle();keep();draw()};
  const row=make("p");row.append(copy," ",again);end.append(said,row,told);
}
$("undo").onclick=()=>{picks.pop();keep();draw()};
$("big").onclick=()=>{$("big").hidden=true;$("big").replaceChildren()};
addEventListener("keydown",e=>{
  if(!$("big").hidden){if(e.key==="Escape")$("big").click();return}
  if($("pair").hidden)return;
  if(e.key==="ArrowLeft"||e.key==="ArrowUp")choose(0);if(e.key==="ArrowRight"||e.key==="ArrowDown")choose(1)});
draw();
</script></body></html>
"""


def main():
    ask = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ask.add_argument("folder", type=Path)
    ask.add_argument("--title", default="Which one would you keep?")
    ask.add_argument("--out", type=Path, default=Path("knockout.html"))
    a = ask.parse_args()
    if not a.folder.is_dir():
        ask.error(f"there is no folder {a.folder}")
    files = sorted(p for p in a.folder.iterdir() if p.suffix.lower() in TYPES)
    if len(files) < 2:
        ask.error(f"{a.folder} needs at least two pictures")
    beside = a.folder / "looks.json"
    told = json.loads(beside.read_text(encoding="utf-8")) if beside.exists() else {}
    for name, about in told.items():
        if name not in {f.name for f in files}:
            ask.error(f"looks.json speaks of {name}, which isn't in {a.folder}")
        if set(about) - KNOWN or about.get("phone", "") not in PHONE:
            ask.error(f"looks.json, {name}: only {', '.join(sorted(KNOWN))}, and phone is yes, cuts or no")
    unknown = [f.name for f in files if not told.get(f.name, {}).get("phone")]
    if unknown:
        print("Nothing says whether the phone could run these, so the reveal can't warn about a winner: " + ", ".join(unknown), file=sys.stderr)

    looks = [{"file": f.name, **told.get(f.name, {}),
              "src": f"data:{TYPES[f.suffix.lower()]};base64," + base64.b64encode(f.read_bytes()).decode()} for f in files]
    page = PAGE.replace("@TITLE@", html.escape(a.title)).replace("@PHONE@", json.dumps(PHONE))
    a.out.write_text(page.replace("@LOOKS@", json.dumps(looks).replace("<", "\\u003c")), encoding="utf-8")
    size = a.out.stat().st_size / 1e6
    print(f"{a.out}: {len(files)} looks, {len(files) - 1} taps, {size:.1f} MB")
    if size > 15:
        print("That is a lot for a phone. Save the pictures as .jpg or .webp, about 1200 across.", file=sys.stderr)


if __name__ == "__main__":
    main()
