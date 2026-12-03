// Kings Dental Specialists — October 2026 monthly report. Run: node build_report_oct.js
// Same forest/cream theme as previous decks. Plain language for the practice owner.
//
const pptxgen = require("pptxgenjs");
const p = new pptxgen();
p.layout = "LAYOUT_WIDE";
const W = 13.33;
const GREEN="14331B", PANEL="1E4127", CREAM="F4F3DA", DIM="AEB89B", GOLD="E4B84A", MUTED="6B7F5B", RED="D08770", DARK="14331B", GOOD="3E7D3A";
const HEAD="Arial", SERIF="Cambria", BODY="Calibri";

const bg=(s)=>{ s.background={color:GREEN}; };
const rule=(s,y)=>s.addShape(p.ShapeType.line,{x:0.7,y,w:W-1.4,h:0,line:{color:CREAM,width:1}});
function tag(s,n){ s.addShape(p.ShapeType.roundRect,{x:0.7,y:0.55,w:1.5,h:0.42,rectRadius:0.21,fill:{color:PANEL},line:{color:CREAM,width:0.75}});
  s.addText([{text:"SECTION  ",options:{color:DIM}},{text:String(n),options:{color:CREAM,bold:true}}],{x:0.7,y:0.55,w:1.5,h:0.42,align:"center",valign:"middle",fontFace:HEAD,fontSize:10}); }
const title=(s,t)=>s.addText(t,{x:0.7,y:1.05,w:W-1.4,h:0.85,fontFace:HEAD,fontSize:33,bold:true,color:CREAM});
const sub=(s,t)=>s.addText(t,{x:0.7,y:1.78,w:11.8,h:0.4,fontFace:BODY,fontSize:13,color:DIM});
const foot=(s,t,y=6.95,c=CREAM)=>s.addText(t,{x:0.7,y,w:W-1.4,h:0.45,fontFace:SERIF,fontSize:14,italic:true,color:c});
function card(s,x,y,w,h){ s.addShape(p.ShapeType.roundRect,{x,y,w,h,rectRadius:0.12,fill:{color:PANEL},line:{color:"2E5636",width:1}}); }
const CB={ barDir:"col", varyColors:true, showLegend:false, showValue:true, dataLabelColor:CREAM, dataLabelFontFace:HEAD,
  dataLabelFontSize:14, dataLabelFontBold:true, catAxisLabelColor:CREAM, catAxisLabelFontFace:HEAD, catAxisLabelFontSize:12,
  valAxisHidden:true, catGridLine:{style:"none"}, valGridLine:{style:"none"}, plotArea:{fill:{color:GREEN}},
  chartArea:{fill:{color:GREEN},border:{pt:0,color:GREEN}}, barGapWidthPct:50 };
function numbered(s,items,y0,rowH,fs1=14.5,fs2=11.5,circle=true){
  let y=y0; items.forEach((it,i)=>{
    if(circle){ s.addShape(p.ShapeType.ellipse,{x:0.7,y,w:0.46,h:0.46,fill:{color:GOLD}});
      s.addText(String(i+1),{x:0.7,y,w:0.46,h:0.46,align:"center",valign:"middle",fontFace:HEAD,fontSize:14,bold:true,color:GREEN}); }
    else { s.addShape(p.ShapeType.roundRect,{x:0.7,y,w:0.52,h:0.52,rectRadius:0.1,fill:{color:PANEL},line:{color:GOLD,width:1.25}});
      s.addText(String(i+1),{x:0.7,y,w:0.52,h:0.52,align:"center",valign:"middle",fontFace:HEAD,fontSize:16,bold:true,color:GOLD}); }
    s.addText([{text:it[0]+"\n",options:{fontFace:HEAD,fontSize:fs1,bold:true,color:CREAM}},{text:it[1],options:{fontFace:BODY,fontSize:fs2,color:DIM}}],
      {x:1.38,y:y-0.06,w:W-2.1,h:rowH,valign:"middle"});
    y+=rowH; });
}

//
// Sources (pulled 23 Nov 2026): Google Ads monthly windows data\window\monthly\*-oct.json (1-31 Oct),
// keyword-*.json (Jun-Nov), weekly + 11-22 Nov pulls; leads sheet export data\leads-2026-11-23.xlsx
// (spam removed, aggregates only, no names); revenue from earlier decks (Oct: no bookings);
// Facebook Oct figures from the user (GBP139, 21 results). Change log: docs/handoff/01 §6.

