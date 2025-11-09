//D = getDirectory("plugins")+"/1 CamoEvo/Populations/DinoCon_Rank_Desert/";
//run("1 Evolve Loop", "select=["+D+"] measure=[Calculator 00 DINO Rank]");
close("*");
setBackgroundColor(244, 244, 244);

print(1);


setBatchMode(false);
run("ROI Manager...");
roiManager("Show None");
setBatchMode(true);

screenScales = getDirectory("plugins") + "2 CamoReq/GameModule/screenScales.txt";
screenSettings = File.openAsString(screenScales);
screenSettings = split(screenSettings, "\n");
interfaceX = parseFloat(screenSettings[0] );
interfaceY = parseFloat( screenSettings[1] );
interfaceW = parseFloat( screenSettings[2] );
interfaceH = parseFloat( screenSettings[3] );
gameARatio = parseFloat( screenSettings[4] );

interfaceHeight = interfaceH;
interfaceWidth = interfaceH*gameARatio;

      shift=1;
      ctrl=2; 
      rightButton=4;
      alt=8;
      leftButton=16;



// Functions
//...........................................................
function scaleScreen() {

run("Select None");
run("Canvas Size...", "width="+interfaceWidth+" height="+interfaceHeight+" position=Center");
setBatchMode("show");
setLocation(interfaceX, interfaceY, interfaceW, interfaceH);
}


function waitForLeftClick() {
im = getTitle();
run("Select None");
setTool("arrow");
noClick=1;
Tg=getTitle();

while(noClick){
if(!isOpen(Tg)){ 
close("*"); 
exit; 
}
getCursorLoc(mouseX, mouseY, mouseZ, flag); 
if(flag&leftButton!=0){ 
 
 noClick=0;
 return newArray(mouseX,mouseY);
 
 if(!isOpen(im)){close("*"); exit}
}
wait(75);
}
}


function waitForNoClick(slice) {
run("Select None");
setTool("arrow");
Click=1;
while(Click){
setSlice(slice);
getCursorLoc(mouseX, mouseY, mouseZ, flag); 
if(flag&leftButton!=0){ 
}else{
 Click=0;
}
wait(75);
}
}



close("*");
setBatchMode(true);


DemoD = getDirectory("Plugins")+"DinoEvo_Project/SVP/";
DemoR = getDirectory("Plugins")+"DinoEvo_Project/SVP/Results/";
File.openSequence(DemoD+"/Loading/");
rename("Loading");



// Step 1: Open Main Menu
//...........................................................
open(DemoD+"/Main/00.png");
scaleScreen();


open(DemoD+"/Main/01.png");
scaleScreen();
click = waitForLeftClick();
close();


// Step 2: Obtain Game Choice
//...........................................................
if(click[0] < getWidth()/2){
Game = "Raptor";
}else {
Game = "Psittaco";
}

if(Game=="Psittaco"){
open(DemoD+"/Main/04.png");
scaleScreen();
click = waitForLeftClick();
close();

//Return to main menu
if(click[0] > getWidth()/2 && click[1] < getHeight()*0.45){
run("CamoDino Demo");
exit 
}

if(click[0] < getWidth()/2){
D = getDirectory("plugins")+"/1 CamoEvo/Populations/SVP_Psittaco_Desert/";
}else {
D = getDirectory("plugins")+"/1 CamoEvo/Populations/SVP_Psittaco_Forest/";
}



}



if(Game=="Raptor"){
open(DemoD+"/Main/02.png");
scaleScreen();
click = waitForLeftClick();
close();

//Return to main menu
if(click[0] > getWidth()/2 && click[1] < getHeight()*0.45){
run("CamoDino Demo");
exit 
}

if(click[0] < getWidth()/2){
D = getDirectory("plugins")+"/1 CamoEvo/Populations/SVP_Veloci_Desert/";
}else {
D = getDirectory("plugins")+"/1 CamoEvo/Populations/SVP_Veloci_Forest/";
}


}


aD = D+"AlgorithmSettings.txt";
pD = D+"Settings_Population.txt";




// Step 3: Run Game
//...........................................................