// 1. Title
let s=p.addSlide(); bg(s); rule(s,1.9);
s.addText("Kings Dental Specialists",{x:0.7,y:2.1,w:W-1.4,h:1.9,fontFace:HEAD,fontSize:58,bold:true,color:CREAM});
rule(s,4.25);
s.addText("Monthly Report",{x:0.7,y:4.45,w:6,h:0.5,fontFace:HEAD,fontSize:16,color:CREAM});
s.addText("October 2026",{x:W-4.7,y:4.45,w:4,h:0.5,align:"right",fontFace:SERIF,fontSize:16,italic:true,color:GOLD});

// 2. At a glance
s=p.addSlide(); bg(s); tag(s,"01"); title(s,"October at a Glance"); sub(s,"September compared with October");
const rows=[
  ["Patient enquiries (website form)","32","35","busiest month of 2026",true],
  ["Dentist enquiries (Facebook)","35","21","−40%",false],
  ["Facebook cost per dentist enquiry","£3.91","£6.62","+69%",false],
  ["Google ad spend","£927","£1,129","budget up 20% on 13 Oct",null],
  ["Google cost per patient enquiry","£29","£32","+10%",null],
  ["Patients who booked","1","0","see sections 03 and 04",false],
];
const cA=6.0,cB=9.45,cw=3.2;
s.addText("SEPTEMBER",{x:cA,y:2.2,w:cw,h:0.35,align:"center",fontFace:HEAD,fontSize:13,bold:true,color:DIM,charSpacing:2});
s.addText("OCTOBER",{x:cB,y:2.2,w:cw,h:0.35,align:"center",fontFace:HEAD,fontSize:13,bold:true,color:GOLD,charSpacing:2});
let y=2.6; rows.forEach(r=>{
  s.addShape(p.ShapeType.roundRect,{x:0.7,y,w:W-1.4,h:0.62,rectRadius:0.08,fill:{color:CREAM}});
  s.addText(r[0],{x:0.95,y,w:5,h:0.62,valign:"middle",fontFace:SERIF,fontSize:15,bold:true,color:DARK});
  s.addText(r[1],{x:cA,y,w:cw,h:0.62,align:"center",valign:"middle",fontFace:HEAD,fontSize:21,bold:true,color:DARK});
  s.addText([{text:r[2]+"  ",options:{fontSize:21,bold:true,color:DARK}},{text:r[3],options:{fontSize:10.5,bold:true,color:r[4]===true?GOOD:(r[4]===false?RED:"7A8670")}}],
    {x:cB,y,w:cw,h:0.62,align:"center",valign:"middle",fontFace:HEAD});
  y+=0.7; });
foot(s,"Your busiest enquiry month of the year, and no bookings. This report explains why and what we have changed.",6.92);

// 3. Enquiry trend
s=p.addSlide(); bg(s); tag(s,"02"); title(s,"Enquiries Keep Coming In"); sub(s,"Patient enquiries through your website form each month, 2026 (spam removed)");
s.addChart(p.ChartType.bar,[{name:"Enquiries",labels:["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct"],values:[18,23,27,14,20,27,20,34,32,35]}],
  Object.assign({},CB,{x:0.8,y:2.3,w:7.6,h:4.3,chartColors:[MUTED,MUTED,MUTED,MUTED,MUTED,MUTED,MUTED,MUTED,MUTED,GOLD]}));
card(s,8.75,2.3,3.85,4.3);
s.addText("October was your busiest month of the year.",{x:9.05,y:2.6,w:3.3,h:1.0,fontFace:SERIF,fontSize:17,bold:true,color:GOLD});
s.addText("35 people asked about treatment, and 24 of them came straight from your Google ads.",{x:9.05,y:3.65,w:3.3,h:1.2,fontFace:BODY,fontSize:13,color:CREAM});
s.addText("Getting people to enquire is not the problem. Turning enquiries into bookings is.",{x:9.05,y:5.0,w:3.3,h:1.0,fontFace:BODY,fontSize:13,italic:true,color:DIM});