selectImage("Loading");
scaleScreen();




if(isOpen("Loading")){
selectImage("Loading");
 run("Animation Options...", "speed="+6);
doCommand("Start Animation");
run("Select None");
} else{
close("*"); exit
}


g=1;
while(g){

if(Game=="Psittaco") run("1 Evolve", "select=["+D+"] measure=[Calculator 00 SVP Rankosaurus]");
if(Game=="Raptor") run("1 Evolve", "select=["+D+"] measure=[Calculator 00 SVP Speed]");



fD = getFileList(D);
GenPat=newArray();
Generation=-1;
for(i=0; i<fD.length;i++){
if(startsWith(fD[i],"GenPat")) Generation=Generation+1;
}


waitForNoClick(1);


open(DemoD+"/Main/06.png");
setFont("SansSerif", 30);
setColor(52,88,71);

text = "Number of Generations = " + (Generation);

// Get approximate width in pixels
textWidth = getStringWidth(text);

// Draw the text so it’s centered horizontally
x = (getWidth() - textWidth)/2;
y = getHeight()/2 + 15;  // vertical: baseline adjustment
drawString(text, x, y);

scaleScreen();

waitForNoClick(1);

click = waitForLeftClick();
g = 0;


//Return to main menu
if(click[0] > getWidth()/2 && click[1] < getHeight()*0.45){
run("CamoDino Demo");
exit 
}


if(click[0] < getWidth()/2) g= 1;
close();
if(g==1){

	waitForNoClick(1);
	wait(100);

	if(!isOpen("Evolving")){
	File.openSequence(DemoD+"/Evolving/");
	rename("Evolving");
	scaleScreen();
	run("Animation Options...", "speed="+6);
	doCommand("Start Animation");
	}
	selectImage("Evolving");
	
	waitForNoClick(1);




	//Update AlgorithmSettings
	tS = File.openAsString(aD);
	tA = split(tS,"\n");
	tA[3] = parseFloat(tA[3])+1;
	Generation=tA[3];
	dataFile = File.open(aD);
	for(i=0;i<tA.length;i++){
	print(dataFile, tA[i]);
	}
	File.close(dataFile);

	//Update PopulationSettings
	tS = File.openAsString(pD);
	tA = split(tS,"\n");
	tA[1] = "Generation ="+"\t"+Generation+"\t"+"The number of generations, will overide algorithm settings if there are none existing.";
	tS = String.join(tA);
	dataFile = File.open(pD);
	for(i=0;i<tA.length;i++){
	print(dataFile, tA[i]);
	}
	File.close(dataFile);
}


}




// Display Examples;
setBatchMode(true);

File.openSequence(DemoR); rename("results");

fD = getFileList(D);
GenPat=newArray();
Generation=-1;
for(i=0; i<fD.length;i++){
if(startsWith(fD[i],"GenPat")) Generation=Generation+1;
}


dG = D+"/GenPat_"+Generation+"/";
fG = getFileList(dG);

dO = D+"/GenPat_"+0+"/";
oG = getFileList(dO);


// Example Dinosaurs
//.................................................................................
w=1280;
h=720;

if(Game=="Psittaco")open(getDirectory("Plugins")+"/1 CamoEvo/Targets/DinoEvo_Psittaco/Mask.png");
if(Game=="Raptor")open(getDirectory("Plugins")+"/1 CamoEvo/Targets/DinoEvo_Veloci/Mask.png");
wr=getWidth();
hr=getHeight();
hr = (hr/wr)*269;
wr = 269;
run("Size...", "width="+wr+" height="+hr+" depth=1 interpolation=None");



for(i=0;i<3;i++){
for(j=0; j<3;j++){
selectImage("Mask.png"); run("Copy"); setPasteMode("Transparent-White");
open(dG+fG[i*3+j]); 
run("Size...", "width="+wr+" height="+hr+" depth=1 interpolation=Bilinear");
run("Min...","value=1"); run("Paste");
run("Copy"); setPasteMode("Transparent-Zero");
wr=getWidth();
hr=getHeight();
close();
selectImage("results");
makeRectangle(w/2+j*(wr+20)-(wr*1.5)-20/2, h*0.43+i*(hr+20),wr,hr);
run("Paste");
}
}
run("Select None");