// 4. Funnel
s=p.addSlide(); bg(s); tag(s,"03"); title(s,"Where the Enquiries Went"); sub(s,"From enquiry to booking: summer (July–August) compared with September–October");
s.addChart(p.ChartType.bar,[{name:"July–August",labels:["Enquired","Spoken to","Booked"],values:[54,33,7]},{name:"September–October",labels:["Enquired","Spoken to","Booked"],values:[67,27,1]}],
  Object.assign({},CB,{x:0.8,y:2.3,w:7.6,h:4.1,varyColors:false,chartColors:[MUTED,GOLD],showLegend:true,legendPos:"b",legendColor:CREAM,legendFontFace:HEAD,legendFontSize:12}));
card(s,8.75,2.3,3.85,4.1);
s.addText("More enquiries, fewer conversations, almost no bookings.",{x:9.05,y:2.55,w:3.3,h:0.95,fontFace:SERIF,fontSize:17,bold:true,color:GOLD});
s.addText("In October, 17 of 35 people were never spoken to.",{x:9.05,y:3.55,w:3.3,h:0.65,fontFace:BODY,fontSize:13,color:CREAM});
s.addText("Over the summer, 1 in 5 people spoken to booked. Since September it is 1 in 27.",{x:9.05,y:4.25,w:3.3,h:0.9,fontFace:BODY,fontSize:13,color:CREAM});
s.addText("Both steps matter: reaching people, and what they hear when we do.",{x:9.05,y:5.35,w:3.3,h:0.8,fontFace:BODY,fontSize:12.5,italic:true,color:DIM});

// 5. Leads analysis
s=p.addSlide(); bg(s); tag(s,"03"); title(s,"What Your Enquiry Sheet Tells Us"); sub(s,"October's 35 enquiries, and patterns across 2026");
numbered(s,[
 ["Half of the enquiries are never spoken to","17 of 35 in October. Each enquiry gets one call, so anyone who misses it is lost."],
 ["People we do reach are booking less often","Summer: 1 in 5 booked. September–October: 1 in 27. Something changed in the conversation or in who is enquiring."],
 ["About 1 in 6 is the wrong fit","Looking for the NHS, contacted the wrong practice, or too far away (6 in October)."],
 ["3 booked with another dentist","People in pain book with whoever answers first."],
 ["Weekend enquiries book at half the weekday rate","5% against 10% this year. 14 of October's 35 enquiries came at the weekend."],
 ["6 said “maybe later”","They are still waiting for a second call."],
],2.35,0.74);

// 6. What we found on our side
s=p.addSlide(); bg(s); tag(s,"04"); title(s,"What We Found on Our Side"); sub(s,"Spend on the general search “dentist in Kingston”, by month (£)");
s.addChart(p.ChartType.bar,[{name:"£",labels:["Jun","Jul","Aug","Sep","Oct","Nov 1–22"],values:[1,3,0,50,75,143]}],
  Object.assign({},CB,{x:0.8,y:2.3,w:6.4,h:3.9,dataLabelFormatCode:"£#,##0",chartColors:[MUTED,MUTED,MUTED,RED,RED,RED]}));
card(s,7.55,2.3,5.05,4.45);
const f6=[["Google drifted to general searches.","People searching for a regular, often NHS, dentist. This started in September, when bookings fell."],
          ["Some searches were for other practices by name.","Banning, Dental Beauty, Pearl and others: about £180 in 30 days."],
          ["Our extraction ads said “Cheapest Extractions Nearby”.","That invites bargain hunters to a specialist practice."],
          ["Google was rewarded for every enquiry, not every booking.","So it chased the cheapest enquiries."]];
let fy=2.45; f6.forEach(f=>{ s.addText([{text:f[0]+"\n",options:{fontFace:HEAD,fontSize:12.5,bold:true,color:GOLD}},{text:f[1],options:{fontFace:BODY,fontSize:11,color:CREAM}}],
  {x:7.8,y:fy,w:4.6,h:1.0,valign:"top"}); fy+=1.05; });
s.addText("Checked and working: your enquiry form, Google's tracking, and ads shown only in your area.",{x:0.8,y:6.35,w:6.4,h:0.5,fontFace:BODY,fontSize:11,italic:true,color:DIM});