//Colour Match
//.................................................................................
while(roiManager("count")>0){
roiManager("delete");
}

open(D+"/scenes/01_scene.tif");


rename("Scene"); 
run("To ROI Manager");


w=getWidth()/2;
h=getHeight()/2;


run("Size...", "width="+w+" height="+h+" depth=1 interpolation=Bilinear");
for(i=0;i<3;i++){
roiManager("select",i);
run("Scale... ", "x=0.5 y=0.5");
roiManager("Update");
}


roiManager("select",0);
Roi.getBounds(x,y,w,h);
makeRectangle(x,y,w,h);


run("Scale... ", "x=3 y=4 centered");
Roi.getBounds(x1,y1,w1,h1);
roiManager("Add");

run("Crop");
for(i=0;i<4;i++){
if(i!=2){
roiManager("select",i);
Roi.getBounds(x2,y2,w2,h2);
Roi.move(x2-x1,y2-y1);
}
}



roiManager("select",newArray(0,3));
roiManager("XOR");
roiManager("Add");


run("Select None");
run("Duplicate...", "title=lab");
run("Lab Stack");
roiManager("select",roiManager("count")-1);
setSlice(1); bgL=getValue("Mean");
setSlice(2); bgA=getValue("Mean");
setSlice(3); bgB=getValue("Mean");
if(isOpen("lab")) close("lab");




selectImage("results");

ColourResults1 = File.openAsString(D+"Results_Colour_"+0+".txt");
ColourResults1=split(ColourResults1,"\n");
match1=newArray(ColourResults1.length-1);
lum1=newArray(ColourResults1.length-1);
hue1=newArray(ColourResults1.length-1);
rg1=newArray(ColourResults1.length-1);
for(i=0;i<match1.length;i++){
ts = split(ColourResults1[i+1],"\t");
tgL=parseFloat(ts[0]);
tgA = parseFloat(ts[1]);
tgB = parseFloat(ts[2]);
match1[i] = pow(pow(tgL-bgL,2)+pow(tgA-bgA,2)+pow(tgB-bgB,2),0.5);
lum1[i] = tgL;
h=Math.atan2(tgB, tgA);
if(h<0)h=2*PI+h;
hue1[i] = h;
rg1[i] = tgA;
}



ColourResults2 = File.openAsString(D+"Results_Colour_"+Generation+".txt");
ColourResults2=split(ColourResults2,"\n");
match2=newArray(ColourResults2.length-1);
lum2=newArray(ColourResults2.length-1);
hue2=newArray(ColourResults2.length-1);
rg2=newArray(ColourResults2.length-1);
for(i=0;i<match2.length;i++){
ts = split(ColourResults2[i+1],"\t");
tgL=parseFloat(ts[0]);
tgA = parseFloat(ts[1]);
tgB = parseFloat(ts[2]);
match2[i] = pow(pow(tgL-bgL,2)+pow(tgA-bgA,2)+pow(tgB-bgB,2),0.5);
lum2[i] = tgL;
h=Math.atan2(tgB, tgA);
if(h<0)h=2*PI+h;
hue2[i] = h;
rg2[i] = tgA;
}


Array.sort(match1);
Array.sort(match2);
w=1280;
h=720;

// helper function for percentile
function percentile(arr, p) {
	n = arr.length;
    index = (n - 1) * p;
    lower = Math.floor(index);
    upper = Math.ceil(index);
    if (lower == upper)
        return arr[lower];
    return arr[lower] + (arr[upper] - arr[lower]) * (index - lower);
}
// Define width scaling
boxWidth = 120;        // width of each box
gap = 250;            // distance between the boxes (increase this to space them apart)
whiskerWidth = 40;    // controls how wide whisker lines are (fixed length)

// Calculate quartiles
Q1_1 = percentile(match1, 0.25);
Q2_1 = percentile(match1, 0.5);
Q3_1 = percentile(match1, 0.75);

Q1_2 = percentile(match2, 0.25);
Q2_2 = percentile(match2, 0.5);
Q3_2 = percentile(match2, 0.75);

Array.getStatistics(match1,min1,max1,mean1);
Array.getStatistics(match2,min2,max2,mean2);

// Normalize to same scale
minMin = min1;
if (minMin > min2) minMin = min2;

maxMax = max1;
if (maxMax < max2) maxMax = max2;

range = maxMax - minMin;

scale = w * 0.20 / range;

Q1_1 = (Q1_1 - minMin) * scale;
Q2_1 = (Q2_1 - minMin) * scale;
Q3_1 = (Q3_1 - minMin) * scale;
min1 = (min1 - minMin) * scale;
max1 = (max1 - minMin) * scale;

Q1_2 = (Q1_2 - minMin) * scale;
Q2_2 = (Q2_2 - minMin) * scale;
Q3_2 = (Q3_2 - minMin) * scale;
min2 = (min2 - minMin) * scale;
max2 = (max2 - minMin) * scale;

// Draw results
selectImage("results");
setSlice(2);

w=1280;
h=720;


// --- Left box (match1) ---
x1 = w/2 - boxWidth/2 - gap/2; // center box1 to the left
yBase = h*0.9;

// Whisker line (fixed width)
makeRectangle(x1 + boxWidth/2 - whiskerWidth/2, yBase - max1, whiskerWidth, 1); run("Set...", "value=0");
makeRectangle(x1 + boxWidth/2 - whiskerWidth/2, yBase - min1, whiskerWidth, 1); run("Set...", "value=0");

// Vertical line (connecting whiskers)
makeRectangle(x1 + boxWidth/2, yBase - max1, 1, max1 - min1); run("Set...", "value=0");


// Box fill
makeRectangle(x1, yBase - Q3_1, boxWidth, Q3_1 - Q1_1);
setForegroundColor(182, 208, 160); run("Fill", "slice");
setForegroundColor(0,0,0); drawRect(x1, yBase - Q3_1, boxWidth, Q3_1 - Q1_1);

// Median line
makeRectangle(x1, yBase - Q2_1, boxWidth, 1); run("Set...", "value=0");



// --- Right box (match2) ---
x2 = w/2 - boxWidth/2 + gap/2; // center box2 to the right

makeRectangle(x2 + boxWidth/2 - whiskerWidth/2, yBase - max2, whiskerWidth, 1); run("Set...", "value=0");
makeRectangle(x2 + boxWidth/2 - whiskerWidth/2, yBase - min2, whiskerWidth, 1); run("Set...", "value=0");
makeRectangle(x2 + boxWidth/2, yBase - max2, 1, max2 - min2); run("Set...", "value=0");


makeRectangle(x2, yBase - Q3_2, boxWidth, Q3_2 - Q1_2);
setForegroundColor(165, 183, 115); run("Fill", "slice");
setForegroundColor(0,0,0); drawRect(x2, yBase - Q3_2, boxWidth, Q3_2 - Q1_2);

makeRectangle(x2, yBase - Q2_2, boxWidth, 1); run("Set...", "value=0");

run("Select None");




//Frequency
//.................................................................................
setSlice(3);