// 7. What we did
s=p.addSlide(); bg(s); tag(s,"05"); title(s,"What We Changed"); sub(s,"October and November, in plain terms");
numbered(s,[
 ["13 Oct: ads only reach people in your area","Stopped partner websites, blocked NHS and “free” searches, and raised the budget by 20%."],
 ["21 Oct: moved money to root canal & extraction","Halved the weakest campaign, paused a costly root canal ad and blocked more “free” searches."],
 ["23 Nov: blocked 23 other practices' names","Plus two far-away towns that kept appearing (Bournemouth, Preston)."],
 ["23 Nov: stopped the general “dentist in Kingston” search","And the “Kings dental clinic” search, which cost £51 in a month with no enquiries."],
 ["23 Nov: replaced the “cheapest extraction” ad","New message: private specialist clinic, 0% finance, and “ask whether your tooth can be saved”."],
 ["23 Nov: checked the whole enquiry trail","Form, tracking and your enquiry sheet all match. Nothing is being lost on the website."],
],2.35,0.74);

// 8. First results
s=p.addSlide(); bg(s); tag(s,"05"); title(s,"First Results"); sub(s,"Since the October changes");
const r8=[["100%","of ad spend reaches people in your area","was 71% in September"],["£0","spent on partner websites","was £194 in September"],["£20","per enquiry on root canal & extraction","11–22 November"]];
let cx=0.7; r8.forEach(c=>{ card(s,cx,2.45,3.85,2.6);
  s.addText(c[0],{x:cx,y:2.7,w:3.85,h:0.95,align:"center",fontFace:HEAD,fontSize:40,bold:true,color:GOLD});
  s.addText(c[1],{x:cx+0.25,y:3.7,w:3.35,h:0.75,align:"center",fontFace:HEAD,fontSize:14,bold:true,color:CREAM});
  s.addText(c[2],{x:cx+0.25,y:4.45,w:3.35,h:0.45,align:"center",fontFace:BODY,fontSize:12,color:DIM}); cx+=4.12; });
foot(s,"The 23 November changes need 2–3 weeks to settle. We will judge them on booked patients, not clicks.",5.45);
s.addText("One root canal patient booked on 2 November.",{x:0.7,y:6.0,w:W-1.4,h:0.45,fontFace:BODY,fontSize:13,color:DIM});

// 9. Six months
s=p.addSlide(); bg(s); tag(s,"06"); title(s,"Since April"); sub(s,"Treatment booked by patients who found you through Google, by month");
s.addChart(p.ChartType.bar,[{name:"Booked",labels:["April","May–June","July","August","September","October"],values:[155,1720,1225,2620,125,0]}],
  Object.assign({},CB,{x:0.8,y:2.3,w:7.6,h:4.2,dataLabelFormatCode:"£#,##0",chartColors:[MUTED,MUTED,MUTED,MUTED,RED,RED]}));
card(s,8.75,2.3,3.85,4.2);
s.addText("Since April:",{x:9.05,y:2.5,w:3.3,h:0.4,fontFace:BODY,fontSize:13,color:DIM});
s.addText("£4,824 on Google ads → £5,845 of booked treatment.",{x:9.05,y:2.9,w:3.3,h:0.95,fontFace:SERIF,fontSize:16,bold:true,color:CREAM});
s.addText("Every £1 has returned £1.21",{x:9.05,y:4.0,w:3.3,h:0.75,fontFace:SERIF,fontSize:17,bold:true,color:GOLD});
s.addText("before any follow-up treatment. It was £1.58 at the end of August.",{x:9.05,y:4.8,w:3.3,h:0.7,fontFace:BODY,fontSize:12,color:CREAM});
s.addText("Two slow months. Getting back to the summer's level is the goal of every change in this report.",{x:9.05,y:5.55,w:3.3,h:0.8,fontFace:BODY,fontSize:12.5,italic:true,color:DIM});
s.addText("April spend estimated from the April report. May–June covers two months.",{x:0.8,y:6.6,w:7.6,h:0.35,fontFace:BODY,fontSize:10,color:DIM});

// 10. Facebook
s=p.addSlide(); bg(s); tag(s,"07"); title(s,"Facebook: Dentist CPD Campaign"); sub(s,"Dentists who enquired each month");
s.addChart(p.ChartType.bar,[{name:"Dentist enquiries",labels:["May","June","July","August","September","October"],values:[57,46,36,32,35,21]}],
  Object.assign({},CB,{x:0.8,y:2.3,w:7.0,h:3.6,chartColors:[MUTED,MUTED,MUTED,MUTED,MUTED,GOLD]}));