//Luminance
plot_x=261;
plot_y=370;
plot_w=361;
plot_h=209;


	//Start
	min=0;
	max=100;

	nBins = 10;

	hist_1 = newArray(nBins);
	x_1 = newArray(nBins);

	binWidth = (max - min) / nBins;

	for (i = 0; i < lum1.length; i++) {
		bin = floor((lum1[i] - min) / binWidth);
		if (bin < 0) bin = 0;
		if (bin >= nBins) bin = nBins - 1;
		hist_1[bin]++;
	}

	Array.getStatistics(hist_1,min1,max1);

	for (i = 0; i < nBins; i++){
		x_1[i] = plot_x+(min + (i + 0.5) * binWidth)/100 * (plot_w);
		hist_1[i] = (plot_y+plot_h)-hist_1[i]*plot_h/max1;
		
		}
		
		hist_1 = Array.concat(plot_y+plot_h,hist_1,plot_y+plot_h);
		x_1=Array.concat(plot_x,x_1,plot_x+plot_w);
		
	makeSelection("polygone", x_1, hist_1);
	setForegroundColor(182, 208, 160); run("Fill", "slice");
	
	//End
	min=0;
	max=100;

	nBins = 10;

	hist_2 = newArray(nBins);
	x_2 = newArray(nBins);

	binWidth = (max - min) / nBins;

	for (i = 0; i < lum2.length; i++) {
		bin = floor((lum2[i] - min) / binWidth);
		if (bin < 0) bin = 0;
		if (bin >= nBins) bin = nBins - 1;
		hist_2[bin]++;
	}

	Array.getStatistics(hist_2,min1,max1);

	for (i = 0; i < nBins; i++){
		x_2[i] = plot_x+(min + (i + 0.5) * binWidth)/100 * (plot_w);
		hist_2[i] = (plot_y+plot_h)-hist_2[i]*plot_h/max1;
		
		}
		
		hist_2 = Array.concat(plot_y+plot_h,hist_2,plot_y+plot_h);
		x_2=Array.concat(plot_x,x_2,plot_x+plot_w);
		
	makeSelection("polygone", x_2, hist_2);
setForegroundColor(165, 183, 115); run("Fill", "slice");

	
	
	

	
	
//Colour
plot_x=701;
plot_y=370;
plot_w=361;
plot_h=209;


	//Start
	min=0;
	max=2*PI;

	nBins = 10;

	hist_1 = newArray(nBins);
	x_1 = newArray(nBins);

	binWidth = (max - min) / nBins;

	for (i = 0; i < hue1.length; i++) {
		bin = floor((hue1[i] - min) / binWidth);
		if (bin < 0) bin = 0;
		if (bin >= nBins) bin = nBins - 1;
		hist_1[bin]++;
	}

	Array.getStatistics(hist_1,min1,max1);

	for (i = 0; i < nBins; i++){
		x_1[i] = plot_x+(min + (i + 0.5) * binWidth)/max * (plot_w);
		hist_1[i] = (plot_y+plot_h)-hist_1[i]*plot_h/max1;
		
		}
		
		hist_1 = Array.concat(plot_y+plot_h,hist_1,plot_y+plot_h);
		x_1=Array.concat(plot_x,x_1,plot_x+plot_w);
		
	makeSelection("polygone", x_1, hist_1);
	setForegroundColor(182, 208, 160); run("Fill", "slice");
	
	//End
	min=0;
	max=2*PI;

	nBins = 10;

	hist_2 = newArray(nBins);
	x_2 = newArray(nBins);

	binWidth = (max - min) / nBins;

	for (i = 0; i < hue2.length; i++) {
		bin = floor((hue2[i] - min) / binWidth);
		if (bin < 0) bin = 0;
		if (bin >= nBins) bin = nBins - 1;
		hist_2[bin]++;
	}

	Array.getStatistics(hist_2,min1,max1,mean1);

	for (i = 0; i < nBins; i++){
		x_2[i] = plot_x+(min + (i + 0.5) * binWidth)/max * (plot_w);
		hist_2[i] = (plot_y+plot_h)-hist_2[i]*plot_h/max1;
		
		}
		
		hist_2 = Array.concat(plot_y+plot_h,hist_2,plot_y+plot_h);
		x_2=Array.concat(plot_x,x_2,plot_x+plot_w);
		
	makeSelection("polygone", x_2, hist_2);
setForegroundColor(165, 183, 115); run("Fill", "slice");

	
	
setSlice(1);

resultMenu=1;

s=1;

scaleScreen();

while(resultMenu){
setSlice(s);
click = waitForLeftClick();
if(click[0] < getWidth()/2 && click[1] > getHeight()*0.75){
s=s-1; if(s<1) s=1; 	setSlice(s); waitForNoClick(s);}

if(click[0] > getWidth()/2 && click[1] > getHeight()*0.75){
s=s+1; if(s>nSlices) s=nSlices; 	setSlice(s); waitForNoClick(s);}

//Return to main menu
if(click[0] > getWidth()/2 && click[1] < getHeight()*0.45){
run("CamoDino Demo");
exit 
}

}