const fb=[["May","£99","£1.74"],["June","£134","£2.91"],["July","£135","£3.75"],["August","£156","£4.88"],["September","£137","£3.91"],["October","£139","£6.62"]];
s.addText("Cost per enquiry",{x:0.8,y:5.95,w:7,h:0.3,fontFace:HEAD,fontSize:11,bold:true,color:DIM});
let fx=0.8; fb.forEach((f,i)=>{ s.addText([{text:f[2],options:{fontSize:15,bold:true,color:i===5?GOLD:CREAM}},{text:"\n"+f[1]+" spent",options:{fontSize:10,color:DIM}}],
  {x:fx,y:6.25,w:1.15,h:0.7,align:"center",fontFace:HEAD}); fx+=1.17; });
card(s,8.2,2.3,4.4,4.6);
s.addText("21 dentists for £139",{x:8.5,y:2.55,w:3.9,h:0.6,fontFace:SERIF,fontSize:20,bold:true,color:GOLD});
s.addText("£6.62 each",{x:8.5,y:3.15,w:3.9,h:0.45,fontFace:SERIF,fontSize:16,color:CREAM});
s.addText("Same spend as September, fewer enquiries. Facebook reported a payment problem on 21 October, which can pause ads for a few days.",{x:8.5,y:3.75,w:3.9,h:1.4,fontFace:BODY,fontSize:13,color:CREAM});
s.addText("227 dentist enquiries since May.",{x:8.5,y:5.3,w:3.9,h:0.45,fontFace:BODY,fontSize:13,bold:true,color:CREAM});
s.addText("Source: Meta Ads Manager.",{x:8.5,y:6.2,w:3.9,h:0.4,fontFace:BODY,fontSize:10,color:DIM});

// 11. Questions
s=p.addSlide(); bg(s); tag(s,"08"); title(s,"Questions for You"); sub(s,"Your answers decide what we change next");
numbered(s,[
 ["Could each enquiry get a second call the same day?","And a text when nobody answers. Half of October's enquiries were never reached."],
 ["Your website says “We usually reply within 24 hours”. Could we promise faster?","People in pain book with whoever calls first."],
 ["Did anything change on the phones in September?","Staff, opening hours, appointment availability, prices or the call script?"],
 ["Do you want extraction patients, and at what price?","Extraction is now Google's biggest spend. If not, we move it to root canal."],
 ["Do you place implants, and at what price?","If not, we move the implant budget into root canal treatment."],
 ["Can someone call October's 6 “maybe later” enquiries?","We can send you the list."],
 ["What did the 2 November patient book, and for how much?","So we can tell Google what a real booking looks like."],
 ["Is the Facebook payment problem from 21 October fixed?","It may explain October's lower dentist numbers."],
],2.3,0.6,13.5,11,false);

// 12. Next
s=p.addSlide(); bg(s); tag(s,"09"); title(s,"What We'll Do Next");
numbered(s,[
 ["Let the 23 November changes settle","2–3 weeks. We will judge them on booked patients, not clicks."],
 ["Send every booking back to Google","So it learns who books, not just who enquires. Starting with the 2 November patient."],
 ["Refresh the main root canal ad","Remove “affordable” from it once the extraction change has shown its effect."],
 ["Keep your budget the same","And move it towards root canal, your best-booking treatment, as bookings recover."],
 ["Spam protection for the enquiry form","12 fake submissions this year. Your team should only phone real people."],
],2.3,0.9,15,12.5,false);

// 13. Thanks
s=p.addSlide(); bg(s); rule(s,3.05);
s.addText("Thank You",{x:0.7,y:3.2,w:W-1.4,h:1.1,fontFace:HEAD,fontSize:54,bold:true,color:CREAM});
rule(s,4.55);
s.addText("Kings Dental Specialists  ·  October 2026",{x:0.7,y:4.7,w:W-1.4,h:0.5,fontFace:SERIF,fontSize:15,italic:true,color:GOLD});

const path=require("path");
p.writeFile({fileName:path.join(__dirname,"Kings Dental Specialists - Oct report.pptx")}).then(f=>console.log("WROTE",f));
