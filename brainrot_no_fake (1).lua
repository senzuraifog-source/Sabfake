-- BRAINROT SPAWNER v28 (jeden soubor pro Delta i Xeno)
-- Jen vizualni efekt na tve obrazovce, na server nic neposila.
-- Spousti se timto radkem:
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/senzuraifog-source/brainrot.lua/main/brainrot.lua"))()
local function forXeno()
local function eT(h)
for g,cI in ipairs({
function()
return gethui()
end,
function()
return game:GetService("CoreGui")
end,
function()
return game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end,
})do
if pcall(function()
h.Parent=cI()
end)and h.Parent then
return
end
end
end
local dJ=Instance.new("ScreenGui")
dJ.Name,dJ.DisplayOrder,dJ.ResetOnSpawn="BrainrotSpawnerNotice",1000,false
local bk=Instance.new("TextLabel")
bk.AnchorPoint,bk.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,10)
bk.Size,bk.TextWrapped=UDim2.fromOffset(320,40),true
bk.BackgroundColor3,bk.TextColor3=Color3.fromRGB(24,16,44),Color3.new(1,1,1)
bk.Font,bk.TextSize,bk.Text=Enum.Font.GothamBold,12,"Brainrot Spawner se spouští…"
bk.Parent=dJ
eT(dJ)
local function li()
if not game:IsLoaded()then
game.Loaded:Wait()
end
local function aB(name)
return game:GetService(name)
end
local cP,fJ,by=aB("Players"),aB("ReplicatedStorage"),aB("Workspace")
local dR,gM,hN=aB("RunService"),aB("SoundService"),aB("ProximityPromptService")
local LocalPlayer=cP.LocalPlayer
local aS=LocalPlayer:WaitForChild("PlayerGui")
local k,aQ,insert,find=Color3.fromRGB,Vector3.new,table.insert,string.find
local af,aj=Color3.new(1,1,1),Color3.new()
local eE=type(getgenv)=="function"and getgenv()or _G
if type(eE.BrainrotSpawnerCleanup)=="function"then
pcall(eE.BrainrotSpawnerCleanup)
end
local J,df
local hg={}
local function ba(dh)
insert(hg,dh)
end
local f={
cE=true,
bV=false,
bX={},
bM={},
fB=nil,
A=nil,
gk="nenalezena",
W={},
bp={},
placed={},
D={r={},aW={},money={},cy={},W={},iu=-math.huge},
H={},
}
local H=f.H
local bC=Instance.new("Folder")
bC.Name="BrainrotSpawnerVisuals"
bC.Parent=by
local er={
{d="OG",color=k(255,215,0),eA=aj},
{d="Secret",color=af,eA=aj,ar=af},
{d="Brainrot God",color=k(255,80,80),la=true},
{d="Mythic",color=k(255,80,80)},
{d="Legendary",color=k(255,234,0)},
{d="Epic",color=k(170,0,255)},
{d="Rare",color=k(0,175,255)},
{d="Common",color=k(8,190,66)},
}
local iy={d="Jiné",color=k(160,165,190)}
local kT={
["à"]="a",["á"]="a",["è"]="e",["é"]="e",["ì"]="i",["í"]="i",
["ò"]="o",["ó"]="o",["ù"]="u",["ú"]="u",["ñ"]="n",
}
local function am(p)
local kv=string.gsub(string.lower(tostring(p)),"[\194-\244][\128-\191]*",kT)
return(string.gsub(kv,"[^%w]",""))
end
local function U(p)
return(string.match(string.gsub(tostring(p),"<[^>]->",""),"^%s*(.-)%s*$"))
end
local function aI(p,aD)
local lt=string.lower(p)
for g,kX in ipairs(aD)do
if find(lt,kX,1,true)then
return true
end
end
return false
end
local ih=type(identifyexecutor)=="function"and tostring(identifyexecutor())or"?"
local bs=true
local hM=""
pcall(function()
local last=string.match(readfile("BrainrotSpawner_kde_spadl.txt"),"([^\n]+)%s*$")
if last and not find(last,"v klidu",1,true)then
f.before=last
H["Minule skončilo u"]=last
end
end)
f.log=function(p)
local Q,mb=pcall(function()
return aB("Stats"):GetTotalMemoryUsageMb()
end)
hM=hM..string.format("%.1f %s, %s MB\n",os.clock(),p,Q and tostring(math.floor(tonumber(mb)or 0))or"?")
pcall(function()
writefile("BrainrotSpawner_kde_spadl.txt",hM)
end)
end
f.go=function(p,n)
f.log(p)
J("work","Načítám pomalu, ať hra nespadne… "..n.." %")
task.wait(0.8)
end
f.log("start, "..ih)
task.wait(2)
local iQ="%$[%d%.,]+%a*"
local gp={"K","M","B","T","Qa","Qi"}
local function hX(S)
if type(S)=="number"then
return S>=0 and S<math.huge and S or nil
end
local jY,kN=string.match(tostring(S),"([%d%.]+)%s*(%a*)")
local number=tonumber(jY)
if not number then
return nil
end
for m,name in ipairs(gp)do
if string.lower(kN)==string.lower(name)then
return number*1000^m
end
end
return number
end
local function dM(S)
if not S then
return"?"
end
local eD=0
while S>=1000 and eD<#gp do
S=S/1000
eD=eD+1
end
if eD==0 then
return tostring(math.floor(S))
end
return string.gsub(string.format("%.1f",math.floor(S*10+1e-6)/10),"%.0$","")..gp[eD]
end
local gP=os.clock()
local function cA()
if os.clock()-gP>0.002 then
task.wait()
gP=os.clock()
end
end
f.walk=function(root,cx,skip)
for g,c in ipairs(root:GetChildren())do
cA()
cx(c)
if not skip or not skip(c)then
f.walk(c,cx,skip)
end
end
end
local function iK(eC,cx)
local bY,aX=false,nil
task.spawn(function()
local Q,S=pcall(cx)
aX,bY=Q and S or nil,true
end)
local fN=os.clock()+eC
while not bY and os.clock()<fN do
task.wait()
end
return aX
end
local function aq(dg,lh)
local K,cF=nil,-math.huge
for g,j in ipairs(dg)do
local score=lh(j)
if score and score>cF then
K,cF=j,score
end
end
return K
end
local function B(root)
return root:GetDescendants()
end
local function gH(name,size)
local part=Instance.new("Part")
part.Name,part.Size,part.Transparency,part.Anchored=name,size,1,true
part.CanCollide,part.CanTouch,part.CanQuery,part.CastShadow=false,false,false,false
return part
end
local function gF(aN)
local aO={}
for m,color in ipairs(aN)do
insert(aO,ColorSequenceKeypoint.new((m-1)/(#aN-1),color))
end
return ColorSequence.new(aO)
end
local function gt(l)
return{l:GetComponents()}
end
local function fl(cM)
return type(cM)=="table"and#cM==12 and CFrame.new(table.unpack(cM))or nil
end
local gL="BrainrotSpawner_v10.json"
local v={species={},carry={},sounds={},window={},trade={},detail={},heard={},rules={}}
pcall(function()
local bi=not isfile(gL)
local jr=bi and"BrainrotSpawner_v9.json"or gL
if isfile(jr)then
local jn=aB("HttpService"):JSONDecode(readfile(jr))
for name in pairs(v)do
if type(jn[name])=="table"then
v[name]=jn[name]
end
end
if bi then
for g,L in pairs(v.species)do
L.animation,L.sizes=nil,nil
end
v.rules.stand=nil
end
end
end)
local function ev()
pcall(function()
writefile(gL,aB("HttpService"):JSONEncode(v))
end)
end
local function cC(e)
v.species[e.ab]=v.species[e.ab]or{}
return v.species[e.ab]
end
local function dc(...)
local c=fJ
for g,name in ipairs({...})do
c=c and c:FindFirstChild(name)
end
return c
end
local function gQ(...)
local gD=not bs and dc(...)or nil
return gD and iK(4,function()
local Q,aX=pcall(require,gD)
if not(Q and type(aX)=="table")and type(setthreadidentity)=="function"then
local dQ=type(getthreadidentity)=="function"and getthreadidentity()or 8
setthreadidentity(2)
Q,aX=pcall(require,gD)
setthreadidentity(dQ)
end
return Q and type(aX)=="table"and aX or nil
end)
end
local function hU(name)
for m,rarity in ipairs(er)do
if am(rarity.d)==am(name or"")then
return rarity,m
end
end
return iy,#er+1
end
local lE=[==[#OG
Skibidi Toilet;John Pork;Headless Horseman;Meowl;Strawberry Elephant;Spyder Elephant
500M 550M 650M 700M 750M 1B
500B 500B 650B 650B 750B 1T
#Secret
Gold Egg;Gold Elf;Wheelchair Granny;Coffin Tung Tung Tung Sahur;Jackorilla;Bisonte Giuppitere;Karkerkar Kurkur;La Vacca Saturno Saturnita;Los Matteos;Sammyni Spyderini;Trenostruzzo Turbo 4000;Chimpanzini Spiderini;Torrtuginni Dragonfrutini;Dul Dul Dul;Blackhole Goat;Chachechi;Agarrini la Palini;Los Spyderinis;Extinct Tralalero;La Cucaracha;Los Tortus;Los Tralaleritos;Zombie Tralala;Vulturino Skeletono;Boatito Auratito;Guerriro Digitale;Yess my Examen;La Karkerkar Combinasion;La Vacca Prese Presente;Reindeer Tralala;Extinct Matteo;Las Tralaleritas;Rocco Disco;Pumpkini Spyderini;Frankentteo;Job Job Job Sahur;Los Trios;Karker Sahur;Las Vaquitas Saturnitas;Los Karkeritos;Santteo;Fishboard;Buntteo;La Vacca Jacko Linterino;Triplito Tralaleritos;Paradiso Axolottino;Trickolino;GOAT;Honey Honey Narwhal;Giftini Spyderini;Bombardiro Vaccariro;Graipuss Medussi;Love Love Love Sahur;Perrito Burrito;La Vacca Lepre Lepreino;1x1x1x1;Los Treaters;Easter Easter Easter Sahur;Hippo Golazo;Los Cucarachas;Craburger;Please my Present;Cuadramat and Pakrahmatmamat;Gelato Lumacho;Torrtuginni Festivini;Berryno;Bunnyman;Los Jobcitos;Nooo My Hotspot;Tung Tung Tung Sahur;Grim Cheese;Ski Ski Skunki;Capibaro Celestino;Co Co Co Sahur;Pelican Pachetto;Agarrini la Coalini;La Sahur Combinasion;List List List Sahur;Telemorte;Yess my Resume;Bunny Bunny Bunny Sahur;To to to Sahur;Toro Españolo;Glaciator;Los Sigmas;Pin Pin Pengu;Gelatina Volatina;Jack and Karen;Keyman;25;Pirulitoita Bicicleteira;Pot Hotspot;Bling Luming;Rexino Ramino;Santa Hotspot;Skooter Skelly;Ref Ref Ref Sahur;Buho de Volto;Horegini Boom;Naughty Naughty;Pot Pumpkin;Quesadilla Crocodila;Rockarino Rockara;Rocketini Frostini;Bunito Bunito Spinito;Cupid Cupid Sahur;Los Cornis;Rosatops Triceratino;Snowfanto Elefanto;Ho Ho Ho Sahur;Mi Gatito;Octoball;Brunito Marsito;Chicleteira Bicicleteira;Cupid Hotspot;Eid Eid Eid Sahur;Quesadillo Vampiro;Marino Submarino;Rock and Kevin;Santalucci Natalucci;4th Bros;Flancito;Luck Luck Luck Sahur;Burrito Bandito;Chicleteirina Bicicleteirina;Chill Puppy;Granny;Aquarino;Los Bunitos;Los Quesadillas;Zombie Bowl;Arcadopus;Gub;Noo my Candy;Tris di Dolcini;Chicken Zombie;Los Nooo My Hotspotsitos;Serafinna Medusella;Var Var Var;Ski Ski Tree;Flipa Sandala;Noo my Present;Rang Ring Bus;Ombrello Topolino;Strawberrita;Los Mi Gatitos;Syrup Samurai;Burrito Bat;Los Chicleteiras;Noo my Eggs;Fangaro Lupino;Zebrino Pianino;Timmy Bros;Sir Mangus;67;Donkeyturbo Express;John Doe;Los Keymen;Gingee and Tree;Sushi Inu;Bananito Skelito;Los Burritos;Los Mobilis;La Grande Combinasion;Conetto Morsetto;Los 25;Futbolini Skatini;Noobini Bros;Dino Gingerino;Tacorillo Crocodillo;Mariachi Corazoni;Pogo Pogo Penguin;Noo my Heart;Spooky Kart;Swag Soda;Bacuru and Egguru;Los 67;Noo my Gold;Chimnino;Gattino Hydrantino;Money Money Cat;Bananito;Chicleteira Noelteira;Los Combinasionas;Nuclearo Dinossauro;Coco and Mallo;Baskito;Chicleteira Surfeiteira;Los Sweethearts;Motorino Bumbino;Tacorita Bicicleta;Camera Ramena;Spinny Hammy;Santa Jockey;Chicleteira Cupideira;DJ Panda;Las Sis;Deputy Leopard;Girafini Raftini;Los Candies;Snailo Clovero;Los Planitos;Chicleteira Champeona;Peschito Machito;Cigno Fulgoro;Frullato Framingo;Los Hotspotsitos;Los Jolly Combinasionas;Los Spooky Combinasionas;Mieteteira Bicicleteira;Churrito Bunnito;Money Money Puggy;Qamar Camelamp;Capitano Gullini;Bat-in-the-Box;Celularcini Viciosini;Los Fruits;Balloon Baboon;La Extinct Grande;Los Bros;Elf-in-the-Box;Fang Fang Draculang;La Spooky Grande;Chillin Chili;Chipso and Queso;Money Money Reindeer;Tuff Toucan;Tacoturbo Tacorito;Oni Oni Panda;Ranito Pepito;Gobblino Uniciclino;Globa Steppa;Noodle Noodle Poodle;Tralaledon;Los Mariachis;Sand Sand Sand;W or L;Esok Sekolah;La Jolly Grande;Los Cupids;Puffino Builderino;Pum Pum Pum;Los Primos;Tang Tang Krampulang;Eviledon;Bufalino Boomberino;Honey Honey Bear;Los Tacoritas;Esok Goala;Fragola La La La;Lovin Rose;Noo my Examen;Noo my Resume;Abyssaloco;Coco and Mango;Tang Tang Keletang;Dug dug dug;Ketupat Kepat;La Taco Combinasion;Boo Boo Rocket;Tictac Sahur;La Lucky Grande;La Romantic Grande;Los Puggies;Orcaledon;Swaggy Bros;Jacko Jakat;Tosto Dino;Gym Bros;Ketchuru and Musturu;Los Tangcitos;Rico Dinero;Gold Gold Gold;Jolly Jolly Sahur;Lavadorito Spinito;Orbi Mochi;Globatron;Money Money Bros;Chicli Chicla;Nachorilla;Scorpino Coasterino;Garama and Madundung;La Anniversary Grande;Nacho Spyder;Rosetti Tualetti;Pretzo Robo;Renito Cabinito;Caylusaurus;Hopilikalika Hopilikalako;La Easter Grande;Steakini Fattini;Cloverat Clapat;La Summer Grande;Los Tictacs;Spaghetti Tualetti;Spinny Bros;Grabatron;Pop Pop Petalini;Spooky Spooky Sahur;Tang Bros;Quackini Snackini;Queen Bee;Ventoliero Pavonero;Guest 666;Festive 67;Panda Popanda;Gorillo Subwoofero;Examen Bros;Los Spaghettis;Rubrikiko;Sammyni Fattini;Candini Fluffini;Capitano Americano;Rubiko and Kubiko;Ginger Gerat;Los Chillis;Los Hackers;La Ginger Sekolah;X-Mas Spirit;Bird Bros;Cangurato Gelato;Cobra Gelato;Boppin Bunny;Spooky and Pumpky;Lavamanta;Nacho Bros;Tirilikalika Tirilikalako;Gold and Diamond;S'more Serat;Scorpi Inferni;Sammyni Truckini;Yetimatic;Duggy Bros;La Food Combinasion;Flying Dutchman;Tic Bros;La Fuse Machine;La Secret Combinasion;Los Admins;Sammyni Spookyni;Cash or Card;Fragrama and Chocrama;La Casa Boo;Bearito Cabinito;Papafrito;Spooketti Tualetti;Los Sekolahs;Sammyni Cakini;Scorpi Bros;Foxini Lanternini;Popcuru and Fizzuru;Fishino Clownino;Lionello Casarello;Rudo Frigo;Ball Bros;Pancake and Syrup;Reinito Sleighito;Jolletti Tualetti;Fortunu and Cashuru;Los Amigos;Pizza and Ranch;Burguro And Fryuro;Scarino Crowino;Cooki and Milki;Ketupat Bros;Machine Bros;Antonio;Los Secret Combinasionas;Skelly and Coffy;Capitano Moby;La Breakfast Combinasion;Rosey and Teddy;Bunny and Eggy;Bumbatron;Celestial Pegasus;Cerberus;Jelly Moby;Venuspino;Puppetmaster;Sammyni Bros;Medusini and Demonini;Cola Cat;Elefanto Frigo;Hydra Bunny;Kalika Bros;Jolly Moby;Digi Narwhal;Kraken;La Supreme Combinasion;Cabin Bros;Arcadragon;Festivora;Orchidox;Hydra Serpent;Love Love Bear;Moby Bros;Scary Bros;Kitsune;Arca Bros;Draculino;Dragon Cannelloni;Signore Carapace;Hydra Dragon Cannelloni;Polaroidini;Dragon Skeletonini;Dragon Gingerini;Plant Bros;Dragon Aquanini;Dragon Frostini;Griffin;Los Dragons;Phoenix;Krampus
0 0 0 0 315K 325K 325K 325K 325K 330K 335K 350K 350K 375K 400K 400K 425K 425K 450K 475K 500K 500K 500K 500K 525K 550K 575K 600K 600K 600K 625K 650K 650K 650K 700K 700K 700K 725K 750K 750K 800K 825K 850K 850K 875K 900K 900K 950K 950K 999.9K 1M 1M 1M 1M 1.1M 1.1M 1.2M 1.25M 1.25M 1.25M 1.3M 1.3M 1.4M 1.4M 1.4M 1.5M 1.5M 1.5M 1.5M 1.5M 1.6M 1.6M 1.7M 1.75M 1.75M 1.85M 2M 2M 2M 2.1M 2.25M 2.25M 2.25M 2.3M 2.3M 2.3M 2.4M 2.4M 2.4M 2.5M 2.5M 2.5M 2.6M 2.6M 2.6M 2.6M 2.7M 2.75M 2.75M 3M 3M 3M 3M 3M 3M 3.1M 3.1M 3.1M 3.2M 3.2M 3.2M 3.2M 3.5M 3.5M 3.5M 3.5M 3.5M 3.6M 3.6M 3.6M 3.75M 3.75M 3.75M 4M 4M 4M 4M 4.2M 4.2M 4.5M 4.5M 5M 5M 5M 5.25M 5.5M 5.5M 5.5M 5.5M 5.75M 6M 6M 6M 6.5M 6.5M 6.5M 6.7M 7M 7M 7M 7.25M 7.25M 7.25M 7.5M 7.5M 7.5M 7.5M 7.75M 8M 8M 8.5M 8.5M 8.5M22M 10M 10M 10M 11M 11M 12M 12.5M 12.5M 12.5M 13M 13M 13M 13.5M 13.5M 13.5M 14M 14.5M 14.5M 15M 15M 15M 15M 15.5M 16M 16M 16.5M 16.5M 16.5M 17M 17M 17.25M 17.5M 17.5M 17.5M 18M 18M 18M 18.5M 18.5M 19M 19M 20M 20M 20M 20M 20M 20M 21M 21M 21M 22M 22.5M 22.5M 23M 23.5M 23.5M 24M 24M 24.5M 24.5M 25M 25M 25M 26M 26M 27M 27M 27.5M 27.5M 27.5M 27.5M 30M 30M 30M 30M 30M 30M 31M 31M 31M 31.5M 31.5M 32M 32M 32M 32.5M 32.5M 32.5M 32.5M 32.5M 33.3M 33.5M 33.5M 35M 35M 35M 37.5M 37.5M 40M 40M 40M 40M 40M 41M 41M 42.5M 42.5M 42.5M 42.5M 45M 45M 45M 46M 47M 47M 47.5M 47.5M 47.5M 50M 50M 50M 50M 52.5M 52.5M 55M 55M 55M 55M 60M 60M 60M 60M 61.5M 62.5M 62.5M 62.5M 64M 65M 65M 65M 66.6M 67M 67M 68M 70M 70M 70M 70M 72.5M 72.5M 72.5M 75M 75M 75M 75M 76M 77.5M 77.5M 77.5M 80M 80M 82.5M 82.5M 82.5M 85M 85M 85M 87.5M 87.5M 90M 90M 92.5M 94M 95M 95M 95M 97.5M 100M 100M 100M 105M 105M 107.5M 110M 110M 110M 115M 115M 120M 120M 120M 125M 125M 125M 127.5M 130M 130M 130M 135M 135M 140M 145M 145M 150M 150M 155M 160M 165M 165M 170M 172.5M 175M 175M 175M 175M 177.5M 177.5M 180M 185M 185M 185M 190M 195M 200M 200M 200M 205M 215M 215M 215M 220M 225M 225M 230M 240M 250M 250M 250M 275M 300M350M 300M 325M 350M300M 350M 375M 400M 400M 425M 425M 450M
0 0 0 500M 80M 80M 80M 80M 80M 85M 90M 100M 125M 150M 75M 85M 80M 125M 125M 110M 100M 100M 100M 110M 115M 120M 130M 160M 160M 160M 140M 150M 150M 165M 175M 175M 175M 185M 200M 200M 210M 215M 225M 225M 230M 235M 235M 237.5M 237.5M 240M 250M 250M 250M 250M 255M 255.5M 275.5M 300M 300M 300M 350M 350M 400M 400M 400M 500M 500M 500M 500M 500M 510M 510M 525M 525M 525M 535M 550M 550M 550M 562.5M 575M 575M 575M 580M 580M 580M 590M 590M 590M 600M 600M 600M 625M 625M 625M 625M 650M 650M 650M 700M 700M 700M 700M 700M 900M 715M 715M 715M 720M 725M 725M 725M 750M 750M 750M 750M 750M 775M 775M 775.5M 800M 800M 800M 850M 850M 850M 850M 865M 865M 875M 875M 900M 900M 900M 950M 1B 1B 1B 1B 1.05B 1.1B 1.1B 1.1B 1.2B 1.2B 1.25B 1.1B 1.2B 1.2B 1.2B 1.2B 1.2B 1.225B 1.2B 1.25B 1.25B 1.25B 1.275B 1.3B 1.3B 1.4B 1.4B 1.4B2.7B 1B 1.5B 1.5B 1.6B 1.6B 1.7B 1.5B 1.75B 1.75B 1.8B 1.8B 1.8B 1.85B 1.85B 1.85B 1.9B 1.9B 1.9B 2B 2B 2B 2.5B 2.05B 2.1B 2.1B 2.2B 2.2B 2.2B 2.3B 2.3B 2.4B 2.5B 2.5B 2.5B 2.6B 2.6B 2.6B 2.7B 2.75B 2.8B 2.8B 3B 3B 3B 3B 3B 3B 2.6B 2.6B 2.6B 2.7B 2.7B 2.7B 3B 3.2B 3.25B 2.6B 2.8B 2.9B 2.9B 2.5B 2.5B 2.5B 2.7B 2.75B 2.8B 2.8B 2.8B 3B 3B 3B 3B 3B 3B 3.5B 3.5B 3.5B 3.7B 3.7B 3.75B 3.8B 3.85B 4B 4B 4B 4.2B 4.2B 4.2B 4.2B 4.2B 4.3B 4.5B 4.5B 5B 5B 5B 6B 6B 7B 7B 7B 7B 7B 7.2B 7.25B 7.5B 7.5B 7.5B 7.5B 8B 8B 8B 8.5B 9B 9B 9.25B 9.25B 9.25B 10B 10B 10B 10B 11B 11B 12.5B 12.5B 12.5B 12.5B 15B 15B 15B 15B 15.15B 15B 15B 15.25B 15.4B 15.5B 15.5B 15.5B 15.6B 16B 16B 17.5B 20B 20B 20B 20B 21B 21B 21B 22.5B 22.5B 22.5B 23B 23B 23.5B 23.5B 23.5B 25B 25B 25.25B 25.25B 25.25B 25.5B 25.5B 25.5B 27.5B 27.5B 30B 30B 32.5B 34B 35B 35B 35B 37.5B 40B 40B 40B 42.5B 42.5B 43.5B 45B 45B 45B 47.5B 47.5B 48.5B 48.5B 48.5B 50B 50B 50B 52.5B 55B 55B 55B 57.5B 57.5B 60B 65B 65B 75B 75B 100B 125B 130B 130B 135B 140B 150B 150B 150B 150B 155B 155B 165B 125B 175B 175B 185B 195B 200B 200B 200B 205B 215B 215B 215B 220B 225B 225B 230B 240B 250B 250B 250B 275B 300B350B 300B 325B 350B300B 350B 375B 400B 400B 425B 425B 450B
#Brainrot God
Corn Corn Corn Sahur;Cocofanto Elefanto;Girafa Celestre;Gattatino Neonino;Gattatino Nyanino;Chihuanini Taconini;Matteo;Tralalero Tralala;Los Crocodillitos;Tigroligre Frutonni;Money Money Man;Espresso Signora;Odin Din Din Dun;Statutino Libertino;Tipi Topi Taco;Unclito Samito;Alessio;Tralalita Tralala;Tukanno Bananno;Orcalero Orcala;Extinct Ballerina;Vampira Cappucina;Trenostruzzo Turbo 3000;Jacko Jack Jack;Urubini Flamenguini;Capi Taco;Divino Platypio;Los Chihuaninis;Gattito Tacoto;Trippi Troppi Troppa Trippa;Sundrilla Sundae;Las Capuchinas;Vampi Ribbitini;Ballerino Lololo;Koala Parabala;Pineaplino;Bulbito Bandito Traktorito;Santa Corni;Los Tungtungtungcitos;Ballerina Peppermintina;Pakrahmatmamat;Los Bombinitos;Brr es Teh Patipum;Piccione Macchina;Pakrahmatmatina;Bombardini Tortinii;Tractoro Dinosauro;Los Orcalitos;Crabbo Limonetta;Cacasito Satalito;Orcalita Orcala;Aquanaut;Mummy Ambalabu;Snailenzo;Squalanana;Tartaruga Cisterna;Lazy Ducky;Trenotubo Axolotrico 9000;Ginger Globo;Yeti Claus;Granchiello Spiritell;Los Tipi Tacos;Tootini Shrimpini;Frio Ninja;Lumaca Malefica;Quackalena;Buho de Noelo;Boba Panda;Bunny Tralala;Piccionetta Machina;Bambu Bambu Sahur;Los Gattitos;Mastodontico Telepiedone;Chrismasmamat;Anpali Babel;Astrolero Cervalero;Lemonita Splashita;Noo La Polizia;Hippo Jacuzzo;Luv Luv Luv;Cappuccino Clownino;Brasilini Berimbini;Mummelo Bandello;Patteo;Belula Beluga;Krupuk Pagi Pagi;Skull Skull Skull;Cocoa Assassino;Frognog;Tentacolo Tecnico;Ginger Cisterna;Pandanini Frostini;Dolphini Jetskini;Pop Pop Sahur;Karkerheart Luvkur;Appelini;Skul Skuli Skuli;Clovkur Kurkur;Eggdin Egg Egg Dun;Penguino Ornamino;Beavo Potto;Dumborino Miracello;Flippo Marino;Robo Grafito;Tortuginni Sandcastlini;Tenini Ballini;Candi Corni;Slushi Huski;Piggino Dolcino;Mortaruga;Puffin Muffin;Nutcracker
250 19K 20K 35K 35K 45K 50K 50K 55K 60K 65K 70K 75K 75K 75K 75K 85K 100K 100K 100K 125K 125K 150K 150K 150K 155K 160K 160K 165K 175K 180K 185K 185K 200K 200K 200K 205K 207.5K 210K 215K 215K 220K 225K 225K 225K 225K 230K 235K 235K 240K 240K 245K 250K 250K 250K 250K 255K 255K 257.5K 257.5K 260K 260K 260K 265K 265K 265K 267.5K 270K 270K 270K 275K 275K 275K 277.5K 280K 280K 280K 280K 282.5K322.5K 282.5K 285K 285K 285K 287.5K 290K 290K 290K 291K 292.5K 292.5K 293.5K 294K 294.5K 295K 297.5K 300K 300K 305K 310K 310K 315K 315K 316K 317.5K 317.5K 320K 321K 322.5K 323K 324K 324.5K 324.75K
45M 6.5M 7.5M 7.5M 7.5M 8.5M 10M 10M 12.5M 15M 17.5M 25M 15M 20M 20M 20M 17.5M 20M 22.5M 25M 23.5M 24.5M 25M 30M 30M 31M 32M 32M 32.5M 30M 31M 32.5M 32.5M 35M 35M 35M 35M 36M 37.5M 37.5M 37.5M 42.5M 40M 40M 40.5M 50M 42.5M 45M 46M 45M 45M 45.5M 45M 45M 45M 45M 45.5M 45.5M 45.7M 45.7M 46M 46M 46M 46.5M 46.5M 46.5M 46.7M 47M 47M 47M 47.5M 47.5M 47.5M 47.75M 48M 48M 48M 67M 48.25M77.5 48.25M 48.5M 55M 55M 57.5M 60M 60M 60M 61M 62.5M 62.5M 63.5M 64M 64.5M 65M 67.5M 69M 69M 70M 72.5M 72.5M 75M 75M 75.5M 76M 76M 77M 77.5M 78M 78.25M 78.5M 78.5M 79M
#Mythic
Tob Tobi Tobi;Frigo Camelo;Orangutini Ananassini;Rhino Toasterino;Bombardiro Crocodilo;Brutto Gialutto;Spioniro Golubiro;Bombombini Gusini;Zibra Zubra Zibralini;Tigrilini Watermelini;Avocadorilla;Cavallo Virtuoso;Gorillo Watermelondrillo;Stoppo Luminino;Lerulerulerule;Ganganzelli Trulala;Te Te Te Sahur;Rhino Helicopterino;Magi Ribbitini;Tracoducotulu Delapeladustuz;Jingle Jingle Sahur;Los Noobinis;Cachorrito Melonito;Spongini Quackini;Bee Loco;Carloo;Harpuccino;Cocoteddy;Carrotini Brainini;Centrucci Nuclucci;Toiletto Focaccino;Jacko Spaventosa;Bananito Bandito;Tree Tree Tree Sahur;Fizzy Soda;Frostino Vampiro;Berenjello Angello;Bucketoro;Tic Tic Ribbit
8.5 2K 2.1K 2.15K 2.5K 3K 3.5K 5K 6K 6.5K 7K 7.5K 8K 8K 8.75K 9K 9.5K 11K 11.5K 12K 12.25K 12.5K 13K 13K 13.5K 13.5K 14K 15K 15K 15.5K 16K 16.25K 16.5K 17K 17.25K 17.5K 18K 18.25K 18.75K
3.5M 350K 400K 450K 500K 600K 750K 1M 1.5M 1.75M 2M 2.5M 3M 3M 3.5M 3.75M 4M 4.1M 4.2M 4.2M 4.3M 4.3M 4.4M 4.4M 4.5M 4.5M 4.6M 4.7M 4.75M 4.8M 4.85M 4.8M 4.9M 4.9M 4.9M 5.25M 5.5M 5.75M 6.25M
#Legendary
Burbaloni Loliloli;Chimpanzini Bananini;Ballerina Cappuccina;Chef Crabracadabra;Lionel Cactuseli;Glorbo Fruttodrillo;Quivioli Ameleonni;Blueberrinni Octopusini;Clickerino Crabo;Caramello Filtrello;Pipi Potato;Strawberrelli Flamingelli;Cocosini Mama;Bandito Axolito;Pandaccini Bananini;Quackula;Pi Pi Watermelon;Buho del Cielo;Sigma Boy;Chocco Bunny;Puffaball;Sigma Girl;Sealo Regalo;Buho de Fuego;Electro Quacko;Seraphino Gruyero
200 300 500 600 650 750 900 1K 1K 1.05K 1.1K 1.15K 1.2K 1.225K 1.25K 1.275K 1.3K 1.35K 1.35K 1.4K 1.5K 1.8K 1.825K 1.85K 1.85K 1.9K
35K 50K 100K 150K 175K 200K 225K 250K 250K 255K 265K 275K 285K 290K 300K 310K 315K 325K 325K 327.5K 330K 340K 342.5K 345K 345K 347.5K
#Epic
Cappuccino Assassino;Brr Brr Patapim;Avocadini Antilopini;Trulimero Trulicina;Bambini Crostini;Malame Amarele;Bananita Dolphinita;Perochello Lemonchello;Brri Brri Bicus Dicus Bombicus;Avocadini Guffo;Ti Ti Ti Sahur;Mangolini Parrocini;Penguino Pumpkino;Frogato Pirato;Gato Celesto;Salamino Penguino;Doi Doi Do;Penguin Tree;Wombo Rollo;Penguino Cocosino;Mummio Rappitto
75 100 115 125 135 140 150 160 175 225 225 235 235 240 250 250 260 270 275 300 325
10K 15K 17.5K 20K 22.5K 23.5K 25K 27.5K 30K 35K 37.5K 38.5K 38.5K 39K 40K 40K 41K 42K 42.5K 45K 47.5K
#Rare
Trippi Troppi;Gangster Footera;Bandito Bobritto;Boneca Ambalabu;Cacto Hipopotamo;Ta Ta Ta Ta Sahur;Cupcake Koala;Tric Trac Baraboom;Frogo Elfo;Pipi Avocado;Pengolino Nuvoletto;Pinealotto Fruttarino
15 30 35 40 50 55 60 65 67 70 72 75
2K 4K 4.5K 5K 6.5K 7.5K 8K 9K 9.2K 9.5K 9.6K 9.75K
#Common
Noobini Pizzanini;Lirilì Larilà;Tim Cheese;Fluriflura;Talpa Di Fero;Svinina Bombardino;Noobini Santanini;Raccooni Jandelini;Pipi Kiwi;Tartaragno;Holy Arepa;Pipi Corni
1 3 5 7 9 10 11 12 13 13 14 14
25 250 500 750 1K 1.25K 1.3K 1.3K 1.5K 1.5K 1.7K 1.75K
]==]
local bg,jz=nil,{}
f.tr,f.vars,f.tabs,f.rain,f.live={},{},{},{},{}
f.pics,f.slots,f.files={},{},{}
for name,path in string.gmatch([[
Strawberry=6/6d/Strawberry.png
Meowl=f/f9/ICON_Meowl.png
John Pork=4/4a/John_Pork_Trait_HD.webp
Queen Bee=4/48/QueenBeeTrait.png
Skibidi=7/7b/SkibidiIcon.png
Pink Egg=d/d0/PinkEgg.png
Rainbow Balloon=a/a6/RainbowBalloon.png
Vampire Skeleton=f/ff/VampireSkeleton.png
Witch Skeleton=b/b3/WitchSkeleton.png
Bats=1/11/Bats.png
Bull=7/7a/Bull.png
Fire Bee=e/ea/FireBeeTrait.png
Ice Bee=a/a4/IceBeeTrait.png
1 Year=5/55/1YR_Icon_Fixed.png
Ball=7/7b/Ball.png
Granny=d/d9/Granny.png
Job Application=1/12/JobTrait.png
Key=5/52/Key.png
Pink Balloon=2/2c/PinkBalloon.png
Skeleton Pet=5/5b/SkeletonPet.png
26=a/a7/2026Trait.png
Bee=4/4f/BeeTrait.png
Blue Egg=f/f5/BlueEgg.png
Brazil=8/8c/Brazil.png
Fire=3/30/Fire.png
Halo=e/eb/HaloTraitIcon.png
Lightning=f/f3/Dragon.webp
Lucky=a/a6/Lucky.png
Paint=2/28/Chicleteirabicicleteira.png
Raining Money=3/30/Raining_Money.png
Red Balloon=2/2e/RedBalloon.png
Reindeer Pet=2/24/Reindeer.png
Rose=4/4f/Rose.png
Sun=0/09/Summer_Hour.png
:3=1/10/3.png
Aura Shades=4/44/Aura_Shades.png
Bunny Ears=5/5c/BunnyEars.png
Burger=2/2d/Burger_Trait.png
Chocolate=e/ec/ChocolateTrait.png
Jackolantern Pet=7/77/Jack-o-Lantern_Pet_Trait.png
Blue Balloon=f/f4/BlueBalloon.png
Disco=8/85/Disco.webp
Green Egg=8/84/GreenEgg.png
Indonesia=6/61/Indonesian.png
Santa Hat=5/5d/SantaHatIcon.png
Sombrero=f/f5/Mexico_Hat.png
Tie=8/8d/Tie.png
Green Balloon=2/2f/GreenBalloon.png
Matteo Hat=d/d3/MatteoHat.png
RIP Gravestone=7/75/GraveYard-RIP-Tombstone.png
Spider=a/ad/Spider.webp
10B=4/4c/10b.png
Explosive=4/4c/Bombardiro.png
Orange Balloon=4/47/OrangeBalloon.png
Orange Egg=f/f9/OrangeEgg.png
Shark Fin=4/4d/Shark_Fin.webp
Skeleton=4/49/Extincty.png
Witch Hat=3/39/Witchhat.webp
Cometstruck=1/15/Cometstruck.webp
Snowy=a/a7/Snowy.png
UFO=3/38/Alienevent.webp
Wet=b/be/Wet.png
Sleepy=a/ab/Sleepy.webp
Algeria=4/40/Algeria.png
Argentina=a/a2/Argentina.png
Australia=4/43/Australia.png
Austria=7/7f/Austria.png
Belgium=3/32/Belgium.png
Bosnia and Herzegovina=a/a9/Bosnia_and_Herzegovina.png
Canada=a/a3/Canada.png
Cape Verde=c/cd/Cape_Verde.png
Colombia=5/52/ColombiaTrait.png
Croatia=9/94/Croatia.png
Curacao=9/95/Curacao.png
Czechia=e/e2/Czechia.png
DR Congo=4/4f/DR_Congo.png
Ecuador=b/b2/Ecuador.png
Egypt=3/37/Egypt.png
England=2/21/England.png
France=d/de/France.png
Germany=9/9b/Germany.png
Ghana=8/88/Ghana.png
Haiti=2/28/Haiti.png
Iran=d/d1/Iran.png
Iraq=c/c4/Iraq.png
Ivory Coast=8/81/Ivory_Coast.png
Japan=f/fc/Japan.png
Jordan=e/e4/Jordan.png
Mexico=0/0a/Mexico.png
Morocco=e/e4/Morocco.png
Netherlands=3/32/Netherlands.png
New Zealand=d/d9/New_Zealand.png
Norway=0/0f/Norway.png
Panama=3/3f/Panama.png
Paraguay=5/57/Paraguay.png
Portugal=1/12/Portugal.png
Qatar=8/81/Qatar.png
Saudi Arabia=1/1f/Saudi_Arabia.png
Scotland=2/27/Scotland.png
Senegal=2/22/Senegal.png
South Africa=e/ef/South_Africa.png
South Korea=9/9c/South_Korea.png
Spain=5/58/Spain.png
Sweden=9/98/Sweden.png
Switzerland=0/01/Switzerland.png
Tunisia=0/08/Tunisia.png
Turkey=b/b3/Turkey.png
United States=3/32/United_States.png
Uruguay=2/29/Uruguay.png
Uzbekistan=1/14/Uzbekistan.png]],"([^\n=]+)=([^\n]+)")do
f.files[name]=path
end
f.fetch=function(name)
if not f.files[name]or f.pics[name]~=nil then
return
end
f.pics[name]="…"
local pic=iK(8,function()
local path="BrainrotSpawner_ikony/"..am(name)..".png"
local function good(s)
return type(s)=="string"and#s>90 and(string.sub(s,1,4)=="\137PNG"or string.sub(s,1,2)=="\255\216")
end
local Q,s=pcall(readfile,path)
if not Q or not good(s)then
s=(game::any):HttpGet("https://static.wikia.nocookie.net/stealabr/images/"..f.files[name].."/revision/latest"..(find(f.files[name],".webp",1,true)and"/scale-to-width-down/96"or"?format=original"))
if not good(s)then
return nil
end
pcall(makefolder,"BrainrotSpawner_ikony")
writefile(path,s)
end
return getcustomasset(path)
end)
f.pics[name]=type(pic)=="string"and pic or false
local c=f.slots[name]
if pic and c and c.Parent then
c.Image=pic
end
H["Obrázky traitů"]=(tonumber(string.match(H["Obrázky traitů"]or"","%d+"))or 0)+(pic and 1 or 0).." stažených"
end
f.album=function()
if f.opened then
return
end
f.opened=true
for g,j in ipairs(f.charms)do
if not f.cE then
return
end
if not f.icon(j.name)then
f.fetch(j.name)
task.wait(0.6)
end
end
end
f.emo=",Strawberry=🍓,Meowl=🦉,John Pork=🐷,Queen Bee=🐝,Skibidi=🚽,Pink Egg=🥚,Rainbow Balloon=🎈,Vampire Skeleton=🧛,Witch Skeleton=🧙,Bats=🦇,Bull=🐂,Fire Bee=🐝,Ice Bee=🐝,1 Year=1YR,Ball=⚽,Granny=👵,Job Application=📄,Key=🔑,Pink Balloon=🎈,Skeleton Pet=💀,26=26,Bee=🐝,Blue Egg=🥚,Brazil=🇧🇷,Fire=🔥,Halo=😇,Lightning=🐉,Lucky=🍀,Paint=🎨,Raining Money=💸,Red Balloon=🎈,Reindeer Pet=🦌,Rose=🌹,Sun=☀️,:3=:3,Aura Shades=😎,Bunny Ears=🐰,Burger=🍔,Chocolate=🍫,Jackolantern Pet=🎃,Blue Balloon=🎈,Disco=🪩,Green Egg=🥚,Indonesia=🇮🇩,Santa Hat=🎅,Sombrero=👒,Tie=👔,Green Balloon=🎈,Matteo Hat=🎩,RIP Gravestone=🪦,Spider=🕷️,10B=10B,Explosive=✈️,Orange Balloon=🎈,Orange Egg=🥚,Shark Fin=🦈,Skeleton=🦴,Witch Hat=🧙,Cometstruck=✨,Snowy=❄️,UFO=🛸,Wet=💧,Sleepy=💤,Algeria=🇩🇿,Argentina=🇦🇷,Australia=🇦🇺,Austria=🇦🇹,Belgium=🇧🇪,Bosnia and Herzegovina=🇧🇦,Canada=🇨🇦,Cape Verde=🇨🇻,Colombia=🇨🇴,Croatia=🇭🇷,Curacao=🇨🇼,Czechia=🇨🇿,DR Congo=🇨🇩,Ecuador=🇪🇨,Egypt=🇪🇬,England=🏴󠁧󠁢󠁥󠁮󠁧󠁿,France=🇫🇷,Germany=🇩🇪,Ghana=🇬🇭,Haiti=🇭🇹,Iran=🇮🇷,Iraq=🇮🇶,Ivory Coast=🇨🇮,Japan=🇯🇵,Jordan=🇯🇴,Mexico=🇲🇽,Morocco=🇲🇦,Netherlands=🇳🇱,New Zealand=🇳🇿,Norway=🇳🇴,Panama=🇵🇦,Paraguay=🇵🇾,Portugal=🇵🇹,Qatar=🇶🇦,Saudi Arabia=🇸🇦,Scotland=🏴󠁧󠁢󠁳󠁣󠁴󠁿,Senegal=🇸🇳,South Africa=🇿🇦,South Korea=🇰🇷,Spain=🇪🇸,Sweden=🇸🇪,Switzerland=🇨🇭,Tunisia=🇹🇳,Turkey=🇹🇷,United States=🇺🇸,Uruguay=🇺🇾,Uzbekistan=🇺🇿,"
f.mutOf=function(model)
local m=model:GetAttribute("Mutation")or model:GetAttribute("__mutation")
return type(m)=="string"and m~=""and m~="None"and m~="Default"and m~="Normal"and am(m)or nil
end
f.load=function()
f.AS=gQ("Shared","Animals")
f.M,f.T,f.muts,f.charms={},{},{},{}
local function hex(p)
return Color3.fromHex(p)
end
local function add(map,list,name,add,info)
if type(name)=="string"and type(add)=="number"and not map[name]then
info=type(info)=="table"and info or{}
local T={name=name,add=add,icon=info.Icon}
T.show=string.gsub(name,"(%l)(%u)","%1 %2")
for g,ab in ipairs({"Display","DisplayName","DisplayText"})do
if type(info[ab])=="string"and U(info[ab])~=""then
T.show=U(info[ab])
break
end
end
for ab,S in pairs(info)do
if type(S)=="string"and find(S,"<",1,true)and am(U(S))==am(T.show)then
T.rich=S
elseif typeof(S)=="ColorSequence"then
T.seq=S
end
end
T.color=typeof(info.MainColor)=="Color3"and info.MainColor or typeof(info.Color)=="Color3"and info.Color or nil
map[name]=T
insert(list,T)
end
end
for name,info in pairs(gQ("Datas","Mutations")or{})do
pcall(function()
add(f.M,f.muts,name,info.Modifier,info)
end)
end
for name,info in pairs(gQ("Datas","Traits")or{})do
pcall(function()
add(f.T,f.charms,name,info.MultiplierModifier,info)
end)
end
H["Mutace a traity"]=string.format("ze hry %d a %d",#f.muts,#f.charms)
local none=#f.charms==0
if#f.muts==0 then
H["Mutace a traity"]="seznam uvnitř skriptu"
end
local own=#f.muts==0
for cd in string.gmatch([[Gold 1.25 FFD75A F6C636 F6D27E DE8623
Diamond 1.5 25C4FE 42D2EA A2DEEA 2AA2DE
Bloodrot 2 911B1E A2121E BE788C 3C0C10
Candy 4 F064F0 FFDEFF FF96E0 F01EEA
Lava 6 FFA514 FF942A* EA5A2A DE321E
Galaxy 7 AA3CFF FF40F6* 2A128A 280A5F
YinYang 7.5 FFFFFF FFFAFC* 0A0A0A 0A0A0A
Radioactive 8.5 68DC32 42DE2A C6FF36* 124E12
Cursed 9 EB3C4B 140A0A E11E1E* FF2828*
Divine 10 FFD746 FFDE36 FFFFFF* FFEA72
Rainbow 10 FF0000 E61E8A E61E8A E61E8A
Cyber 11 82DCF0 121E22 0E1828 143C3C
Phantom 12 E6E6E6 101012 3C3C40 78AAB9
Crystal 13 C8A0FF C6BAF0 FAF0FF* B078C8
Eclipse 14 FFDC78 241A28 241A28 FFF096*
Hacker 15 64FF3C 102812 60DC46* BAFF72*]],"[^\n]+")do
local name,times,color,pal=string.match(cd,"^(%S+) (%S+) (%S+) (.+)$")
if own then
add(f.M,f.muts,name,tonumber(times)-1)
end
local T=f.M[name]
if T then
T.color=T.color or hex(color)
T.pal={}
for ab,neon in string.gmatch(pal,"(%x+)(%*?)")do
insert(T.pal,{hex(ab),neon=="*"})
end
end
end
if none then
for name,times in string.gmatch("Strawberry 9,Meowl 8,John Pork 7.5,Queen Bee 7,Skibidi 7,Pink Egg 6.5,Rainbow Balloon 6.5,Vampire Skeleton 6.5,Witch Skeleton 6.5,Bats 6,Bull 6,Fire Bee 6,Ice Bee 6,1 Year 5.5,Ball 5.5,Granny 5.5,Job Application 5.5,Key 5.5,Pink Balloon 5.5,Skeleton Pet 5.5,26 5,Bee 5,Blue Egg 5,Brazil 5,Fire 5,Fireworks 5,Halo 5,Lightning 5,Lucky 5,Nyan 5,Paint 5,Raining Money 5,Red Balloon 5,Reindeer Pet 5,Rose 5,Sun 5,:3 4.5,Aura Shades 4.5,Bunny Ears 4.5,Burger 4.5,Chocolate 4.5,Jackolantern Pet 4.5,Blue Balloon 4,Claws 4,Disco 4,Glitched 4,Green Egg 4,Indonesia 4,Santa Hat 4,Sombrero 4,Zombie 4,Tie 3.75,Green Balloon 3.5,Matteo Hat 3.5,RIP Gravestone 3.5,Spider 3.5,10B 3,Bubblegum 3,Explosive 3,Galactic 3,Orange Balloon 3,Orange Egg 3,Shark Fin 3,Skeleton 3,Witch Hat 3,Cometstruck 2.5,Snowy 2,Taco 2,UFO 2,Wet 1.5,Sleepy 0","([^,]-) ([%d%.]+)%f[,%z]")do
add(f.T,f.charms,name,tonumber(times))
end
for name in string.gmatch("Algeria,Argentina,Australia,Austria,Belgium,Bosnia and Herzegovina,Canada,Cape Verde,Colombia,Croatia,Curacao,Czechia,DR Congo,Ecuador,Egypt,England,France,Germany,Ghana,Haiti,Iran,Iraq,Ivory Coast,Japan,Jordan,Mexico,Morocco,Netherlands,New Zealand,Norway,Panama,Paraguay,Portugal,Qatar,Saudi Arabia,Scotland,Senegal,South Africa,South Korea,Spain,Sweden,Switzerland,Tunisia,Turkey,United States,Uruguay,Uzbekistan","[^,]+")do
add(f.T,f.charms,name,4.5)
end
end
table.sort(f.muts,function(R,ao)
return R.add<ao.add
end)
table.sort(f.charms,function(R,ao)
if R.add~=ao.add then
return R.add>ao.add
end
return R.name<ao.name
end)
end
f.times=function()
local n,m=1,f.M[f.mut]
n=n+(m and m.add or 0)
for g,name in ipairs(f.tr)do
n=n+(name=="Sleepy"and 0 or f.T[name].add)
end
return n,table.find(f.tr,"Sleepy")~=nil
end
f.pay=function(e)
local n,half=f.times()
if n==1 and not half then
return e.income
end
local income=math.floor((e.income or 0)*n+0.5)
return half and math.floor(income*0.5+0.5)or income
end
f.icon=function(name)
local icon=f.T[name]and f.T[name].icon
icon=type(icon)=="number"and tostring(icon)or icon
if type(icon)~="string"or icon==""then
local w=v.rules.icons
icon=w and w[name]or({Taco="110835412437000",Fireworks="121100427764858",Nyan="104229924295526",Galactic="99181785766598",Zombie="110723387483939",Claws="104964195846833",Glitched="121332433272976",Bubblegum="100601425541874"})[name]
end
local pic=f.pics[name]
return icon and(find(icon,":",1,true)and icon or"rbxassetid://"..icon)or pic~="…"and pic or nil
end
f.icons=function(aH,q,y,w,ds,step,zi)
step=math.min(step,1/math.max(q and#q or 1,1))
for m,name in ipairs(q or{})do
local icon=f.icon(name)
local c=Instance.new(icon and"ImageLabel"or"TextLabel")
c.Name,c.BackgroundTransparency,c.ZIndex="Icon",1,zi or 1
c.AnchorPoint=Vector2.new(0.5,0.5)
c.Position=UDim2.fromScale(0.5+(m-(#q+1)/2)*step,y)
c.Size=UDim2.fromScale(w,ds)
if icon then
c.Image,c.ScaleType=icon,Enum.ScaleType.Fit
else
c.Text=string.match(f.emo,","..name.."=([^,]+)")or"✨"
c.TextScaled,c.TextColor3=true,af
end
c.Parent=aH
end
end
local function kP()
bg=gQ("Shared","BrainrotAssets")
f.load()
jz=gQ("Datas","Rarities")or{}
local function gZ(eW)
for ab,info in pairs(eW)do
pcall(function()
local income,price=hX(info.Generation or info.Income),hX(info.Price)
if type(ab)=="string"and info.Rarity and(income or price)and not f.bM[am(ab)]then
local ag,dB=hU(info.Rarity)
local e={
ab=ab,
name=type(info.DisplayName)=="string"and info.DisplayName or ab,
rarity=tostring(info.Rarity),
ag=ag,
dB=dB,
income=income,
price=price,
}
insert(f.bX,e)
f.bM[am(ab)]=e
f.bM[am(e.name)]=f.bM[am(e.name)]or e
end
end)
end
end
gZ(gQ("Datas","Animals")or{})
H["Seznam"]="Datas.Animals"
if#f.bX<20 and not bs and type(getgc)=="function"then
H["Seznam"]="paměť hry"
pcall(function()
for g,c in ipairs(getgc(true))do
cA()
if type(c)=="table"then
local g,ai=next(c)
if type(ai)=="table"and rawget(ai,"Rarity")and rawget(ai,"Generation")then
gZ(c)
end
end
end
end)
end
if#f.bX<20 then
H["Seznam"]="záložní seznam uvnitř skriptu"
pcall(function()
for rarity,names,incomes,prices in string.gmatch(lE,"#([^\n]+)\n([^\n]+)\n([^\n]+)\n([^\n]+)")do
local q=string.split(incomes," ")
local dg=string.split(prices," ")
for m,name in ipairs(string.split(names,";"))do
cA()
gZ({[name]={Rarity=rarity,Generation=q[m],Price=dg[m]}})
end
end
end)
end
table.sort(f.bX,function(R,ao)
if R.dB~=ao.dB then
return R.dB<ao.dB
end
local iF,iS=R.income or 0,ao.income or 0
if iF~=iS then
return iF>iS
end
return R.ab<ao.ab
end)
end
local function cl(model)
local m=model:GetAttribute("Index")
return f.bM[am(type(m)=="string"and m or model.Name)]
end
local function ee(root)
local dW,skip=root:IsA("BasePart")and{root}or{},{}
for g,c in ipairs(B(root))do
if skip[c.Parent]or string.sub(c.Name,1,7)=="_Trait."then
skip[c]=true
elseif c:IsA("BasePart")then
insert(dW,c)
end
end
return dW
end
local function ef(root)
return root:IsA("PVInstance")and root:GetPivot()or CFrame.new()
end
local function ej(root,l)
local dx=(l or ef(root))*ef(root):Inverse()
local aw,ad=nil,nil
for kh=1,2 do
for g,part in ipairs(ee(root))do
if kh==2 or part.Transparency<1 then
local cR,bu=dx*part.CFrame,part.Size/2
local fE,fT,ag=cR.RightVector,cR.UpVector,cR.LookVector
local cD=aQ(
math.abs(fE.X)*bu.X+math.abs(fT.X)*bu.Y+math.abs(ag.X)*bu.Z,
math.abs(fE.Y)*bu.X+math.abs(fT.Y)*bu.Y+math.abs(ag.Y)*bu.Z,
math.abs(fE.Z)*bu.X+math.abs(fT.Z)*bu.Y+math.abs(ag.Z)*bu.Z
)
aw=aw and aw:Min(cR.Position-cD)or cR.Position-cD
ad=ad and ad:Max(cR.Position+cD)or cR.Position+cD
end
end
if aw then
break
end
end
return aw,ad
end
local function bt(model)
return model:IsA("BasePart")and model
or model:IsA("Model")and model.PrimaryPart
or model:FindFirstChildWhichIsA("BasePart",true)
end
local function cc(aA)
local jV=aA.Archivable
aA.Archivable=true
local Q,bA=pcall(aA.Clone,aA)
aA.Archivable=jV
return Q and bA or nil
end
local function cZ(e,gz,w)
if typeof(gz)=="Instance"and bt(gz)then
e.model,e.w=gz,w
return true
end
return false
end
local function lz(e)
local iE=dc("Controllers","AssetStreamController","AssetCache")
local ex=dc("Models","Animals")
if e.model and not bt(e.model)then
e.model=nil
end
for g,name in ipairs({e.ab,e.name})do
if e.model or cZ(e,iE and iE:FindFirstChild(name),"AssetCache")
or cZ(e,ex and ex:FindFirstChild(name),"Models.Animals")then
return true
end
end
return false
end
local bx,hO={},-math.huge
local function cp(model)
return model~=nil and model.Parent~=nil and bt(model)~=nil
end
local function jN(i)
local card=i.Parent
for g=1,3 do
local bF=card and card:IsA("GuiObject")and B(card)or{}
if#bF==0 or#bF>60 then
return nil
end
for g,d in ipairs(bF)do
local e=d:IsA("TextLabel")and f.bM[am(U(d.Text))]
if e then
return e
end
end
card=card.Parent
end
return nil
end
local function hI(i)
for g,c in ipairs(B(i))do
if c:IsA("Model")and not c:IsA("WorldModel")then
return c
end
end
return nil
end
local lM=Instance.new("Folder")
local function ji(c)
local model,e=nil,nil
if c:IsA("ViewportFrame")then
model=hI(c)
e=model and(jN(c)or cl(model))
elseif c:IsA("Model")then
model,e=c,cl(c)
end
local box,m=bx,model and f.mutOf(model)
if m then
f.vars[m]=f.vars[m]or{}
box=f.vars[m]
end
if not e or not cp(model)or cp(box[e])or c:FindFirstAncestor("BrainrotSpawnerTrade")then
return
end
local camera=c:IsA("ViewportFrame")and c.CurrentCamera
if camera and model:IsA("Model")then
local toward=model:GetPivot():VectorToObjectSpace((camera.CFrame.Position-(model:GetBoundingBox()).Position).Unit)
if toward.X==toward.X then
f.cam[e]={toward.X,toward.Y,toward.Z}
end
end
if not m and lz(e)then
return
end
for g,part in ipairs(ee(model))do
if part.Color~=aj then
local bA=cc(model)
if bA then
f.src[e]=model:IsDescendantOf(fJ)and"rs"or"gui"
bA.Parent=lM
box[e]=bA
task.wait()
end
return
end
end
end
local function lm(e)
return cp(bx[e])and cZ(e,cc(bx[e]),"okno hry")
end
local function hf(c)
local t=c
while t and not t:IsA("LayerCollector")do
if t:IsA("GuiObject")and not t.Visible then
return false
end
t=t.Parent
end
return t~=nil and(t::any).Enabled and c.AbsoluteSize.X>4
end
f.shelf=function()
local gui=aS:FindFirstChild("Index")
local q,most=nil,3
if not gui or not gui.Enabled then
return nil
end
f.walk(gui,function(c)
if c:IsA("ScrollingFrame")and hf(c)and#c:GetChildren()>most then
q,most=c,#c:GetChildren()
end
end,function(c)
return c:IsA("ScrollingFrame")or c:IsA("ViewportFrame")or c:IsA("GuiObject")and not c.Visible or c:IsA("LayerCollector")and not c.Enabled
end)
return q
end
f.shelves={}
f.read=function(q,tab)
local list,count=nil,0
local function own()
count=0
local box=tab=="-"and bx or f.vars[tab]or{}
for g,e in ipairs(f.bX)do
count=count+((tab=="-"and e.model or cp(box[e]))and 1 or 0)
end
return count
end
f.y=f.y or 0
while f.cE and hf(q)and not f.bV and not f.trade and not f.request do
q.CanvasPosition=Vector2.new(0,f.y)
task.wait(0.35)
local top,tall=q.AbsolutePosition.Y,math.max(q.AbsoluteWindowSize.Y,60)
for round=1,2 do
if not list then
list={}
f.walk(q,function(c)
if c:IsA("ViewportFrame")then
insert(list,c)
end
end,function(c)
return c:IsA("ViewportFrame")
end)
end
local seen=0
for g,i in ipairs(list)do
cA()
if i.Parent and i.AbsolutePosition.Y>top-150 and i.AbsolutePosition.Y<top+tall+150 then
seen=seen+1
pcall(ji,i)
end
end
if seen>0 then
break
end
list=nil
end
local bottom=math.max(q.AbsoluteCanvasSize.Y-tall,0)
J("work","Načítám modely z Indexu… "..(bottom>0 and math.floor(math.min(f.y/bottom,1)*100)or 100).." %. Nezavírej ho.")
if f.y>=bottom then
q.CanvasPosition=Vector2.zero
local full=own()>0
f.shelves[tab]=full
H["Index"]="načtený, modelů "..count
f.log("Index načtený, modelů "..count..", v klidu")
if full then
J("good","Index načtený, modelů "..count..". Zavři ho a spawnuj, už ho nepotřebuješ.")
else
f.y=0
J("bad","V Indexu nevidím žádné modely. Pošli mi zprávu z 📋.")
end
return
end
f.y=math.min(f.y+tall*0.85,bottom)
end
if not hf(q)then
J("warn","Index se zavřel, modelů "..own()..". Otevři ho znovu, budu pokračovat.")
end
end
local function jM(aR)
local q=aR and f.shelf()
local y=0
while q and f.cE and hf(q)do
local label=nil
f.walk(q,function(c)
if not label and c:IsA("TextLabel")and f.bM[am(U(c.Text))]==aR then
label=c
end
end,function(c)
return label~=nil or c:IsA("ViewportFrame")
end)
if label then
q.CanvasPosition=Vector2.new(0,math.max(q.CanvasPosition.Y+label.AbsolutePosition.Y-q.AbsolutePosition.Y-q.AbsoluteWindowSize.Y/2,0))
for g=1,14 do
task.wait(0.4)
if lz(aR)then
return true
end
local card=label.Parent
for m=1,4 do
local i=g>3 and card and card~=q and card:FindFirstChildWhichIsA("ViewportFrame",true)
if i then
pcall(ji,i)
break
end
card=card and card.Parent
end
if cp(bx[aR])then
return cZ(aR,cc(bx[aR]),"okno hry")
end
end
return false
end
local bottom=math.max(q.AbsoluteCanvasSize.Y-q.AbsoluteWindowSize.Y,0)
if y>=bottom then
return false
end
y=math.min(y+math.max(q.AbsoluteWindowSize.Y,60)*0.85,bottom)
q.CanvasPosition=Vector2.new(0,y)
task.wait(0.4)
if lz(aR)then
return true
end
end
return false
end
local function iJ(aR,bm)
local lc=os.clock()
while f.jt and os.clock()-lc<20 do
task.wait(0.1)
end
if not aR or aR.model then
return aR~=nil
end
f.jt=true
local Q,aX=pcall(jM,aR)
f.jt=false
return Q and aX
end
local function fY(e,lq)
local fN=os.clock()+lq
if not bg then
lz(e)
end
while f.cE and e.w~="getModel"do
for g,name in ipairs({e.ab,e.name})do
local model=bg and bg.getModel and iK(5,function()
return bg.getModel(name)
end)
if cZ(e,model,"getModel")then
return true
end
end
if lz(e)or os.clock()>fN or not(bg and bg.getModel)then
break
end
task.wait(0.3)
end
if e.model then
return true
end
if lm(e)or not(bg and bg.getModel)and iJ(e)then
return true
end
for g,plain in ipairs({true,false})do
for g,r in ipairs(f.D.r)do
if r.e==e and r.model.Parent and not(plain and(f.mutOf(r.model)or r.mut))then
return cZ(e,cc(r.model),"svět")
end
end
end
return false
end
local function jm(e)
return bg and bg.getModel and"Hra model "..e.name.." nedala. Zkus to ještě jednou."
or f.shelves["-"]and e.name.." model zatím nemá. Najdi ho v Indexu, nech Index otevřený a dej SPAWN znovu."
or e.name.." ještě nemá model. Otevři jednou Index a počkej, až si z něj modely načtu."
end
local function je(e)
local bA=cc(e.model)
if bA and not bA:IsA("Model")then
local hn=Instance.new("Model")
bA.Parent=hn
bA=hn
end
if not bA or not bt(bA)then
return nil
end
bA.Name=e.name
for g,c in ipairs(B(bA))do
if string.sub(c.Name,1,7)=="_Trait."or c:IsA("LuaSourceContainer")or c:IsA("ProximityPrompt")or c:IsA("BillboardGui")
or c:IsA("SurfaceGui")and c:FindFirstChild("Rarity",true)then
c:Destroy()
elseif c:IsA("BasePart")then
c.Anchored,c.CanCollide,c.CanTouch,c.CanQuery=true,false,false,false
elseif c:IsA("Humanoid")then
c.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
end
end
return bA
end
local function iV(model)
local eU={}
local function ij(R,ao)
if R and ao then
eU[R]=eU[R]or{}
insert(eU[R],ao)
end
end
for g,dt in ipairs(B(model))do
if dt:IsA("JointInstance")or dt:IsA("WeldConstraint")then
ij(dt.Part0,dt.Part1)
ij(dt.Part1,dt.Part0)
elseif(dt:IsA("RigidConstraint")or dt:IsA("AnimationConstraint"))and dt.Attachment0 and dt.Attachment1 then
local R,ao=dt.Attachment0:FindFirstAncestorWhichIsA("BasePart"),dt.Attachment1:FindFirstAncestorWhichIsA("BasePart")
ij(R,ao)
ij(ao,R)
end
end
local root=bt(model)
local iD,fV={[root]=true},{root}
while#fV>0 do
for g,aV in ipairs(eU[table.remove(fV)]or{})do
if not iD[aV]and aV:IsDescendantOf(model)then
iD[aV]=true
aV.Anchored=false
insert(fV,aV)
end
end
end
end
f.src,f.cam,f.sigs={},{},setmetatable({},{__mode="k"})
f.mk=function(e)
if not e or not f.mut and#f.tr==0 then
return e
end
local x=setmetatable({base=e,mutation=f.mut,traits=table.clone(f.tr),income=f.pay(e)},{__index=e})
if x.mutation and not f.AS then
local m=am(x.mutation)
local box=f.vars[m]
if box and cp(box[e])then
x.model,x.w,x.done=cc(box[e]),"okno hry",true
end
for g,r in ipairs(f.D.r)do
if r.e==e and r.model.Parent and(f.mutOf(r.model)or r.mut)==m then
x.model,x.w,x.done=cc(r.model),"svět",true
break
end
end
end
return x
end
f.call=function(cx,low)
return iK(6,function()
local set=type(setthreadidentity)=="function"and setthreadidentity
local dQ=type(getthreadidentity)=="function"and getthreadidentity()or 8
local Q,aX=false,nil
if not low or not set then
Q,aX=pcall(cx)
end
if not Q and set then
set(2)
Q,aX=pcall(cx)
set(dQ)
end
f.why=not Q and tostring(aX)or nil
return{Q,aX}
end)or{}
end
f.undo=function(model,x)
if x~=nil and type(x)~="boolean"then
model.Destroying:Connect(function()
pcall(function()
if typeof(x)=="RBXScriptConnection"then
x:Disconnect()
elseif type(x)=="function"then
x()
elseif x~=model then
x:Destroy()
end
end)
end)
end
end
f.look=function(model)
local n=0
for g,c in ipairs(B(model))do
n=n+1
if c:IsA("BasePart")then
n=n+c.Color.R*3+c.Color.G*5+c.Color.B*7+c.Transparency+#c.Material.Name
end
end
return n
end
f.tint=function(model,T)
local groups,q={},{}
for g,part in ipairs(ee(model))do
local C,size=part.Color,part.Size
if part.Transparency<0.95 and math.max(C.R,C.G,C.B)>0.12 then
local ab=string.format("%.0f %.0f %.0f",C.R*5,C.G*5,C.B*5)
if not groups[ab]then
groups[ab]={n=0}
insert(q,groups[ab])
end
insert(groups[ab],part)
groups[ab].n=groups[ab].n+size.X*size.Y+size.Y*size.Z+size.X*size.Z
end
end
table.sort(q,function(R,ao)
return R.n>ao.n
end)
local rain={}
for m,ai in ipairs(q)do
local C=T.pal and T.pal[math.min(m,3)]or{T.color or af}
for g,part in ipairs(ai)do
pcall(function()
part.TextureID=""
end)
for g,c in ipairs(part:GetChildren())do
if c:IsA("SurfaceAppearance")then
c:Destroy()
elseif c:IsA("DataModelMesh")then
pcall(function()
c.TextureId=""
end)
end
end
part.Color=C[1]
if C[2]then
part.Material=Enum.Material.Neon
end
if T.name=="Phantom"or T.name=="Cyber"then
part.Transparency=math.max(part.Transparency,0.25)
end
insert(rain,part)
end
end
if T.name=="Rainbow"then
f.rain[model]=rain
end
end
f.dress=function(e,model)
local m=e.mutation
if not m then
return
end
local how=e.done and"podle skutečného"or nil
if not how and f.AS and type(f.AS.ApplyMutation)=="function"then
local old=f.look(model)
local got=f.call(function()
return f.AS:ApplyMutation(model,e.ab,m)
end)
if got[1]then
f.undo(model,got[2])
for g=1,10 do
if f.look(model)~=old then
break
end
task.wait(0.1)
end
how=(f.look(model)~=old or model:GetAttribute("__mutation")==m)and"funkce hry"or nil
end
end
if not how or e.done and m=="Rainbow"then
f.tint(model,f.M[m])
end
if f.rain[model]then
model.Destroying:Connect(function()
f.rain[model]=nil
end)
end
H["Mutace"]=m..", "..(how or"barvy podle obrázků z wiki"..(f.why and", hra odmítla: "..f.why or""))
end
f.sig=function(model)
local sig={}
for g,part in ipairs(ee(model))do
local size=part.Size.Magnitude
if size>0.05 then
local ai=sig[part.Name]or{0,0}
ai[1],ai[2]=ai[1]+1,math.max(ai[2],size)
sig[part.Name]=ai
end
end
return sig
end
f.top=function(sig)
local dg,bf={},{}
for name,ai in pairs(sig)do
insert(dg,{name=name,ai=ai})
end
table.sort(dg,function(R,ao)
return R.ai[2]>ao.ai[2]
end)
for m=1,math.min(#dg,6)do
bf[dg[m].name]={dg[m].ai[1],math.floor(dg[m].ai[2]*1000+0.5)/1000}
end
return bf
end
f.middle=function(q,share)
table.sort(q)
return q[math.max(math.ceil(#q*(share or 0.5)),1)]
end
f.ratio=function(real,template)
local q={}
for g,same in ipairs({true,false})do
for name,ai in pairs(real)do
local bi=template[name]
if bi and(not same or bi[1]==ai[1])then
insert(q,ai[2]/bi[2])
end
end
if#q>0 then
return f.middle(q)
end
end
return nil
end
f.agree=function(q)
if#q==0 then
return nil,0
end
local mid,count=f.middle(q),0
for g,S in ipairs(q)do
count=count+(math.abs(S/mid-1)<0.08 and 1 or 0)
end
return mid,count/#q
end
f.ink=function(h,row)
local camera,s=by.CurrentCamera,h.Parent
if not camera or not s then
return
end
local far=math.max((camera.CFrame.Position-s.Position).Magnitude,2)
local size=row*camera.ViewportSize.Y/(2*math.tan(math.rad(camera.FieldOfView/2))*far)
for g,d in ipairs(h:GetChildren())do
local ay=d:FindFirstChildWhichIsA("UIStroke")
if ay then
ay.Thickness=math.clamp(size*0.11,0.6,4)
end
end
end
f.floor=function(slot)
if not slot.ground then
local bc,top=slot.bc,nil
for g,part in ipairs(ee(slot.aA:FindFirstChild("Base")or slot.aA))do
if part.Transparency<0.9 then
local aw,ad=ej(part)
if aw.X<=bc.X and ad.X>=bc.X and aw.Z<=bc.Z and ad.Z>=bc.Z and ad.Y<=bc.Y+1.5 then
top=math.max(top or ad.Y,ad.Y)
end
end
end
slot.ground=top or bc.Y
end
return slot.ground
end
f.pad=function(slot)
local claim=slot.aA:FindFirstChild("Claim")
local K,most=nil,0
for g,part in ipairs(claim and ee(claim)or{})do
local size=part.Size
local flat=size.X*size.Y*size.Z/math.max(math.min(size.X,size.Y,size.Z),0.01)
if part.Transparency<0.95 and flat>most then
K,most=part,flat
end
end
local aw,ad=nil,nil
if K or slot.av then
aw,ad=ej(K or slot.av)
end
return aw and aQ((aw.X+ad.X)/2,K and ad.Y or aw.Y,(aw.Z+ad.Z)/2)or slot.bc
end
f.tagAt=function(placed)
local at=(placed.slot.pv or placed.model:GetPivot()).Position
return aQ(at.X,at.Y+(placed.top or 4)+0.15+placed.rise,at.Z)
end
f.gauge=function(model)
local q,bones,seed={},{},nil
for g,part in ipairs(ee(model))do
if part.Transparency<0.7 and not aI(part.Name,{"hitbox","vfx","effect","aura","glow","shadow"})then
local size=part.Size
local j={part=part,size=size/2,mesh=not part:IsA("Part"),n=size.X*size.Y*size.Z}
insert(q,j)
if not seed or j.n>seed.n then
seed=j
end
end
end
for g,c in ipairs(B(model))do
if c:IsA("Bone")then
insert(bones,c)
end
end
local function at(j)
local cR,size=j.part.CFrame,j.size
local R,ao,ai=cR.RightVector.Y*size.X,cR.UpVector.Y*size.Y,cR.LookVector.Y*size.Z
local box=math.abs(R)+math.abs(ao)+math.abs(ai)
return cR.Position.Y-box,cR.Position.Y+(j.mesh and(box+math.sqrt(R*R+ao*ao+ai*ai))/2 or box)
end
local kept,done={seed},{}
if seed then
local low,high=at(seed)
done[seed]=true
for g=1,8 do
local grew=false
for g,j in ipairs(q)do
local lo,hi=at(j)
if not done[j]and lo<=high+1 and hi>=low-1.5 then
done[j],grew,low,high=true,true,math.min(low,lo),math.max(high,hi)
insert(kept,j)
end
end
if not grew then
break
end
end
end
return function()
local top,rest,now=-math.huge,-math.huge,-math.huge
for g,j in ipairs(kept)do
local g,hi=at(j)
top=math.max(top,hi)
end
for g,c in ipairs(bones)do
rest,now=math.max(rest,c.WorldPosition.Y),math.max(now,c.TransformedWorldCFrame.Position.Y)
end
if top==-math.huge then
return nil
end
return top+(rest>-math.huge and now-rest or 0)
end
end
f.spot=function(e,slot)
local q,own,K,most={},nil,nil,0
local function near(R,ao)
local g,turn=R.Rotation:ToObjectSpace(ao.Rotation):ToAxisAngle()
return(R.Position-ao.Position).Magnitude<0.15 and math.abs(turn)<0.15
end
local ab=slot.pv and"pv"or"l"
for g,r in ipairs(f.D.r)do
local at,root=r.slot and r.slot[ab],bt(r.model)
if at and r.model.Parent and root and root.Anchored then
local cR=at:ToObjectSpace(r.model:GetPivot())
if aQ(cR.X,0,cR.Z).Magnitude<2 then
insert(q,cR)
if r.e==(e.base or e)then
own=cR
end
end
end
end
for g,R in ipairs(q)do
local count=0
for g,ao in ipairs(q)do
count=count+(near(R,ao)and 1 or 0)
end
if count>most then
K,most=R,count
end
end
local rule=slot.pv and CFrame.new()or nil
if K and most>2 and most>=#q*0.6 and not(rule and near(K,rule))then
rule=K
end
H["Výška"]=string.format("%s, skutečných %d, shodných %d%s",slot.pv and"bod Spawn"or"bez bodu Spawn",#q,most,own and", stejný stojí v základně"or"")
return own and not(rule and near(own,rule))and own or rule
end
local function fh(player)
local be=player.Character
local root=be and be:FindFirstChild("HumanoidRootPart")
local ah=be and be:FindFirstChildWhichIsA("Humanoid")
if root and ah and ah.Health>0 then
return be,root,ah
end
return nil,nil,nil
end
local function ft()
local g,root=fh(LocalPlayer)
return root and root.Position or nil
end
local function fZ(c)
if c:IsA("Attachment")then
return c.WorldCFrame
elseif c:IsA("BasePart")then
return c.CFrame
end
return c:IsA("PVInstance")and c:GetPivot()or nil
end
f.rest=function(model)
local root,eU=bt(model),{}
local bf,order,m={[root]=root.CFrame},{root},1
local function ij(R,ao,cR)
if R and ao then
eU[R],eU[ao]=eU[R]or{},eU[ao]or{}
insert(eU[R],{ao,cR})
insert(eU[ao],{R,cR:Inverse()})
end
end
for g,dt in ipairs(B(model))do
if dt:IsA("JointInstance")then
ij(dt.Part0,dt.Part1,dt.C0*dt.C1:Inverse())
elseif dt:IsA("WeldConstraint")and dt.Part0 and dt.Part1 then
ij(dt.Part0,dt.Part1,dt.Part0.CFrame:ToObjectSpace(dt.Part1.CFrame))
elseif(dt:IsA("AnimationConstraint")or dt:IsA("RigidConstraint"))and dt.Attachment0 and dt.Attachment1 then
local R,ao=dt.Attachment0.Parent,dt.Attachment1.Parent
if R:IsA("BasePart")and ao:IsA("BasePart")then
ij(R,ao,dt.Attachment0.CFrame*dt.Attachment1.CFrame:Inverse())
end
end
end
while order[m]do
for g,ai in ipairs(eU[order[m]]or{})do
if not bf[ai[1]]then
bf[ai[1]]=bf[order[m]]*ai[2]
insert(order,ai[1])
end
end
m=m+1
end
return bf,order
end
f.box=function(model)
local rest=f.rest(model)
local function span(into,limit)
local low,high=math.huge,-math.huge
for g,part in ipairs(ee(model))do
if part.Transparency<limit then
local cR,size=into*(rest[part]or part.CFrame),part.Size
local half=(math.abs(cR.RightVector.Y)*size.X+math.abs(cR.UpVector.Y)*size.Y+math.abs(cR.LookVector.Y)*size.Z)/2
low,high=math.min(low,cR.Y-half),math.max(high,cR.Y+half)
end
end
return low,high
end
local low,high=span(bt(model).CFrame:Inverse(),2)
local into=ef(model):Inverse()
local bottom,peak=span(into,2)
local vl,vh=span(into,0.9)
if vl>vh then
vl,vh=bottom,peak
end
return{high-low,vh-vl,vh,peak}
end
f.rowAt=function(h,d,s)
local flat,size,rel=not h:IsA("BillboardGui"),0,nil
if not flat then
size=h.Size.Y.Scale
elseif s and s:IsA("BasePart")then
size=(h.Face==Enum.NormalId.Top or h.Face==Enum.NormalId.Bottom)and s.Size.Z or s.Size.Y
end
if d.Parent==h and not h:FindFirstChildWhichIsA("UIListLayout")then
rel=d.Position.Y.Scale+(0.5-d.AnchorPoint.Y)*d.Size.Y.Scale
elseif h.AbsoluteSize.Y>1 and d.AbsoluteSize.Y>0 then
rel=(d.AbsolutePosition.Y+d.AbsoluteSize.Y/2-h.AbsolutePosition.Y)/h.AbsoluteSize.Y
if rel<0 or rel>1 then
rel=(d.AbsolutePosition.Y+d.AbsoluteSize.Y/2)/h.AbsoluteSize.Y
end
end
if not rel or rel<-0.1 or rel>1.1 then
return nil
end
local up=(0.5-rel)*size
if not flat then
up=up+h.StudsOffset.Y+h.StudsOffsetWorldSpace.Y+h.SizeOffset.Y*size+(h.ExtentsOffset.Y+h.ExtentsOffsetWorldSpace.Y)*(s and s:IsA("BasePart")and s.Size.Y/2 or 0)
end
return up
end
local function fO()
local ep=by:FindFirstChild("Plots")or by:FindFirstChild("Bases")
return ep and ep:GetChildren()or{}
end
local function jd(A,player)
local function hq(ab,S)
return aI(ab,{"owner","player","userid"})
and(S==player or S==player.Name or tostring(S)==tostring(player.UserId))
end
for ab,S in pairs(A:GetAttributes())do
if hq(ab,S)then
return 3,"vlastník v "..ab
end
end
local score,bO=0,nil
for g,c in ipairs(B(A:FindFirstChild("PlotSign")or A))do
cA()
if c:IsA("ValueBase")and hq(c.Name,(c::any).Value)then
return 3,"vlastník v "..c.Name
elseif c:IsA("BillboardGui")and c.Enabled and player==LocalPlayer and am(c.Name)=="yourbase"then
return 3,"značka YourBase"
elseif c:IsA("TextLabel")then
local p=string.lower(U(c.Text))
for g,name in ipairs({player.Name,player.DisplayName})do
if string.sub(p,1,#name)==string.lower(name)and find(string.sub(p,#name+1).."'","^['\226]")then
score,bO=2,"cedule se jménem"
end
end
end
end
return score,bO
end
local function fF(A)
local W={}
local ep=A:FindFirstChild("AnimalPodiums")or aq(A:GetChildren(),function(V)
return aI(V.Name,{"podium","slot","pedestal"})and#V:GetChildren()or nil
end)
for g,aA in ipairs(ep and ep:GetChildren()or{})do
local stand=aA:FindFirstChild("Spawn",true)
local aw,ad=ej(stand or aA)
if(aw or stand)and(stand or tonumber(aA.Name))then
local eM=fZ(stand or aA)or CFrame.new()
local bc=aw and aQ((aw.X+ad.X)/2,ad.Y,(aw.Z+ad.Z)/2)or eM.Position
local fx=aA:FindFirstChild("Claim")
local av=fx and(fx:FindFirstChild("Hitbox",true)or bt(fx))or nil
local al=math.abs(eM.LookVector.Y)<0.9 and eM.LookVector or eM.RightVector
local fg=av and aQ(av.Position.X-bc.X,0,av.Position.Z-bc.Z)or Vector3.zero
fg=fg.Magnitude>0.5 and fg or aQ(al.X,0,al.Z)
insert(W,{
aA=aA,
number=aA.Name,
A=A,
bc=bc,
av=av,
pv=stand and(stand:IsA("PVInstance")and stand:GetPivot()or fZ(stand)),
l=CFrame.lookAt(bc,bc+fg),
})
end
end
return W
end
local function hE(R,ao)
return aQ(R.X-ao.X,0,R.Z-ao.Z).Magnitude
end
local function dm(W,P,cD)
return aq(W,function(slot)
local ec,bn=hE(P,slot.bc),P.Y-slot.bc.Y
return ec<cD and bn>-5 and bn<14 and-ec or nil
end)
end
local function gl(root,P,cD)
local aw,ad=ej(root)
return aw and P.X>aw.X-0.5 and P.X<ad.X+0.5
and P.Z>aw.Z-0.5 and P.Z<ad.Z+0.5
and P.Y>aw.Y-1 and P.Y<ad.Y+cD
end
local function cw()
if not(f.A and f.A.Parent)or f.hL then
local P,K=ft(),0
f.A,f.gk,f.hL=nil,"nenalezena",false
for g,A in ipairs(fO())do
local score,bO=jd(A,LocalPlayer)
if score==0 and P and gl(A,P,200)then
score,bO=1,"stojíš v ní (odhad)"
end
if score>K then
K,f.A,f.gk,f.hL=score,A,bO,score==1
end
end
end
f.W=f.A and fF(f.A)or{}
local dN={}
for g,model in ipairs(f.A and f.A:GetChildren()or{})do
if model:IsA("Model")and(cl(model)or model:FindFirstChildWhichIsA("AnimationController"))then
dN[dm(f.W,model:GetPivot().Position,6)or 0]=true
end
end
for g,placed in ipairs(f.placed)do
if not placed.G then
dN[dm(f.W,placed.slot.bc,2)or 0]=true
end
end
f.bp={}
for g,slot in ipairs(f.W)do
if not dN[slot]then
insert(f.bp,slot)
end
end
local cs=ft()
if cs then
table.sort(f.bp,function(R,ao)
return(R.bc-cs).Magnitude<(ao.bc-cs).Magnitude
end)
end
return f.bp
end
local function gX(root,kA)
local bJ=root:FindFirstChildWhichIsA("Animator",true)
if bJ or not kA then
return bJ
end
local fm=root:FindFirstChildWhichIsA("AnimationController",true)or root:FindFirstChildWhichIsA("Humanoid",true)
if not fm then
fm=Instance.new("AnimationController")
fm.Parent=root
end
bJ=Instance.new("Animator")
bJ.Parent=fm
return bJ
end
local function kU(model)
local bJ=gX(model)
local aP=aq(bJ and bJ:GetPlayingAnimationTracks()or{},function(j)
if not j.Animation or j.Animation.AnimationId==""then
return nil
end
return(aI(j.Name..j.Animation.Name,{"idle"})and 2 or 0)+(j.Looped and 1 or 0)
end)
return aP and{id=aP.Animation.AnimationId,speed=aP.Speed}or nil
end
local function ga(u)
for g,o in ipairs({"grab","sell","place","steal"})do
if aI(U(u.ActionText),{o})then
return o
end
end
return nil
end
local ly={DisplayName="title",Rarity="rarity",Generation="income",Price="price",Mutation="mutation"}
local function fU(h)
local as={}
for g,d in ipairs(B(h))do
if d:IsA("TextLabel")then
local p=U(d.Text)
local gI=ly[d.Name]
or f.bM[am(p)]and"title"
or hU(p)~=iy and"rarity"
or find(p,"/s",1,true)and"income"
or find(p,iQ)and"price"
if gI and not as[gI]then
as[gI]=d
end
as.collect=as.collect or aI(p,{"collect"})and d or nil
end
end
return as
end
local function jU()
local D={r={},aW={},money={},cy={},W={},iu=os.clock()}
local el={}
local function hP(model,W)
local e=model:IsA("Model")and cl(model)
if e and bt(model)then
local aC=model:GetPivot()
local r={
e=e,
model=model,
slot=W and dm(W,aC.Position,6)or nil,
}
r.pose=r.slot and r.slot.l:ToObjectSpace(aC)or nil
local L=cC(e)
L.pose=r.pose and gt(r.pose)or L.pose
L.animation=r.slot and kU(model)or L.animation
r.sig=f.sig(model)
if r.slot then
L.sizes=f.top(r.sig)
end
insert(D.r,r)
task.wait()
end
end
local function lH(h)
local s=h.Adornee or h.Parent
local l=s and fZ(s)
if not l or h:IsDescendantOf(bC)then
return
end
local as=fU(h)
local j={h=h,s=s,l=l,as=as}
if as.title and as.rarity then
j.e=f.bM[am(U(as.title.Text))]
j.rarity=am(U(as.rarity.Text))
j.lk=not(as.mutation and as.mutation.Visible)
j.r=aq(D.r,function(r)
local P=r.model:GetPivot().Position
local ec,bn=hE(l.Position,P),l.Y-P.Y
return r.e==j.e and ec<8 and bn>-4 and bn<45 and-ec or nil
end)
if j.r then
j.r.mut=as.mutation and as.mutation.Visible and am(U(as.mutation.Text))or nil
local box=h:FindFirstChild("Traits",true)
local imgs,names,w={},{},v.rules.icons or{}
v.rules.icons=w
for g,c in ipairs(box and B(box)or{})do
if c:IsA("ImageLabel")and c.Visible and c.Image~=""then
imgs[c.Image]=true
end
end
for g,c in ipairs(j.r.model:GetChildren())do
local name=string.match(c.Name,"^_Trait%.(.+)$")
if name and w[name]and imgs[w[name]]then
imgs[w[name]]=nil
elseif name then
names[name]=true
end
end
local R,ao=next(imgs),next(names)
if R and ao and not next(imgs,R)and not next(names,ao)then
w[ao]=R
end
end
insert(D.aW,j)
elseif as.price and not as.income then
j.slot=dm(D.W,l.Position,14)
if j.slot then
insert(D.money,j)
end
end
end
local function kg(u)
local l=u.Parent and fZ(u.Parent)
local slot=l and dm(D.W,l.Position,8)
if slot then
if ga(u)=="grab"or ga(u)=="sell"then
v.rules["ui"..ga(u)]={u.UIOffset.X,u.UIOffset.Y}
end
insert(D.cy,{
u=u,
o=ga(u),
slot=slot,
aY=slot.l:PointToObjectSpace(l.Position),
})
end
end
for g,A in ipairs(fO())do
task.wait(0.15)
local W=fF(A)
for g,slot in ipairs(W)do
insert(D.W,slot)
end
insert(el,A:FindFirstChild("AnimalPodiums")or A)
for g,V in ipairs(A:GetChildren())do
cA()
pcall(hP,V,W)
end
end
for g,V in ipairs(by:GetChildren())do
if V:GetAttribute("Index")or V:IsA("Model")and cl(V)then
pcall(hP,V)
insert(el,V)
elseif V.Name=="Debris"then
insert(el,V)
elseif V~=bC and V.Name~="Plots"and(V:IsA("Folder")or V:IsA("Model"))then
for g,c in ipairs(V:GetChildren())do
cA()
if c:IsA("Model")and#D.r<25 then
pcall(hP,c)
end
end
end
end
for g,root in ipairs(el)do
f.walk(root,function(c)
if c:IsA("BillboardGui")or c:IsA("SurfaceGui")then
pcall(lH,c)
elseif c:IsA("ProximityPrompt")then
pcall(kg,c)
end
end)
task.wait(0.05)
end
f.D=D
end
local dV,di={},{}
local hb,gR,eQ,fy,fR,gv,fq
local jb={
camera=function(g,camera)
return camera.Rotation
end,
bc=function(P,camera)
return CFrame.lookAt(P,camera.Position).Rotation
end,
lM=function(P,camera)
return CFrame.lookAt(P,aQ(camera.X,P.Y,camera.Z)).Rotation
end,
}
do
local function ip(cH)
local cM,dy={cH:GetComponents()},0
for m=4,12 do
local ig=math.floor(cM[m]+0.5)
dy=dy+math.abs(cM[m]-ig)
cM[m]=ig
end
return dy,CFrame.new(0,0,0,table.unpack(cM,4,12))
end
local function jl(dg)
local camera=by.CurrentCamera.CFrame
local K,gj,ie=nil,0,math.huge
for eb,bh in pairs(jb)do
local dz,dp,aY=0,0,nil
for m=1,math.min(#dg,40)do
local s=dg[m].s
if s:IsA("BasePart")and s.Parent then
local dy,gg=ip(bh(s.Position,camera):Inverse()*s.CFrame.Rotation)
if dy<0.25 then
dz,dp,aY=dz+1,dp+dy,gg
end
end
end
if dz>gj or dz>0 and dz==gj and dp<ie then
K,gj,ie={eb=eb,aY=aY},dz,dp
end
end
return K
end
local function fk(j,size)
local s=gH("Sign",size or j.s:IsA("BasePart")and j.s.Size or aQ(0.2,0.2,0.2))
local h=cc(j.h)
for g,c in ipairs(B(h))do
if c:IsA("LuaSourceContainer")then
c:Destroy()
end
end
h.Enabled,h.Adornee,h.Parent=true,s,s
s.Parent=bC
return s,h
end
local fz,kd=10,50
local function gJ(h)
return h.SizingMode==Enum.SurfaceGuiSizingMode.PixelsPerStud
end
local function ln(o,j,camera)
local h,s=j.h,j.s
if h:IsA("SurfaceGui")and h.Parent and s:IsA("BasePart")then
local bR=v.detail[o]or{}
v.detail[o]=bR
local ez=(s.Position-camera.CFrame.Position).Magnitude
bR[tostring(math.floor(ez/fz))]=gJ(h)and h.PixelsPerStud or h.CanvasSize.Y
end
end
local function ls(o,ez,dZ)
local K,gap,aw,ad=nil,math.huge,dZ,dZ
for name,aO in pairs(v.detail[o]or{})do
local aa=(tonumber(name)+0.5)*fz
aw,ad=math.min(aw,aO),math.max(ad,aO)
if math.abs(aa-ez)<gap then
K,gap={aa=aa,aO=aO},math.abs(aa-ez)
end
end
if not K then
return dZ
elseif gap<=fz/2 then
return K.aO
end
return math.clamp(K.aO*K.aa/math.max(ez,1),aw,ad)
end
local function kV(sign,aO)
if sign.aO and math.abs(aO-sign.aO)<0.05 then
return
end
sign.aO=aO
if gJ(sign.h)then
sign.h.PixelsPerStud=aO
else
sign.h.CanvasSize=sign.ic*(aO/sign.ic.Y)
end
end
local function lI(h,d)
if gJ(h)then
return kd
end
local ay=d and d:FindFirstChildWhichIsA("UIStroke")
local share=ay and d.AbsoluteSize.Y>0 and ay.Thickness/d.AbsoluteSize.Y or 0
return h.CanvasSize.Y*math.clamp(share/0.07,1,40)
end
fq=function()
local camera=by.CurrentCamera
if not camera then
return
end
for o,dg in pairs({tag=f.D.aW,money=f.D.money})do
for m=1,math.min(#dg,60)do
pcall(ln,o,dg[m],camera)
end
end
for g,sign in pairs(dV)do
if sign.h then
kV(sign,ls(sign.o,(sign.s.Position-camera.CFrame.Position).Magnitude,sign.dZ))
end
end
end
local function hc(s,bT,h,o,d)
local sign={s=s,bT=bT,P=s.Position}
if h:IsA("SurfaceGui")then
sign.h,sign.o,sign.ic,sign.dZ=h,o,h.CanvasSize,lI(h,d)
end
insert(dV,sign)
fq()
task.delay(0.3,function()
local camera=by.CurrentCamera
if not sign.h or not sign.h.Parent or not camera or(s.Position-camera.CFrame.Position).Magnitude>60 then
return
end
for g,ay in ipairs(B(sign.h))do
local C=ay:IsA("UIStroke")and ay.Parent:IsA("TextLabel")and ay.Parent.AbsoluteSize.Y or 0
if C>0 and ay.Thickness>C*0.16 then
ay.Thickness=C*0.08
H["Obrys"]="ztenčený pojistkou"
end
end
end)
return sign
end
fR=function(sign)
local m=sign and table.find(dV,sign)
if m then
table.remove(dV,m)
sign.s:Destroy()
end
end
local function hk(aJ,to)
local function is(root)
local bf={}
for g,c in ipairs(B(root))do
if c:IsA("UIGradient")then
insert(bf,c)
end
end
return bf
end
local hu,iv=is(aJ),is(to)
for m,O in ipairs(iv)do
if#hu==#iv then
insert(di,{aJ=hu[m],to=O})
end
end
end
local function kO(rarity)
local aR=am(rarity)
local plain=nil
for g,j in ipairs(f.D.aW)do
local w=j.rarity==aR and j.as.rarity
if w and w.Parent then
if w:FindFirstChildWhichIsA("UIGradient")then
return w
end
plain=plain or w
end
end
if plain then
return plain
end
local K,cF=nil,0
for g,c in ipairs(B(aS:FindFirstChild("LeftBottom")or bC))do
cA()
if c:IsA("TextLabel")and am(U(c.Text))==aR and not c:FindFirstAncestor("BrainrotSpawnerGui")then
local score=(c:FindFirstChildWhichIsA("UIGradient")and 4 or 0)
+(c:FindFirstChildWhichIsA("UIStroke")and 2 or 0)
+(c.TextColor3~=af and 1 or 0)
if score>cF then
K,cF=c,score
end
end
end
return K
end
local function iU(d,e)
for g,c in ipairs(B(d))do
if c:IsA("UIGradient")then
c:Destroy()
end
end
local ay=d:FindFirstChildWhichIsA("UIStroke")
local w=e.ag.d~="Secret"and kO(e.rarity)or nil
if w and(e.ag.eA or e.ag.la)and not w:FindFirstChildWhichIsA("UIGradient")then
w=nil
end
if not w and e.ag.eA then
local function hard(R,ao)
local bf={}
for g,ai in ipairs({{0,R},{0.249,R},{0.25,ao},{0.75,ao},{0.751,R},{1,R}})do
insert(bf,ColorSequenceKeypoint.new(ai[1],ai[2]))
end
return ColorSequence.new(bf)
end
d.TextColor3=af
for g,ai in ipairs({{d,hard(e.ag.color,e.ag.eA)},ay and{ay,hard(e.ag.eA,e.ag.color)}or nil})do
local cB=Instance.new("UIGradient")
cB.Color,cB.Rotation=ai[2],90
cB.Parent=ai[1]
insert(di,{to=cB,fX=true})
end
if ay then
ay.Color=af
end
H["Barva vzácnosti"]="pruh jako ve hře"
return
end
if w then
H["Barva vzácnosti"]="ze hry, "..w:GetFullName()
d.TextColor3=w.TextColor3
d.TextStrokeColor3=w.TextStrokeColor3
local gn=w:FindFirstChildWhichIsA("UIStroke")
local function ib(aJ,to)
local cB=aJ and to and aJ:FindFirstChildWhichIsA("UIGradient")
if cB then
local O=cc(cB)
O.Parent=to
insert(di,{aJ=cB,to=O})
end
end
ib(w,d)
ib(gn,ay)
if gn and ay then
ay.Color=gn.Color
end
return
end
local ag,aN,color=e.ag,nil,nil
local eW=jz[e.rarity]
for g,S in pairs(type(eW)=="table"and eW or{})do
aN=typeof(S)=="ColorSequence"and S or aN
color=typeof(S)=="Color3"and S or color
end
H["Barva vzácnosti"]=(aN or color)and"Datas.Rarities"or"náhrada podle wiki"
if not aN and ag.eA then
aN=gF({ag.color,ag.color,ag.color,ag.eA,ag.color,ag.color,ag.color})
elseif not aN and ag.la then
aN=gF({k(255,80,80),k(255,234,0),k(0,170,255),k(187,187,255)})
end
d.TextColor3=aN and af or color or ag.color
if aN then
local cB=Instance.new("UIGradient")
cB.Color=aN
cB.Rotation=ag.eA and 90 or 0
cB.Parent=d
insert(di,{to=cB,fX=ag.eA~=nil})
end
if ay then
ay.Color=ag.ar or aj
end
end
local function jo(dL,bH,ds,ey)
local h=Instance.new("BillboardGui")
h.Size,h.LightInfluence,h.MaxDistance=UDim2.fromScale(bH,ds),0,90
for m,C in ipairs(dL)do
local d=Instance.new("TextLabel")
d.Name,d.Text,d.TextColor3,d.Font=C[1],C[2],C[3],ey
d.BackgroundTransparency,d.TextScaled=1,true
d.Position=UDim2.fromScale(0,(m-1)/#dL)
d.Size=UDim2.fromScale(1,1/#dL)
local ay=Instance.new("UIStroke")
ay.Thickness=3
ay.Parent=d
d.Parent=h
end
return{h=h,s=bC}
end
local function eJ(p,kD)
local bP,bU=find(p,iQ)
local aU="$"..dM(kD)
return bP and string.sub(p,1,bP-1)..aU..string.sub(p,bU+1)or aU
end
f.safe=function(name,cx,...)
local Q,aE=pcall(cx,...)
if not Q then
H[name]=tostring(aE)
end
end
f.style=function(d,T,row)
local ay,src=d:FindFirstChildWhichIsA("UIStroke"),nil
for g,j in ipairs(f.D.aW)do
local w=j.as.mutation
if w and w.Parent and w.Visible and am(U(w.Text))==am(T.show)then
src=w
break
end
end
local gn=src and src:FindFirstChildWhichIsA("UIStroke")
if src then
d.RichText,d.Text,d.TextColor3=src.RichText,src.Text,src.TextColor3
for g,ai in ipairs({{src,d},{gn or false,ay}})do
local cB=ai[1]and ai[1]:FindFirstChildWhichIsA("UIGradient")
if cB then
local O=cc(cB)
O.Parent=ai[2]
insert(di,{aJ=cB,to=O})
end
end
if gn then
ay.Color=gn.Color
end
elseif T.rich then
d.RichText,d.Text=true,T.rich
elseif T.name=="YinYang"then
local O=d:Clone()
local cut,gap,y,ds=0.5-0.35*row/18,0.09*row/18,d.Position.Y.Scale,d.Size.Y.Scale
d.Text,O.Text="Yin","Yang"
d.TextColor3,ay.Color=aj,af
d.TextXAlignment,O.TextXAlignment=Enum.TextXAlignment.Right,Enum.TextXAlignment.Left
d.Position,d.Size=UDim2.fromScale((cut-gap)/2,y),UDim2.fromScale(cut-gap,ds)
O.Position,O.Size=UDim2.fromScale((1+cut+gap)/2,y),UDim2.fromScale(1-cut-gap,ds)
O.Parent=d.Parent
elseif T.seq or T.name=="Phantom"then
local cB=Instance.new("UIGradient")
cB.Color,cB.Rotation=T.seq or gF({af,k(130,130,135)}),T.seq and 0 or 60
cB.Parent=d
d.TextColor3=af
end
if T.name=="Rainbow"then
f.live[d]=src or false
end
H["Text mutace"]=src and"ze hry"or T.rich and"Datas.Mutations"or"barva podle obrázků"
end
hb=function(placed)
local e,model,aW=placed.e,placed.model,f.D.aW
local L=cC(e)
local I=aq(aW,function(j)
return j.h.Parent and(j.e==(e.base or e)and 1000 or 0)
+(j.rarity==am(e.rarity)and 500 or 0)
+(j.r and j.r.slot and 2000 or 0)
+(j.r and j.r.slot and j.r.slot.A==f.A and 200 or 0)
+(j.lk and 50 or 0)or nil
end)
local as,row=I and I.as or{},v.rules.pitch or 0.78
pcall(function()
local step=f.rowAt(I.h,as.income,I.s)-f.rowAt(I.h,as.price,I.s)
if step>0.5 and step<1.3 then
row,v.rules.pitch=step,step
end
end)
local list={
{"DisplayName",e.name,as.title,af},
{"Rarity",e.rarity,nil,e.ag.color},
{"Generation","$"..dM(e.income).."/s",as.income,k(255,236,70)},
{"Price","$"..dM(e.price),as.price,k(150,255,40)},
}
if e.traits and#e.traits>0 then
insert(list,1,{"Traits",h=1.33})
end
if e.mutation then
insert(list,1,{"Mutation",f.M[e.mutation].show,nil,f.M[e.mutation].color or af})
end
local total=0
for g,C in ipairs(list)do
C.y=total+(C.h or 1)/2
total=total+(C.h or 1)
end
local s=gH("Sign",aQ(0.2,0.2,0.2))
local h=Instance.new("BillboardGui")
h.Size,h.LightInfluence,h.MaxDistance=UDim2.fromScale(18,total*row),0,100
for m,C in ipairs(list)do
if C.h then
f.icons(h,e.traits,C.y/total,1.1*row/18,1.1/total,1.35*row/18)
continue
end
local d,like=Instance.new("TextLabel"),C[3]
d.Name,d.Text=C[1],C[2]
d.BackgroundTransparency,d.TextScaled=1,true
d.TextColor3=like and like.TextColor3 or C[4]
d.Font=Enum.Font.GothamBlack
pcall(function()
d.FontFace=(like or as.title).FontFace
end)
d.AnchorPoint=Vector2.new(0.5,0.5)
d.Position=UDim2.fromScale(0.5,C.y/total)
d.Size=UDim2.fromScale(1,1.18/total)
local ay=Instance.new("UIStroke")
ay.Color=aj
ay.Parent=d
d.Parent=h
end
h.Adornee,h.Parent=s,s
s.Parent=bC
iU(h:FindFirstChild("Rarity"),e)
if e.mutation then
f.safe("Text mutace",f.style,h:FindFirstChild("Mutation"),f.M[e.mutation],row)
end
placed.rise=total*row/2
local Q,gauge=pcall(f.gauge,model)
placed.gauge=Q and gauge or nil
local g,top=pcall(placed.gauge or tostring)
placed.top=type(top)=="number"and top-model:GetPivot().Position.Y or nil
s.Position=f.tagAt(placed)
placed.tag=hc(s,nil,h,"tag",nil)
placed.jj=h
f.ink(h,row)
H["Nápis"]=I and"písmo ze hry"or"náhradní písmo"
end
fy=function(placed)
local d=placed.ik
if d then
d.Text=eJ(d.Text,placed.cv)
end
end
eQ=function(placed)
fR(placed.money)
placed.money,placed.ik=nil,nil
end
gR=function(placed)
eQ(placed)
placed.inked=nil
local slot=placed.slot
placed.cv,placed.iR=0,os.clock()
local I=aq(f.D.money,function(j)
return j.h.Parent and(j.as.collect and 100 or 0)
+(j.slot.number==slot.number and 50 or 0)
+(j.slot.A==f.A and 20 or 0)or nil
end)
local s,h,bT
if I then
s,h=fk(I)
local l=I.slot.l:ToObjectSpace(I.l)
if I.slot.av and slot.av then
l=l+slot.l:PointToObjectSpace(slot.av.Position)
-I.slot.l:PointToObjectSpace(I.slot.av.Position)
end
s.CFrame=slot.l*l
hk(I.h,h)
if h:IsA("SurfaceGui")and ip(l.Rotation)>0.03 then
bT=jl(f.D.money)
end
H["Collect"]="ze hry, "..I.h:GetFullName()
else
s,h=fk(jo({
{"Title","Collect",k(255,250,225)},
{"Amount","$0",k(120,255,60)},
},6,2.48,Enum.Font.SourceSansBold))
s.Position=f.pad(slot)+aQ(0,2.35,0)
placed.inked=h
f.ink(h,1.24)
H["Collect"]="NÁHRADA, ve hře jsem žádný neviděl"
end
for g,d in ipairs(B(h))do
if d:IsA("TextLabel")and aI(U(d.Text),{"offline"})then
d:Destroy()
end
end
placed.ik=fU(h).price
placed.money=hc(s,bT,h,"money",I and I.as.price)
fy(placed)
end
gv=function(o,e,slot)
local I=aq(f.D.cy,function(j)
return j.u.Parent and(j.o==o and 100 or 0)+(j.slot.A==f.A and 10 or 0)or nil
end)
local aL=I and I.o==o
local u=I and cc(I.u)or Instance.new("ProximityPrompt")
u:ClearAllChildren()
for g,tag in ipairs(u:GetTags())do
u:RemoveTag(tag)
end
for name,S in pairs(u:GetAttributes())do
if typeof(S)~="Color3"and not aI(name,{"color","theme","style"})then
u:SetAttribute(name,nil)
end
end
if not I then
u.HoldDuration=0.5
u.MaxActivationDistance=9
u.RequiresLineOfSight=false
end
if not aL then
u.KeyboardKeyCode=o=="sell"and Enum.KeyCode.F or Enum.KeyCode.E
local ui=v.rules["ui"..o]
u.UIOffset=ui and Vector2.new(ui[1],ui[2])or Vector2.new(0,o=="sell"and-72 or 0)
u.ObjectText=o=="grab"and e.name or""
u.ActionText=o=="grab"and"Grab"or o=="place"and"Place"or"Sell: $0"
elseif f.bM[am(U(u.ObjectText))]then
u.ObjectText=e.name
end
if o=="sell"then
u.ActionText=eJ(u.ActionText,(e.price or 0)/2)
end
u.Enabled=true
H["Prompt "..o]=aL and"ze hry"or I and"podle jiného promptu"or"NÁHRADA"
local spot=slot and slot.aA:FindFirstChild("PromptAttachment",true)
spot=spot and spot:IsA("Attachment")and slot.l:PointToObjectSpace(spot.WorldPosition)or nil
H["Místo promptu"]=I and"jako skutečný"or spot and"úchyt podstavce"or"odhad"
return u,I and I.aY or spot or aQ(0,2.5,0)
end
local aN={sell=k(120,18,24)}
ba(hN.PromptShown:Connect(function(u)
local o=ga(u)
if o~="grab"and o~="sell"and o~="place"then
return
end
task.wait(0.12)
pcall(function()
local kQ=U(u.ActionText)
for g,h in ipairs(B(aS:FindFirstChild("ProximityPrompts")or bC))do
if h:IsA("BillboardGui")and h.Adornee==u.Parent then
local gS=false
for g,d in ipairs(B(h))do
gS=gS or d:IsA("TextLabel")and find(U(d.Text),kQ,1,true)~=nil
end
local z=gS and aq(B(h),function(c)
return c:IsA("Frame")and c.BackgroundTransparency<0.9 and c.AbsoluteSize.X*c.AbsoluteSize.Y or nil
end)
if z and not u:IsDescendantOf(bC)then
aN[o]=z.BackgroundColor3
elseif z and aN[o]then
z.BackgroundColor3=aN[o]
end
end
end
end)
end))
end
local fw={
grab={"grab","grabbed","pickup"},
place={"place","placed","placebrainrot"},
sell={"sell","sold","sellbrainrot"},
collect={"collect","collected","claim","collectcash"},
success={"success","tradecompleted"},
error={"error","fail"},
request={"traderequest","tradeinvite","invite","notification","notify"},
click={"click","uiclick","buttonclick","select"},
}
local jW={success=3.325,error=0.752}
local lb={success=true,error=true,request=true,click=true}
local iq,br,iN,bz,cJ
do
local cN,eg,fo={},nil,nil
iq=function()
for g,root in pairs({gM,dc("Sounds")})do
f.walk(root,function(c)
if c:IsA("Sound")then
fo(c)
local name=am(c.Name)
local gK,bi=jW[name],cN[name]
if bs or not gK or not bi then
cN[name]=c
else
pcall(function()
aB("ContentProvider"):PreloadAsync({bi,c})
end)
cN[name]=math.abs(c.TimeLength-gK)<math.abs(bi.TimeLength-gK)and c or bi
end
end
end)
end
end
local function jq(T)
return{id=T.SoundId,volume=T.Volume,speed=T.PlaybackSpeed}
end
br=function(o)
local noise=v.sounds.noise or{}
local K,hT=nil,0
for id,eX in pairs(v.sounds[o]or{})do
local bS=eX.n-(noise[id]and noise[id].n or 0)+(aI(eX.name,fw[o])and 0.5 or 0)
if bS>hT then
K,hT={id=id,volume=eX.volume,speed=eX.speed},bS
end
end
if K then
return K,"naučený ze hry"
elseif lb[o]and(v.heard[o]or 0)>=2 then
return nil,"hra tu nic nehraje"
end
for g,name in pairs(fw[o])do
if cN[name]then
return jq(cN[name]),"podle jména"
end
end
return nil,"zatím neznám, mlčím"
end
iN=function(e)
local T=cN[am(e.ab)]or cN[am(e.name)]
if T then
return jq(T)
end
return nil
end
bz=function(w)
if not w then
return
end
local T=Instance.new("Sound")
T.SoundId=w.id
T.Volume=w.volume
T.PlaybackSpeed=w.speed
T.Parent=gM
T:Play()
task.delay(12,function()
T:Destroy()
end)
end
cJ=function(o)
if eg or bs then
return
end
local heard={}
eg=heard
task.wait(0.8)
eg=nil
v.heard[o]=(v.heard[o]or 0)+1
local bS=v.sounds[o]or{}
v.sounds[o]=bS
for id,T in pairs(heard)do
bS[id]={
n=(bS[id]and bS[id].n or 0)+1,
name=T.Name,
volume=T.Volume,
speed=T.PlaybackSpeed,
}
end
end
local function bm(T)
if eg and not T.Looped and T.SoundId~=""then
eg[T.SoundId]=T
end
end
fo=function(T)
if not bs then
ba(T.Played:Connect(function()
bm(T)
end))
end
end
ba(aB("UserInputService").InputBegan:Connect(function(ax)
if not bs and ax.UserInputType==Enum.UserInputType.Touch or not bs and ax.UserInputType==Enum.UserInputType.MouseButton1 then
for g,c in ipairs(aS:GetGuiObjectsAtPosition(ax.Position.X,ax.Position.Y))do
if c:IsA("GuiButton")and c.AbsoluteSize.X<400 and not c:FindFirstAncestor("BrainrotSpawnerTrade")then
cJ("click")
return
end
end
end
end))
ba(hN.PromptTriggered:Connect(function(u,player)
local o=ga(u)
if o and o~="steal"and player==LocalPlayer and not u:IsDescendantOf(bC)then
cJ(o)
end
end))
end
local function hF(root,id,speed,ku)
local animation=Instance.new("Animation")
animation.AnimationId=id
local Q,aX=pcall(function()
local aP=gX(root,true):LoadAnimation(animation)
aP.Looped=true
aP.Priority=ku
aP:Play()
aP:AdjustSpeed(speed)
return aP
end)
return Q and aX or nil,not Q and tostring(aX)or nil
end
local function ii(placed)
local e=placed.e
local w=nil
for g,root in pairs({dc("Animations","Animals",e.ab)or false,dc("Animations","Animals",e.name)or false,e.model or false})do
local gN=root and(root:IsA("Animation")and root or root:FindFirstChild("Idle",true))
if gN and gN:IsA("Animation")and gN.AnimationId~=""then
w={id=gN.AnimationId,speed=1}
break
end
end
w=w or cC(e).animation
if not w then
H["Animace"]="nenalezena"
return
end
local g,aE=hF(placed.model,w.id,w.speed>0 and w.speed or 1,Enum.AnimationPriority.Idle)
H["Animace"]=aE or w.id
end
local function hH(placed,slot)
local model=placed.model
local off=f.spot(placed.e,slot)
model:PivotTo((off and slot.pv or slot.l)*(off or CFrame.new()))
if not off then
local box,at=f.box(model),model:GetPivot()
model:PivotTo(at+aQ(0,f.floor(slot)-at.Position.Y-box[3]+box[2],0))
end
placed.slot=slot
if placed.an then
placed.an.Position=slot.l:PointToWorldSpace(placed.ho)
end
if placed.tag then
placed.tag.P=f.tagAt(placed)
placed.tag.s.Position=placed.tag.P
end
end
local G,he=nil,{}
local function jQ(be,root)
for g,part in pairs(root:GetConnectedParts(true))do
local model=part:FindFirstAncestorWhichIsA("Model")
while model and model~=be do
if cl(model)then
return model,cl(model)
end
model=model:FindFirstAncestorWhichIsA("Model")
end
end
return nil,nil
end
local function kK(player)
local be,root,ah=fh(player)
if not be or(G and player==LocalPlayer)then
return
end
local bj=he[player]or{iL={}}
he[player]=bj
local bJ=gX(be)
local iC=bJ and bJ:GetPlayingAnimationTracks()or{}
local model,e=jQ(be,root)
if not model and not player:GetAttribute("Stealing")then
bj.gA,bj.bY,bj.speed=nil,false,ah.WalkSpeed
for g,aP in pairs(iC)do
bj.iL[aP.Animation and aP.Animation.AnimationId or""]=true
end
return
end
bj.gA=bj.gA or os.clock()
if bj.bY or not bj.speed or os.clock()-bj.gA<0.8 then
return
end
bj.bY=true
local hold=aq(iC,function(aP)
if aP.Animation and not bj.iL[aP.Animation.AnimationId]then
return aP.Looped and 2 or 1
end
return nil
end)
local ratio=ah.WalkSpeed/math.max(bj.speed,0.1)
for g,ab in pairs({e and e.ab or"*","*"})do
local dQ=v.carry[ab]or{}
local aC=model and model:GetPivot()
v.carry[ab]={
pose=aC and gt(root.CFrame:ToObjectSpace(aC))or dQ.pose,
bottom=aC and ej(model).Y-root.Position.Y or dQ.bottom,
animation=hold and hold.Animation.AnimationId or dQ.animation,
ratio=ratio>0.1 and ratio<0.99 and ratio or dQ.ratio,
}
end
end
local function jZ()
local ex=dc("Animations")
local bf=aq(ex and B(ex)or{},function(c)
if not c:IsA("Animation")or c:FindFirstAncestor("Animals")then
return nil
end
return aI(c.Name,{"carry","hold"})and 2 or aI(c.Name,{"steal","grab"})and 1 or nil
end)
return bf and bf.AnimationId or nil
end
local function gc(ke)
for g,placed in pairs(f.placed)do
for g,u in pairs(placed.cy)do
u.Enabled=ke
end
end
end
local function fn(slot)
local placed,ah=G.placed,G.ah
G.dI:Destroy()
if G.hold then
G.hold:Stop(0.15)
end
if ah.Parent then
local bD:any=ah
bD.WalkSpeed=G.hW
bD[G.et]=G.jump
end
G,placed.G=nil,false
placed.jj.Enabled=true
gc(true)
if slot then
hH(placed,slot)
gR(placed)
end
end
local function jK(placed)
local be,g,ah=fh(LocalPlayer)
if G or not be or not placed.model.Parent then
return
end
local e=placed.e
local ac,dG=v.carry[e.ab],v.carry["*"]
local gq=ac and ac.pose and ac or dG or{}
local aC=placed.model:GetPivot()
local il=aC.Y-ej(placed.model).Y
local l=fl(gq.pose)
if l and gq~=ac then
l=CFrame.new(l.X,(gq.bottom or 2.5)+il,l.Z)*l.Rotation
end
l=l or CFrame.new(0,2.5+il,0)*placed.slot.l.Rotation:ToObjectSpace(aC.Rotation)
local dI=Instance.new("Folder")
dI.Name="PlaceMarkers"
local hC=cw()
insert(hC,placed.slot)
for g,slot in pairs(hC)do
local u,aY=gv("place",e,slot)
local fu=gH("Place",aQ(1,1,1))
fu.Position=slot.l:PointToWorldSpace(aY)
u.Parent=fu
u.Triggered:Connect(function()
df(function()
if G and G.placed==placed then
fn(slot)
bz(br("place"))
J("good",e.name.." je položený.")
end
end)
end)
fu.Parent=dI
end
dI.Parent=bC
eQ(placed)
gc(false)
placed.G=true
placed.jj.Enabled=false
local ratio=ac and ac.ratio or dG and dG.ratio
local hold=ac and ac.animation or dG and dG.animation or jZ()
H["Nošení"]=string.format("%s, rychlost %.2f%s",ac and"naučeno u stejného"or dG and"naučeno u jiného"or"podle wiki",ratio or 20/34,hold and""or", bez animace")
local et=ah.UseJumpPower and"JumpPower"or"JumpHeight"
local jump=(ah::any)[et]
G={
placed=placed,
dI=dI,
l=l,
ah=ah,
hW=ah.WalkSpeed,
et=et,
jump=jump,
ratio=ratio or 20/34,
hold=hold and hF(be,hold,1,Enum.AnimationPriority.Action)or nil,
}
local bD:any=ah
bD[et]=jump*(ah.UseJumpPower and math.sqrt(0.6)or 0.6)
bz(br("grab"))
J("info","Neseš "..e.name..". Polož ho na volné místo.")
end
local function eK(placed)
local m=table.find(f.placed,placed)
if not m then
return
end
if G and G.placed==placed then
fn(nil)
end
table.remove(f.placed,m)
eQ(placed)
fR(placed.tag)
placed.model:Destroy()
placed.an:Destroy()
end
local function kf(placed)
placed.an=gH("Prompts",aQ(0.2,0.2,0.2))
for g,o in pairs({"grab","sell"})do
local u,aY=gv(o,placed.e,placed.slot)
u.Parent=placed.an
placed.ho=aY
insert(placed.cy,u)
u.Triggered:Connect(function()
df(function()
if o=="grab"then
jK(placed)
else
eK(placed)
bz(br("sell"))
J("info",placed.e.name.." je pryč. Peníze se nepřičetly.")
end
end)
end)
end
placed.an.Position=placed.slot.l:PointToWorldSpace(placed.ho)
placed.an.Parent=bC
end
local function kx(e,model)
local L,sig,src=cC(e),f.sig(model),f.src[e.base or e]
local same=L.sizes and f.ratio(L.sizes,sig)
if same then
return math.abs(same-1)<0.07 and 1 or same,"změřená u stejného"
end
local index=e.w=="okno hry"
local rule="size"..(index and src or tostring(e.w))
local raw,unscaled={},{}
for g,r in ipairs(f.D.r)do
local template=nil
if index then
template=f.src[r.e]==src and bx[r.e]or nil
elseif r.e.w==e.w then
template=r.e.model
end
if template and r.sig and bt(template)then
f.sigs[template]=f.sigs[template]or f.sig(template)
local ratio=f.ratio(r.sig,f.sigs[template])
if ratio then
insert(raw,ratio)
insert(unscaled,ratio*(template:IsA("Model")and template:GetScale()or 1))
end
end
end
local kept,keptShare=f.agree(raw)
local base,baseShare=f.agree(unscaled)
if#raw>1 and math.max(keptShare,baseShare)>=0.6 then
v.rules[rule]=keptShare>=baseShare and{kept=true,k=kept}or{kept=false,k=base}
elseif#raw==1 and not v.rules[rule]then
if math.abs(kept-1)<0.08 then
return 1,"podle jednoho dalšího"
elseif math.abs(base-1)<0.08 then
return 1/model:GetScale(),"podle jednoho dalšího"
end
end
local known=v.rules[rule]
if known then
return known.kept and known.k or known.k/model:GetScale(),"podle ostatních, vzorků "..#raw
end
if index and src=="gui"then
local q={}
for en,template in pairs(bx)do
if f.src[en]=="gui"and template:IsA("Model")and#q<80 then
local size=template:GetExtentsSize()
insert(q,math.max(size.X,size.Y,size.Z))
end
end
if#q>9 and f.middle(q,0.8)/f.middle(q,0.2)<1.3 then
return 1/model:GetScale(),"Index je zmenšuje, vráceno zpět"
end
end
return 1,"původní z hry"
end
f.kid=function(root,name,head,strict)
local want,K,count=am(name),nil,0
for g,c in ipairs(root and root:GetChildren()or{})do
local p=c.Name
if head then
p=string.match(p,"^_Trait%.(.+)$")
end
p=p and am(p)or""
if p==want then
return c
elseif not strict and math.min(#p,#want)>math.max(#p,#want)*0.6 and(find(p,want,1,true)or find(want,p,1,true))then
K,count=c,count+1
end
end
return count==1 and K or nil
end
f.got=function(model,name)
return model:FindFirstChild("_Trait."..name)or f.kid(model,name,true)
end
f.ends=function(dt)
if dt:IsA("JointInstance")or dt:IsA("WeldConstraint")then
return"Part0","Part1"
elseif dt:IsA("Constraint")or dt:IsA("Beam")or dt:IsA("Trail")then
return"Attachment0","Attachment1"
end
return nil
end
f.shift=function(c,cR)
if c:IsA("PVInstance")then
c:PivotTo(cR*c:GetPivot())
else
for g,c in ipairs(c:GetChildren())do
f.shift(c,cR)
end
end
end
f.parts=function(root,most)
local q=root:IsA("BasePart")and{root}or{}
for g,c in ipairs(B(root))do
if c:IsA("BasePart")and c.Transparency<(most or 2)then
insert(q,c)
end
end
return q
end
f.finish=function(model,c)
for g,part in ipairs(f.parts(c))do
part.Anchored,part.CanCollide,part.CanTouch,part.CanQuery=true,false,false,false
end
for g,x in ipairs(B(c))do
if x:IsA("LuaSourceContainer")then
x:Destroy()
end
end
c.Parent=model
return true
end
f.graft=function(from,model,name)
local whole=cc(from)
local T=whole and f.got(whole,name)
if not T then
return false
end
whole:PivotTo(model:GetPivot())
local function body(root,cx)
local skip,count={},{}
for g,c in ipairs(B(root))do
if skip[c.Parent]or string.sub(c.Name,1,7)=="_Trait."then
skip[c]=true
elseif c:IsA("BasePart")or c:IsA("Attachment")then
local ab=c.ClassName..c.Name
count[ab]=(count[ab]or 0)+1
cx(c,ab..count[ab])
end
end
end
local box,map,links,moved={},{},{},false
body(model,function(c,ab)
box[ab]=c
end)
body(whole,function(c,ab)
map[c]=box[ab]
end)
local function mine(c)
return c~=nil and(c==T or c:IsDescendantOf(T))
end
for g,dt in ipairs(B(whole))do
local R,ao=f.ends(dt)
if R and(mine(dt)or mine(dt[R])or mine(dt[ao]))then
insert(links,dt)
local out=map[dt[R]or 0]and dt[R]or map[dt[ao]or 0]and dt[ao]
if out and not moved and not dt:IsA("Beam")and not dt:IsA("Trail")then
moved=true
f.shift(T,fZ(map[out])*fZ(out):Inverse())
end
end
end
for g,dt in ipairs(links)do
for g,ab in ipairs({f.ends(dt)})do
local c=map[dt[ab]or 0]
if c then
dt[ab]=c
end
end
if not mine(dt)then
dt.Parent=T
end
end
f.finish(model,T)
whole:Destroy()
return true
end
f.hold=function(model,c,one)
local eU,q,done={},{},{}
for g,dt in ipairs(B(c))do
if f.ends(dt)=="Part0"then
local R,ao=dt.Part0,dt.Part1
if R and ao and R:IsDescendantOf(c)and ao:IsDescendantOf(c)then
eU[R],eU[ao]=eU[R]or{},eU[ao]or{}
insert(eU[R],ao)
insert(eU[ao],R)
else
dt:Destroy()
end
end
end
for g,part in ipairs(f.parts(c))do
if not done[part]then
done[part]=true
insert(q,part)
local fV={part}
while#fV>0 do
for g,aV in ipairs(eU[table.remove(fV)]or{})do
if not done[aV]then
done[aV]=true
insert(fV,aV)
end
end
end
end
end
for g,part in ipairs(q)do
local gg=Instance.new("WeldConstraint")
gg.Part0=one or aq(ee(model),function(aV)
return aV.Transparency<0.9 and-(aV.Position-part.Position).Magnitude or nil
end)or bt(model)
gg.Part1=part
gg.Parent=part
end
end
f.crown=function(model)
return aq(ee(model),function(part)
return part.Transparency<0.7 and(select(2,ej(part))).Y or nil
end)or bt(model)
end
f.wrap=function(T,name)
local c=cc(T)
if c and not c:IsA("Model")then
local O=c
c=Instance.new("Model")
O.Parent=c
end
if c then
c.Name="_Trait."..name
end
return c
end
f.put=function(model,c,into,P)
local aw,ad=ej(c,into*ef(c))
f.shift(c,model:GetPivot()*CFrame.new(P-(aw+ad)/2)*into)
end
f.trans=function(from,T,model,name)
local into,zero=from:GetPivot():Inverse(),CFrame.new()
local aw,ad=ej(from,zero)
local bP,bU=ej(model,zero)
local cP,cU=ej(T,into*ef(T))
local c=f.wrap(T,name)
if not c or not aw or not bP then
return false
elseif not cP then
return f.finish(model,c)
end
local C,S,to,Z=(aw+ad)/2,(ad-aw)/2,(bP+bU)/2,(bU-bP)/2
local P,half=(cP+cU)/2,(cU-cP)/2
local x,z,one=P.X-C.X,P.Z-C.Z,bt(model)
if#f.parts(T,0.95)==0 then
local k=math.clamp(Z.Magnitude/S.Magnitude,0.4,3)
c:ScaleTo(c:GetScale()*k)
f.put(model,c,into,aQ(to.X+x*k,bP.Y+(P.Y-aw.Y)/S.Y*Z.Y,to.Z+z*k))
elseif math.abs(x)>S.X or math.abs(z)>S.Z then
local function side(at,R,ao)
return math.abs(at)>R and at+(ao-R)*math.sign(at)or at/R*ao
end
local y=P.Y-aw.Y
f.put(model,c,into,aQ(to.X+side(x,S.X,Z.X),bP.Y+(y-half.Y<S.Y*0.7 and y or y/S.Y*Z.Y),to.Z+side(z,S.Z,Z.Z)))
elseif P.Y>ad.Y-S.Y*0.5 then
one=f.crown(model)
local k=math.clamp((Z.X+Z.Z)/(S.X+S.Z),0.5,2)
c:ScaleTo(c:GetScale()*k)
local head=model:GetPivot():PointToObjectSpace(one.Position)
f.put(model,c,into,aQ(head.X,bU.Y+(cP.Y-ad.Y+half.Y)*k,head.Z))
else
return false
end
f.hold(model,c,one)
return f.finish(model,c)
end
f.boxes=function()
if not f.crates then
f.crates={}
local function look(root,depth)
for g,c in ipairs(root:GetChildren())do
cA()
if aI(c.Name,{"trait"})and not c:IsA("LuaSourceContainer")then
if root.Name~="Animations"then
insert(f.crates,c)
end
elseif depth<3 and c:IsA("Folder")then
look(c,depth+1)
end
end
end
look(fJ,1)
end
return f.crates
end
f.find=function(box,e,name)
local function own(root)
return f.kid(root,e.ab,false,true)or f.kid(root,e.name,false,true)
end
local mine=own(box)
local c=mine and f.kid(mine,name)
if c then
return c,true
end
local all=f.kid(box,name)
if all then
c=own(all)
if c then
return c,true
end
for g,c in ipairs(all:GetChildren())do
if f.bM[am(c.Name)]or c.Name=="_Template"then
return all:FindFirstChild("_Template"),false
end
end
end
return all,false
end
f.fit=function(model,name,asset,own,l)
local c=f.wrap(asset,name)
if not c then
return false
end
local kin=nil
for g,part in ipairs(c:GetChildren())do
local spot=part:IsA("BasePart")and model:FindFirstChild(part.Name,true)
if spot and spot:IsA("Attachment")then
kin=kin or{}
kin[part]=spot
end
end
for g,part in ipairs(f.parts(c))do
local stem,n=string.match(part.Name,"^(.-)%s?(%d)$")
if part.Name=="VfxInstance"then
part.Transparency=1
elseif kin and kin[part]then
part.CFrame=fZ(kin[part])
elseif kin or not own and stem and n~="1"and c:FindFirstChild(stem)then
part:Destroy()
end
end
if kin then
f.hold(model,c)
return f.finish(model,c)
end
local aw,ad=ej(model,CFrame.new())
local mid,size=(aw+ad)/2,ad-aw
if#f.parts(c)==0 then
local part=gH("Area",size)
part.CFrame=model:GetPivot()*CFrame.new(mid)
for g,O in ipairs(c:GetChildren())do
for g,x in ipairs(O:IsA("Folder")and O:GetChildren()or{O})do
x.Parent=part
end
end
part.Parent=c
f.hold(model,c,bt(model))
return f.finish(model,c)
end
for g,x in ipairs(B(c))do
if x:IsA("ParticleEmitter")or x:IsA("Beam")or x:IsA("Trail")or x:IsA("Light")then
x.Enabled=true
end
end
if own then
local near,twins=nil,{}
for g,part in ipairs(f.parts(c))do
for g,aV in ipairs(ee(model))do
if aV.Name==part.Name and(aV.Size-part.Size).Magnitude<aV.Size.Magnitude*0.03 then
if not near then
near=true
f.shift(c,aV.CFrame*part.CFrame:Inverse())
end
insert(twins,part)
break
end
end
end
for g,part in ipairs(#twins>1 and twins or{})do
part.Transparency=1
end
if not near then
c:PivotTo(model:GetPivot())
end
local bP,bU=ej(c,model:GetPivot():Inverse()*ef(c))
local off,room=((bP+bU)/2-mid),(bU-bP+size)/2
if math.abs(off.X)>room.X+size.X or math.abs(off.Y)>room.Y+size.Y*0.5 or math.abs(off.Z)>room.Z+size.Z then
return false
end
f.hold(model,c)
return f.finish(model,c)
end
local p,g,box=am(name),c:GetBoundingBox()
if#f.parts(c,0.95)==0 then
c:ScaleTo(c:GetScale()*math.clamp(size.Magnitude/box.Magnitude,0.4,3))
f.put(model,c,CFrame.new(),mid)
f.hold(model,c,bt(model))
return f.finish(model,c)
end
local k=math.min(1,size.Magnitude*0.6/box.Magnitude)
local one=bt(model)
if aI(p,{"taco","hat","ears","grave","tomb","skibidi","gum","halo","ufo","sombrero","10b","26","year","1yr","strawberry","horn"})then
one=f.crown(model)
c:ScaleTo(c:GetScale()*k)
local head=model:GetPivot():PointToObjectSpace(one.Position)
f.put(model,c,CFrame.new(),aQ(head.X,ad.Y+box.Y*k*(aI(p,{"halo","ufo","10b","26","year","1yr"})and 0.7 or 0.35),head.Z))
elseif aI(p,{"pet","egg","bee","ball","granny","burger","key","bull","lightning","sun","bear","vampire","witchsk"})then
c:ScaleTo(c:GetScale()*k)
local side=model:GetPivot():VectorToObjectSpace(l.RightVector)*(aI(p,{"balloon","sun"})and 1 or-1)
local wide=math.abs(side.X)*size.X+math.abs(side.Z)*size.Z+math.max(box.X,box.Z)*k
f.put(model,c,CFrame.new(),mid+side*wide*0.5+aQ(0,(aI(p,{"bee","balloon","sun"})and size.Y*0.8 or box.Y*k)/2-(aI(p,{"bee","balloon","sun"})and 0 or size.Y/2),0))
else
return false
end
f.hold(model,c,one)
return f.finish(model,c)
end
f.charm=function(e,model,name,l)
local from,other=nil,nil
for g,r in ipairs(f.D.r)do
local c=r.model.Parent and f.got(r.model,name)
if c then
if r.e==e.base then
from=r.model
break
end
other=other or{r.model,c}
end
end
if from and f.graft(from,model,name)then
return"přesně podle skutečného"
end
local how=nil
for g,box in ipairs(f.boxes())do
local asset,own=f.find(box,e,name)
if asset and f.fit(model,name,asset,own,l)then
how=(how and how.." + "or"")..box:GetFullName()..(own and" pro tento druh"or"")
end
end
if how then
return how
end
return other and f.trans(other[1],other[2],model,name)and"podle "..other[1].Name or nil
end
f.has=function(fn,depth)
local Q,T=pcall((debug::any).getconstants or getconstants,fn)
for g,S in pairs(Q and type(T)=="table"and T or{})do
if type(S)=="string"and string.sub(S,1,6)=="_Trait"then
return true
end
end
if depth>0 then
Q,T=pcall((debug::any).getprotos or getprotos,fn)
for g,p in pairs(Q and type(T)=="table"and T or{})do
if f.has(p,depth-1)then
return true
end
end
end
return false
end
f.names=function()
local q={}
for g,root in ipairs({f.AS,bg or{},gQ("Shared","Traits")or{}})do
for g,T in ipairs({root,(getmetatable(root)or{}).__index or{}})do
for name,fn in pairs(type(T)=="table"and T or{})do
if type(name)=="string"and type(fn)=="function"and not aI(name,{"remove","clear","get","has","random","roll"})then
local score=(f.has(fn,1)and 3 or 0)+(aI(name,{"trait"})and aI(name,{"apply","attach","add","create","equip","set"})and 1 or 0)
if score>0 then
insert(q,{fn=fn,T=root,name=name,score=score})
end
end
end
end
end
return q
end
f.deep=function()
while f.busy do
task.wait(0.1)
end
if not f.found then
f.busy,f.found=true,{}
pcall(function()
local own,rest,at=debug.info(1,"s"),{},os.clock()
for round=1,2 do
for g,fn in ipairs(round==1 and getgc()or rest)do
if os.clock()-at>0.004 then
task.wait()
at=os.clock()
end
local src=type(fn)=="function"and debug.info(fn,"s")or"[C]"
if src~="[C]"and src~=own and not(type(isexecutorclosure)=="function"and isexecutorclosure(fn))then
if round==1 and not aI(src,{"animal","trait","plot","brainrot"})then
insert(rest,fn)
elseif f.has(fn,1)then
insert(f.found,{fn=fn,T={},name=string.match(src,"[^%.]+$").."."..debug.info(fn,"n"),score=0})
end
end
end
if#f.found>0 then
break
end
end
end)
f.busy=false
end
return f.found
end
f.args=function(ai,o,e,model,name,list)
local q,map={},{}
for g,name in ipairs(list)do
map[name]=true
end
local with={T=ai.T,M=model,A=e.ab,N=name,L=list,D=map,U=e.mutation}
for m=1,#o do
q[m]=with[string.sub(o,m,m)]
end
return table.unpack(q,1,#o)
end
f.test=function(ai,e,model,name)
local Q,n=pcall(debug.info,ai.fn,"a")
n=Q and tonumber(n)or 4
for g,T in ipairs(ai.T and{"T",""}or{""})do
local runs,win={},nil
local k=n-#T
for g,o in ipairs(k==2 and{"MN","ML","NM","LM","MD"}or k>2 and{"MAN","MAL","MNA","MLA","MAD","AMN","AML",k>3 and"MAUN"or nil,k>3 and"MAUL"or nil}or{})do
local c=je(e)
if c then
local run={c=c,o=T..o}
insert(runs,run)
c:PivotTo(model:GetPivot()+aQ(#runs*80,1500,0))
c.Parent=bC
task.spawn(function()
if type(setthreadidentity)=="function"then
setthreadidentity(2)
end
run.ok,run.why=pcall(function()
ai.fn(f.args(ai,run.o,e,c,name,{name}))
end)
end)
end
end
local stop,over=os.clock()+9,nil
while#runs>0 and not win and os.clock()<(over or stop)do
task.wait()
local dead,ended=0,0
for g,run in ipairs(runs)do
if f.got(run.c,name)then
win=run
break
end
dead,ended=dead+(run.ok==false and 1 or 0),ended+(run.ok~=nil and 1 or 0)
end
if dead==#runs then
break
elseif ended==#runs then
over=over or os.clock()+0.7
end
end
for g,run in ipairs(runs)do
ai.why=ai.why or run.why
run.c:Destroy()
end
if win then
f.way={ai=ai,o=win.o}
return true
end
end
return false
end
f.wear=function(e,model,l)
local how={}
local function miss()
local q={}
for g,name in ipairs(e.traits)do
if not f.got(model,name)then
insert(q,name)
end
end
return q
end
if f.AS and not f.way and(f.tries or 0)<3 then
f.tries=(f.tries or 0)+1
for g,get in ipairs({f.names,f.deep})do
local q=get()
table.sort(q,function(R,ao)
return R.score>ao.score
end)
for m=1,math.min(#q,6)do
if f.test(q[m],e,model,e.traits[1])then
break
end
end
if f.way then
break
end
end
local q={}
for g,box in ipairs({f.names(),f.found or{}})do
for g,ai in ipairs(box)do
insert(q,ai.name..(ai.why and" ("..string.sub(ai.why,1,80)..")"or""))
end
end
H["Funkce traitů"]=f.way and f.way.ai.name.." "..f.way.o or"nenalezena, zkoušel jsem: "..table.concat(q,", ")
end
if f.way then
local ai,o=f.way.ai,f.way.o
for g,name in ipairs(find(o,"[LD]")and{"*"}or miss())do
local got=f.call(function()
return ai.fn(f.args(ai,o,e,model,name,e.traits))
end,true)
if got[1]then
f.undo(model,got[2])
end
end
local stop=os.clock()+5
while#miss()>0 and os.clock()<stop do
task.wait()
end
insert(how,"funkce hry")
for g,c in ipairs(model:GetChildren())do
if string.sub(c.Name,1,7)=="_Trait."then
for g,part in ipairs(f.parts(c))do
part.CanCollide,part.CanTouch,part.CanQuery=false,false,false
end
end
end
end
for g,name in ipairs(miss())do
local Q,aX=pcall(f.charm,e,model,name,l)
insert(how,name..": "..(Q and(aX or"není ve hře vidět")or tostring(aX)))
end
local left=miss()
f.bare=#left>0 and table.concat(left,", ")or nil
H["Traity"]=table.concat(e.traits,", ").." | "..table.concat(how,", ")
end
local function hr(e,slot,jG)
local model=je(e)
if not model then
return"Model tohoto Brainrota se nedá zkopírovat."
end
local ae,bO=kx(e,model)
f.safe("Mutace",f.dress,e,model)
if math.abs(ae-1)>0.05 then
model:ScaleTo(model:GetScale()*ae)
end
H["Model"]=tostring(e.w)
H["Velikost"]=string.format("%.2f× předlohy, %s",ae,bO)
local placed={model=model,e=e,cy={},G=false}
hH(placed,slot)
hb(placed)
kf(placed)
if e.traits and#e.traits>0 then
model.Parent=bC
f.safe("Traity",f.wear,e,model,slot.l)
end
iV(model)
gR(placed)
model.Parent=bC
insert(f.placed,placed)
ii(placed)
if not jG then
bz(iN(e)or br("place"))
end
gc(G==nil)
return nil
end
local function hx()
local count=#f.placed
while#f.placed>0 do
eK(f.placed[#f.placed])
end
return count
end
local hQ="BrainrotSpawnerLook"
local gh=0
dR:BindToRenderStep(hQ,Enum.RenderPriority.Camera.Value+1,function()
gh=gh+1
local camera=by.CurrentCamera
for g,sign in pairs(dV)do
if sign.bT and camera then
sign.s.CFrame=CFrame.new(sign.P)
*jb[sign.bT.eb](sign.P,camera.CFrame)
*sign.bT.aY
end
end
local gone=math.min(os.clock()-(f.tick or 0),0.1)
f.tick=os.clock()
for m,placed in ipairs(f.placed)do
if placed.tag and placed.gauge and not placed.G and placed.model.Parent then
if(gh+m)%4==0 then
local Q,top=pcall(placed.gauge)
placed.goal=Q and top and top-placed.model:GetPivot().Position.Y or placed.goal
end
if placed.goal then
local old=placed.top or placed.goal
placed.top=old+(placed.goal-old)*(1-math.exp(-gone*(placed.goal>old and 40 or 10)))
placed.tag.P=f.tagAt(placed)
placed.tag.s.Position=placed.tag.P
end
end
end
for d,src in pairs(f.live)do
if not d.Parent then
f.live[d]=nil
else
d.TextColor3=src and src.Parent and am(U(src.Text))=="rainbow"and src.TextColor3 or Color3.fromHSV(os.clock()*0.25%1,0.85,1)
end
end
if gh%(bs and 4 or 2)==0 then
local color=Color3.fromHSV(os.clock()*0.2%1,0.87,0.95)
for model,q in pairs(f.rain)do
for g,part in ipairs(q)do
part.Color=color
end
end
end
for m=#di,1,-1 do
local dT=di[m]
local aJ,to=dT.aJ,dT.to
if not to.Parent then
table.remove(di,m)
elseif aJ and aJ.Parent and dT.stuck then
local turn=math.abs(math.sin(math.rad(to.Rotation)))>0.7
local at=(os.clock()*0.6)%2-1
to.Offset=Vector2.new(turn and 0 or at,turn and at or 0)
if aJ.Offset~=dT.was then
dT.stuck,dT.at=nil,os.clock()
end
elseif aJ and aJ.Parent then
dT.fX=dT.fX or to.Offset~=aJ.Offset
if aJ.Offset~=dT.was or not dT.at then
dT.was,dT.at=aJ.Offset,os.clock()
elseif os.clock()-dT.at>1.5 then
dT.stuck=true
end
to.Offset,to.Rotation=aJ.Offset,aJ.Rotation
if gh%12==0 then
to.Color=aJ.Color
end
elseif dT.fX then
to.Offset=Vector2.new(0,(os.clock()*0.6)%2-1)
end
end
end)
ba(dR.Heartbeat:Connect(function()
if not G then
return
end
local g,root,ah=fh(LocalPlayer)
if not root or ah~=G.ah then
fn(G.placed.slot)
return
end
if not G.speed or math.abs(ah.WalkSpeed-G.speed)>0.05 then
G.hW=ah.WalkSpeed
G.speed=ah.WalkSpeed*G.ratio
ah.WalkSpeed=G.speed
end
G.placed.model:PivotTo(root.CFrame*G.l)
end))
local jh=nil
local function kz(da)
local P=ft()
if da%3==0 then
fq()
end
for g,placed in pairs(f.placed)do
if placed.jj and placed.jj.Parent then
f.ink(placed.jj,0.78)
end
if placed.inked and placed.inked.Parent then
f.ink(placed.inked,1.24)
end
end
for g,placed in pairs(f.placed)do
if not placed.G then
local eC=math.floor(os.clock()-placed.iR)
local cv=(placed.e.income or 0)*eC
local bF=P and placed.slot.av and gl(placed.slot.av,P,6)
if bF and not placed.bF and cv>0 then
placed.iR,cv=os.clock(),0
bz(br("collect"))
end
placed.bF=bF
if cv~=placed.cv then
placed.cv=cv
fy(placed)
end
end
end
local av=P and aq(f.D.r,function(r)
local slot=r.slot
return slot and slot.A==f.A and slot.av and slot.av.Parent and gl(slot.av,P,6)and 1 or nil
end)
if av and av~=jh then
task.spawn(cJ,"collect")
elseif not av and not bs and da%150==0 then
task.spawn(cJ,"noise")
end
jh=av
if da%(bs and 20 or 6)==0 then
for g,player in pairs(cP:GetPlayers())do
kK(player)
end
end
if da%5==0 and f.A and#f.placed>0 then
for g,model in pairs(f.A:GetChildren())do
if model:IsA("Model")and cl(model)then
local slot=dm(f.W,model:GetPivot().Position,6)
for m=#f.placed,1,-1 do
local placed=f.placed[m]
if slot and not placed.G and placed.slot.aA==slot.aA then
eK(placed)
end
end
end
end
end
if da%300==0 then
ev()
end
end
local eo,eN=k(132,236,52),k(168,160,200)
local jF,eS=aB("TweenService"),aB("UserInputService")
local iA,bQ=Enum.Font.FredokaOne,Enum.Font.GothamBold
local aG,dd,io=184,22,80
local function N(fG,eB,aH)
local c=Instance.new(fG)
for name,S in pairs(eB)do
c[name]=S
end
c.Parent=aH
return c
end
local function ar(aH,color,gE,le)
return N("UIStroke",{
Color=color,
Thickness=gE,
Transparency=le or 0,
ApplyStrokeMode=aH:IsA("TextLabel")and Enum.ApplyStrokeMode.Contextual or Enum.ApplyStrokeMode.Border,
},aH)
end
local function M(fG,aH,bd,color,eY,eB)
local c=N(fG,eB or{},nil)
c.Position=UDim2.fromOffset(bd[1],bd[2])
c.Size=UDim2.fromOffset(bd[3],bd[4])
c.BackgroundColor3=color or af
c.BackgroundTransparency=color and c.BackgroundTransparency or 1
c.BorderSizePixel=0
if eY then
N("UICorner",{CornerRadius=UDim.new(0,eY)},c)
end
c.Parent=aH
return c
end
local function bI(aH,bd,ck,size,ey,color,eB)
local d=M("TextLabel",aH,bd,nil,nil,eB)
d.Text,d.TextSize,d.Font,d.TextColor3=ck,size,ey,color or af
d.TextTruncate=Enum.TextTruncate.AtEnd
return d
end
local function bW(c,kI,lo,kY)
jF:Create(c,TweenInfo.new(kI,kY or Enum.EasingStyle.Quint,Enum.EasingDirection.Out),lo):Play()
end
local function fi(aH,bP,cq,cH)
return N("UIGradient",{Color=ColorSequence.new(bP,cq),Rotation=cH or 90},aH)
end
local function bo(aH,bd,color,eY,cW)
local c=M("TextButton",aH,bd,color,eY,{Text="",AutoButtonColor=false})
local dk=N("UIScale",{},c)
c.Activated:Connect(function()
dk.Scale=0.9
bW(dk,0.3,{Scale=1},Enum.EasingStyle.Back)
cW()
end)
return c
end
local cn=N("ScreenGui",{
Name="BrainrotSpawnerGui",
ResetOnSpawn=false,
IgnoreGuiInset=true,
DisplayOrder=999,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
},nil)
eT(cn)
local z,dl,fd,gb,eP
do
f.fits={}
f.dx,f.dy=math.clamp(tonumber(v.window.w)or 0,0,2000),math.clamp(tonumber(v.window.h)or 0,0,2000)
f.lay=function(i)
i.c.Position=UDim2.fromOffset(i.x+i.kx*f.dx,i.y+i.ky*f.dy)
i.c.Size=UDim2.fromOffset(i.w+i.kw*f.dx,i.h+i.kh*f.dy)
end
f.fit=function(c,kx,kw,ky,kh)
local at,size=c.Position,c.Size
local i={c=c,kx=kx,kw=kw,ky=ky or 0,kh=kh or 0,x=at.X.Offset,y=at.Y.Offset,w=size.X.Offset,h=size.Y.Offset}
insert(f.fits,i)
f.lay(i)
return c
end
local an=M("Frame",cn,{0,0,aG+f.dx,aG+21+f.dy},nil,nil)
local ko=eS.TouchEnabled and 1 or 1.5
local cU=N("UIScale",{Scale=tonumber(v.window.size)or ko},an)
f.fit(M("Frame",an,{-4,-4,aG+8,aG+32},aj,17,{BackgroundTransparency=0.35}),0,1,0,1)
z=f.fit(M("Frame",an,{0,0,aG,aG+21},af,13,{Active=true}),0,1,0,1)
fi(z,k(46,32,82),k(15,11,28))
local du=ar(z,af,1.6)
local lC=N("UIGradient",{
Color=gF({k(255,92,158),k(255,208,60),k(120,245,90),k(70,190,255)}),
},du)
local gf=f.fit(M("Frame",z,{0,0,aG,26},nil,nil,{Active=true}),0,1)
local title=bI(gf,{9,4,78,19},"Brainrot",15,iA,af,{TextXAlignment=Enum.TextXAlignment.Left})
ar(title,aj,1.6)
bI(M("Frame",gf,{82,7,34,13},k(205,30,45),4),{0,0,34,13},"FAKE",9,bQ)
eP=function(place,cz,color,cW)
local c=f.fit(bo(gf,{aG-5-place*20,5,18,18},color,6,cW),1,0)
ar(c,aj,1.2,0.3)
bI(c,{0,0,18,18},cz,10,bQ)
return c
end
local fc=M("TextBox",z,{7,48,112,18},k(9,6,18),7,{
BackgroundTransparency=0.25,
ClearTextOnFocus=false,
Font=bQ,
PlaceholderColor3=eN,
PlaceholderText="Hledat…",
Text="",
TextColor3=af,
TextSize=10,
TextXAlignment=Enum.TextXAlignment.Left,
})
f.fit(fc,0,1)
N("UIPadding",{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,5)},fc)
ar(fc,eN,1,0.75)
local q=M("ScrollingFrame",z,{7,90,aG-14,io},nil,nil,{
ScrollBarThickness=2,
ScrollBarImageColor3=eo,
ScrollingDirection=Enum.ScrollingDirection.Y,
ElasticBehavior=Enum.ElasticBehavior.Never,
CanvasSize=UDim2.new(),
})
f.fit(q,0,1,0,1)
local ir=f.fit(bI(z,{14,109,aG-28,40},"Načítám…",10,bQ,eN,{TextWrapped=true}),0,1,0.5)
local dK=M("TextButton",z,{7,143,aG-14,26},k(8,5,16),8,{
Text="",
AutoButtonColor=false,
Visible=false,
ZIndex=20,
BackgroundTransparency=0.05,
})
f.fit(dK,0,1,1)
local kW=ar(dK,eo,1.2)
local kn=bI(dK,{7,1,aG-28,24},"",9,bQ,af,{
TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=21,
})
f.fit(kn,0,1)
local ld={good=eo,info=k(96,190,255),work=k(190,140,255),warn=k(255,205,60),bad=k(255,84,96)}
local gu=0
J=function(o,cO)
gu+=1
local gg=gu
kn.Text,kW.Color,dK.Visible=cO,ld[o],true
if o~="work"then
task.delay(5,function()
if gg==gu then
dK.Visible=false
end
end)
end
end
dK.Activated:Connect(function()
dK.Visible=false
end)
df=function(cx)
if f.bV or not f.cE then
return
end
f.bV=true
task.spawn(function()
local Q,aE=xpcall(cx,function(cO)
return tostring(cO).."\n"..debug.traceback()
end)
f.bV=false
if not Q then
H["Chyba"]=aE
warn("[BrainrotSpawner] "..aE)
J("bad","Něco se nepovedlo. Pošli mi zprávu z 📋.")
end
end)
end
local dL,aU={},{}
local eF=0
dl=function()
local ae=math.max(q.AbsoluteSize.Y/(io+f.dy),0.01)
local bP=math.floor(q.CanvasPosition.Y/(dd*ae))
for m,C in pairs(dL)do
local j=aU[bP+m]
C.l.Visible=j~=nil
C.j=j
if j then
local cj=j==(f.bK and f.fs or not f.bK and f.fB)
C.l.Position=UDim2.fromOffset(1,(bP+m-1)*dd+1)
C.l.BackgroundColor3=j.ag.color
C.ed.BackgroundColor3=j.ag.color
C.du.Transparency=cj and 0 or 1
C.title.Text=j.name
C.detail.Text=j.detail
end
end
end
fd=function()
aU={}
local aR,rarity=am(fc.Text),er[eF]
for g,e in pairs(f.bX)do
if(not rarity or e.ag==rarity)and find(am(e.name..e.ab),aR,1,true)then
e.detail="$"..dM(f.pay(e)).."/s"
insert(aU,e)
end
end
q.CanvasSize=UDim2.fromOffset(0,#aU*dd)
q.CanvasPosition=Vector2.zero
ir.Visible=#aU==0
ir.Text=#f.bX==0 and"Seznam ještě není. Zkus to za chvilku."or"Nic takového tu není."
dl()
if f.draw then
f.draw()
end
end
local function lp(j)
if f.bK then
f.fs=f.fs~=j and j or nil
else
f.fB=j
end
dl()
task.spawn(pcall,fY,j,10)
end
f.row=function(m)
local C={}
C.l=f.fit(bo(q,{1,0,aG-20,dd-2},af,6,function()
if C.j then
lp(C.j)
end
end),0,1)
N("UIGradient",{Transparency=NumberSequence.new(0.5,0.9)},C.l)
C.du=ar(C.l,eo,1.4,1)
C.ed=M("Frame",C.l,{3,4,3,dd-10},af,2)
C.title=f.fit(bI(C.l,{10,0,90,dd-2},"",9,bQ,af,{TextXAlignment=Enum.TextXAlignment.Left}),0,1)
C.detail=f.fit(bI(C.l,{100,0,aG-125,dd-2},"",9,bQ,k(255,230,80),{TextXAlignment=Enum.TextXAlignment.Right}),1,0)
ar(C.title,aj,0.8,0.4)
ar(C.detail,aj,0.8,0.4)
dL[m]=C
end
f.rows=function()
while#dL<math.ceil((io+f.dy)/dd)+2 do
f.row(#dL+1)
end
end
f.rows()
ba(q:GetPropertyChangedSignal("CanvasPosition"):Connect(dl))
ba(q:GetPropertyChangedSignal("AbsoluteSize"):Connect(dl))
ba(fc:GetPropertyChangedSignal("Text"):Connect(fd))
local gx
local gC=bo(z,{122,48,55,18},k(9,6,18),7,function()
eF=(eF+1)%(#er+1)
local rarity=er[eF]
gx.Text=rarity and string.gsub(rarity.d,"Brainrot ","")or"Vše"
gx.TextColor3=rarity and rarity.color or af
fd()
end)
f.fit(gC,1,0)
gC.BackgroundTransparency=0.25
ar(gC,eN,1,0.75)
gx=bI(gC,{2,0,51,18},"Vše",9,bQ)
local pq=M("ScrollingFrame",z,{7,90,aG-14,io},nil,nil,{
ScrollBarThickness=2,
ScrollBarImageColor3=eo,
ScrollingDirection=Enum.ScrollingDirection.Y,
ElasticBehavior=Enum.ElasticBehavior.Never,
CanvasSize=UDim2.new(),
Visible=false,
})
f.fit(pq,0,1,0,1)
local open,kept,tabs=nil,"",{}
local function flip(m)
if not f.M then
return
end
local was=open
open=m~=open and m or nil
if not was then
kept=fc.Text
end
fc.PlaceholderText=open==1 and"Hledat mutaci…"or open and"Hledat trait…"or"Hledat…"
fc.Text=open and""or kept
pq.CanvasPosition=Vector2.zero
fd()
if open==2 then
task.spawn(pcall,f.album)
end
end
for m=1,2 do
tabs[m]=bo(z,{7+(m-1)*86,69,84,18},k(34,25,62),6,function()
flip(m)
end)
f.fit(tabs[m],(m-1)*0.5,0.5)
ar(tabs[m],eN,1,0.6)
ar(f.fit(bI(tabs[m],{2,0,80,18},m==1 and"Mutace"or"Traity",9,bQ,af,{Name="T"}),0,0.5),aj,1,0.4)
end
f.draw=function()
if not f.M then
return
end
local T,n=f.M[f.mut],f.times()
local d,O=(tabs[1]::any).T,(tabs[2]::any).T
d.Text,d.TextColor3=T and T.show or"Mutace",T and T.color or af
O.Text=#f.tr>0 and"Traity "..#f.tr.." · ×"..(string.gsub(string.format("%.2f",n),"%.?0+$",""))or"Traity"
for m,l in ipairs(tabs)do
l.BackgroundColor3=open==m and k(116,86,200)or k(34,25,62)
end
q.Visible,pq.Visible=not open,open~=nil
ir.Visible=ir.Visible and not open
for g,c in ipairs(pq:GetChildren())do
c:Destroy()
end
if not open then
return
end
local aR,count=am(fc.Text),0
local wide=math.max(math.floor((aG-14+f.dx)/85),2)
local step=(aG-14+f.dx)/wide
local function chip(ck,color,on,icon,cW)
local c=bo(pq,{count%wide*step,math.floor(count/wide)*22,step-2,20},on and k(48,104,38)or k(34,25,62),6,cW)
count=count+1
ar(c,on and eo or eN,1.2,on and 0 or 0.7)
if icon then
f.slots[ck]=M("ImageLabel",c,{3,3,14,14},nil,nil,{Image=icon,ScaleType=Enum.ScaleType.Fit})
end
ar(bI(c,{icon and 20 or 5,0,step-(icon and 24 or 9),20},ck,9,bQ,color,{TextXAlignment=Enum.TextXAlignment.Left}),aj,0.8,0.4)
end
chip(open==1 and"Bez mutace"or"Bez traitů",af,open==1 and not f.mut or open==2 and#f.tr==0,nil,function()
if open==1 then
f.mut=nil
flip(1)
else
f.tr={}
fd()
end
end)
for g,j in ipairs(open==1 and f.muts or f.charms)do
if find(am(j.show),aR,1,true)then
local m=table.find(f.tr,j.name)
chip(j.show,j.color or af,open==1 and f.mut==j.name or m~=nil,open==2 and(f.icon(j.name)or f.files[j.name]and"")or nil,function()
if open==1 then
f.mut=j.name
flip(1)
elseif m then
table.remove(f.tr,m)
fd()
else
insert(f.tr,j.name)
fd()
task.spawn(pcall,f.fetch,j.name)
end
end)
end
end
pq.CanvasSize=UDim2.fromOffset(0,math.ceil(count/wide)*22)
end
local bZ=M("Frame",cn,{0,0,36,36},af,11,{Active=true,Visible=false})
fi(bZ,k(170,250,80),k(60,190,40))
ar(bZ,aj,2)
bI(bZ,{0,0,36,36},"🧠",19,bQ)
local function eR(cm,x,y)
local i,size=cn.AbsoluteSize,cm.AbsoluteSize
if cm==an then
size=Vector2.new(aG+f.dx+16,aG+f.dy+37)*cU.Scale
end
cm.Position=UDim2.fromOffset(
math.clamp(x,6,math.max(i.X-size.X-6,6)),
math.clamp(y,6,math.max(i.Y-size.Y-6,6))
)
end
local function hA(ha,jR,kr,gT)
local cj,aJ,db=nil,nil,false
ba(ha.InputBegan:Connect(function(ax)
local o=ax.UserInputType
if not cj and(o==Enum.UserInputType.Touch or o==Enum.UserInputType.MouseButton1)then
cj,aJ,db=ax,ax.Position,false
jR()
end
end))
ba(eS.InputChanged:Connect(function(ax)
if cj and(ax==cj or cj.UserInputType==Enum.UserInputType.MouseButton1
and ax.UserInputType==Enum.UserInputType.MouseMovement)then
local co=ax.Position-aJ
db=db or co.Magnitude>6
if db then
kr(co)
end
end
end))
ba(eS.InputEnded:Connect(function(ax)
if ax==cj then
cj=nil
gT(db)
end
end))
end
local fr=Vector2.zero
local function jf()
v.window={x=an.Position.X.Offset,y=an.Position.Y.Offset,size=cU.Scale,w=f.dx,h=f.dy}
ev()
end
local function jC(ha,cm,gT)
hA(ha,function()
fr=Vector2.new(cm.Position.X.Offset,cm.Position.Y.Offset)
end,function(co)
eR(cm,fr.X+co.X,fr.Y+co.Y)
end,gT)
end
gb=function(cu)
an.Visible,bZ.Visible=cu,not cu
if cu then
eR(an,bZ.Position.X.Offset,bZ.Position.Y.Offset)
local size=cU.Scale
cU.Scale=size*0.8
bW(cU,0.3,{Scale=size},Enum.EasingStyle.Back)
else
eR(bZ,an.Position.X.Offset,an.Position.Y.Offset)
end
end
jC(gf,an,jf)
jC(bZ,bZ,function(db)
if not db then
gb(true)
end
end)
f.size=function(x,y)
local i=cn.AbsoluteSize
if i.X<50 then
return
end
local most=math.min((i.X-12)/(aG+16),(i.Y-12)/(aG+37),3)
local size=math.clamp(math.min(x/aG,y/(aG+21)),math.min(0.6,most),most)
cU.Scale,f.grip.Scale=size,math.max(1/size,1)
f.dx=math.clamp(x/size-aG,0,math.max((i.X-12)/size-aG-16,0))
f.dy=math.clamp(y/size-aG-21,0,math.max((i.Y-12)/size-aG-37,0))
an.Size=UDim2.fromOffset(aG+f.dx,aG+21+f.dy)
for g,j in ipairs(f.fits)do
f.lay(j)
end
f.rows()
eR(an,an.Position.X.Offset,an.Position.Y.Offset)
dl()
end
local iG=f.fit(M("TextButton",an,{aG-10,aG+11,38,38},nil,nil,{Text="",ZIndex=30}),1,0,1)
f.grip=N("UIScale",{},iG)
local dot=M("Frame",iG,{4,4,20,20},eo,7,{ZIndex=31})
ar(dot,aj,1.8)
for m=1,2 do
M("Frame",dot,{m==1 and 3 or 8,m==1 and 9 or 12,m==1 and 14 or 8,2},aj,1,{ZIndex=32,Rotation=-45})
end
hA(iG,function()
fr=Vector2.new(aG+f.dx,aG+21+f.dy)*cU.Scale
end,function(co)
f.size(fr.X+co.X,fr.Y+co.Y)
end,function()
jf()
f.draw()
end)
for g=1,90 do
if cn.AbsoluteSize.X>50 then
break
end
task.wait()
end
local i=cn.AbsoluteSize
f.size((aG+f.dx)*cU.Scale,(aG+21+f.dy)*cU.Scale)
eR(an,tonumber(v.window.x)or i.X-aG*cU.Scale-110,tonumber(v.window.y)or 56)
ba(dR.RenderStepped:Connect(function()
lC.Rotation=os.clock()*45%360
end))
end
local ht,dP
local function kS()
local eG,hi,lx=k(86,170,85),k(219,47,69),k(110,110,110)
local jk="rbxasset://fonts/families/Montserrat.json"
local bw,dY=Font.new(jk,Enum.FontWeight.Bold),Font.new(jk,Enum.FontWeight.ExtraBold)
local dw="BrainrotSpawnerTrade"
local aT=N("ScreenGui",{
Name=dw,
ResetOnSpawn=false,
IgnoreGuiInset=true,
DisplayOrder=60,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
},nil)
eT(aT)
local ae,dx=1,0
local function ak(root,dS)
local bf={}
for g,c in ipairs(B(root))do
if(c:IsA("TextLabel")or c:IsA("TextButton"))and find(string.lower(U((c::any).Text)),dS)
and not c:FindFirstAncestor(dw)then
insert(bf,c)
end
end
return bf
end
local function au(c)
return c.AbsolutePosition+c.AbsoluteSize/2
end
local function kM(hp)
table.sort(hp,function(R,ao)
return au(R).X<au(ao).X
end)
return hp
end
local function dH(c)
while c and not c:IsA("LayerCollector")do
if c:IsA("GuiObject")then
c.Visible=true
end
c=c.Parent
end
end
local function dE(c)
local size,aa,t=aT.AbsoluteSize,au(c)-Vector2.new(dx,0),c
while t and not t:IsA("LayerCollector")do
if t:IsA("GuiObject")and not t.Visible then
return false
end
t=t.Parent
end
return t~=nil and(t::any).Enabled and c.AbsoluteSize.X>8 and c.AbsoluteSize.Y>8
and aa.X>0 and aa.X<size.X and aa.Y>-60 and aa.Y<size.Y
end
local function cX(d)
local t=d
for g=1,3 do
if not t or not t:IsA("GuiObject")then
break
elseif t:IsA("GuiButton")then
return t
end
local bF=t:FindFirstChildWhichIsA("GuiButton")
if bF then
return bF
end
t=t.Parent
end
return nil
end
local function dO(aA)
local O=cc(aA)
for g,c in ipairs(B(O))do
if c:IsA("LuaSourceContainer")then
c:Destroy()
end
end
return O
end
local function kH(bo)
local bh=bo
for g,c in ipairs({bo,bo.Parent,bo:FindFirstChildWhichIsA("Frame")})do
if c and c:IsA("GuiObject")and c.BackgroundTransparency<0.9
and c.AbsoluteSize.X<=bo.AbsoluteSize.X*1.4 then
bh=c
break
end
end
local bL=bh.BackgroundColor3
return function(color)
bh.BackgroundColor3=color or bL
end
end
local function aD(aH,bd,ck,ey,color,kJ,gE)
local d=M("TextLabel",aH,bd,nil,nil,{
Text=ck,
FontFace=ey,
TextColor3=color or af,
TextScaled=true,
TextXAlignment=Enum.TextXAlignment[kJ or"Center"],
})
ar(d,aj,(gE or 1.3)*ae)
return d
end
local function cQ(aH,bd,color,ck,ds)
local c=M("TextButton",aH,bd,color,nil,{Text=""})
ar(c,aj,ae,0.4)
return c,aD(c,{0,(bd[4]-ds)/2,bd[3],ds},ck,bw)
end
local function dj(aZ)
local dS=type(v.trade.avatar)=="string"and v.trade.avatar or"rbxthumb://type=AvatarHeadShot&id={id}&w=150&h=150"
return(string.gsub(dS,"{id}",tostring(aZ.UserId)))
end
local function portrait(i,e,card)
i:ClearAllChildren()
local model=e.model and je(e)
if not model then
return
end
f.safe("Mutace",f.dress,e,model)
local L,bR=cC(e),v.trade.card or{}
local pose,aL=fl(L.pose),L.portrait
model:PivotTo(pose and pose.Rotation or CFrame.new())
local l,size=model:GetBoundingBox()
local longest=math.max(size.X,size.Y,size.Z)
local camera=Instance.new("Camera")
camera.FieldOfView=aL and aL.fov or bR.fov or 30
local side=bR.toward or f.cam[e.base or e]
local toward=side and model:GetPivot():VectorToWorldSpace(aQ(table.unpack(side)))or aQ(-0.62,0.24,-0.75).Unit
local function jy()
local aY=aL and fl(aL.camera)
if aY then
camera.CFrame=model:GetPivot()*(aY.Rotation+aY.Position*(longest/aL.longest))
return
end
local ratio=card.AbsoluteSize.Y>1 and i.AbsoluteSize.Y/card.AbsoluteSize.Y or 0.75
local lr=longest*ratio/(bR.share or 0.478)/(2*math.tan(math.rad(camera.FieldOfView/2)))
camera.CFrame=CFrame.lookAt(l.Position+toward*lr,l.Position)
end
jy()
i:GetPropertyChangedSignal("AbsoluteSize"):Connect(jy)
local D=Instance.new("WorldModel")
D.Parent,camera.Parent=i,i
i.CurrentCamera=camera
iV(model)
model.Parent=D
task.spawn(function()
for g=1,30 do
if model:IsDescendantOf(game)then
break
end
task.wait()
end
task.wait()
pcall(ii,{e=e,model=model})
end)
end
local function jv(q,e)
local card=M("TextButton",q,{0,0,108,112},k(35,44,51),nil,{Text="",AutoButtonColor=false})
local du=ar(card,aj,1.6*ae)
portrait(M("ViewportFrame",card,{4,14,100,84},nil,nil),e,card)
f.icons(card,e.traits,0.257,0.125,0.115,0.15,9)
aD(card,{3,3,102,14.5},e.name,dY)
aD(card,{2,88,105,22.5},"$"..dM(e.income).."/s",bw,nil,"Right")
return card,function(dr)
card.BackgroundColor3=dr and k(13,57,14)or k(35,44,51)
du.Color,du.Thickness=dr and k(40,255,40)or aj,(dr and 2.2 or 1.6)*ae
end
end
local gy
do
local jP={
opening={{0,0,0,0.55},{0.07,0,0,0.88},{0.14,0,0,1.04},{0.2,0,0,1.03},{0.28,0,0,1}},
closing={{0,0,0,1},{0.05,0,0,0.92},{0.1,0,0,0.6},{0.15,0,0,0.01}},
}
gy=function(window,name,bY)
local bq=v.trade[name]or jP[name]
local bb=window:FindFirstChildWhichIsA("UIScale")or N("UIScale",{},window)
local bL,place,size,kb,dh=bb.Scale,window.Position,aT.AbsoluteSize,os.clock(),nil
local function hG()
local cS,bU=os.clock()-kb,bq[#bq]
local R,ao=bU,bU
for m=2,#bq do
if bq[m][1]>cS then
R,ao=bq[m-1],bq[m]
break
end
end
local part=ao[1]>R[1]and math.clamp((cS-R[1])/(ao[1]-R[1]),0,1)or 1
window.Position=place+UDim2.fromOffset((R[2]+(ao[2]-R[2])*part)*size.X,(R[3]+(ao[3]-R[3])*part)*size.Y)
bb.Scale=math.max(bL*(R[4]+(ao[4]-R[4])*part),0.001)
if cS>=bU[1]or not window.Parent then
if dh then
dh:Disconnect()
end
if bY then
bY()
bY=nil
end
end
end
dh=dR.RenderStepped:Connect(hG)
hG()
end
end
local function kq(window)
local kZ,ge,size=au(window),window.AnchorPoint,window.Size
local x,y=0.5-ge.X,0.5-ge.Y
window.AnchorPoint=Vector2.new(0.5,0.5)
window.Position=window.Position+UDim2.new(size.X.Scale*x,size.X.Offset*x,size.Y.Scale*y,size.Y.Offset*y)
task.wait()
local hZ=kZ-au(window)
window.Position=window.Position+UDim2.fromOffset(hZ.X,hZ.Y)
end
local function gW()
local gr=v.trade.quick
return type(gr)=="table"and#gr>1 and gr
or{"➕ Add More","❌ L Trade","📄 Last Offer","🤝 Deal?","✅ Fair Trade","🙅 No Thanks"}
end
local function iI(aH,x,y,i)
local chat=M("Frame",aH,{x,y,204,313},aj,nil,{BackgroundTransparency=0.35,Active=true})
M("Frame",chat,{0,0,204,39},k(88,111,125),nil)
aD(chat,{10,6,184,27},"Trade Chat",bw)
local iT=M("Frame",chat,{7,45,190,172},nil,nil,{ClipsDescendants=true})
N("UIListLayout",{Padding=UDim.new(0,3),VerticalAlignment=Enum.VerticalAlignment.Bottom,SortOrder=Enum.SortOrder.LayoutOrder},iT)
i.dA={}
for m,p in ipairs(gW())do
if m<=6 then
i.dA[p]=cQ(chat,{6+(m-1)%2*97,222+math.floor((m-1)/2)*29,95,27},k(68,85,96),p,17)
end
end
local gs=0
i.jc=function(p)
gs=gs+1
local C=M("Frame",iT,{0,0,190,41},k(16,14,20),nil,{BackgroundTransparency=0.3,LayoutOrder=gs})
aD(C,{6,9,140,23},p,bw,nil,"Left")
M("ImageLabel",C,{150,1,39,39},nil,nil,{Image=dj(LocalPlayer)})
end
return chat
end
local iz
do
local km={
{-1.5,-1.5,54,40,0,true},{49,24,9,14,0,true},{0,0,51,4},{2,0,4.5,36.5},{44.5,0,4.5,36.5},
{0,16,51,4},{2,32.5,54,4},{49,26,3,8},{49,29,5,5},{17,36,17,3.5},{4.5,6.5,9.5,2,45},
{37,6.5,9.5,2,-45},{4.5,28,9.5,2,-45},{37,28,9.5,2,45},{12,10,27,1.8},{12,25.3,27,1.8},
{10.5,13,30,10.5},{11.7,14.2,27.6,8.1,0,true},{13,15.5,25,5.5},
}
iz=function(partner)
local size=aT.AbsoluteSize
ae=math.min(size.Y*0.605/434,size.X*0.6/760)
local window=M("Frame",aT,{0,0,760,434},aj,nil,{
BackgroundTransparency=0.33,
Active=true,
AnchorPoint=Vector2.new(0.5,0.5),
})
window.Position=UDim2.fromScale(0.5,0.5)
N("UIScale",{Scale=ae},window)
M("Frame",window,{0,0,760,66.5},k(86,112,125),nil)
aD(window,{17,7,300,32.5},"Trade",dY,nil,"Left",1.7)
aD(window,{17,40.5,420,20},"Select Brainrots to offer",bw,k(211,211,213),"Left")
local i={root=window,aM={},bE={},cg={},bl={},dA={},card=jv}
i.bG=cQ(window,{694.5,8,51,51},k(141,25,34),"X",31)
for al,place in ipairs({
{x=16,bH=122,cz=185,q={8,121,367,300},cb={4,118,375,306},player=LocalPlayer,p="Your Offer"},
{x=379,bH=192,cz=619,q={387,121,372,223},cb={384,118,373,224},player=partner,p="@"..partner.Name.."'s Offer"},
})do
M("ImageLabel",window,{place.x,78,32,32},k(30,32,36),nil,{Image=dj(place.player)})
aD(window,{place.x+41,82,place.bH,24.5},place.p,bw,nil,"Left")
local cz=M("Frame",window,{place.cz+1,82,0,0},nil,nil)
N("UIScale",{Scale=0.6},cz)
for g,ed in ipairs(km)do
M("Frame",cz,ed,ed[6]and aj or af,nil,{Rotation=ed[5]or 0})
end
i.bE[al]=aD(window,{place.cz+41,81,72,26},"",bw,nil,"Left")
local q=M("ScrollingFrame",window,place.q,nil,nil,{
ScrollBarThickness=6*ae,
ScrollBarImageColor3=k(215,215,215),
ScrollingDirection=Enum.ScrollingDirection.Y,
CanvasSize=UDim2.new(),
})
N("UIGridLayout",{
CellSize=UDim2.fromOffset(108,112),
CellPadding=UDim2.fromOffset(11,8),
SortOrder=Enum.SortOrder.LayoutOrder,
},q)
N("UIPadding",{PaddingTop=UDim.new(0,2),PaddingLeft=UDim.new(0,2)},q)
i.aM[al]=q
local cb=M("TextButton",window,place.cb,k(55,200,20),nil,{
Text="",
AutoButtonColor=false,
BackgroundTransparency=0.75,
Visible=false,
ZIndex=5,
})
local d=aD(cb,{0,place.cb[4]/2-31,place.cb[3],62},"",dY,nil,nil,2.6)
i.cg[al]=function(p)
cb.Visible,d.Text=p~=nil,p or""
end
end
i.ready,i.cK=cQ(window,{404.5,354,160,37.5},eG,"READY",26)
i.cancel=cQ(window,{581.5,354,160,37.5},hi,"CANCEL",26)
i.bN=aD(window,{405,399,337,26},"",bw)
for m,name in ipairs({"Brainrots","Base Skins","Gears"})do
i.bl[m]=cQ(window,{-187,96+(m-1)*50.5,178,42},m==1 and eG or k(68,85,96),name,28)
end
iI(window,775,77,i)
i.window=window
return i
end
end
local eq=nil
local function gm()
if f.fv and f.fv:IsDescendantOf(aS)then
return f.dU,f.fv
end
for g,d in ipairs(ak(aS:FindFirstChild("TradeLiveTrade")or aS,"^your offer$"))do
local h=d:FindFirstAncestorWhichIsA("LayerCollector")
if h and#ak(h,"brainrots to offer")>0 and#ak(h,"^cancel$")>0 then
f.dU,f.fv=h,d
return h,d
end
end
return nil,nil
end
local function iO(d)
local window=d
while window.Parent:IsA("GuiObject")and window.Parent.AbsoluteSize.X<aT.AbsoluteSize.X*0.9 do
window=window.Parent
end
return window
end
local function hv(h,fI)
for g,dS in ipairs({"^trade chat","chat"})do
for g,d in ipairs(ak(h,dS))do
local z=d
while z.Parent:IsA("GuiObject")and not fI:IsDescendantOf(z.Parent)do
z=z.Parent
end
if z~=d then
return z
end
end
end
return nil
end
local jg
do
local function it(c,z)
while c.Parent~=z and c.Parent:IsA("GuiObject")
and not c.Parent:FindFirstChildWhichIsA("UIListLayout")and not c.Parent:FindFirstChildWhichIsA("UIGridLayout")do
c=c.Parent
end
return c
end
local function hS(j,p)
local dq=ak(j,"")
if j:IsA("TextLabel")or j:IsA("TextButton")then
insert(dq,j)
end
local d=aq(dq,function(c)
return(U(c.Text)=="Template"and 100 or 0)+#c.Text
end)
if d then
d.Text=p
end
end
local function lB(z,i)
local quick,C=nil,nil
for g,c in ipairs(B(z))do
local p=(c:IsA("TextLabel")or c:IsA("TextButton"))and U(c.Text)or""
if c:IsA("GuiObject")and(c.Name=="Template"or p=="Template")then
local j=it(c,z)
if j:IsA("ImageLabel")or j:FindFirstChildWhichIsA("ImageLabel",true)then
C=C or j
else
quick=quick or j
end
j.Visible=false
end
end
if not quick or not C then
return false
end
local aU={}
for m,p in ipairs(gW())do
local O=quick:Clone()
O.Name,O.Visible,O.LayoutOrder="Quick",true,m
hS(O,p)
O.Parent=quick.Parent
i.dA[p]=cX(O)or O:FindFirstChildWhichIsA("GuiButton",true)
insert(aU,O)
end
task.wait()
task.wait()
local de=0
for m,O in ipairs(aU)do
de=de+(dE(O)and i.dA[gW()[m]]and 1 or 0)
end
if de<4 then
for g,O in ipairs(aU)do
O:Destroy()
end
return false
end
i.jc=function(p)
local cd=C:Clone()
cd.Name,cd.Visible="Line",true
hS(cd,p)
local az=cd:IsA("ImageLabel")and cd or cd:FindFirstChildWhichIsA("ImageLabel",true)
az.Image=dj(LocalPlayer)
cd.Parent=C.Parent
end
return true
end
local function jT(az,aZ)
az.Image,az.ImageRectSize,az.ImageRectOffset=dj(aZ),Vector2.zero,Vector2.zero
az.ImageColor3,az.ImageTransparency,az.Visible=af,0,true
end
f.cardOf=function(template,q,e)
if not template then
return jv(q,e)
end
local card=template:Clone()
card.Visible=true
if card:IsA("GuiButton")then
card.AutoButtonColor=false
end
local dq=ak(card,"")
local income=aq(dq,function(d)
return aI(d.Name,{"generation","income"})and 2 or find(d.Text,"[%$/]")and 1 or nil
end)
local title=aq(dq,function(d)
return d~=income and(aI(d.Name,{"name","title"})and 1 or 0)or nil
end)
for g,d in ipairs(dq)do
d.Visible=d==income or d==title
end
for g,c in ipairs(B(card))do
if c:IsA("GuiObject")and aI(c.Name,{"trait","mutation","serial","crown","ribbon"})then
c.Visible=false
end
end
if income then
income.Text="$"..dM(e.income).."/s"
end
if title then
title.Text=e.name
end
local gi=card:FindFirstChildWhichIsA("ViewportFrame",true)
if not gi then
local az=card:FindFirstChildWhichIsA("ImageLabel",true)
gi=N("ViewportFrame",{
BackgroundTransparency=1,
AnchorPoint=az and az.AnchorPoint or Vector2.zero,
Position=az and az.Position or UDim2.new(),
Size=az and az.Size or UDim2.fromScale(1,1),
},az and az.Parent or card)
if az then
az.Visible=false
end
end
portrait(gi,e,card)
f.icons(card,e.traits,0.257,0.125,0.115,0.15,50)
local ci=N("TextButton",{Name="Tap",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=60},card)
local eL={}
local eh=N("Frame",{
Name="Glow",
Size=UDim2.fromScale(1,1),
BackgroundColor3=k(20,120,20),
BackgroundTransparency=1,
BorderSizePixel=0,
Visible=false,
ZIndex=55,
},card)
local lines={}
card.Parent=q
task.spawn(function()
task.wait()
for g,c in ipairs({card,table.unpack(card:GetChildren())})do
if c:IsA("GuiObject")and c~=eh and c~=ci and c.BackgroundTransparency<0.95
and c.AbsoluteSize.X>card.AbsoluteSize.X*0.85 and c.AbsoluteSize.Y>card.AbsoluteSize.Y*0.85 then
eL[c]=c.BackgroundColor3
end
end
eh.BackgroundTransparency=next(eL)and 1 or 0.6
for g,ay in ipairs(B(card))do
local aH=ay:IsA("UIStroke")and ay.Parent
if aH and aH:IsA("GuiObject")and not aH:IsA("TextLabel")and aH~=eh and aH~=ci
and aH.AbsoluteSize.X>card.AbsoluteSize.X*0.85 and aH.AbsoluteSize.Y>card.AbsoluteSize.Y*0.85 and not next(lines)then
lines[ay]=ay.Color
end
end
if not next(lines)then
local ay=ar(next(eL)or card,aj,1.4*ae)
lines[ay]=aj
end
if eh.Visible then
for bh in pairs(eL)do
bh.BackgroundColor3=k(13,57,14)
end
for ay in pairs(lines)do
ay.Color=k(40,255,40)
end
end
end)
return ci,function(dr)
eh.Visible=dr
for bh,bL in pairs(eL)do
bh.BackgroundColor3=dr and k(13,57,14)or bL
end
for ay,color in pairs(lines)do
ay.Color=dr and k(40,255,40)or color
end
end
end
jg=function(partner)
local w=gm()
if not w then
return nil,"okno trade v PlayerGui nevidím"
end
ae=aT.AbsoluteSize.Y/720
local h=dO(w)
eq=h
h.Enabled,h.ResetOnSpawn,h.DisplayOrder=true,false,60
for g,c in ipairs(B(h))do
if c:IsA("UIScale")and c.Scale<0.2 then
c.Scale=1
elseif c:IsA("CanvasGroup")then
c.GroupTransparency=0
end
end
local bv=N("Frame",{Name="Layer",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(2,0)},nil)
for g,V in ipairs(h:GetChildren())do
V.Parent=bv
end
bv.Parent=h
dx=aT.AbsoluteSize.X*2
eT(h)
local ei=ak(h,"^your offer$")[1]
dH(ei)
task.wait()
task.wait()
local window=iO(ei)
kq(window)
if not dE(window)then
window.Position=UDim2.fromScale(0.5,0.5)
end
task.wait()
local i={root=h,window=window,bv=bv,aM={},bE={},cg={},bl={},dA={}}
local aa,fP=au(window).X,{}
for g,c in ipairs(B(h))do
if c:IsA("ScrollingFrame")and c:FindFirstChildWhichIsA("UIGridLayout")then
insert(fP,c)
end
end
for al=1,2 do
i.aM[al]=aq(fP,function(q)
local dn=au(q).X<aa
return dn==(al==1)and(dE(q)and 2 or 0)+(aI(q.Name,{"brainrot","animal"})and 1 or 0)or nil
end)
end
i.cK=ak(h,"^ready$")[1]or ak(h,"^accept$")[1]
local cancel,bG=ak(h,"^cancel$")[1],ak(h,"^x$")[1]
i.ready=i.cK and cX(i.cK)
i.cancel,i.bG=cX(cancel),bG and cX(bG)
i.kC,i.kl=cancel,bG
if not(i.aM[1]and i.aM[2]and i.ready and i.cancel)then
return nil,"v okně ze hry chybí "..(i.ready and"seznamy"or"tlačítka")
end
dH(i.ready)
dH(i.cK)
local template=nil
for g,q in ipairs(i.aM)do
dH(q)
for g,aV in ipairs(fP)do
if aV~=i.aM[1]and aV~=i.aM[2]then
aV.Visible=false
end
end
for g,V in ipairs(q:GetChildren())do
if V:IsA("GuiObject")then
template=template or dO(V)
V:Destroy()
end
end
end
for g,c in ipairs(B(h))do
if c.Name=="Template"and c:IsA("GuiObject")and c:FindFirstChildWhichIsA("ViewportFrame",true)then
template=template or dO(c)
c.Visible=false
end
end
i.card=function(q,e)
return f.cardOf(template,q,e)
end
local ea=nil
for g,d in ipairs(ak(h,"offer$"))do
if d~=ei and not find(string.lower(d.Text),"last offer")and not find(string.lower(d.Text),"to offer")then
ea=ea or d
end
end
for al,d in pairs({ei,ea})do
local avatar=aq(B(h),function(c)
if not c:IsA("ImageLabel")and not c:IsA("ImageButton")then
return nil
end
local size,ad=c.AbsoluteSize,window.AbsoluteSize.Y
local gap=math.abs(au(c).X-d.AbsolutePosition.X)
local fb=math.abs(au(c).Y-au(d).Y)
local jS=size.Y>ad*0.03 and size.Y<ad*0.16 and size.X/size.Y>0.7 and size.X/size.Y<1.4
return jS and gap<window.AbsoluteSize.X*0.12 and fb<ad*0.06 and-gap or nil
end)
local aZ=al==1 and LocalPlayer or partner
if avatar then
local ch,bH=au(avatar),avatar.AbsoluteSize.X
for g,c in ipairs(B(h))do
local hY=c:IsA("GuiObject")and(au(c)-ch).Magnitude<bH*0.4
and c.AbsoluteSize.X>bH*0.4 and c.AbsoluteSize.X<bH*1.7
if hY and(c:IsA("ImageLabel")or c:IsA("ImageButton"))then
jT(c,aZ)
elseif hY and c:IsA("ViewportFrame")then
c.Visible=false
end
end
N("ImageLabel",{
Name="Face",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
Image=dj(aZ),
ZIndex=50,
},avatar)
H["Fotka "..al]=avatar:GetFullName()
else
local ad=d.AbsoluteSize.Y*1.3
local dF=d.AbsolutePosition-bv.AbsolutePosition
N("ImageLabel",{
Name="Face",
BackgroundColor3=k(30,32,36),
BorderSizePixel=0,
Position=UDim2.fromOffset(dF.X-ad*1.25,dF.Y-d.AbsoluteSize.Y*0.15),
Size=UDim2.fromOffset(ad,ad),
Image=dj(aZ),
ZIndex=50,
},bv)
H["Fotka "..al]="nakreslená, ve vzoru není"
end
end
if ea then
ea.Text="@"..partner.Name.."'s Offer"
end
local bE=kM(ak(h,"^%d+/%d+$"))
i.bE[1],i.bE[2]=bE[1]or{},#bE>1 and bE[#bE]or{}
local hV=ak(h,"^confirmed!")
for g,d in ipairs(ak(h,"^ready!"))do
insert(hV,d)
end
for al=1,2 do
local q=i.aM[al]
local d=aq(hV,function(c)
return(au(c).X<aa)==(al==1)and 1 or nil
end)
local es=nil
if d and d.Parent:IsA("GuiObject")and not q:IsDescendantOf(d.Parent)and not i.ready:IsDescendantOf(d.Parent)then
es=d.Parent
elseif not d then
es=N("TextButton",{
Text="",
AutoButtonColor=false,
BackgroundColor3=k(55,200,20),
BackgroundTransparency=0.75,
BorderSizePixel=0,
AnchorPoint=q.AnchorPoint,
Position=q.Position,
Size=q.Size,
ZIndex=q.ZIndex+5,
},q.Parent)
d=aD(es,{0,0,0,0},"",dY,nil,nil,2.6)
d.Size,d.Position=UDim2.fromScale(1,0.24),UDim2.fromScale(0,0.38)
end
i.cg[al]=function(p)
d.Visible,d.Text=p~=nil,p or""
if es then
es.Visible=p~=nil
end
end
end
i.bN=ak(h,"s left$")[1]or ak(h,"^processing")[1]
if not i.bN then
local ready,cs=i.ready,bv.AbsolutePosition
i.bN=aD(bv,{0,0,0,0},"",bw)
i.bN.Size=UDim2.fromOffset(au(i.cancel).X-au(ready).X+ready.AbsoluteSize.X,ready.AbsoluteSize.Y*0.7)
i.bN.Position=UDim2.fromOffset(ready.AbsolutePosition.X-cs.X,ready.AbsolutePosition.Y-cs.Y+ready.AbsoluteSize.Y*1.15)
end
dH(i.bN)
for g,name in ipairs({"brainrots","base skins","gears"})do
local d=ak(h,"^"..name.."$")[1]
insert(i.bl,d and cX(d))
end
i.bl=#i.bl==3 and i.bl or{}
local z=hv(h,ei)
if z then
dH(z)
task.wait()
end
if z and lB(z,i)then
H["Chat"]="přímo ze hry"
else
local kw=window.AbsolutePosition-bv.AbsolutePosition
local ce=window.AbsoluteSize.Y/434
local dF=kw+Vector2.new(window.AbsoluteSize.X+15*ce,77*ce)
if z and z.AbsoluteSize.X>60 then
dF,ce=z.AbsolutePosition-bv.AbsolutePosition,z.AbsoluteSize.X/204
end
if z then
z.Visible=false
end
local an=M("Frame",bv,{dF.X,dF.Y,0,0},nil,nil)
N("UIScale",{Scale=ce},an)
ae=ce
iI(an,0,0,i)
ae=aT.AbsoluteSize.Y/720
i.chat=an
H["Chat"]=z and"moje kopie, vzory ve hře nesedí"or"moje kopie, chat ve hře nevidím"
end
for g,d in ipairs(ak(h,"^template$"))do
if dE(d)then
it(d,h).Visible=false
end
end
bv.Position,dx=UDim2.new(),0
eq=nil
return i
end
end
local function iw(d)
local t=d
for g=1,4 do
t=t.Parent
if not t or not t:IsA("GuiObject")then
return nil
elseif#ak(t,"^accept$")>0 and#ak(t,"^decline$")>0 then
return t
end
end
return nil
end
f.fake={}
f.window=function()
local gui=aS:FindFirstChild("TradeLiveTrade")
local main=gui and gui.Enabled and gui:FindFirstChildWhichIsA("Frame")
local your=main and dE(main)and main:FindFirstChild("Your")
return your and your:FindFirstChildWhichIsA("ScrollingFrame"),main
end
f.overlay=function()
local q,main=f.window()
if not q then
if next(f.fake)then
local list={}
for placed,ai in pairs(f.fake)do
if ai.on then
insert(list,placed)
end
ai.card:Destroy()
end
f.fake,f.gone={},{list=list,at=os.clock()}
end
return
end
local choosing=#ak(main,"select")>0
for placed,ai in pairs(f.fake)do
if not table.find(f.placed,placed)then
ai.card:Destroy()
f.fake[placed]=nil
end
end
for m,placed in ipairs(f.placed)do
local ai=f.fake[placed]
if not placed.G and not(ai and ai.card.Parent)then
local like=q:FindFirstChild("Template")or aq(q:GetChildren(),function(c)
return c:IsA("GuiObject")and c:FindFirstChildWhichIsA("ViewportFrame",true)and 1 or nil
end)
if like then
local tap,set=f.cardOf(dO(like),q,placed.e)
ai={card=tap.Parent,set=set,on=ai~=nil and ai.on}
ai.card.Name,ai.card.LayoutOrder="FakeCard",m-1000
f.fake[placed]=ai
local mine=ai
tap.Activated:Connect(function()
mine.on=not mine.on
mine.set(mine.on)
bz(br("click"))
end)
set(ai.on)
end
end
if ai then
ai.card.Visible=choosing or ai.on
end
end
end
f.seal=function()
local list={}
for placed,ai in pairs(f.fake)do
if ai.on then
insert(list,placed)
end
end
if#list==0 and f.gone and os.clock()-f.gone.at<12 then
list=f.gone.list
end
f.gone=nil
for g,placed in ipairs(list)do
eK(placed)
end
if#list>0 then
J("info","Vizuálních brainrotů pryč ze základny: "..#list..". Druhý hráč od nich nic nedostal.")
end
end
task.spawn(function()
while f.cE do
task.wait(0.5)
local Q,aE=pcall(f.overlay)
if not Q then
H["Skutečný trade"]=tostring(aE)
end
end
end)
local function jO(p)
local ai=f.gB
if not ai and os.clock()>(f.ki or 0)then
f.ki=os.clock()+60
for g,d in ipairs(ak(aS:FindFirstChild("TradePrompts")or aS,"^decline$"))do
local card=iw(d)
ai=ai or card and{card=card,cI=card.Parent}
end
end
if not ai or not ai.cI.Parent then
return nil
end
local card=dO(ai.card)
card.Name=dw
card.Visible=true
local dv,dC,cL=nil,nil,{}
for g,d in ipairs(B(card))do
if d:IsA("TextLabel")or d:IsA("TextButton")then
local ck=string.lower(U(d.Text))
if ck=="accept"then
dv=d
elseif ck=="decline"then
dC=d
elseif ck~=""then
insert(cL,d)
end
end
end
local bD=aq(cL,function(d)
return#d.Text+(find(d.Text,"@",1,true)and 100 or 0)
end)
bD.Text=p
for g,d in ipairs(cL)do
if d~=bD and U(d.Text)~="Trade Request"then
d.Text,d.TextColor3="Trade Request",k(178,140,250)
end
end
local bb=card:FindFirstChildWhichIsA("UIScale")or N("UIScale",{},card)
local bL,jA=bb.Scale,0.05
bb.Scale=bL*jA
card.Parent=ai.cI
task.wait()
task.wait()
local bH,aa=card.AbsoluteSize.X/jA,au(card)
local gO=aT.AbsoluteSize
if bH<60 or bH>gO.X*0.4 or aa.X<0 or aa.X>gO.X or aa.Y<-60 or aa.Y>gO.Y then
card:Destroy()
return nil
end
bW(bb,0.3,{Scale=bL},Enum.EasingStyle.Back)
return card,cX(dv),cX(dC)
end
local function kF(p)
local size,ju=aT.AbsoluteSize,eS.TouchEnabled
ae=size.Y*(ju and 0.128 or 0.121)/87
local card=M("Frame",aT,{0,0,217,87},aj,nil,{BackgroundTransparency=0.5,Active=true,AnchorPoint=Vector2.new(1,1)})
local fW=0
pcall(function()
fW=aB("GuiService"):GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets).Max.X
end)
card.Position=UDim2.new(0,(fW>100 and math.min(fW,size.X)or size.X)-6*ae,ju and 0.77 or 0.98,0)
N("UIScale",{Scale=ae},card)
ar(card,aj,ae,0.5)
aD(card,{10.8,3,196,20.2},"Trade Request",dY,k(178,140,250),"Left")
local bD=aD(card,{10.8,25,197,30},p,bw,nil,"Left",1)
bD.TextScaled,bD.TextWrapped,bD.TextSize=false,true,14
local cI=card.Position
card.Position=cI+UDim2.fromOffset(260*ae,0)
bW(card,0.35,{Position=cI})
return card,cQ(card,{9.6,56.8,94.6,23.6},k(82,169,88),"Accept",16.4),cQ(card,{113.4,56.8,94.2,23.6},hi,"Decline",16.4)
end
local function hm(p,color,o)
bz(br(o))
local d=nil
pcall(function()
for g,h in ipairs(aS:GetChildren())do
local ai=h:IsA("ScreenGui")and h.Enabled and aI(h.Name,{"notif"})
and(h:FindFirstChild("Template",true)or h:FindFirstChildWhichIsA("TextLabel",true))
if ai and ai:IsA("TextLabel")and not d then
local O=dO(ai)
O.Name,O.Visible,O.Text=dw,true,p
O.TextColor3,O.TextTransparency=color,0
O.Parent=ai.Parent
task.wait()
if dE(O)then
d=O
else
O:Destroy()
end
end
end
end)
H["Hláška"]=d and"přímo ze hry"or"moje kopie"
if not d then
ae=aT.AbsoluteSize.Y/720
d=aD(aT,{0,0,0,0},p,bw,color,nil,2)
d.Font=Enum.Font.SourceSansBold
d.AnchorPoint=Vector2.new(0.5,0.5)
d.Position,d.Size=UDim2.fromScale(0.5,0.865),UDim2.new(0.9,0,0,38*ae)
end
local bb=d:FindFirstChildWhichIsA("UIScale")or N("UIScale",{Scale=1},d)
local bL=bb.Scale
bb.Scale=bL*0.7
bW(bb,0.2,{Scale=bL},Enum.EasingStyle.Back)
task.delay(4,function()
bW(d,0.35,{TextTransparency=1})
local ay=d:FindFirstChildWhichIsA("UIStroke")
if ay then
bW(ay,0.35,{Transparency=1})
end
task.wait(0.4)
d:Destroy()
end)
end
local dX,gU=nil,{}
dP=function(fM)
local trade=f.trade
f.trade=nil
if trade then
trade.ca=false
local root=trade.i.root
if trade.i.chat then
trade.i.chat:Destroy()
end
if fM then
root:Destroy()
else
gy(trade.i.window,"closing",function()
root:Destroy()
end)
end
end
if f.request then
f.request:Destroy()
f.request=nil
end
if dX then
local bi=dX
dX=nil
bW(bi,0.2,{Size=0})
task.delay(fM and 0 or 0.25,function()
bi:Destroy()
end)
end
for g,h in ipairs(gU)do
h.Enabled=true
end
gU={}
cn.Enabled=true
if fM then
aT:Destroy()
end
end
local function lF(aZ)
for g,A in ipairs(aZ.player and fO()or{})do
if jd(A,aZ.player)>0 then
local ek=0
for g,model in ipairs(A:GetChildren())do
ek=ek+(model:IsA("Model")and cl(model)and 1 or 0)
end
return ek,#fF(A)
end
end
return 6+aZ.UserId%13,21+aZ.UserId%8
end
local function jJ(partner,e)
local i,bO=nil,"vybrané ručně"
if not f.fL then
local Q,aX,lg=pcall(jg,partner)
i,bO,dx=Q and aX or nil,Q and lg or aX,0
if eq then
eq:Destroy()
eq=nil
end
end
H["Okno trade"]=i and"přímo ze hry"or"moje kopie, "..tostring(bO)
i=i or iz(partner)
local trade={ca=true,i=i,ready=false,em=os.clock()+5,ia=-math.huge}
f.trade=trade
local fresh=false
task.spawn(function()
pcall(jU)
fresh=true
end)
cn.Enabled=false
gy(i.window,"opening")
dX=N("BlurEffect",{Size=0},aB("Lighting"))
bW(dX,0.25,{Size=18})
local al=aS:FindFirstChild("LeftCenter")
if al and al:IsA("ScreenGui")and al.Enabled then
al.Enabled=false
insert(gU,al)
end
local cY,iX,cq,bV={},false,false,false
local given={}
local eu=i.window.AbsoluteSize
local function hB(c)
return c:IsA("GuiObject")and c.AbsoluteSize.X<eu.X*0.4 and c.AbsoluteSize.Y<eu.Y*0.2
end
local function iY(d)
local t=d
for g=1,4 do
if not t or not t:IsA("GuiObject")or not hB(t)then
break
elseif t.BackgroundTransparency<0.9 then
return t
end
for g,aV in ipairs(t.Parent:GetChildren())do
if hB(aV)and aV.BackgroundTransparency<0.9 and(au(aV)-au(d)).Magnitude<eu.Y*0.03 then
return aV
end
end
t=t.Parent
end
return d
end
local function cW(c,cx)
local bU=-1
local function kp()
if trade.ca and os.clock()-bU>0.3 then
bU=os.clock()
cx()
end
end
c.Activated:Connect(kp)
end
local function fQ(d,dD,cx)
local bh=iY(d)
local ci=N("TextButton",{Name="Tap",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=60},bh)
cW(ci,cx)
if dD and dD:IsA("GuiButton")and dD~=ci
and dD.AbsoluteSize.X<=bh.AbsoluteSize.X*1.15 and dD.AbsoluteSize.Y<=bh.AbsoluteSize.Y*1.3 then
cW(dD,cx)
end
return bh
end
local ek,dp=lF(partner)
local jX=iY(i.cK)
local hh=nil
local function lu(color)
if color~=hh then
hh,jX.BackgroundColor3=color,color
end
end
local function fH()
local eO=0
for g in pairs(cY)do
eO=eO+1
end
local dN=iX and 1 or 0
i.bE[1].Text=(#f.W-#f.bp-eO+dN).."/"..#f.W
i.bE[2].Text=(ek-dN+eO).."/"..dp
end
local function iZ(q)
task.spawn(function()
task.wait()
local iW=q:FindFirstChildWhichIsA("UIGridLayout")
local ce,t=1,q
while t and t:IsA("GuiObject")do
local bb=t:FindFirstChildWhichIsA("UIScale")
ce,t=ce*(bb and bb.Scale or 1),t.Parent
end
if iW and q.AutomaticCanvasSize==Enum.AutomaticSize.None then
q.CanvasSize=UDim2.fromOffset(0,iW.AbsoluteContentSize.Y/ce+6)
end
end)
end
local function hl(q)
for g,V in ipairs(q:GetChildren())do
if V:IsA("GuiObject")then
V:Destroy()
end
end
end
local function hM()
hl(i.aM[1])
for g,placed in ipairs(f.placed)do
if cq and given[placed]or not cq and not placed.G then
local ci,hK=i.card(i.aM[1],placed.e)
hK(not cq and cY[placed]==true)
cW(ci,function()
if cq or trade.ready then
return
end
cY[placed]=not cY[placed]or nil
hK(cY[placed]==true)
trade.ia,trade.em,trade.they=os.clock(),os.clock()+5,false
bz(br("click"))
fH()
end)
end
end
iZ(i.aM[1])
end
local function cancel()
dP()
hm("@"..LocalPlayer.Name.." canceled",k(230,14,30),"error")
end
fQ(i.kC or i.cancel,i.cancel,cancel)
if i.bG then
fQ(i.kl or i.bG,i.bG,cancel)
end
fQ(i.cK,i.ready,function()
if not trade.ready and os.clock()>trade.em then
trade.ready=true
if not cq then
given=table.clone(cY)
end
if not trade.they then
trade.em=os.clock()+5
end
bz(br("click"))
i.cg[1](cq and"Confirmed!"or"Ready!")
end
end)
local jp={}
for m,cr in ipairs(i.bl)do
jp[m]=kH(cr)
cr.Activated:Connect(function()
for aV,cb in ipairs(jp)do
cb(aV==m and eG or k(68,85,96))
end
i.aM[1].Visible=m==1
end)
end
for p,ci in pairs(i.dA)do
ci.Activated:Connect(function()
i.jc(p)
end)
end
i.cg[1](nil)
i.cg[2](nil)
hl(i.aM[2])
hM()
fH()
task.spawn(function()
while trade.ca and f.cE do
if LocalPlayer:GetAttribute("IsTrading")then
dP()
J("info","Přišel skutečný trade, falešný jsem zavřel.")
return
end
local dn=trade.em-os.clock()
local ll=dn>0 or trade.ready
lu(ll and lx or eG)
local im=cq and"ACCEPT"or"READY"
if i.cK.Text~=im then
i.cK.Text=im
end
local clock=bV and"Processing..."or"⏰"..string.gsub(string.format("%.1f",math.max(dn,0)),"%.0$","").."s Left"
if i.bN.Text~=clock then
i.bN.Text=clock
end
if i.bN.Visible~=(dn>0 or bV)then
i.bN.Visible=dn>0 or bV
end
task.wait()
end
end)
local function en(eC)
local kB=os.clock()+eC
while trade.ca and os.clock()<kB do
task.wait()
end
end
local function jD(p)
local shown,after=nil,1.5+math.random()
trade.they=false
while trade.ca and not(trade.they and trade.ready)do
if not trade.they and os.clock()>=trade.em+after then
trade.they=true
if not trade.ready then
trade.em=os.clock()+5
end
end
if trade.they~=shown then
shown=trade.they
i.cg[2](shown and p or nil)
end
task.wait()
end
end
if e then
en(1.2)
if trade.ca then
i.card(i.aM[2],e)
iZ(i.aM[2])
iX,trade.em=true,os.clock()+5
fH()
end
end
en(2.5)
jD("Ready!")
if not trade.ca then
return
end
en(0.25)
if not trade.ca then
return
end
if next(cY)then
given=table.clone(cY)
end
cq,trade.ready,trade.em=true,false,os.clock()+5
i.cg[1](nil)
i.cg[2](nil)
for g,cr in ipairs(i.bl)do
local fp=cr.Parent
local holds=i.aM[1]:IsDescendantOf(cr)or i.aM[1]:IsDescendantOf(fp)or i.ready:IsDescendantOf(fp)
if not holds and fp:IsA("GuiObject")and fp.AbsoluteSize.X<=cr.AbsoluteSize.X*1.2 then
fp.Visible=false
end
cr.Visible=holds
end
dH(i.aM[1])
i.aM[1].CanvasPosition=Vector2.zero
hM()
task.spawn(function()
task.wait(0.4)
local shown,count=false,0
for g,V in ipairs(i.aM[1]:GetChildren())do
if V:IsA("GuiObject")then
count=count+1
shown=shown or dE(V)
end
end
if count>0 and not shown and trade.ca then
local other,window=i.aM[2],i.window
local O=other:Clone()
hl(O)
O.AnchorPoint=Vector2.zero
O.Position=UDim2.fromOffset(2*window.AbsolutePosition.X+window.AbsoluteSize.X-other.AbsolutePosition.X-other.AbsoluteSize.X-other.Parent.AbsolutePosition.X,other.AbsolutePosition.Y-other.Parent.AbsolutePosition.Y)
O.Visible,O.Parent=true,other.Parent
i.aM[1]=O
hM()
end
H["Trade fáze 2"]=string.format("dáváš %d, vidět %s",count,shown and"ano"or"ne, kreslím znovu")
end)
en(1.5)
jD("Confirmed!")
bV=true
en(1.6)
if not trade.ca then
return
end
dP()
while f.bV do
task.wait()
end
df(function()
local gone=0
for placed in pairs(given)do
local m=table.find(f.placed,placed)
if not m then
for g,aV in ipairs(f.placed)do
if aV.e==placed.e and not given[aV]then
placed=aV
break
end
end
end
pcall(eK,placed)
pcall(function()
placed.model:Destroy()
end)
gone=gone+1
end
H["Trade odebráno"]=gone
local kB=os.clock()+10
while not fresh and os.clock()<kB do
task.wait()
end
cw()
local aE=e and(f.bp[1]and hr(e,f.bp[1],true)or not f.bp[1]and"V základně není volné místo.")
cw()
if aE then
J("warn",aE)
end
end)
ev()
hm("Trade with @"..partner.Name.." completed! 🎉",k(128,250,108),"success")
end
local iM
do
local lD={lN=true,player=true,lL=true,name=true,lK=true,displayname=true,template=true}
local function hw(name,id)
local player=cP:FindFirstChild(name)
if player and player:IsA("Player")then
return{Name=name,UserId=player.UserId,player=player}
end
local Q,bf=pcall(function()
return id or cP:GetUserIdFromNameAsync(name)
end)
return Q and tonumber(bf)and{Name=name,UserId=tonumber(bf)}or nil
end
iM=function()
local here=ft()
local near=aq(cP:GetPlayers(),function(player)
if player==LocalPlayer then
return nil
end
local g,root=fh(player)
return here and root and-(root.Position-here).Magnitude or-1e6
end)
if near then
return hw(near.Name)
end
local gY={}
for g,d in ipairs(f.dU and f.dU.Parent and ak(f.dU,"^@.+offer$")or{})do
local name=string.match(U(d.Text),"^@([%w_]+)%s?'s")
if name and name~=LocalPlayer.Name and not lD[string.lower(name)]then
insert(gY,name)
end
end
insert(gY,v.trade.partner)
for g,name in ipairs(gY)do
local aZ=hw(name,name==v.trade.partner and v.trade.partnerId or nil)
if aZ then
return aZ
end
end
local cL={}
for g,player in ipairs(cP:GetPlayers())do
if player~=LocalPlayer then
insert(cL,player)
end
end
if#cL>0 then
return hw(cL[math.random(#cL)].Name)
end
for g=1,10 do
local id=math.floor(1e9+math.random()*5e9)
local Q,name=pcall(function()
return cP:GetNameFromUserIdAsync(id)
end)
if Q and type(name)=="string"then
return{Name=name,UserId=id}
end
end
return nil
end
end
ht=function()
if f.trade or f.request then
J("warn","Trade už běží.")
return
elseif LocalPlayer:GetAttribute("IsTrading")then
J("warn","Máš otevřený skutečný trade, nejdřív ho dokonči.")
return
end
J("work","Připravuju žádost…")
local partner,e=iM(),f.fs
if not partner then
J("bad","Nepodařilo se vybrat hráče. Zkus to ještě jednou.")
return
end
cw()
if e and not fY(e,10)then
J("bad",jm(e))
return
end
e=f.mk(e)
local p="@"..partner.Name.." wants to trade with you"
local Q,card,dv,dC=pcall(jO,p)
local hD=Q and card and dv and dC
H["Žádost"]=hD and"přímo ze hry"or"moje kopie"
if not hD then
if Q and card then
card:Destroy()
end
card,dv,dC=kF(p)
end
f.request=card
bz(br("request"))
J("good","Žádost od @"..partner.Name.." je vpravo dole.")
local function fA(lG)
if f.request~=card then
return
end
f.request=nil
local bb=card:FindFirstChildWhichIsA("UIScale")or N("UIScale",{},card)
bW(bb,0.15,{Scale=0.01})
task.delay(0.16,function()
card:Destroy()
end)
bz(br("click"))
if lG then
task.spawn(function()
local de,aE=xpcall(jJ,function(cO)
return tostring(cO).."\n"..debug.traceback()
end,partner,e)
if not de then
H["Chyba trade"]=aE
dP()
J("bad","Trade se nepovedl. Pošli mi zprávu z 📋.")
end
end)
end
end
dv.Activated:Connect(function()
fA(true)
end)
dC.Activated:Connect(function()
fA(false)
end)
task.delay(30,fA,false)
end
do
local function ks(h)
for g,i in ipairs(B(h))do
local camera=i:IsA("ViewportFrame")and i.CurrentCamera
local model=camera and hI(i)
local e,card=nil,i.Parent
for g=1,model and bt(model)and 3 or 0 do
for g,d in ipairs(B(card))do
e=e or d:IsA("TextLabel")and f.bM[am(U(d.Text))]or nil
end
if e or not card.Parent:IsA("GuiObject")then
break
end
card=card.Parent
end
if e and card.AbsoluteSize.Y>1 then
local aC,l,size=model:GetPivot(),model:GetBoundingBox()
local longest,iB=math.max(size.X,size.Y,size.Z),camera.CFrame.Position-l.Position
local toward=aC:VectorToObjectSpace(iB.Unit)
cC(e).portrait={camera=gt(aC:ToObjectSpace(camera.CFrame)),fov=camera.FieldOfView,longest=longest}
v.trade.card={
fov=camera.FieldOfView,
toward={toward.X,toward.Y,toward.Z},
share=longest/(2*iB.Magnitude*math.tan(math.rad(camera.FieldOfView/2)))*i.AbsoluteSize.Y/card.AbsoluteSize.Y,
}
end
end
end
local function jE()
local h,fI=gm()
if not h then
return
end
ks(h)
local id=tostring(LocalPlayer.UserId)
for g,c in ipairs(B(h))do
if c:IsA("ImageLabel")and find(c.Image,id,1,true)and find(string.lower(c.Image),"avatar")then
v.trade.avatar=string.gsub(c.Image,id,"{id}")
end
end
for g,d in ipairs(ak(h,"^@.+offer$"))do
local name=string.match(U(d.Text),"^@([%w_]+)%s?'s")
local player=name and cP:FindFirstChild(name)
if player and player~=LocalPlayer then
v.trade.partner,v.trade.partnerId=name,player.UserId
end
end
local z,gG=hv(h,fI),{}
for g,c in ipairs(z and B(z)or{})do
local d=c:IsA("GuiButton")and c.Visible and(c:IsA("TextButton")and c.Text~=""and c or c:FindFirstChildWhichIsA("TextLabel",true))
if d and U(d.Text)~="Template"and#U(d.Text)>2 then
insert(gG,U(d.Text))
end
end
v.trade.quick=#gG>3 and gG or v.trade.quick
end
local ct,aF,cu,cV=nil,{},false,nil
local function hR(name,gw)
local size,bq,go=aT.AbsoluteSize,{},false
for g,ai in ipairs(aF)do
local l={ai[1],(ai[2]-gw[2])/size.X,(ai[3]-gw[3])/size.Y,ai[4]/math.max(gw[4],1)}
go=go or math.abs(l[2])>0.01 or math.abs(l[3])>0.01 or math.abs(l[4]-1)>0.03
if go then
insert(bq,l)
end
end
for g,l in ipairs(bq)do
l[1]=l[1]-(name=="opening"and aF[1][1]or bq[1][1])
end
v.trade[name]=#bq>2 and bq or{{0,0,0,1}}
end
ba(dR.RenderStepped:Connect(function()
if bs or not ct or not ct.Parent then
return
end
local cS,bR=os.clock(),dE(ct)
if bR then
local window=iO(ct)
local aa=au(window)
aF=cu and aF or{}
cV=not cu and cS or cV
insert(aF,{cS,aa.X,aa.Y,window.AbsoluteSize.Y})
if cV and cS-cV>0.8 then
hR("opening",aF[#aF])
cV=nil
elseif not cV and#aF>40 then
table.remove(aF,1)
end
elseif cu and not cV and#aF>5 then
hR("closing",aF[1])
end
cu=bR
end))
task.spawn(function()
while f.cE do
if LocalPlayer:GetAttribute("IsTrading")then
pcall(jE)
end
if not bs and(not ct or not ct.Parent)then
local Q,g,d=pcall(gm)
ct=Q and d or nil
end
task.wait(bs and 3 or ct and 1 or 20)
end
end)
end
for g,name in ipairs({"TradePrompts","Notification","TopNotification"})do
local gui=aS:FindFirstChild(name)
if gui then
ba(gui.DescendantAdded:Connect(function(c)
if not c:IsA("TextLabel")then
return
end
task.wait(0.1)
local p=U(c.Text)
if c.Name==dw or c:FindFirstAncestor(dw)then
return
elseif find(p,"wants to trade with you",1,true)then
local card=iw(c)
if card then
f.gB={card=dO(card),cI=card.Parent}
end
cJ("request")
elseif find(p,"^Trade with @")then
local name=string.match(p,"^Trade with @([%w_]+)")
if name~=v.trade.partner then
v.trade.partner,v.trade.partnerId=name,nil
end
cJ("success")
pcall(f.seal)
elseif find(p,"^@%S+ canceled$")then
cJ("error")
end
end))
end
end
end
f.log("okno hotové")
task.wait(1)
kS()
f.log("trade hotový")
task.wait(0.5)
local function hJ()
cw()
task.wait(0.3)
jU()
cw()
end
local function jI()
if f.before then
J("warn","Minule to skončilo u: "..f.before)
task.wait(3)
end
f.go("seznam",10)
kP()
f.go("okno se seznamem",25)
fd()
f.go("zvuky",40)
iq()
f.go("základna",55)
cw()
f.go("místa a nápisy",70)
jU()
cw()
f.go("nastavení",90)
ev()
local n=0
for g,box in ipairs({dc("Models","Animals")or bC,dc("Controllers","AssetStreamController","AssetCache")or bC})do
n=n+#box:GetChildren()
end
H["Modely"]="ve složkách hry "..n
f.log("načteno, v klidu")
if#f.bX==0 then
J("bad","Seznam Brainrotů se nenačetl. Pošli mi zprávu z 📋.")
elseif not f.A then
J("warn","Hotovo, ale základnu nevidím. Postav se do ní a dej SPAWN.")
else
if n>300 then
f.shelves["-"]=true
J("good","Hotovo. Vyber Brainrota a dej SPAWN.")
else
J("good","Hotovo. Teď jednou otevři Index, načtu si z něj všechny modely.")
end
end
f.calm=true
end
local function lw()
local e=f.fB
if not e then
J("warn","Nejdřív ťukni na Brainrota v seznamu.")
return
end
if os.clock()-f.D.iu>40 or#f.D.aW==0 then
J("work","Dívám se, jak vypadají skuteční…")
hJ()
end
if not f.A then
J("bad","Základnu nevidím. Postav se do ní a zkus to znovu.")
return
elseif#f.W==0 then
J("bad","V základně nevidím žádná místa.")
return
elseif#f.bp==0 then
J("warn","Základna je plná, žádné volné místo.")
return
end
if not(e.model and e.w=="getModel")then
J("work","Beru model ze hry…")
end
if not fY(e,10)then
J("bad",jm(e))
return
end
e,f.bare=f.mk(e),nil
if e.traits and#e.traits>0 then
J("work","Přidávám traity ze hry…")
for g,name in ipairs(e.traits)do
local stop=os.clock()+4
while f.pics[name]=="…"and os.clock()<stop do
task.wait(0.1)
end
end
end
f.log("SPAWN "..e.name)
local aE=hr(e,f.bp[1])
f.log("SPAWN hotový, v klidu")
cw()
if aE then
J("bad",aE)
elseif f.bare then
J("warn","Vzhled traitu "..f.bare.." jsem ve hře nenašel, ikona a peníze sedí. Pošli mi zprávu z 📋.")
else
J("good",(e.mutation and f.M[e.mutation].show.." "or"")..e.name.." stojí v základně.")
end
end
local function kE()
local cG={
"Brainrot Spawner v28",
"Exekutor: "..ih..(bs and" (úsporný režim)"or""),
"Place "..game.PlaceId.." verze "..game.PlaceVersion,
string.format("Brainrotů %d, míst %d, volných %d",#f.bX,#f.W,#f.bp),
"Základna: "..(f.A and f.A:GetFullName()or"-").." ("..f.gk..")",
string.format("Ve světě: živých %d, nápisů %d, Collect %d, promptů %d",#f.D.r,#f.D.aW,#f.D.money,#f.D.cy),
}
for name,kG in pairs(H)do
insert(cG,name..": "..tostring(kG))
end
local function keys(name,T)
local q={}
for ab,S in pairs(type(T)=="table"and T or{})do
insert(q,tostring(ab).."="..(type(S)=="table"and"{}"or type(S)=="function"and"fn"or tostring(S)))
end
insert(cG,name..": "..string.sub(table.concat(q,", "),1,900))
end
keys("Shared.Animals",f.AS)
keys("BrainrotAssets",bg)
for g,ai in ipairs({{"Mutations","Rainbow"},{"Mutations","YinYang"},{"Traits","Fire"},{"Traits","Taco"}})do
keys(ai[1].." "..ai[2],(gQ("Datas",ai[1])or{})[ai[2]])
end
for o in pairs(fw)do
local T,cs=br(o)
insert(cG,"Zvuk "..o..": "..(T and T.id or"-").." ("..cs..")")
end
local function cT(kt,root,ka,eu)
insert(cG,"== "..kt..": "..(root and root:GetFullName()or"nenalezeno"))
local count=0
local function hz(c,gd)
for g,V in pairs(c:GetChildren())do
count+=1
if count>(eu or 60)then
return
end
insert(cG,string.rep(" ",gd)..V.Name.." ["..V.ClassName.."]"..(V:IsA("TextLabel")and" "..V.Text or""))
if gd<ka then
hz(V,gd+1)
end
end
end
if root then
hz(root,1)
end
end
for g,name in ipairs({"trade","detail","heard","sounds"})do
insert(cG,"Zápisník "..name..": "..string.sub(aB("HttpService"):JSONEncode(v[name]),1,1500))
end
cT("Nápis",f.D.aW[1]and f.D.aW[1].s,4)
cT("Collect",f.D.money[1]and f.D.money[1].s,3)
for g,j in pairs(f.D.cy)do
if j.slot.A==f.A and#cG<260 then
insert(cG,"Prompt: "..j.u.ObjectText.." | "..j.u.ActionText.." | "..aB("HttpService"):JSONEncode(j.u:GetAttributes()))
end
end
cT("Podium",f.W[1]and f.W[1].aA,3)
for g,r in ipairs(f.D.r)do
local c=aq(r.model:GetChildren(),function(c)
return string.sub(c.Name,1,7)=="_Trait."and 1 or nil
end)
if c then
cT("Skutečný trait",c,4)
break
end
end
for g,box in ipairs(f.boxes())do
cT("Složka traitů",box,2,40)
end
cT("Okno trade",f.dU,8,220)
cT("Žádost",f.gB and f.gB.card,4)
cT("PlayerGui",aS,1,90)
for g,name in pairs({"Sounds","Animations","Shared","Models","MutationSurfaces"})do
cT(name,dc(name),1)
end
return table.concat(cG,"\n")
end
local function jB()
if not f.cE then
return
end
dP(true)
hx()
ev()
f.cE=false
f.log("zavřeno, v klidu")
dR:UnbindFromRenderStep(hQ)
for g,dh in pairs(hg)do
dh:Disconnect()
end
cn:Destroy()
bC:Destroy()
eE.BrainrotSpawnerCleanup=nil
end
eE.BrainrotSpawnerCleanup=jB
eP(1,"✕",k(214,52,70),jB)
eP(2,"–",k(92,74,150),function()
gb(false)
end)
eP(3,"📋",k(92,74,150),function()
local kk,bm=pcall(kE)
bm=kk and bm or"Zpráva se nepovedla: "..tostring(bm)
pcall(function()
writefile("BrainrotSpawner_zprava.txt",bm)
end)
local hy=type(setclipboard)=="function"and pcall(setclipboard,bm)
J(hy and"good"or"info",hy and"Zpráva je zkopírovaná, vlož ji do chatu."or"Zpráva je v souboru BrainrotSpawner_zprava.txt.")
end)
local fK=bo(z,{7,173,138,26},af,9,function()
if f.bV then
J("work","Ještě chvilku…")
end
df(f.bK and ht or lw)
end)
f.fit(fK,0,1,1)
local ky=fi(fK,af,af)
ar(fK,aj,1.8)
local hd=f.fit(bI(fK,{0,0,138,26},"",15,iA),0,1)
ar(hd,aj,1.8)
local gV=bo(z,{149,173,28,26},af,9,function()
if f.bK then
f.fL=not f.fL
J("info",f.fL and"Okno trade teď kreslím sám podle videí."or"Okno trade teď beru přímo ze hry.")
return
end
df(function()
J("info","Uklizeno: "..hx())
cw()
end)
end)
f.fit(gV,1,0,1)
fi(gV,k(255,112,120),k(200,36,58))
ar(gV,aj,1.8)
local kc=bI(gV,{0,0,28,26},"",13,bQ)
local bl={}
local function jw(bK)
f.bK=bK
hd.Text=bK and"LAUNCH"or"SPAWN"
ky.Color=bK and ColorSequence.new(k(196,150,255),k(112,62,226))or ColorSequence.new(k(186,255,84),k(58,196,38))
kc.Text=bK and"🪟"or"🧹"
for m,cr in ipairs(bl)do
cr.BackgroundColor3=(m==2)==bK and k(116,86,200)or k(34,25,62)
end
dl()
end
for m,name in ipairs({"SPAWN","FAKE TRADE"})do
bl[m]=bo(z,{7+(m-1)*86,27,84,18},af,6,function()
jw(m==2)
if m==2 then
J("info","Vyber, co ti druhý dá (nemusíš nic), a dej LAUNCH.")
end
end)
f.fit(bl[m],(m-1)*0.5,0.5)
ar(bl[m],aj,1.2,0.3)
ar(f.fit(bI(bl[m],{0,0,84,18},name,9,bQ),0,0.5),aj,1,0.4)
end
jw(false)
df(jI)
task.spawn(function()
while f.cE do
task.wait(2)
if f.calm and not f.bV and not f.jt and not f.trade and not f.request then
f.jt=true
pcall(function()
local q=f.shelf()
local i=q and q:FindFirstChildWhichIsA("ViewportFrame",true)
local model=i and hI(i)
local tab=model and f.mutOf(model)or"-"
if tab~=f.tab then
f.tab,f.y=tab,0
end
if q and not f.shelves[tab]then
f.read(q,tab)
end
end)
f.jt=false
end
end
end)
task.spawn(function()
local da=0
while f.cE do
task.wait(0.2)
da+=1
local Q,aE=pcall(kz,da)
if not Q and not H["Chyba smyčky"]then
H["Chyba smyčky"]=tostring(aE)
warn("[BrainrotSpawner] "..tostring(aE))
end
end
end)
end
local Q,aE=xpcall(li,function(cO)
return tostring(cO).."\n"..debug.traceback()
end)
if Q then
dJ:Destroy()
else
warn("[BrainrotSpawner] "..aE)
bk.Size,bk.TextSize=UDim2.fromOffset(420,130),11
bk.Text="Chyba, vyfoť ji a pošli: "..string.sub(aE,1,420)
end
end
local DELTA=[====[
local function eT(h)
for g,cI in ipairs({
function()
return gethui()
end,
function()
return game:GetService("CoreGui")
end,
function()
return game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end,
})do
if pcall(function()
h.Parent=cI()
end)and h.Parent then
return
end
end
end
local dJ=Instance.new("ScreenGui")
dJ.Name,dJ.DisplayOrder,dJ.ResetOnSpawn="BrainrotSpawnerNotice",1000,false
local bk=Instance.new("TextLabel")
bk.AnchorPoint,bk.Position=Vector2.new(0.5,0),UDim2.new(0.5,0,0,10)
bk.Size,bk.TextWrapped=UDim2.fromOffset(320,40),true
bk.BackgroundColor3,bk.TextColor3=Color3.fromRGB(24,16,44),Color3.new(1,1,1)
bk.Font,bk.TextSize,bk.Text=Enum.Font.GothamBold,12,"Brainrot Spawner se spouští…"
bk.Parent=dJ
eT(dJ)
local function li()
if not game:IsLoaded()then
game.Loaded:Wait()
end
local function aB(name)
return game:GetService(name)
end
local cP,fJ,by=aB("Players"),aB("ReplicatedStorage"),aB("Workspace")
local dR,gM,hN=aB("RunService"),aB("SoundService"),aB("ProximityPromptService")
local LocalPlayer=cP.LocalPlayer
local aS=LocalPlayer:WaitForChild("PlayerGui")
local k,aQ,insert,find=Color3.fromRGB,Vector3.new,table.insert,string.find
local af,aj=Color3.new(1,1,1),Color3.new()
local eE=type(getgenv)=="function"and getgenv()or _G
if type(eE.BrainrotSpawnerCleanup)=="function"then
pcall(eE.BrainrotSpawnerCleanup)
end
local hg={}
local function ba(dh)
insert(hg,dh)
end
local f={
cE=true,
bV=false,
bX={},
bM={},
fB=nil,
A=nil,
gk="nenalezena",
W={},
bp={},
placed={},
D={r={},aW={},money={},cy={},W={},iu=-math.huge},
H={},
}
local H=f.H
local bC=Instance.new("Folder")
bC.Name="BrainrotSpawnerVisuals"
bC.Parent=by
local er={
{d="OG",color=k(255,215,0),eA=aj},
{d="Secret",color=af,eA=aj,ar=af},
{d="Brainrot God",color=k(255,80,80),la=true},
{d="Mythic",color=k(255,80,80)},
{d="Legendary",color=k(255,234,0)},
{d="Epic",color=k(170,0,255)},
{d="Rare",color=k(0,175,255)},
{d="Common",color=k(8,190,66)},
}
local iy={d="Jiné",color=k(160,165,190)}
local kT={
["à"]="a",["á"]="a",["è"]="e",["é"]="e",["ì"]="i",["í"]="i",
["ò"]="o",["ó"]="o",["ù"]="u",["ú"]="u",["ñ"]="n",
}
local function am(p)
local kv=string.gsub(string.lower(tostring(p)),"[\194-\244][\128-\191]*",kT)
return(string.gsub(kv,"[^%w]",""))
end
local function U(p)
return(string.match(string.gsub(tostring(p),"<[^>]->",""),"^%s*(.-)%s*$"))
end
local function aI(p,aD)
local lt=string.lower(p)
for g,kX in ipairs(aD)do
if find(lt,kX,1,true)then
return true
end
end
return false
end
local ih=type(identifyexecutor)=="function"and tostring(identifyexecutor())or"?"
local bs=aI(ih,{"xeno"})
local iQ="%$[%d%.,]+%a*"
local gp={"K","M","B","T","Qa","Qi"}
local function hX(S)
if type(S)=="number"then
return S>=0 and S<math.huge and S or nil
end
local jY,kN=string.match(tostring(S),"([%d%.]+)%s*(%a*)")
local number=tonumber(jY)
if not number then
return nil
end
for m,name in ipairs(gp)do
if string.lower(kN)==string.lower(name)then
return number*1000^m
end
end
return number
end
local function dM(S)
if not S then
return"?"
end
local eD=0
while S>=1000 and eD<#gp do
S=S/1000
eD=eD+1
end
if eD==0 then
return tostring(math.floor(S))
end
return string.gsub(string.format("%.1f",math.floor(S*10+1e-6)/10),"%.0$","")..gp[eD]
end
local gP=0
local function cA()
gP=gP+1
if gP%1500==0 then
task.wait()
end
end
local function iK(eC,cx)
local bY,aX=false,nil
task.spawn(function()
local Q,S=pcall(cx)
aX,bY=Q and S or nil,true
end)
local fN=os.clock()+eC
while not bY and os.clock()<fN do
task.wait()
end
return aX
end
local function aq(dg,lh)
local K,cF=nil,-math.huge
for g,j in ipairs(dg)do
local score=lh(j)
if score and score>cF then
K,cF=j,score
end
end
return K
end
local function B(root)
return root:GetDescendants()
end
local function gH(name,size)
local part=Instance.new("Part")
part.Name,part.Size,part.Transparency,part.Anchored=name,size,1,true
part.CanCollide,part.CanTouch,part.CanQuery,part.CastShadow=false,false,false,false
return part
end
local function gF(aN)
local aO={}
for m,color in ipairs(aN)do
insert(aO,ColorSequenceKeypoint.new((m-1)/(#aN-1),color))
end
return ColorSequence.new(aO)
end
local function gt(l)
return{l:GetComponents()}
end
local function fl(cM)
return type(cM)=="table"and#cM==12 and CFrame.new(table.unpack(cM))or nil
end
local gL="BrainrotSpawner_v10.json"
local v={species={},carry={},sounds={},window={},trade={},detail={},heard={},rules={}}
pcall(function()
local bi=not isfile(gL)
local jr=bi and"BrainrotSpawner_v9.json"or gL
if isfile(jr)then
local jn=aB("HttpService"):JSONDecode(readfile(jr))
for name in pairs(v)do
if type(jn[name])=="table"then
v[name]=jn[name]
end
end
if bi then
for g,L in pairs(v.species)do
L.animation,L.sizes=nil,nil
end
v.rules.stand=nil
end
end
end)
local function ev()
pcall(function()
writefile(gL,aB("HttpService"):JSONEncode(v))
end)
end
local function cC(e)
v.species[e.ab]=v.species[e.ab]or{}
return v.species[e.ab]
end
local function dc(...)
local c=fJ
for g,name in ipairs({...})do
c=c and c:FindFirstChild(name)
end
return c
end
local function gQ(...)
local gD=dc(...)
return gD and iK(4,function()
local Q,aX=pcall(require,gD)
if not(Q and type(aX)=="table")and type(setthreadidentity)=="function"then
local dQ=type(getthreadidentity)=="function"and getthreadidentity()or 8
setthreadidentity(2)
Q,aX=pcall(require,gD)
setthreadidentity(dQ)
end
return Q and type(aX)=="table"and aX or nil
end)
end
local function hU(name)
for m,rarity in ipairs(er)do
if am(rarity.d)==am(name or"")then
return rarity,m
end
end
return iy,#er+1
end
local lE=[==[#OG
Skibidi Toilet;John Pork;Headless Horseman;Meowl;Strawberry Elephant;Spyder Elephant
500M 550M 650M 700M 750M 1B
500B 500B 650B 650B 750B 1T
#Secret
Gold Egg;Gold Elf;Wheelchair Granny;Coffin Tung Tung Tung Sahur;Jackorilla;Bisonte Giuppitere;Karkerkar Kurkur;La Vacca Saturno Saturnita;Los Matteos;Sammyni Spyderini;Trenostruzzo Turbo 4000;Chimpanzini Spiderini;Torrtuginni Dragonfrutini;Dul Dul Dul;Blackhole Goat;Chachechi;Agarrini la Palini;Los Spyderinis;Extinct Tralalero;La Cucaracha;Los Tortus;Los Tralaleritos;Zombie Tralala;Vulturino Skeletono;Boatito Auratito;Guerriro Digitale;Yess my Examen;La Karkerkar Combinasion;La Vacca Prese Presente;Reindeer Tralala;Extinct Matteo;Las Tralaleritas;Rocco Disco;Pumpkini Spyderini;Frankentteo;Job Job Job Sahur;Los Trios;Karker Sahur;Las Vaquitas Saturnitas;Los Karkeritos;Santteo;Fishboard;Buntteo;La Vacca Jacko Linterino;Triplito Tralaleritos;Paradiso Axolottino;Trickolino;GOAT;Honey Honey Narwhal;Giftini Spyderini;Bombardiro Vaccariro;Graipuss Medussi;Love Love Love Sahur;Perrito Burrito;La Vacca Lepre Lepreino;1x1x1x1;Los Treaters;Easter Easter Easter Sahur;Hippo Golazo;Los Cucarachas;Craburger;Please my Present;Cuadramat and Pakrahmatmamat;Gelato Lumacho;Torrtuginni Festivini;Berryno;Bunnyman;Los Jobcitos;Nooo My Hotspot;Tung Tung Tung Sahur;Grim Cheese;Ski Ski Skunki;Capibaro Celestino;Co Co Co Sahur;Pelican Pachetto;Agarrini la Coalini;La Sahur Combinasion;List List List Sahur;Telemorte;Yess my Resume;Bunny Bunny Bunny Sahur;To to to Sahur;Toro Españolo;Glaciator;Los Sigmas;Pin Pin Pengu;Gelatina Volatina;Jack and Karen;Keyman;25;Pirulitoita Bicicleteira;Pot Hotspot;Bling Luming;Rexino Ramino;Santa Hotspot;Skooter Skelly;Ref Ref Ref Sahur;Buho de Volto;Horegini Boom;Naughty Naughty;Pot Pumpkin;Quesadilla Crocodila;Rockarino Rockara;Rocketini Frostini;Bunito Bunito Spinito;Cupid Cupid Sahur;Los Cornis;Rosatops Triceratino;Snowfanto Elefanto;Ho Ho Ho Sahur;Mi Gatito;Octoball;Brunito Marsito;Chicleteira Bicicleteira;Cupid Hotspot;Eid Eid Eid Sahur;Quesadillo Vampiro;Marino Submarino;Rock and Kevin;Santalucci Natalucci;4th Bros;Flancito;Luck Luck Luck Sahur;Burrito Bandito;Chicleteirina Bicicleteirina;Chill Puppy;Granny;Aquarino;Los Bunitos;Los Quesadillas;Zombie Bowl;Arcadopus;Gub;Noo my Candy;Tris di Dolcini;Chicken Zombie;Los Nooo My Hotspotsitos;Serafinna Medusella;Var Var Var;Ski Ski Tree;Flipa Sandala;Noo my Present;Rang Ring Bus;Ombrello Topolino;Strawberrita;Los Mi Gatitos;Syrup Samurai;Burrito Bat;Los Chicleteiras;Noo my Eggs;Fangaro Lupino;Zebrino Pianino;Timmy Bros;Sir Mangus;67;Donkeyturbo Express;John Doe;Los Keymen;Gingee and Tree;Sushi Inu;Bananito Skelito;Los Burritos;Los Mobilis;La Grande Combinasion;Conetto Morsetto;Los 25;Futbolini Skatini;Noobini Bros;Dino Gingerino;Tacorillo Crocodillo;Mariachi Corazoni;Pogo Pogo Penguin;Noo my Heart;Spooky Kart;Swag Soda;Bacuru and Egguru;Los 67;Noo my Gold;Chimnino;Gattino Hydrantino;Money Money Cat;Bananito;Chicleteira Noelteira;Los Combinasionas;Nuclearo Dinossauro;Coco and Mallo;Baskito;Chicleteira Surfeiteira;Los Sweethearts;Motorino Bumbino;Tacorita Bicicleta;Camera Ramena;Spinny Hammy;Santa Jockey;Chicleteira Cupideira;DJ Panda;Las Sis;Deputy Leopard;Girafini Raftini;Los Candies;Snailo Clovero;Los Planitos;Chicleteira Champeona;Peschito Machito;Cigno Fulgoro;Frullato Framingo;Los Hotspotsitos;Los Jolly Combinasionas;Los Spooky Combinasionas;Mieteteira Bicicleteira;Churrito Bunnito;Money Money Puggy;Qamar Camelamp;Capitano Gullini;Bat-in-the-Box;Celularcini Viciosini;Los Fruits;Balloon Baboon;La Extinct Grande;Los Bros;Elf-in-the-Box;Fang Fang Draculang;La Spooky Grande;Chillin Chili;Chipso and Queso;Money Money Reindeer;Tuff Toucan;Tacoturbo Tacorito;Oni Oni Panda;Ranito Pepito;Gobblino Uniciclino;Globa Steppa;Noodle Noodle Poodle;Tralaledon;Los Mariachis;Sand Sand Sand;W or L;Esok Sekolah;La Jolly Grande;Los Cupids;Puffino Builderino;Pum Pum Pum;Los Primos;Tang Tang Krampulang;Eviledon;Bufalino Boomberino;Honey Honey Bear;Los Tacoritas;Esok Goala;Fragola La La La;Lovin Rose;Noo my Examen;Noo my Resume;Abyssaloco;Coco and Mango;Tang Tang Keletang;Dug dug dug;Ketupat Kepat;La Taco Combinasion;Boo Boo Rocket;Tictac Sahur;La Lucky Grande;La Romantic Grande;Los Puggies;Orcaledon;Swaggy Bros;Jacko Jakat;Tosto Dino;Gym Bros;Ketchuru and Musturu;Los Tangcitos;Rico Dinero;Gold Gold Gold;Jolly Jolly Sahur;Lavadorito Spinito;Orbi Mochi;Globatron;Money Money Bros;Chicli Chicla;Nachorilla;Scorpino Coasterino;Garama and Madundung;La Anniversary Grande;Nacho Spyder;Rosetti Tualetti;Pretzo Robo;Renito Cabinito;Caylusaurus;Hopilikalika Hopilikalako;La Easter Grande;Steakini Fattini;Cloverat Clapat;La Summer Grande;Los Tictacs;Spaghetti Tualetti;Spinny Bros;Grabatron;Pop Pop Petalini;Spooky Spooky Sahur;Tang Bros;Quackini Snackini;Queen Bee;Ventoliero Pavonero;Guest 666;Festive 67;Panda Popanda;Gorillo Subwoofero;Examen Bros;Los Spaghettis;Rubrikiko;Sammyni Fattini;Candini Fluffini;Capitano Americano;Rubiko and Kubiko;Ginger Gerat;Los Chillis;Los Hackers;La Ginger Sekolah;X-Mas Spirit;Bird Bros;Cangurato Gelato;Cobra Gelato;Boppin Bunny;Spooky and Pumpky;Lavamanta;Nacho Bros;Tirilikalika Tirilikalako;Gold and Diamond;S'more Serat;Scorpi Inferni;Sammyni Truckini;Yetimatic;Duggy Bros;La Food Combinasion;Flying Dutchman;Tic Bros;La Fuse Machine;La Secret Combinasion;Los Admins;Sammyni Spookyni;Cash or Card;Fragrama and Chocrama;La Casa Boo;Bearito Cabinito;Papafrito;Spooketti Tualetti;Los Sekolahs;Sammyni Cakini;Scorpi Bros;Foxini Lanternini;Popcuru and Fizzuru;Fishino Clownino;Lionello Casarello;Rudo Frigo;Ball Bros;Pancake and Syrup;Reinito Sleighito;Jolletti Tualetti;Fortunu and Cashuru;Los Amigos;Pizza and Ranch;Burguro And Fryuro;Scarino Crowino;Cooki and Milki;Ketupat Bros;Machine Bros;Antonio;Los Secret Combinasionas;Skelly and Coffy;Capitano Moby;La Breakfast Combinasion;Rosey and Teddy;Bunny and Eggy;Bumbatron;Celestial Pegasus;Cerberus;Jelly Moby;Venuspino;Puppetmaster;Sammyni Bros;Medusini and Demonini;Cola Cat;Elefanto Frigo;Hydra Bunny;Kalika Bros;Jolly Moby;Digi Narwhal;Kraken;La Supreme Combinasion;Cabin Bros;Arcadragon;Festivora;Orchidox;Hydra Serpent;Love Love Bear;Moby Bros;Scary Bros;Kitsune;Arca Bros;Draculino;Dragon Cannelloni;Signore Carapace;Hydra Dragon Cannelloni;Polaroidini;Dragon Skeletonini;Dragon Gingerini;Plant Bros;Dragon Aquanini;Dragon Frostini;Griffin;Los Dragons;Phoenix;Krampus
0 0 0 0 315K 325K 325K 325K 325K 330K 335K 350K 350K 375K 400K 400K 425K 425K 450K 475K 500K 500K 500K 500K 525K 550K 575K 600K 600K 600K 625K 650K 650K 650K 700K 700K 700K 725K 750K 750K 800K 825K 850K 850K 875K 900K 900K 950K 950K 999.9K 1M 1M 1M 1M 1.1M 1.1M 1.2M 1.25M 1.25M 1.25M 1.3M 1.3M 1.4M 1.4M 1.4M 1.5M 1.5M 1.5M 1.5M 1.5M 1.6M 1.6M 1.7M 1.75M 1.75M 1.85M 2M 2M 2M 2.1M 2.25M 2.25M 2.25M 2.3M 2.3M 2.3M 2.4M 2.4M 2.4M 2.5M 2.5M 2.5M 2.6M 2.6M 2.6M 2.6M 2.7M 2.75M 2.75M 3M 3M 3M 3M 3M 3M 3.1M 3.1M 3.1M 3.2M 3.2M 3.2M 3.2M 3.5M 3.5M 3.5M 3.5M 3.5M 3.6M 3.6M 3.6M 3.75M 3.75M 3.75M 4M 4M 4M 4M 4.2M 4.2M 4.5M 4.5M 5M 5M 5M 5.25M 5.5M 5.5M 5.5M 5.5M 5.75M 6M 6M 6M 6.5M 6.5M 6.5M 6.7M 7M 7M 7M 7.25M 7.25M 7.25M 7.5M 7.5M 7.5M 7.5M 7.75M 8M 8M 8.5M 8.5M 8.5M22M 10M 10M 10M 11M 11M 12M 12.5M 12.5M 12.5M 13M 13M 13M 13.5M 13.5M 13.5M 14M 14.5M 14.5M 15M 15M 15M 15M 15.5M 16M 16M 16.5M 16.5M 16.5M 17M 17M 17.25M 17.5M 17.5M 17.5M 18M 18M 18M 18.5M 18.5M 19M 19M 20M 20M 20M 20M 20M 20M 21M 21M 21M 22M 22.5M 22.5M 23M 23.5M 23.5M 24M 24M 24.5M 24.5M 25M 25M 25M 26M 26M 27M 27M 27.5M 27.5M 27.5M 27.5M 30M 30M 30M 30M 30M 30M 31M 31M 31M 31.5M 31.5M 32M 32M 32M 32.5M 32.5M 32.5M 32.5M 32.5M 33.3M 33.5M 33.5M 35M 35M 35M 37.5M 37.5M 40M 40M 40M 40M 40M 41M 41M 42.5M 42.5M 42.5M 42.5M 45M 45M 45M 46M 47M 47M 47.5M 47.5M 47.5M 50M 50M 50M 50M 52.5M 52.5M 55M 55M 55M 55M 60M 60M 60M 60M 61.5M 62.5M 62.5M 62.5M 64M 65M 65M 65M 66.6M 67M 67M 68M 70M 70M 70M 70M 72.5M 72.5M 72.5M 75M 75M 75M 75M 76M 77.5M 77.5M 77.5M 80M 80M 82.5M 82.5M 82.5M 85M 85M 85M 87.5M 87.5M 90M 90M 92.5M 94M 95M 95M 95M 97.5M 100M 100M 100M 105M 105M 107.5M 110M 110M 110M 115M 115M 120M 120M 120M 125M 125M 125M 127.5M 130M 130M 130M 135M 135M 140M 145M 145M 150M 150M 155M 160M 165M 165M 170M 172.5M 175M 175M 175M 175M 177.5M 177.5M 180M 185M 185M 185M 190M 195M 200M 200M 200M 205M 215M 215M 215M 220M 225M 225M 230M 240M 250M 250M 250M 275M 300M350M 300M 325M 350M300M 350M 375M 400M 400M 425M 425M 450M
0 0 0 500M 80M 80M 80M 80M 80M 85M 90M 100M 125M 150M 75M 85M 80M 125M 125M 110M 100M 100M 100M 110M 115M 120M 130M 160M 160M 160M 140M 150M 150M 165M 175M 175M 175M 185M 200M 200M 210M 215M 225M 225M 230M 235M 235M 237.5M 237.5M 240M 250M 250M 250M 250M 255M 255.5M 275.5M 300M 300M 300M 350M 350M 400M 400M 400M 500M 500M 500M 500M 500M 510M 510M 525M 525M 525M 535M 550M 550M 550M 562.5M 575M 575M 575M 580M 580M 580M 590M 590M 590M 600M 600M 600M 625M 625M 625M 625M 650M 650M 650M 700M 700M 700M 700M 700M 900M 715M 715M 715M 720M 725M 725M 725M 750M 750M 750M 750M 750M 775M 775M 775.5M 800M 800M 800M 850M 850M 850M 850M 865M 865M 875M 875M 900M 900M 900M 950M 1B 1B 1B 1B 1.05B 1.1B 1.1B 1.1B 1.2B 1.2B 1.25B 1.1B 1.2B 1.2B 1.2B 1.2B 1.2B 1.225B 1.2B 1.25B 1.25B 1.25B 1.275B 1.3B 1.3B 1.4B 1.4B 1.4B2.7B 1B 1.5B 1.5B 1.6B 1.6B 1.7B 1.5B 1.75B 1.75B 1.8B 1.8B 1.8B 1.85B 1.85B 1.85B 1.9B 1.9B 1.9B 2B 2B 2B 2.5B 2.05B 2.1B 2.1B 2.2B 2.2B 2.2B 2.3B 2.3B 2.4B 2.5B 2.5B 2.5B 2.6B 2.6B 2.6B 2.7B 2.75B 2.8B 2.8B 3B 3B 3B 3B 3B 3B 2.6B 2.6B 2.6B 2.7B 2.7B 2.7B 3B 3.2B 3.25B 2.6B 2.8B 2.9B 2.9B 2.5B 2.5B 2.5B 2.7B 2.75B 2.8B 2.8B 2.8B 3B 3B 3B 3B 3B 3B 3.5B 3.5B 3.5B 3.7B 3.7B 3.75B 3.8B 3.85B 4B 4B 4B 4.2B 4.2B 4.2B 4.2B 4.2B 4.3B 4.5B 4.5B 5B 5B 5B 6B 6B 7B 7B 7B 7B 7B 7.2B 7.25B 7.5B 7.5B 7.5B 7.5B 8B 8B 8B 8.5B 9B 9B 9.25B 9.25B 9.25B 10B 10B 10B 10B 11B 11B 12.5B 12.5B 12.5B 12.5B 15B 15B 15B 15B 15.15B 15B 15B 15.25B 15.4B 15.5B 15.5B 15.5B 15.6B 16B 16B 17.5B 20B 20B 20B 20B 21B 21B 21B 22.5B 22.5B 22.5B 23B 23B 23.5B 23.5B 23.5B 25B 25B 25.25B 25.25B 25.25B 25.5B 25.5B 25.5B 27.5B 27.5B 30B 30B 32.5B 34B 35B 35B 35B 37.5B 40B 40B 40B 42.5B 42.5B 43.5B 45B 45B 45B 47.5B 47.5B 48.5B 48.5B 48.5B 50B 50B 50B 52.5B 55B 55B 55B 57.5B 57.5B 60B 65B 65B 75B 75B 100B 125B 130B 130B 135B 140B 150B 150B 150B 150B 155B 155B 165B 125B 175B 175B 185B 195B 200B 200B 200B 205B 215B 215B 215B 220B 225B 225B 230B 240B 250B 250B 250B 275B 300B350B 300B 325B 350B300B 350B 375B 400B 400B 425B 425B 450B
#Brainrot God
Corn Corn Corn Sahur;Cocofanto Elefanto;Girafa Celestre;Gattatino Neonino;Gattatino Nyanino;Chihuanini Taconini;Matteo;Tralalero Tralala;Los Crocodillitos;Tigroligre Frutonni;Money Money Man;Espresso Signora;Odin Din Din Dun;Statutino Libertino;Tipi Topi Taco;Unclito Samito;Alessio;Tralalita Tralala;Tukanno Bananno;Orcalero Orcala;Extinct Ballerina;Vampira Cappucina;Trenostruzzo Turbo 3000;Jacko Jack Jack;Urubini Flamenguini;Capi Taco;Divino Platypio;Los Chihuaninis;Gattito Tacoto;Trippi Troppi Troppa Trippa;Sundrilla Sundae;Las Capuchinas;Vampi Ribbitini;Ballerino Lololo;Koala Parabala;Pineaplino;Bulbito Bandito Traktorito;Santa Corni;Los Tungtungtungcitos;Ballerina Peppermintina;Pakrahmatmamat;Los Bombinitos;Brr es Teh Patipum;Piccione Macchina;Pakrahmatmatina;Bombardini Tortinii;Tractoro Dinosauro;Los Orcalitos;Crabbo Limonetta;Cacasito Satalito;Orcalita Orcala;Aquanaut;Mummy Ambalabu;Snailenzo;Squalanana;Tartaruga Cisterna;Lazy Ducky;Trenotubo Axolotrico 9000;Ginger Globo;Yeti Claus;Granchiello Spiritell;Los Tipi Tacos;Tootini Shrimpini;Frio Ninja;Lumaca Malefica;Quackalena;Buho de Noelo;Boba Panda;Bunny Tralala;Piccionetta Machina;Bambu Bambu Sahur;Los Gattitos;Mastodontico Telepiedone;Chrismasmamat;Anpali Babel;Astrolero Cervalero;Lemonita Splashita;Noo La Polizia;Hippo Jacuzzo;Luv Luv Luv;Cappuccino Clownino;Brasilini Berimbini;Mummelo Bandello;Patteo;Belula Beluga;Krupuk Pagi Pagi;Skull Skull Skull;Cocoa Assassino;Frognog;Tentacolo Tecnico;Ginger Cisterna;Pandanini Frostini;Dolphini Jetskini;Pop Pop Sahur;Karkerheart Luvkur;Appelini;Skul Skuli Skuli;Clovkur Kurkur;Eggdin Egg Egg Dun;Penguino Ornamino;Beavo Potto;Dumborino Miracello;Flippo Marino;Robo Grafito;Tortuginni Sandcastlini;Tenini Ballini;Candi Corni;Slushi Huski;Piggino Dolcino;Mortaruga;Puffin Muffin;Nutcracker
250 19K 20K 35K 35K 45K 50K 50K 55K 60K 65K 70K 75K 75K 75K 75K 85K 100K 100K 100K 125K 125K 150K 150K 150K 155K 160K 160K 165K 175K 180K 185K 185K 200K 200K 200K 205K 207.5K 210K 215K 215K 220K 225K 225K 225K 225K 230K 235K 235K 240K 240K 245K 250K 250K 250K 250K 255K 255K 257.5K 257.5K 260K 260K 260K 265K 265K 265K 267.5K 270K 270K 270K 275K 275K 275K 277.5K 280K 280K 280K 280K 282.5K322.5K 282.5K 285K 285K 285K 287.5K 290K 290K 290K 291K 292.5K 292.5K 293.5K 294K 294.5K 295K 297.5K 300K 300K 305K 310K 310K 315K 315K 316K 317.5K 317.5K 320K 321K 322.5K 323K 324K 324.5K 324.75K
45M 6.5M 7.5M 7.5M 7.5M 8.5M 10M 10M 12.5M 15M 17.5M 25M 15M 20M 20M 20M 17.5M 20M 22.5M 25M 23.5M 24.5M 25M 30M 30M 31M 32M 32M 32.5M 30M 31M 32.5M 32.5M 35M 35M 35M 35M 36M 37.5M 37.5M 37.5M 42.5M 40M 40M 40.5M 50M 42.5M 45M 46M 45M 45M 45.5M 45M 45M 45M 45M 45.5M 45.5M 45.7M 45.7M 46M 46M 46M 46.5M 46.5M 46.5M 46.7M 47M 47M 47M 47.5M 47.5M 47.5M 47.75M 48M 48M 48M 67M 48.25M77.5 48.25M 48.5M 55M 55M 57.5M 60M 60M 60M 61M 62.5M 62.5M 63.5M 64M 64.5M 65M 67.5M 69M 69M 70M 72.5M 72.5M 75M 75M 75.5M 76M 76M 77M 77.5M 78M 78.25M 78.5M 78.5M 79M
#Mythic
Tob Tobi Tobi;Frigo Camelo;Orangutini Ananassini;Rhino Toasterino;Bombardiro Crocodilo;Brutto Gialutto;Spioniro Golubiro;Bombombini Gusini;Zibra Zubra Zibralini;Tigrilini Watermelini;Avocadorilla;Cavallo Virtuoso;Gorillo Watermelondrillo;Stoppo Luminino;Lerulerulerule;Ganganzelli Trulala;Te Te Te Sahur;Rhino Helicopterino;Magi Ribbitini;Tracoducotulu Delapeladustuz;Jingle Jingle Sahur;Los Noobinis;Cachorrito Melonito;Spongini Quackini;Bee Loco;Carloo;Harpuccino;Cocoteddy;Carrotini Brainini;Centrucci Nuclucci;Toiletto Focaccino;Jacko Spaventosa;Bananito Bandito;Tree Tree Tree Sahur;Fizzy Soda;Frostino Vampiro;Berenjello Angello;Bucketoro;Tic Tic Ribbit
8.5 2K 2.1K 2.15K 2.5K 3K 3.5K 5K 6K 6.5K 7K 7.5K 8K 8K 8.75K 9K 9.5K 11K 11.5K 12K 12.25K 12.5K 13K 13K 13.5K 13.5K 14K 15K 15K 15.5K 16K 16.25K 16.5K 17K 17.25K 17.5K 18K 18.25K 18.75K
3.5M 350K 400K 450K 500K 600K 750K 1M 1.5M 1.75M 2M 2.5M 3M 3M 3.5M 3.75M 4M 4.1M 4.2M 4.2M 4.3M 4.3M 4.4M 4.4M 4.5M 4.5M 4.6M 4.7M 4.75M 4.8M 4.85M 4.8M 4.9M 4.9M 4.9M 5.25M 5.5M 5.75M 6.25M
#Legendary
Burbaloni Loliloli;Chimpanzini Bananini;Ballerina Cappuccina;Chef Crabracadabra;Lionel Cactuseli;Glorbo Fruttodrillo;Quivioli Ameleonni;Blueberrinni Octopusini;Clickerino Crabo;Caramello Filtrello;Pipi Potato;Strawberrelli Flamingelli;Cocosini Mama;Bandito Axolito;Pandaccini Bananini;Quackula;Pi Pi Watermelon;Buho del Cielo;Sigma Boy;Chocco Bunny;Puffaball;Sigma Girl;Sealo Regalo;Buho de Fuego;Electro Quacko;Seraphino Gruyero
200 300 500 600 650 750 900 1K 1K 1.05K 1.1K 1.15K 1.2K 1.225K 1.25K 1.275K 1.3K 1.35K 1.35K 1.4K 1.5K 1.8K 1.825K 1.85K 1.85K 1.9K
35K 50K 100K 150K 175K 200K 225K 250K 250K 255K 265K 275K 285K 290K 300K 310K 315K 325K 325K 327.5K 330K 340K 342.5K 345K 345K 347.5K
#Epic
Cappuccino Assassino;Brr Brr Patapim;Avocadini Antilopini;Trulimero Trulicina;Bambini Crostini;Malame Amarele;Bananita Dolphinita;Perochello Lemonchello;Brri Brri Bicus Dicus Bombicus;Avocadini Guffo;Ti Ti Ti Sahur;Mangolini Parrocini;Penguino Pumpkino;Frogato Pirato;Gato Celesto;Salamino Penguino;Doi Doi Do;Penguin Tree;Wombo Rollo;Penguino Cocosino;Mummio Rappitto
75 100 115 125 135 140 150 160 175 225 225 235 235 240 250 250 260 270 275 300 325
10K 15K 17.5K 20K 22.5K 23.5K 25K 27.5K 30K 35K 37.5K 38.5K 38.5K 39K 40K 40K 41K 42K 42.5K 45K 47.5K
#Rare
Trippi Troppi;Gangster Footera;Bandito Bobritto;Boneca Ambalabu;Cacto Hipopotamo;Ta Ta Ta Ta Sahur;Cupcake Koala;Tric Trac Baraboom;Frogo Elfo;Pipi Avocado;Pengolino Nuvoletto;Pinealotto Fruttarino
15 30 35 40 50 55 60 65 67 70 72 75
2K 4K 4.5K 5K 6.5K 7.5K 8K 9K 9.2K 9.5K 9.6K 9.75K
#Common
Noobini Pizzanini;Lirilì Larilà;Tim Cheese;Fluriflura;Talpa Di Fero;Svinina Bombardino;Noobini Santanini;Raccooni Jandelini;Pipi Kiwi;Tartaragno;Holy Arepa;Pipi Corni
1 3 5 7 9 10 11 12 13 13 14 14
25 250 500 750 1K 1.25K 1.3K 1.3K 1.5K 1.5K 1.7K 1.75K
]==]
local bg,jz=nil,{}
f.tr,f.vars,f.tabs,f.rain,f.live={},{},{},{},{}
f.emo=""
f.mutOf=function(model)
local m=model:GetAttribute("Mutation")or model:GetAttribute("__mutation")
return type(m)=="string"and m~=""and m~="None"and m~="Default"and m~="Normal"and am(m)or nil
end
f.load=function()
f.AS=gQ("Shared","Animals")
f.M,f.T,f.muts,f.charms={},{},{},{}
local function hex(p)
return Color3.fromHex(p)
end
local function add(map,list,name,add,info)
if type(name)=="string"and type(add)=="number"and not map[name]then
info=type(info)=="table"and info or{}
local T={name=name,add=add,icon=info.Icon}
T.show=string.gsub(name,"(%l)(%u)","%1 %2")
for g,ab in ipairs({"Display","DisplayName","DisplayText"})do
if type(info[ab])=="string"and U(info[ab])~=""then
T.show=U(info[ab])
break
end
end
for ab,S in pairs(info)do
if type(S)=="string"and find(S,"<",1,true)and am(U(S))==am(T.show)then
T.rich=S
elseif typeof(S)=="ColorSequence"then
T.seq=S
end
end
T.color=typeof(info.MainColor)=="Color3"and info.MainColor or typeof(info.Color)=="Color3"and info.Color or nil
map[name]=T
insert(list,T)
end
end
for name,info in pairs(gQ("Datas","Mutations")or{})do
pcall(function()
add(f.M,f.muts,name,info.Modifier,info)
end)
end
for name,info in pairs(gQ("Datas","Traits")or{})do
pcall(function()
add(f.T,f.charms,name,info.MultiplierModifier,info)
end)
end
H["Mutace a traity"]=string.format("ze hry %d a %d",#f.muts,#f.charms)
local none=#f.charms==0
if#f.muts==0 then
H["Mutace a traity"]="seznam uvnitř skriptu"
end
local own=#f.muts==0
for cd in string.gmatch([[Gold 1.25 FFD75A F6C636 F6D27E DE8623
Diamond 1.5 25C4FE 42D2EA A2DEEA 2AA2DE
Bloodrot 2 911B1E A2121E BE788C 3C0C10
Candy 4 F064F0 FFDEFF FF96E0 F01EEA
Lava 6 FFA514 FF942A* EA5A2A DE321E
Galaxy 7 AA3CFF FF40F6* 2A128A 280A5F
YinYang 7.5 FFFFFF FFFAFC* 0A0A0A 0A0A0A
Radioactive 8.5 68DC32 42DE2A C6FF36* 124E12
Cursed 9 EB3C4B 140A0A E11E1E* FF2828*
Divine 10 FFD746 FFDE36 FFFFFF* FFEA72
Rainbow 10 FF0000 E61E8A E61E8A E61E8A
Cyber 11 82DCF0 121E22 0E1828 143C3C
Phantom 12 E6E6E6 101012 3C3C40 78AAB9
Crystal 13 C8A0FF C6BAF0 FAF0FF* B078C8
Eclipse 14 FFDC78 241A28 241A28 FFF096*
Hacker 15 64FF3C 102812 60DC46* BAFF72*]],"[^\n]+")do
local name,times,color,pal=string.match(cd,"^(%S+) (%S+) (%S+) (.+)$")
if own then
add(f.M,f.muts,name,tonumber(times)-1)
end
local T=f.M[name]
if T then
T.color=T.color or hex(color)
T.pal={}
for ab,neon in string.gmatch(pal,"(%x+)(%*?)")do
insert(T.pal,{hex(ab),neon=="*"})
end
end
end
if none then
for name,times in string.gmatch("Strawberry 9,Meowl 8,John Pork 7.5,Queen Bee 7,Skibidi 7,Pink Egg 6.5,Rainbow Balloon 6.5,Vampire Skeleton 6.5,Witch Skeleton 6.5,Bats 6,Bull 6,Fire Bee 6,Ice Bee 6,1 Year 5.5,Ball 5.5,Granny 5.5,Job Application 5.5,Key 5.5,Pink Balloon 5.5,Skeleton Pet 5.5,26 5,Bee 5,Blue Egg 5,Brazil 5,Fire 5,Fireworks 5,Halo 5,Lightning 5,Lucky 5,Nyan 5,Paint 5,Raining Money 5,Red Balloon 5,Reindeer Pet 5,Rose 5,Sun 5,:3 4.5,Aura Shades 4.5,Bunny Ears 4.5,Burger 4.5,Chocolate 4.5,Jackolantern Pet 4.5,Blue Balloon 4,Claws 4,Disco 4,Glitched 4,Green Egg 4,Indonesia 4,Santa Hat 4,Sombrero 4,Zombie 4,Tie 3.75,Green Balloon 3.5,Matteo Hat 3.5,RIP Gravestone 3.5,Spider 3.5,10B 3,Bubblegum 3,Explosive 3,Galactic 3,Orange Balloon 3,Orange Egg 3,Shark Fin 3,Skeleton 3,Witch Hat 3,Cometstruck 2.5,Snowy 2,Taco 2,UFO 2,Wet 1.5,Sleepy 0","([^,]-) ([%d%.]+)%f[,%z]")do
add(f.T,f.charms,name,tonumber(times))
end
for name in string.gmatch("Algeria,Argentina,Australia,Austria,Belgium,Bosnia and Herzegovina,Canada,Cape Verde,Colombia,Croatia,Curacao,Czechia,DR Congo,Ecuador,Egypt,England,France,Germany,Ghana,Haiti,Iran,Iraq,Ivory Coast,Japan,Jordan,Mexico,Morocco,Netherlands,New Zealand,Norway,Panama,Paraguay,Portugal,Qatar,Saudi Arabia,Scotland,Senegal,South Africa,South Korea,Spain,Sweden,Switzerland,Tunisia,Turkey,United States,Uruguay,Uzbekistan","[^,]+")do
add(f.T,f.charms,name,4.5)
end
end
table.sort(f.muts,function(R,ao)
return R.add<ao.add
end)
table.sort(f.charms,function(R,ao)
if R.add~=ao.add then
return R.add>ao.add
end
return R.name<ao.name
end)
end
f.times=function()
local n,m=1,f.M[f.mut]
n=n+(m and m.add or 0)
for g,name in ipairs(f.tr)do
n=n+(name=="Sleepy"and 0 or f.T[name].add)
end
return n,table.find(f.tr,"Sleepy")~=nil
end
f.pay=function(e)
local n,half=f.times()
if n==1 and not half then
return e.income
end
local income=math.floor((e.income or 0)*n+0.5)
return half and math.floor(income*0.5+0.5)or income
end
f.icon=function(name)
local icon=f.T[name]and f.T[name].icon
icon=type(icon)=="number"and tostring(icon)or icon
if type(icon)~="string"or icon==""then
local w=v.rules.icons
icon=w and w[name]or({Taco="110835412437000",Fireworks="121100427764858",Nyan="104229924295526",Galactic="99181785766598",Zombie="110723387483939",Claws="104964195846833",Glitched="121332433272976",Bubblegum="100601425541874"})[name]
end
return icon and(find(icon,":",1,true)and icon or"rbxassetid://"..icon)or nil
end
f.icons=function(aH,q,y,w,ds,step,zi)
step=math.min(step,1/math.max(q and#q or 1,1))
for m,name in ipairs(q or{})do
local icon=f.icon(name)
local c=Instance.new(icon and"ImageLabel"or"TextLabel")
c.Name,c.BackgroundTransparency,c.ZIndex="Icon",1,zi or 1
c.AnchorPoint=Vector2.new(0.5,0.5)
c.Position=UDim2.fromScale(0.5+(m-(#q+1)/2)*step,y)
c.Size=UDim2.fromScale(w,ds)
if icon then
c.Image,c.ScaleType=icon,Enum.ScaleType.Fit
else
c.Text=string.match(f.emo,","..name.."=([^,]+)")or"✨"
c.TextScaled,c.TextColor3=true,af
end
c.Parent=aH
end
end
local function kP()
bg=gQ("Shared","BrainrotAssets")
f.load()
jz=gQ("Datas","Rarities")or{}
local function gZ(eW)
for ab,info in pairs(eW)do
pcall(function()
local income,price=hX(info.Generation or info.Income),hX(info.Price)
if type(ab)=="string"and info.Rarity and(income or price)and not f.bM[am(ab)]then
local ag,dB=hU(info.Rarity)
local e={
ab=ab,
name=type(info.DisplayName)=="string"and info.DisplayName or ab,
rarity=tostring(info.Rarity),
ag=ag,
dB=dB,
income=income,
price=price,
}
insert(f.bX,e)
f.bM[am(ab)]=e
f.bM[am(e.name)]=f.bM[am(e.name)]or e
end
end)
end
end
gZ(gQ("Datas","Animals")or{})
H["Seznam"]="Datas.Animals"
if#f.bX<20 and not bs and type(getgc)=="function"then
H["Seznam"]="paměť hry"
pcall(function()
for g,c in ipairs(getgc(true))do
cA()
if type(c)=="table"then
local g,ai=next(c)
if type(ai)=="table"and rawget(ai,"Rarity")and rawget(ai,"Generation")then
gZ(c)
end
end
end
end)
end
if#f.bX<20 then
H["Seznam"]="záložní seznam uvnitř skriptu"
pcall(function()
for rarity,names,incomes,prices in string.gmatch(lE,"#([^\n]+)\n([^\n]+)\n([^\n]+)\n([^\n]+)")do
local q=string.split(incomes," ")
local dg=string.split(prices," ")
for m,name in ipairs(string.split(names,";"))do
gZ({[name]={Rarity=rarity,Generation=q[m],Price=dg[m]}})
end
end
end)
end
table.sort(f.bX,function(R,ao)
if R.dB~=ao.dB then
return R.dB<ao.dB
end
local iF,iS=R.income or 0,ao.income or 0
if iF~=iS then
return iF>iS
end
return R.ab<ao.ab
end)
end
local function cl(model)
local m=model:GetAttribute("Index")
return f.bM[am(type(m)=="string"and m or model.Name)]
end
local function ee(root)
local dW,skip=root:IsA("BasePart")and{root}or{},{}
for g,c in ipairs(B(root))do
if skip[c.Parent]or string.sub(c.Name,1,7)=="_Trait."then
skip[c]=true
elseif c:IsA("BasePart")then
insert(dW,c)
end
end
return dW
end
local function ef(root)
return root:IsA("PVInstance")and root:GetPivot()or CFrame.new()
end
local function ej(root,l)
local dx=(l or ef(root))*ef(root):Inverse()
local aw,ad=nil,nil
for kh=1,2 do
for g,part in ipairs(ee(root))do
if kh==2 or part.Transparency<1 then
local cR,bu=dx*part.CFrame,part.Size/2
local fE,fT,ag=cR.RightVector,cR.UpVector,cR.LookVector
local cD=aQ(
math.abs(fE.X)*bu.X+math.abs(fT.X)*bu.Y+math.abs(ag.X)*bu.Z,
math.abs(fE.Y)*bu.X+math.abs(fT.Y)*bu.Y+math.abs(ag.Y)*bu.Z,
math.abs(fE.Z)*bu.X+math.abs(fT.Z)*bu.Y+math.abs(ag.Z)*bu.Z
)
aw=aw and aw:Min(cR.Position-cD)or cR.Position-cD
ad=ad and ad:Max(cR.Position+cD)or cR.Position+cD
end
end
if aw then
break
end
end
return aw,ad
end
local function bt(model)
return model:IsA("BasePart")and model
or model:IsA("Model")and model.PrimaryPart
or model:FindFirstChildWhichIsA("BasePart",true)
end
local function cc(aA)
local jV=aA.Archivable
aA.Archivable=true
local Q,bA=pcall(aA.Clone,aA)
aA.Archivable=jV
return Q and bA or nil
end
local function cZ(e,gz,w)
if typeof(gz)=="Instance"and bt(gz)then
e.model,e.w=gz,w
return true
end
return false
end
local function lz(e)
local iE=dc("Controllers","AssetStreamController","AssetCache")
local ex=dc("Models","Animals")
for g,name in ipairs({e.ab,e.name})do
if e.model or cZ(e,iE and iE:FindFirstChild(name),"AssetCache")
or cZ(e,ex and ex:FindFirstChild(name),"Models.Animals")then
return true
end
end
return false
end
local bx,hO={},-math.huge
local function cp(model)
return model~=nil and model.Parent~=nil and bt(model)~=nil
end
local function jN(i)
local card=i.Parent
for g=1,3 do
local bF=card and card:IsA("GuiObject")and B(card)or{}
if#bF==0 or#bF>60 then
return nil
end
for g,d in ipairs(bF)do
local e=d:IsA("TextLabel")and f.bM[am(U(d.Text))]
if e then
return e
end
end
card=card.Parent
end
return nil
end
local function hI(i)
for g,c in ipairs(B(i))do
if c:IsA("Model")and not c:IsA("WorldModel")then
return c
end
end
return nil
end
local lM=Instance.new("Folder")
local function ji(c)
local model,e=nil,nil
if c:IsA("ViewportFrame")then
model=hI(c)
e=model and(jN(c)or cl(model))
elseif c:IsA("Model")then
model,e=c,cl(c)
end
local box,m=bx,model and f.mutOf(model)
if m then
f.vars[m]=f.vars[m]or{}
box=f.vars[m]
end
if not e or not cp(model)or cp(box[e])or c:FindFirstAncestor("BrainrotSpawnerTrade")then
return
end
for g,part in ipairs(ee(model))do
if part.Color~=aj then
local bA=cc(model)
if bA then
f.src[e]=model:IsDescendantOf(fJ)and"rs"or"gui"
bA.Parent=lM
box[e]=bA
local camera=c:IsA("ViewportFrame")and c.CurrentCamera
if camera and model:IsA("Model")then
local toward=model:GetPivot():VectorToObjectSpace((camera.CFrame.Position-(model:GetBoundingBox()).Position).Unit)
if toward.X==toward.X then
f.cam[e]={toward.X,toward.Y,toward.Z}
end
end
end
return
end
end
end
local function lm(e)
if not cp(bx[e])and os.clock()-hO>20 then
hO=os.clock()
for g,root in ipairs({fJ,aS})do
for g,c in ipairs(B(root))do
cA()
if c:IsA("Model")or c:IsA("ViewportFrame")then
pcall(ji,c)
end
end
end
end
return cp(bx[e])and cZ(e,cc(bx[e]),"okno hry")
end
local function jM(aR,bm)
local lc=os.clock()
while f.jt and os.clock()-lc<20 do
task.wait(0.1)
end
if aR and cp(bx[aR])then
return cZ(aR,cc(bx[aR]),"okno hry")
end
f.jt=true
local function hf(c)
local t=c
while t and not t:IsA("LayerCollector")do
if t:IsA("GuiObject")and not t.Visible then
return false
end
t=t.Parent
end
return t~=nil and(t::any).Enabled and c.AbsoluteSize.X>4
end
local function ix()
return aq(B(aS),function(c)
if not c:IsA("ScrollingFrame")or not hf(c)then
return nil
end
local eI=0
for g,i in ipairs(B(c))do
eI=eI+(i:IsA("ViewportFrame")and 1 or 0)
end
return eI>=4 and eI or nil
end)
end
local q=ix()
if not q or q:FindFirstAncestor("BrainrotSpawnerTrade")then
return false
end
if bm==true then
return q
end
local y,bf=0,false
while f.cE do
if not q.Parent or not hf(q)then
return false
end
q.CanvasPosition=Vector2.new(0,y)
task.wait(0.12)
for g,i in ipairs(B(q))do
cA()
if i:IsA("ViewportFrame")then
pcall(ji,i)
end
end
if aR and cp(bx[aR])then
bf=cZ(aR,cc(bx[aR]),"okno hry")
break
end
local bottom=math.max(q.AbsoluteCanvasSize.Y-q.AbsoluteWindowSize.Y,0)
if bm then
bm(bottom>0 and math.floor(y/bottom*100)or 100)
end
if y>=bottom then
break
end
y=math.min(y+math.max(q.AbsoluteWindowSize.Y,60)*0.85,bottom)
end
q.CanvasPosition=Vector2.zero
return aR==nil or bf
end
local function iJ(aR,bm)
local Q,aX=pcall(jM,aR,bm)
f.jt=false
return Q and aX
end
local function fY(e,lq)
local fN=os.clock()+lq
while f.cE and e.w~="getModel"do
for g,name in ipairs({e.ab,e.name})do
local model=bg and bg.getModel and iK(5,function()
return bg.getModel(name)
end)
if cZ(e,model,"getModel")then
return true
end
end
if lz(e)or os.clock()>fN or not(bg and bg.getModel)then
break
end
task.wait(0.3)
end
if e.model then
return true
end
if lm(e)or not(bg and bg.getModel)and iJ(e)then
return true
end
for g,plain in ipairs({true,false})do
for g,r in ipairs(f.D.r)do
if r.e==e and r.model.Parent and not(plain and(f.mutOf(r.model)or r.mut))then
return cZ(e,cc(r.model),"svět")
end
end
end
return false
end
local function jm(e)
return bg and bg.getModel and"Hra model "..e.name.." nedala. Zkus to ještě jednou."
or e.name.." ještě nemá model. Otevři Index, nech ho načíst a dej to znovu."
end
local function je(e)
local bA=cc(e.model)
if bA and not bA:IsA("Model")then
local hn=Instance.new("Model")
bA.Parent=hn
bA=hn
end
if not bA or not bt(bA)then
return nil
end
bA.Name=e.name
for g,c in ipairs(B(bA))do
if string.sub(c.Name,1,7)=="_Trait."or c:IsA("LuaSourceContainer")or c:IsA("ProximityPrompt")or c:IsA("BillboardGui")
or c:IsA("SurfaceGui")and c:FindFirstChild("Rarity",true)then
c:Destroy()
elseif c:IsA("BasePart")then
c.Anchored,c.CanCollide,c.CanTouch,c.CanQuery=true,false,false,false
elseif c:IsA("Humanoid")then
c.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
end
end
return bA
end
local function iV(model)
local eU={}
local function ij(R,ao)
if R and ao then
eU[R]=eU[R]or{}
insert(eU[R],ao)
end
end
for g,dt in ipairs(B(model))do
if dt:IsA("JointInstance")or dt:IsA("WeldConstraint")then
ij(dt.Part0,dt.Part1)
ij(dt.Part1,dt.Part0)
elseif(dt:IsA("RigidConstraint")or dt:IsA("AnimationConstraint"))and dt.Attachment0 and dt.Attachment1 then
local R,ao=dt.Attachment0:FindFirstAncestorWhichIsA("BasePart"),dt.Attachment1:FindFirstAncestorWhichIsA("BasePart")
ij(R,ao)
ij(ao,R)
end
end
local root=bt(model)
local iD,fV={[root]=true},{root}
while#fV>0 do
for g,aV in ipairs(eU[table.remove(fV)]or{})do
if not iD[aV]and aV:IsDescendantOf(model)then
iD[aV]=true
aV.Anchored=false
insert(fV,aV)
end
end
end
end
f.src,f.cam,f.sigs={},{},setmetatable({},{__mode="k"})
f.mk=function(e)
if not e or not f.mut and#f.tr==0 then
return e
end
local x=setmetatable({base=e,mutation=f.mut,traits=table.clone(f.tr),income=f.pay(e)},{__index=e})
if x.mutation and not f.AS then
local m=am(x.mutation)
local box=f.vars[m]
if box and cp(box[e])then
x.model,x.w,x.done=cc(box[e]),"okno hry",true
end
for g,r in ipairs(f.D.r)do
if r.e==e and r.model.Parent and(f.mutOf(r.model)or r.mut)==m then
x.model,x.w,x.done=cc(r.model),"svět",true
break
end
end
end
return x
end
f.call=function(cx,low)
return iK(6,function()
local set=type(setthreadidentity)=="function"and setthreadidentity
local dQ=type(getthreadidentity)=="function"and getthreadidentity()or 8
local Q,aX=false,nil
if not low or not set then
Q,aX=pcall(cx)
end
if not Q and set then
set(2)
Q,aX=pcall(cx)
set(dQ)
end
f.why=not Q and tostring(aX)or nil
return{Q,aX}
end)or{}
end
f.undo=function(model,x)
if x~=nil and type(x)~="boolean"then
model.Destroying:Connect(function()
pcall(function()
if typeof(x)=="RBXScriptConnection"then
x:Disconnect()
elseif type(x)=="function"then
x()
elseif x~=model then
x:Destroy()
end
end)
end)
end
end
f.look=function(model)
local n=0
for g,c in ipairs(B(model))do
n=n+1
if c:IsA("BasePart")then
n=n+c.Color.R*3+c.Color.G*5+c.Color.B*7+c.Transparency+#c.Material.Name
end
end
return n
end
f.tint=function(model,T)
local groups,q={},{}
for g,part in ipairs(ee(model))do
local C,size=part.Color,part.Size
if part.Transparency<0.95 and math.max(C.R,C.G,C.B)>0.12 then
local ab=string.format("%.0f %.0f %.0f",C.R*5,C.G*5,C.B*5)
if not groups[ab]then
groups[ab]={n=0}
insert(q,groups[ab])
end
insert(groups[ab],part)
groups[ab].n=groups[ab].n+size.X*size.Y+size.Y*size.Z+size.X*size.Z
end
end
table.sort(q,function(R,ao)
return R.n>ao.n
end)
local rain={}
for m,ai in ipairs(q)do
local C=T.pal and T.pal[math.min(m,3)]or{T.color or af}
for g,part in ipairs(ai)do
pcall(function()
part.TextureID=""
end)
for g,c in ipairs(part:GetChildren())do
if c:IsA("SurfaceAppearance")then
c:Destroy()
elseif c:IsA("DataModelMesh")then
pcall(function()
c.TextureId=""
end)
end
end
part.Color=C[1]
if C[2]then
part.Material=Enum.Material.Neon
end
if T.name=="Phantom"or T.name=="Cyber"then
part.Transparency=math.max(part.Transparency,0.25)
end
insert(rain,part)
end
end
if T.name=="Rainbow"then
f.rain[model]=rain
end
end
f.dress=function(e,model)
local m=e.mutation
if not m then
return
end
local how=e.done and"podle skutečného"or nil
if not how and f.AS and type(f.AS.ApplyMutation)=="function"then
local old=f.look(model)
local got=f.call(function()
return f.AS:ApplyMutation(model,e.ab,m)
end)
if got[1]then
f.undo(model,got[2])
for g=1,10 do
if f.look(model)~=old then
break
end
task.wait(0.1)
end
how=(f.look(model)~=old or model:GetAttribute("__mutation")==m)and"funkce hry"or nil
end
end
if not how or e.done and m=="Rainbow"then
f.tint(model,f.M[m])
end
if f.rain[model]then
model.Destroying:Connect(function()
f.rain[model]=nil
end)
end
H["Mutace"]=m..", "..(how or"barvy podle obrázků z wiki"..(f.why and", hra odmítla: "..f.why or""))
end
f.sig=function(model)
local sig={}
for g,part in ipairs(ee(model))do
local size=part.Size.Magnitude
if size>0.05 then
local ai=sig[part.Name]or{0,0}
ai[1],ai[2]=ai[1]+1,math.max(ai[2],size)
sig[part.Name]=ai
end
end
return sig
end
f.top=function(sig)
local dg,bf={},{}
for name,ai in pairs(sig)do
insert(dg,{name=name,ai=ai})
end
table.sort(dg,function(R,ao)
return R.ai[2]>ao.ai[2]
end)
for m=1,math.min(#dg,6)do
bf[dg[m].name]={dg[m].ai[1],math.floor(dg[m].ai[2]*1000+0.5)/1000}
end
return bf
end
f.middle=function(q,share)
table.sort(q)
return q[math.max(math.ceil(#q*(share or 0.5)),1)]
end
f.ratio=function(real,template)
local q={}
for g,same in ipairs({true,false})do
for name,ai in pairs(real)do
local bi=template[name]
if bi and(not same or bi[1]==ai[1])then
insert(q,ai[2]/bi[2])
end
end
if#q>0 then
return f.middle(q)
end
end
return nil
end
f.agree=function(q)
if#q==0 then
return nil,0
end
local mid,count=f.middle(q),0
for g,S in ipairs(q)do
count=count+(math.abs(S/mid-1)<0.08 and 1 or 0)
end
return mid,count/#q
end
f.ink=function(h,row)
local camera,s=by.CurrentCamera,h.Parent
if not camera or not s then
return
end
local far=math.max((camera.CFrame.Position-s.Position).Magnitude,2)
local size=row*camera.ViewportSize.Y/(2*math.tan(math.rad(camera.FieldOfView/2))*far)
for g,d in ipairs(h:GetChildren())do
local ay=d:FindFirstChildWhichIsA("UIStroke")
if ay then
ay.Thickness=math.clamp(size*0.11,0.6,4)
end
end
end
f.floor=function(slot)
if not slot.ground then
local bc,top=slot.bc,nil
for g,part in ipairs(ee(slot.aA:FindFirstChild("Base")or slot.aA))do
if part.Transparency<0.9 then
local aw,ad=ej(part)
if aw.X<=bc.X and ad.X>=bc.X and aw.Z<=bc.Z and ad.Z>=bc.Z and ad.Y<=bc.Y+1.5 then
top=math.max(top or ad.Y,ad.Y)
end
end
end
slot.ground=top or bc.Y
end
return slot.ground
end
f.pad=function(slot)
local claim=slot.aA:FindFirstChild("Claim")
local K,most=nil,0
for g,part in ipairs(claim and ee(claim)or{})do
local size=part.Size
local flat=size.X*size.Y*size.Z/math.max(math.min(size.X,size.Y,size.Z),0.01)
if part.Transparency<0.95 and flat>most then
K,most=part,flat
end
end
local aw,ad=nil,nil
if K or slot.av then
aw,ad=ej(K or slot.av)
end
return aw and aQ((aw.X+ad.X)/2,K and ad.Y or aw.Y,(aw.Z+ad.Z)/2)or slot.bc
end
f.tagAt=function(placed)
local at=(placed.slot.pv or placed.model:GetPivot()).Position
return aQ(at.X,at.Y+(placed.top or 4)+0.15+placed.rise,at.Z)
end
f.gauge=function(model)
local q,bones,seed={},{},nil
for g,part in ipairs(ee(model))do
if part.Transparency<0.7 and not aI(part.Name,{"hitbox","vfx","effect","aura","glow","shadow"})then
local size=part.Size
local j={part=part,size=size/2,mesh=not part:IsA("Part"),n=size.X*size.Y*size.Z}
insert(q,j)
if not seed or j.n>seed.n then
seed=j
end
end
end
for g,c in ipairs(B(model))do
if c:IsA("Bone")then
insert(bones,c)
end
end
local function at(j)
local cR,size=j.part.CFrame,j.size
local R,ao,ai=cR.RightVector.Y*size.X,cR.UpVector.Y*size.Y,cR.LookVector.Y*size.Z
local box=math.abs(R)+math.abs(ao)+math.abs(ai)
return cR.Position.Y-box,cR.Position.Y+(j.mesh and(box+math.sqrt(R*R+ao*ao+ai*ai))/2 or box)
end
local kept,done={seed},{}
if seed then
local low,high=at(seed)
done[seed]=true
for g=1,8 do
local grew=false
for g,j in ipairs(q)do
local lo,hi=at(j)
if not done[j]and lo<=high+1 and hi>=low-1.5 then
done[j],grew,low,high=true,true,math.min(low,lo),math.max(high,hi)
insert(kept,j)
end
end
if not grew then
break
end
end
end
return function()
local top,rest,now=-math.huge,-math.huge,-math.huge
for g,j in ipairs(kept)do
local g,hi=at(j)
top=math.max(top,hi)
end
for g,c in ipairs(bones)do
rest,now=math.max(rest,c.WorldPosition.Y),math.max(now,c.TransformedWorldCFrame.Position.Y)
end
if top==-math.huge then
return nil
end
return top+(rest>-math.huge and now-rest or 0)
end
end
f.spot=function(e,slot)
local q,own,K,most={},nil,nil,0
local function near(R,ao)
local g,turn=R.Rotation:ToObjectSpace(ao.Rotation):ToAxisAngle()
return(R.Position-ao.Position).Magnitude<0.15 and math.abs(turn)<0.15
end
local ab=slot.pv and"pv"or"l"
for g,r in ipairs(f.D.r)do
local at,root=r.slot and r.slot[ab],bt(r.model)
if at and r.model.Parent and root and root.Anchored then
local cR=at:ToObjectSpace(r.model:GetPivot())
if aQ(cR.X,0,cR.Z).Magnitude<2 then
insert(q,cR)
if r.e==(e.base or e)then
own=cR
end
end
end
end
for g,R in ipairs(q)do
local count=0
for g,ao in ipairs(q)do
count=count+(near(R,ao)and 1 or 0)
end
if count>most then
K,most=R,count
end
end
local rule=slot.pv and CFrame.new()or nil
if K and most>2 and most>=#q*0.6 and not(rule and near(K,rule))then
rule=K
end
H["Výška"]=string.format("%s, skutečných %d, shodných %d%s",slot.pv and"bod Spawn"or"bez bodu Spawn",#q,most,own and", stejný stojí v základně"or"")
return own and not(rule and near(own,rule))and own or rule
end
local function fh(player)
local be=player.Character
local root=be and be:FindFirstChild("HumanoidRootPart")
local ah=be and be:FindFirstChildWhichIsA("Humanoid")
if root and ah and ah.Health>0 then
return be,root,ah
end
return nil,nil,nil
end
local function ft()
local g,root=fh(LocalPlayer)
return root and root.Position or nil
end
local function fZ(c)
if c:IsA("Attachment")then
return c.WorldCFrame
elseif c:IsA("BasePart")then
return c.CFrame
end
return c:IsA("PVInstance")and c:GetPivot()or nil
end
f.rest=function(model)
local root,eU=bt(model),{}
local bf,order,m={[root]=root.CFrame},{root},1
local function ij(R,ao,cR)
if R and ao then
eU[R],eU[ao]=eU[R]or{},eU[ao]or{}
insert(eU[R],{ao,cR})
insert(eU[ao],{R,cR:Inverse()})
end
end
for g,dt in ipairs(B(model))do
if dt:IsA("JointInstance")then
ij(dt.Part0,dt.Part1,dt.C0*dt.C1:Inverse())
elseif dt:IsA("WeldConstraint")and dt.Part0 and dt.Part1 then
ij(dt.Part0,dt.Part1,dt.Part0.CFrame:ToObjectSpace(dt.Part1.CFrame))
elseif(dt:IsA("AnimationConstraint")or dt:IsA("RigidConstraint"))and dt.Attachment0 and dt.Attachment1 then
local R,ao=dt.Attachment0.Parent,dt.Attachment1.Parent
if R:IsA("BasePart")and ao:IsA("BasePart")then
ij(R,ao,dt.Attachment0.CFrame*dt.Attachment1.CFrame:Inverse())
end
end
end
while order[m]do
for g,ai in ipairs(eU[order[m]]or{})do
if not bf[ai[1]]then
bf[ai[1]]=bf[order[m]]*ai[2]
insert(order,ai[1])
end
end
m=m+1
end
return bf,order
end
f.box=function(model)
local rest=f.rest(model)
local function span(into,limit)
local low,high=math.huge,-math.huge
for g,part in ipairs(ee(model))do
if part.Transparency<limit then
local cR,size=into*(rest[part]or part.CFrame),part.Size
local half=(math.abs(cR.RightVector.Y)*size.X+math.abs(cR.UpVector.Y)*size.Y+math.abs(cR.LookVector.Y)*size.Z)/2
low,high=math.min(low,cR.Y-half),math.max(high,cR.Y+half)
end
end
return low,high
end
local low,high=span(bt(model).CFrame:Inverse(),2)
local into=ef(model):Inverse()
local bottom,peak=span(into,2)
local vl,vh=span(into,0.9)
if vl>vh then
vl,vh=bottom,peak
end
return{high-low,vh-vl,vh,peak}
end
f.rowAt=function(h,d,s)
local flat,size,rel=not h:IsA("BillboardGui"),0,nil
if not flat then
size=h.Size.Y.Scale
elseif s and s:IsA("BasePart")then
size=(h.Face==Enum.NormalId.Top or h.Face==Enum.NormalId.Bottom)and s.Size.Z or s.Size.Y
end
if d.Parent==h and not h:FindFirstChildWhichIsA("UIListLayout")then
rel=d.Position.Y.Scale+(0.5-d.AnchorPoint.Y)*d.Size.Y.Scale
elseif h.AbsoluteSize.Y>1 and d.AbsoluteSize.Y>0 then
rel=(d.AbsolutePosition.Y+d.AbsoluteSize.Y/2-h.AbsolutePosition.Y)/h.AbsoluteSize.Y
if rel<0 or rel>1 then
rel=(d.AbsolutePosition.Y+d.AbsoluteSize.Y/2)/h.AbsoluteSize.Y
end
end
if not rel or rel<-0.1 or rel>1.1 then
return nil
end
local up=(0.5-rel)*size
if not flat then
up=up+h.StudsOffset.Y+h.StudsOffsetWorldSpace.Y+h.SizeOffset.Y*size+(h.ExtentsOffset.Y+h.ExtentsOffsetWorldSpace.Y)*(s and s:IsA("BasePart")and s.Size.Y/2 or 0)
end
return up
end
local function fO()
local ep=by:FindFirstChild("Plots")or by:FindFirstChild("Bases")
return ep and ep:GetChildren()or{}
end
local function jd(A,player)
local function hq(ab,S)
return aI(ab,{"owner","player","userid"})
and(S==player or S==player.Name or tostring(S)==tostring(player.UserId))
end
for ab,S in pairs(A:GetAttributes())do
if hq(ab,S)then
return 3,"vlastník v "..ab
end
end
local score,bO=0,nil
for g,c in ipairs(B(A))do
cA()
if c:IsA("ValueBase")and hq(c.Name,(c::any).Value)then
return 3,"vlastník v "..c.Name
elseif c:IsA("BillboardGui")and c.Enabled and player==LocalPlayer and am(c.Name)=="yourbase"then
return 3,"značka YourBase"
elseif c:IsA("TextLabel")then
local p=string.lower(U(c.Text))
for g,name in ipairs({player.Name,player.DisplayName})do
if string.sub(p,1,#name)==string.lower(name)and find(string.sub(p,#name+1).."'","^['\226]")then
score,bO=2,"cedule se jménem"
end
end
end
end
return score,bO
end
local function fF(A)
local W={}
local ep=A:FindFirstChild("AnimalPodiums")or aq(A:GetChildren(),function(V)
return aI(V.Name,{"podium","slot","pedestal"})and#V:GetChildren()or nil
end)
for g,aA in ipairs(ep and ep:GetChildren()or{})do
local stand=aA:FindFirstChild("Spawn",true)
local aw,ad=ej(stand or aA)
if(aw or stand)and(stand or tonumber(aA.Name))then
local eM=fZ(stand or aA)or CFrame.new()
local bc=aw and aQ((aw.X+ad.X)/2,ad.Y,(aw.Z+ad.Z)/2)or eM.Position
local fx=aA:FindFirstChild("Claim")
local av=fx and(fx:FindFirstChild("Hitbox",true)or bt(fx))or nil
local al=math.abs(eM.LookVector.Y)<0.9 and eM.LookVector or eM.RightVector
local fg=av and aQ(av.Position.X-bc.X,0,av.Position.Z-bc.Z)or Vector3.zero
fg=fg.Magnitude>0.5 and fg or aQ(al.X,0,al.Z)
insert(W,{
aA=aA,
number=aA.Name,
A=A,
bc=bc,
av=av,
pv=stand and(stand:IsA("PVInstance")and stand:GetPivot()or fZ(stand)),
l=CFrame.lookAt(bc,bc+fg),
})
end
end
return W
end
local function hE(R,ao)
return aQ(R.X-ao.X,0,R.Z-ao.Z).Magnitude
end
local function dm(W,P,cD)
return aq(W,function(slot)
local ec,bn=hE(P,slot.bc),P.Y-slot.bc.Y
return ec<cD and bn>-5 and bn<14 and-ec or nil
end)
end
local function gl(root,P,cD)
local aw,ad=ej(root)
return aw and P.X>aw.X-0.5 and P.X<ad.X+0.5
and P.Z>aw.Z-0.5 and P.Z<ad.Z+0.5
and P.Y>aw.Y-1 and P.Y<ad.Y+cD
end
local function cw()
if not(f.A and f.A.Parent)or f.hL then
local P,K=ft(),0
f.A,f.gk,f.hL=nil,"nenalezena",false
for g,A in ipairs(fO())do
local score,bO=jd(A,LocalPlayer)
if score==0 and P and gl(A,P,200)then
score,bO=1,"stojíš v ní (odhad)"
end
if score>K then
K,f.A,f.gk,f.hL=score,A,bO,score==1
end
end
end
f.W=f.A and fF(f.A)or{}
local dN={}
for g,model in ipairs(f.A and f.A:GetChildren()or{})do
if model:IsA("Model")and(cl(model)or model:FindFirstChildWhichIsA("AnimationController"))then
dN[dm(f.W,model:GetPivot().Position,6)or 0]=true
end
end
for g,placed in ipairs(f.placed)do
if not placed.G then
dN[dm(f.W,placed.slot.bc,2)or 0]=true
end
end
f.bp={}
for g,slot in ipairs(f.W)do
if not dN[slot]then
insert(f.bp,slot)
end
end
local cs=ft()
if cs then
table.sort(f.bp,function(R,ao)
return(R.bc-cs).Magnitude<(ao.bc-cs).Magnitude
end)
end
return f.bp
end
local function gX(root,kA)
local bJ=root:FindFirstChildWhichIsA("Animator",true)
if bJ or not kA then
return bJ
end
local fm=root:FindFirstChildWhichIsA("AnimationController",true)or root:FindFirstChildWhichIsA("Humanoid",true)
if not fm then
fm=Instance.new("AnimationController")
fm.Parent=root
end
bJ=Instance.new("Animator")
bJ.Parent=fm
return bJ
end
local function kU(model)
local bJ=gX(model)
local aP=aq(bJ and bJ:GetPlayingAnimationTracks()or{},function(j)
if not j.Animation or j.Animation.AnimationId==""then
return nil
end
return(aI(j.Name..j.Animation.Name,{"idle"})and 2 or 0)+(j.Looped and 1 or 0)
end)
return aP and{id=aP.Animation.AnimationId,speed=aP.Speed}or nil
end
local function ga(u)
for g,o in ipairs({"grab","sell","place","steal"})do
if aI(U(u.ActionText),{o})then
return o
end
end
return nil
end
local ly={DisplayName="title",Rarity="rarity",Generation="income",Price="price",Mutation="mutation"}
local function fU(h)
local as={}
for g,d in ipairs(B(h))do
if d:IsA("TextLabel")then
local p=U(d.Text)
local gI=ly[d.Name]
or f.bM[am(p)]and"title"
or hU(p)~=iy and"rarity"
or find(p,"/s",1,true)and"income"
or find(p,iQ)and"price"
if gI and not as[gI]then
as[gI]=d
end
as.collect=as.collect or aI(p,{"collect"})and d or nil
end
end
return as
end
local function jU()
local D={r={},aW={},money={},cy={},W={},iu=os.clock()}
local el={aS}
local function hP(model,W)
local e=model:IsA("Model")and cl(model)
if e and bt(model)then
local aC=model:GetPivot()
local r={
e=e,
model=model,
slot=W and dm(W,aC.Position,6)or nil,
}
r.pose=r.slot and r.slot.l:ToObjectSpace(aC)or nil
local L=cC(e)
L.pose=r.pose and gt(r.pose)or L.pose
L.animation=r.slot and kU(model)or L.animation
r.sig=f.sig(model)
if r.slot then
L.sizes=f.top(r.sig)
end
insert(D.r,r)
if#D.r%4==0 then
task.wait()
end
end
end
local function lH(h)
local s=h.Adornee or h.Parent
local l=s and fZ(s)
if not l or h:IsDescendantOf(bC)then
return
end
local as=fU(h)
local j={h=h,s=s,l=l,as=as}
if as.title and as.rarity then
j.e=f.bM[am(U(as.title.Text))]
j.rarity=am(U(as.rarity.Text))
j.lk=not(as.mutation and as.mutation.Visible)
j.r=aq(D.r,function(r)
local P=r.model:GetPivot().Position
local ec,bn=hE(l.Position,P),l.Y-P.Y
return r.e==j.e and ec<8 and bn>-4 and bn<45 and-ec or nil
end)
if j.r then
j.r.mut=as.mutation and as.mutation.Visible and am(U(as.mutation.Text))or nil
local box=h:FindFirstChild("Traits",true)
local imgs,names,w={},{},v.rules.icons or{}
v.rules.icons=w
for g,c in ipairs(box and B(box)or{})do
if c:IsA("ImageLabel")and c.Visible and c.Image~=""then
imgs[c.Image]=true
end
end
for g,c in ipairs(j.r.model:GetChildren())do
local name=string.match(c.Name,"^_Trait%.(.+)$")
if name and w[name]and imgs[w[name]]then
imgs[w[name]]=nil
elseif name then
names[name]=true
end
end
local R,ao=next(imgs),next(names)
if R and ao and not next(imgs,R)and not next(names,ao)then
w[ao]=R
end
end
insert(D.aW,j)
elseif as.price and not as.income then
j.slot=dm(D.W,l.Position,14)
if j.slot then
insert(D.money,j)
end
end
end
local function kg(u)
local l=u.Parent and fZ(u.Parent)
local slot=l and dm(D.W,l.Position,8)
if slot then
if ga(u)=="grab"or ga(u)=="sell"then
v.rules["ui"..ga(u)]={u.UIOffset.X,u.UIOffset.Y}
end
insert(D.cy,{
u=u,
o=ga(u),
slot=slot,
aY=slot.l:PointToObjectSpace(l.Position),
})
end
end
for g,A in ipairs(fO())do
local W=fF(A)
for g,slot in ipairs(W)do
insert(D.W,slot)
end
insert(el,A)
for g,V in ipairs(A:GetChildren())do
cA()
pcall(hP,V,W)
end
end
for g,V in ipairs(by:GetChildren())do
if V:GetAttribute("Index")or V:IsA("Model")and cl(V)then
pcall(hP,V)
insert(el,V)
elseif V.Name=="Debris"then
insert(el,V)
elseif V~=bC and V.Name~="Plots"and(V:IsA("Folder")or V:IsA("Model"))then
for g,c in ipairs(V:GetChildren())do
cA()
if c:IsA("Model")and#D.r<60 then
pcall(hP,c)
end
end
end
end
for g=1,2 do
for g,root in ipairs(el)do
for g,c in ipairs(B(root))do
cA()
if c:IsA("BillboardGui")or c:IsA("SurfaceGui")then
pcall(lH,c)
elseif c:IsA("ProximityPrompt")then
pcall(kg,c)
end
end
end
if#D.aW>0 then
break
end
el={by}
end
f.D=D
end
local dV,di={},{}
local hb,gR,eQ,fy,fR,gv,fq
local jb={
camera=function(g,camera)
return camera.Rotation
end,
bc=function(P,camera)
return CFrame.lookAt(P,camera.Position).Rotation
end,
lM=function(P,camera)
return CFrame.lookAt(P,aQ(camera.X,P.Y,camera.Z)).Rotation
end,
}
do
local function ip(cH)
local cM,dy={cH:GetComponents()},0
for m=4,12 do
local ig=math.floor(cM[m]+0.5)
dy=dy+math.abs(cM[m]-ig)
cM[m]=ig
end
return dy,CFrame.new(0,0,0,table.unpack(cM,4,12))
end
local function jl(dg)
local camera=by.CurrentCamera.CFrame
local K,gj,ie=nil,0,math.huge
for eb,bh in pairs(jb)do
local dz,dp,aY=0,0,nil
for m=1,math.min(#dg,40)do
local s=dg[m].s
if s:IsA("BasePart")and s.Parent then
local dy,gg=ip(bh(s.Position,camera):Inverse()*s.CFrame.Rotation)
if dy<0.25 then
dz,dp,aY=dz+1,dp+dy,gg
end
end
end
if dz>gj or dz>0 and dz==gj and dp<ie then
K,gj,ie={eb=eb,aY=aY},dz,dp
end
end
return K
end
local function fk(j,size)
local s=gH("Sign",size or j.s:IsA("BasePart")and j.s.Size or aQ(0.2,0.2,0.2))
local h=cc(j.h)
for g,c in ipairs(B(h))do
if c:IsA("LuaSourceContainer")then
c:Destroy()
end
end
h.Enabled,h.Adornee,h.Parent=true,s,s
s.Parent=bC
return s,h
end
local fz,kd=10,50
local function gJ(h)
return h.SizingMode==Enum.SurfaceGuiSizingMode.PixelsPerStud
end
local function ln(o,j,camera)
local h,s=j.h,j.s
if h:IsA("SurfaceGui")and h.Parent and s:IsA("BasePart")then
local bR=v.detail[o]or{}
v.detail[o]=bR
local ez=(s.Position-camera.CFrame.Position).Magnitude
bR[tostring(math.floor(ez/fz))]=gJ(h)and h.PixelsPerStud or h.CanvasSize.Y
end
end
local function ls(o,ez,dZ)
local K,gap,aw,ad=nil,math.huge,dZ,dZ
for name,aO in pairs(v.detail[o]or{})do
local aa=(tonumber(name)+0.5)*fz
aw,ad=math.min(aw,aO),math.max(ad,aO)
if math.abs(aa-ez)<gap then
K,gap={aa=aa,aO=aO},math.abs(aa-ez)
end
end
if not K then
return dZ
elseif gap<=fz/2 then
return K.aO
end
return math.clamp(K.aO*K.aa/math.max(ez,1),aw,ad)
end
local function kV(sign,aO)
if sign.aO and math.abs(aO-sign.aO)<0.05 then
return
end
sign.aO=aO
if gJ(sign.h)then
sign.h.PixelsPerStud=aO
else
sign.h.CanvasSize=sign.ic*(aO/sign.ic.Y)
end
end
local function lI(h,d)
if gJ(h)then
return kd
end
local ay=d and d:FindFirstChildWhichIsA("UIStroke")
local share=ay and d.AbsoluteSize.Y>0 and ay.Thickness/d.AbsoluteSize.Y or 0
return h.CanvasSize.Y*math.clamp(share/0.07,1,40)
end
fq=function()
local camera=by.CurrentCamera
if not camera then
return
end
for o,dg in pairs({tag=f.D.aW,money=f.D.money})do
for m=1,math.min(#dg,60)do
pcall(ln,o,dg[m],camera)
end
end
for g,sign in pairs(dV)do
if sign.h then
kV(sign,ls(sign.o,(sign.s.Position-camera.CFrame.Position).Magnitude,sign.dZ))
end
end
end
local function hc(s,bT,h,o,d)
local sign={s=s,bT=bT,P=s.Position}
if h:IsA("SurfaceGui")then
sign.h,sign.o,sign.ic,sign.dZ=h,o,h.CanvasSize,lI(h,d)
end
insert(dV,sign)
fq()
task.delay(0.3,function()
local camera=by.CurrentCamera
if not sign.h or not sign.h.Parent or not camera or(s.Position-camera.CFrame.Position).Magnitude>60 then
return
end
for g,ay in ipairs(B(sign.h))do
local C=ay:IsA("UIStroke")and ay.Parent:IsA("TextLabel")and ay.Parent.AbsoluteSize.Y or 0
if C>0 and ay.Thickness>C*0.16 then
ay.Thickness=C*0.08
H["Obrys"]="ztenčený pojistkou"
end
end
end)
return sign
end
fR=function(sign)
local m=sign and table.find(dV,sign)
if m then
table.remove(dV,m)
sign.s:Destroy()
end
end
local function hk(aJ,to)
local function is(root)
local bf={}
for g,c in ipairs(B(root))do
if c:IsA("UIGradient")then
insert(bf,c)
end
end
return bf
end
local hu,iv=is(aJ),is(to)
for m,O in ipairs(iv)do
if#hu==#iv then
insert(di,{aJ=hu[m],to=O})
end
end
end
local function kO(rarity)
local aR=am(rarity)
local plain=nil
for g,j in ipairs(f.D.aW)do
local w=j.rarity==aR and j.as.rarity
if w and w.Parent then
if w:FindFirstChildWhichIsA("UIGradient")then
return w
end
plain=plain or w
end
end
if plain then
return plain
end
local K,cF=nil,0
for g,c in ipairs(B(aS))do
cA()
if c:IsA("TextLabel")and am(U(c.Text))==aR and not c:FindFirstAncestor("BrainrotSpawnerGui")then
local score=(c:FindFirstChildWhichIsA("UIGradient")and 4 or 0)
+(c:FindFirstChildWhichIsA("UIStroke")and 2 or 0)
+(c.TextColor3~=af and 1 or 0)
if score>cF then
K,cF=c,score
end
end
end
return K
end
local function iU(d,e)
for g,c in ipairs(B(d))do
if c:IsA("UIGradient")then
c:Destroy()
end
end
local ay=d:FindFirstChildWhichIsA("UIStroke")
local w=e.ag.d~="Secret"and kO(e.rarity)or nil
if w and(e.ag.eA or e.ag.la)and not w:FindFirstChildWhichIsA("UIGradient")then
w=nil
end
if not w and e.ag.eA then
local function hard(R,ao)
local bf={}
for g,ai in ipairs({{0,R},{0.249,R},{0.25,ao},{0.75,ao},{0.751,R},{1,R}})do
insert(bf,ColorSequenceKeypoint.new(ai[1],ai[2]))
end
return ColorSequence.new(bf)
end
d.TextColor3=af
for g,ai in ipairs({{d,hard(e.ag.color,e.ag.eA)},ay and{ay,hard(e.ag.eA,e.ag.color)}or nil})do
local cB=Instance.new("UIGradient")
cB.Color,cB.Rotation=ai[2],90
cB.Parent=ai[1]
insert(di,{to=cB,fX=true})
end
if ay then
ay.Color=af
end
H["Barva vzácnosti"]="pruh jako ve hře"
return
end
if w then
H["Barva vzácnosti"]="ze hry, "..w:GetFullName()
d.TextColor3=w.TextColor3
d.TextStrokeColor3=w.TextStrokeColor3
local gn=w:FindFirstChildWhichIsA("UIStroke")
local function ib(aJ,to)
local cB=aJ and to and aJ:FindFirstChildWhichIsA("UIGradient")
if cB then
local O=cc(cB)
O.Parent=to
insert(di,{aJ=cB,to=O})
end
end
ib(w,d)
ib(gn,ay)
if gn and ay then
ay.Color=gn.Color
end
return
end
local ag,aN,color=e.ag,nil,nil
local eW=jz[e.rarity]
for g,S in pairs(type(eW)=="table"and eW or{})do
aN=typeof(S)=="ColorSequence"and S or aN
color=typeof(S)=="Color3"and S or color
end
H["Barva vzácnosti"]=(aN or color)and"Datas.Rarities"or"náhrada podle wiki"
if not aN and ag.eA then
aN=gF({ag.color,ag.color,ag.color,ag.eA,ag.color,ag.color,ag.color})
elseif not aN and ag.la then
aN=gF({k(255,80,80),k(255,234,0),k(0,170,255),k(187,187,255)})
end
d.TextColor3=aN and af or color or ag.color
if aN then
local cB=Instance.new("UIGradient")
cB.Color=aN
cB.Rotation=ag.eA and 90 or 0
cB.Parent=d
insert(di,{to=cB,fX=ag.eA~=nil})
end
if ay then
ay.Color=ag.ar or aj
end
end
local function jo(dL,bH,ds,ey)
local h=Instance.new("BillboardGui")
h.Size,h.LightInfluence,h.MaxDistance=UDim2.fromScale(bH,ds),0,90
for m,C in ipairs(dL)do
local d=Instance.new("TextLabel")
d.Name,d.Text,d.TextColor3,d.Font=C[1],C[2],C[3],ey
d.BackgroundTransparency,d.TextScaled=1,true
d.Position=UDim2.fromScale(0,(m-1)/#dL)
d.Size=UDim2.fromScale(1,1/#dL)
local ay=Instance.new("UIStroke")
ay.Thickness=3
ay.Parent=d
d.Parent=h
end
return{h=h,s=bC}
end
local function eJ(p,kD)
local bP,bU=find(p,iQ)
local aU="$"..dM(kD)
return bP and string.sub(p,1,bP-1)..aU..string.sub(p,bU+1)or aU
end
f.safe=function(name,cx,...)
local Q,aE=pcall(cx,...)
if not Q then
H[name]=tostring(aE)
end
end
f.style=function(d,T,row)
local ay,src=d:FindFirstChildWhichIsA("UIStroke"),nil
for g,j in ipairs(f.D.aW)do
local w=j.as.mutation
if w and w.Parent and w.Visible and am(U(w.Text))==am(T.show)then
src=w
break
end
end
local gn=src and src:FindFirstChildWhichIsA("UIStroke")
if src then
d.RichText,d.Text,d.TextColor3=src.RichText,src.Text,src.TextColor3
for g,ai in ipairs({{src,d},{gn or false,ay}})do
local cB=ai[1]and ai[1]:FindFirstChildWhichIsA("UIGradient")
if cB then
local O=cc(cB)
O.Parent=ai[2]
insert(di,{aJ=cB,to=O})
end
end
if gn then
ay.Color=gn.Color
end
elseif T.rich then
d.RichText,d.Text=true,T.rich
elseif T.name=="YinYang"then
local O=d:Clone()
local cut,gap,y,ds=0.5-0.35*row/18,0.09*row/18,d.Position.Y.Scale,d.Size.Y.Scale
d.Text,O.Text="Yin","Yang"
d.TextColor3,ay.Color=aj,af
d.TextXAlignment,O.TextXAlignment=Enum.TextXAlignment.Right,Enum.TextXAlignment.Left
d.Position,d.Size=UDim2.fromScale((cut-gap)/2,y),UDim2.fromScale(cut-gap,ds)
O.Position,O.Size=UDim2.fromScale((1+cut+gap)/2,y),UDim2.fromScale(1-cut-gap,ds)
O.Parent=d.Parent
elseif T.seq or T.name=="Phantom"then
local cB=Instance.new("UIGradient")
cB.Color,cB.Rotation=T.seq or gF({af,k(130,130,135)}),T.seq and 0 or 60
cB.Parent=d
d.TextColor3=af
end
if T.name=="Rainbow"then
f.live[d]=src or false
end
H["Text mutace"]=src and"ze hry"or T.rich and"Datas.Mutations"or"barva podle obrázků"
end
hb=function(placed)
local e,model,aW=placed.e,placed.model,f.D.aW
local L=cC(e)
local I=aq(aW,function(j)
return j.h.Parent and(j.e==(e.base or e)and 1000 or 0)
+(j.rarity==am(e.rarity)and 500 or 0)
+(j.r and j.r.slot and 2000 or 0)
+(j.r and j.r.slot and j.r.slot.A==f.A and 200 or 0)
+(j.lk and 50 or 0)or nil
end)
local as,row=I and I.as or{},v.rules.pitch or 0.78
pcall(function()
local step=f.rowAt(I.h,as.income,I.s)-f.rowAt(I.h,as.price,I.s)
if step>0.5 and step<1.3 then
row,v.rules.pitch=step,step
end
end)
local list={
{"DisplayName",e.name,as.title,af},
{"Rarity",e.rarity,nil,e.ag.color},
{"Generation","$"..dM(e.income).."/s",as.income,k(255,236,70)},
{"Price","$"..dM(e.price),as.price,k(150,255,40)},
}
if e.traits and#e.traits>0 then
insert(list,1,{"Traits",h=1.33})
end
if e.mutation then
insert(list,1,{"Mutation",f.M[e.mutation].show,nil,f.M[e.mutation].color or af})
end
local total=0
for g,C in ipairs(list)do
C.y=total+(C.h or 1)/2
total=total+(C.h or 1)
end
local s=gH("Sign",aQ(0.2,0.2,0.2))
local h=Instance.new("BillboardGui")
h.Size,h.LightInfluence,h.MaxDistance=UDim2.fromScale(18,total*row),0,100
for m,C in ipairs(list)do
if C.h then
f.icons(h,e.traits,C.y/total,1.1*row/18,1.1/total,1.35*row/18)
continue
end
local d,like=Instance.new("TextLabel"),C[3]
d.Name,d.Text=C[1],C[2]
d.BackgroundTransparency,d.TextScaled=1,true
d.TextColor3=like and like.TextColor3 or C[4]
d.Font=Enum.Font.GothamBlack
pcall(function()
d.FontFace=(like or as.title).FontFace
end)
d.AnchorPoint=Vector2.new(0.5,0.5)
d.Position=UDim2.fromScale(0.5,C.y/total)
d.Size=UDim2.fromScale(1,1.18/total)
local ay=Instance.new("UIStroke")
ay.Color=aj
ay.Parent=d
d.Parent=h
end
h.Adornee,h.Parent=s,s
s.Parent=bC
iU(h:FindFirstChild("Rarity"),e)
if e.mutation then
f.safe("Text mutace",f.style,h:FindFirstChild("Mutation"),f.M[e.mutation],row)
end
placed.rise=total*row/2
local Q,gauge=pcall(f.gauge,model)
placed.gauge=Q and gauge or nil
local g,top=pcall(placed.gauge or tostring)
placed.top=type(top)=="number"and top-model:GetPivot().Position.Y or nil
s.Position=f.tagAt(placed)
placed.tag=hc(s,nil,h,"tag",nil)
placed.jj=h
f.ink(h,row)
H["Nápis"]=I and"písmo ze hry"or"náhradní písmo"
end
fy=function(placed)
local d=placed.ik
if d then
d.Text=eJ(d.Text,placed.cv)
end
end
eQ=function(placed)
fR(placed.money)
placed.money,placed.ik=nil,nil
end
gR=function(placed)
eQ(placed)
placed.inked=nil
local slot=placed.slot
placed.cv,placed.iR=0,os.clock()
local I=aq(f.D.money,function(j)
return j.h.Parent and(j.as.collect and 100 or 0)
+(j.slot.number==slot.number and 50 or 0)
+(j.slot.A==f.A and 20 or 0)or nil
end)
local s,h,bT
if I then
s,h=fk(I)
local l=I.slot.l:ToObjectSpace(I.l)
if I.slot.av and slot.av then
l=l+slot.l:PointToObjectSpace(slot.av.Position)
-I.slot.l:PointToObjectSpace(I.slot.av.Position)
end
s.CFrame=slot.l*l
hk(I.h,h)
if h:IsA("SurfaceGui")and ip(l.Rotation)>0.03 then
bT=jl(f.D.money)
end
H["Collect"]="ze hry, "..I.h:GetFullName()
else
s,h=fk(jo({
{"Title","Collect",k(255,250,225)},
{"Amount","$0",k(120,255,60)},
},6,2.48,Enum.Font.SourceSansBold))
s.Position=f.pad(slot)+aQ(0,2.35,0)
placed.inked=h
f.ink(h,1.24)
H["Collect"]="NÁHRADA, ve hře jsem žádný neviděl"
end
for g,d in ipairs(B(h))do
if d:IsA("TextLabel")and aI(U(d.Text),{"offline"})then
d:Destroy()
end
end
placed.ik=fU(h).price
placed.money=hc(s,bT,h,"money",I and I.as.price)
fy(placed)
end
gv=function(o,e,slot)
local I=aq(f.D.cy,function(j)
return j.u.Parent and(j.o==o and 100 or 0)+(j.slot.A==f.A and 10 or 0)or nil
end)
local aL=I and I.o==o
local u=I and cc(I.u)or Instance.new("ProximityPrompt")
u:ClearAllChildren()
for g,tag in ipairs(u:GetTags())do
u:RemoveTag(tag)
end
for name,S in pairs(u:GetAttributes())do
if typeof(S)~="Color3"and not aI(name,{"color","theme","style"})then
u:SetAttribute(name,nil)
end
end
if not I then
u.HoldDuration=0.5
u.MaxActivationDistance=9
u.RequiresLineOfSight=false
end
if not aL then
u.KeyboardKeyCode=o=="sell"and Enum.KeyCode.F or Enum.KeyCode.E
local ui=v.rules["ui"..o]
u.UIOffset=ui and Vector2.new(ui[1],ui[2])or Vector2.new(0,o=="sell"and-72 or 0)
u.ObjectText=o=="grab"and e.name or""
u.ActionText=o=="grab"and"Grab"or o=="place"and"Place"or"Sell: $0"
elseif f.bM[am(U(u.ObjectText))]then
u.ObjectText=e.name
end
if o=="sell"then
u.ActionText=eJ(u.ActionText,(e.price or 0)/2)
end
u.Enabled=true
H["Prompt "..o]=aL and"ze hry"or I and"podle jiného promptu"or"NÁHRADA"
local spot=slot and slot.aA:FindFirstChild("PromptAttachment",true)
spot=spot and spot:IsA("Attachment")and slot.l:PointToObjectSpace(spot.WorldPosition)or nil
H["Místo promptu"]=I and"jako skutečný"or spot and"úchyt podstavce"or"odhad"
return u,I and I.aY or spot or aQ(0,2.5,0)
end
local aN={sell=k(120,18,24)}
ba(hN.PromptShown:Connect(function(u)
local o=ga(u)
if o~="grab"and o~="sell"and o~="place"then
return
end
task.wait(0.12)
pcall(function()
local kQ=U(u.ActionText)
for g,h in ipairs(B(aS))do
if h:IsA("BillboardGui")and h.Adornee==u.Parent then
local gS=false
for g,d in ipairs(B(h))do
gS=gS or d:IsA("TextLabel")and find(U(d.Text),kQ,1,true)~=nil
end
local z=gS and aq(B(h),function(c)
return c:IsA("Frame")and c.BackgroundTransparency<0.9 and c.AbsoluteSize.X*c.AbsoluteSize.Y or nil
end)
if z and not u:IsDescendantOf(bC)then
aN[o]=z.BackgroundColor3
elseif z and aN[o]then
z.BackgroundColor3=aN[o]
end
end
end
end)
end))
end
local fw={
grab={"grab","grabbed","pickup"},
place={"place","placed","placebrainrot"},
sell={"sell","sold","sellbrainrot"},
collect={"collect","collected","claim","collectcash"},
success={"success","tradecompleted"},
error={"error","fail"},
request={"traderequest","tradeinvite","invite","notification","notify"},
click={"click","uiclick","buttonclick","select"},
}
local jW={success=3.325,error=0.752}
local lb={success=true,error=true,request=true,click=true}
local iq,br,iN,bz,cJ
do
local cN,eg,fo={},nil,nil
iq=function()
for g,root in pairs({gM,fJ})do
for g,c in pairs(B(root))do
cA()
if c:IsA("Sound")then
fo(c)
local name=am(c.Name)
local gK,bi=jW[name],cN[name]
if bs or not gK or not bi then
cN[name]=c
else
pcall(function()
aB("ContentProvider"):PreloadAsync({bi,c})
end)
cN[name]=math.abs(c.TimeLength-gK)<math.abs(bi.TimeLength-gK)and c or bi
end
end
end
end
end
local function jq(T)
return{id=T.SoundId,volume=T.Volume,speed=T.PlaybackSpeed}
end
br=function(o)
local noise=v.sounds.noise or{}
local K,hT=nil,0
for id,eX in pairs(v.sounds[o]or{})do
local bS=eX.n-(noise[id]and noise[id].n or 0)+(aI(eX.name,fw[o])and 0.5 or 0)
if bS>hT then
K,hT={id=id,volume=eX.volume,speed=eX.speed},bS
end
end
if K then
return K,"naučený ze hry"
elseif lb[o]and(v.heard[o]or 0)>=2 then
return nil,"hra tu nic nehraje"
end
for g,name in pairs(fw[o])do
if cN[name]then
return jq(cN[name]),"podle jména"
end
end
return nil,"zatím neznám, mlčím"
end
iN=function(e)
local T=cN[am(e.ab)]or cN[am(e.name)]
if T then
return jq(T)
end
return nil
end
bz=function(w)
if not w then
return
end
local T=Instance.new("Sound")
T.SoundId=w.id
T.Volume=w.volume
T.PlaybackSpeed=w.speed
T.Parent=gM
T:Play()
task.delay(12,function()
T:Destroy()
end)
end
cJ=function(o)
if eg or bs then
return
end
local heard={}
eg=heard
task.wait(0.8)
eg=nil
v.heard[o]=(v.heard[o]or 0)+1
local bS=v.sounds[o]or{}
v.sounds[o]=bS
for id,T in pairs(heard)do
bS[id]={
n=(bS[id]and bS[id].n or 0)+1,
name=T.Name,
volume=T.Volume,
speed=T.PlaybackSpeed,
}
end
end
local function bm(T)
if eg and not T.Looped and T.SoundId~=""then
eg[T.SoundId]=T
end
end
fo=function(T)
if not bs then
ba(T.Played:Connect(function()
bm(T)
end))
end
end
for g,root in pairs({by,gM,aS})do
ba(root.DescendantAdded:Connect(function(c)
if c:IsA("Sound")then
fo(c)
if c.IsPlaying then
bm(c)
end
end
end))
end
ba(aB("UserInputService").InputBegan:Connect(function(ax)
if not bs and ax.UserInputType==Enum.UserInputType.Touch or not bs and ax.UserInputType==Enum.UserInputType.MouseButton1 then
for g,c in ipairs(aS:GetGuiObjectsAtPosition(ax.Position.X,ax.Position.Y))do
if c:IsA("GuiButton")and c.AbsoluteSize.X<400 and not c:FindFirstAncestor("BrainrotSpawnerTrade")then
cJ("click")
return
end
end
end
end))
ba(hN.PromptTriggered:Connect(function(u,player)
local o=ga(u)
if o and o~="steal"and player==LocalPlayer and not u:IsDescendantOf(bC)then
cJ(o)
end
end))
end
local J,df
local function hF(root,id,speed,ku)
local animation=Instance.new("Animation")
animation.AnimationId=id
local Q,aX=pcall(function()
local aP=gX(root,true):LoadAnimation(animation)
aP.Looped=true
aP.Priority=ku
aP:Play()
aP:AdjustSpeed(speed)
return aP
end)
return Q and aX or nil,not Q and tostring(aX)or nil
end
local function ii(placed)
local e=placed.e
local w=nil
for g,root in pairs({dc("Animations","Animals",e.ab)or false,dc("Animations","Animals",e.name)or false,e.model or false})do
local gN=root and(root:IsA("Animation")and root or root:FindFirstChild("Idle",true))
if gN and gN:IsA("Animation")and gN.AnimationId~=""then
w={id=gN.AnimationId,speed=1}
break
end
end
w=w or cC(e).animation
if not w then
H["Animace"]="nenalezena"
return
end
local g,aE=hF(placed.model,w.id,w.speed>0 and w.speed or 1,Enum.AnimationPriority.Idle)
H["Animace"]=aE or w.id
end
local function hH(placed,slot)
local model=placed.model
local off=f.spot(placed.e,slot)
model:PivotTo((off and slot.pv or slot.l)*(off or CFrame.new()))
if not off then
local box,at=f.box(model),model:GetPivot()
model:PivotTo(at+aQ(0,f.floor(slot)-at.Position.Y-box[3]+box[2],0))
end
placed.slot=slot
if placed.an then
placed.an.Position=slot.l:PointToWorldSpace(placed.ho)
end
if placed.tag then
placed.tag.P=f.tagAt(placed)
placed.tag.s.Position=placed.tag.P
end
end
local G,he=nil,{}
local function jQ(be,root)
for g,part in pairs(root:GetConnectedParts(true))do
local model=part:FindFirstAncestorWhichIsA("Model")
while model and model~=be do
if cl(model)then
return model,cl(model)
end
model=model:FindFirstAncestorWhichIsA("Model")
end
end
return nil,nil
end
local function kK(player)
local be,root,ah=fh(player)
if not be or(G and player==LocalPlayer)then
return
end
local bj=he[player]or{iL={}}
he[player]=bj
local bJ=gX(be)
local iC=bJ and bJ:GetPlayingAnimationTracks()or{}
local model,e=jQ(be,root)
if not model and not player:GetAttribute("Stealing")then
bj.gA,bj.bY,bj.speed=nil,false,ah.WalkSpeed
for g,aP in pairs(iC)do
bj.iL[aP.Animation and aP.Animation.AnimationId or""]=true
end
return
end
bj.gA=bj.gA or os.clock()
if bj.bY or not bj.speed or os.clock()-bj.gA<0.8 then
return
end
bj.bY=true
local hold=aq(iC,function(aP)
if aP.Animation and not bj.iL[aP.Animation.AnimationId]then
return aP.Looped and 2 or 1
end
return nil
end)
local ratio=ah.WalkSpeed/math.max(bj.speed,0.1)
for g,ab in pairs({e and e.ab or"*","*"})do
local dQ=v.carry[ab]or{}
local aC=model and model:GetPivot()
v.carry[ab]={
pose=aC and gt(root.CFrame:ToObjectSpace(aC))or dQ.pose,
bottom=aC and ej(model).Y-root.Position.Y or dQ.bottom,
animation=hold and hold.Animation.AnimationId or dQ.animation,
ratio=ratio>0.1 and ratio<0.99 and ratio or dQ.ratio,
}
end
end
local function jZ()
local ex=dc("Animations")
local bf=aq(ex and B(ex)or{},function(c)
if not c:IsA("Animation")or c:FindFirstAncestor("Animals")then
return nil
end
return aI(c.Name,{"carry","hold"})and 2 or aI(c.Name,{"steal","grab"})and 1 or nil
end)
return bf and bf.AnimationId or nil
end
local function gc(ke)
for g,placed in pairs(f.placed)do
for g,u in pairs(placed.cy)do
u.Enabled=ke
end
end
end
local function fn(slot)
local placed,ah=G.placed,G.ah
G.dI:Destroy()
if G.hold then
G.hold:Stop(0.15)
end
if ah.Parent then
local bD:any=ah
bD.WalkSpeed=G.hW
bD[G.et]=G.jump
end
G,placed.G=nil,false
placed.jj.Enabled=true
gc(true)
if slot then
hH(placed,slot)
gR(placed)
end
end
local function jK(placed)
local be,g,ah=fh(LocalPlayer)
if G or not be or not placed.model.Parent then
return
end
local e=placed.e
local ac,dG=v.carry[e.ab],v.carry["*"]
local gq=ac and ac.pose and ac or dG or{}
local aC=placed.model:GetPivot()
local il=aC.Y-ej(placed.model).Y
local l=fl(gq.pose)
if l and gq~=ac then
l=CFrame.new(l.X,(gq.bottom or 2.5)+il,l.Z)*l.Rotation
end
l=l or CFrame.new(0,2.5+il,0)*placed.slot.l.Rotation:ToObjectSpace(aC.Rotation)
local dI=Instance.new("Folder")
dI.Name="PlaceMarkers"
local hC=cw()
insert(hC,placed.slot)
for g,slot in pairs(hC)do
local u,aY=gv("place",e,slot)
local fu=gH("Place",aQ(1,1,1))
fu.Position=slot.l:PointToWorldSpace(aY)
u.Parent=fu
u.Triggered:Connect(function()
df(function()
if G and G.placed==placed then
fn(slot)
bz(br("place"))
J("good",e.name.." je položený.")
end
end)
end)
fu.Parent=dI
end
dI.Parent=bC
eQ(placed)
gc(false)
placed.G=true
placed.jj.Enabled=false
local ratio=ac and ac.ratio or dG and dG.ratio
local hold=ac and ac.animation or dG and dG.animation or jZ()
H["Nošení"]=string.format("%s, rychlost %.2f%s",ac and"naučeno u stejného"or dG and"naučeno u jiného"or"podle wiki",ratio or 20/34,hold and""or", bez animace")
local et=ah.UseJumpPower and"JumpPower"or"JumpHeight"
local jump=(ah::any)[et]
G={
placed=placed,
dI=dI,
l=l,
ah=ah,
hW=ah.WalkSpeed,
et=et,
jump=jump,
ratio=ratio or 20/34,
hold=hold and hF(be,hold,1,Enum.AnimationPriority.Action)or nil,
}
local bD:any=ah
bD[et]=jump*(ah.UseJumpPower and math.sqrt(0.6)or 0.6)
bz(br("grab"))
J("info","Neseš "..e.name..". Polož ho na volné místo.")
end
local function eK(placed)
local m=table.find(f.placed,placed)
if not m then
return
end
if G and G.placed==placed then
fn(nil)
end
table.remove(f.placed,m)
eQ(placed)
fR(placed.tag)
placed.model:Destroy()
placed.an:Destroy()
end
local function kf(placed)
placed.an=gH("Prompts",aQ(0.2,0.2,0.2))
for g,o in pairs({"grab","sell"})do
local u,aY=gv(o,placed.e,placed.slot)
u.Parent=placed.an
placed.ho=aY
insert(placed.cy,u)
u.Triggered:Connect(function()
df(function()
if o=="grab"then
jK(placed)
else
eK(placed)
bz(br("sell"))
J("info",placed.e.name.." je pryč. Peníze se nepřičetly.")
end
end)
end)
end
placed.an.Position=placed.slot.l:PointToWorldSpace(placed.ho)
placed.an.Parent=bC
end
local function kx(e,model)
local L,sig,src=cC(e),f.sig(model),f.src[e.base or e]
local same=L.sizes and f.ratio(L.sizes,sig)
if same then
return math.abs(same-1)<0.07 and 1 or same,"změřená u stejného"
end
local index=e.w=="okno hry"
local rule="size"..(index and src or tostring(e.w))
local raw,unscaled={},{}
for g,r in ipairs(f.D.r)do
local template=nil
if index then
template=f.src[r.e]==src and bx[r.e]or nil
elseif r.e.w==e.w then
template=r.e.model
end
if template and r.sig and bt(template)then
f.sigs[template]=f.sigs[template]or f.sig(template)
local ratio=f.ratio(r.sig,f.sigs[template])
if ratio then
insert(raw,ratio)
insert(unscaled,ratio*(template:IsA("Model")and template:GetScale()or 1))
end
end
end
local kept,keptShare=f.agree(raw)
local base,baseShare=f.agree(unscaled)
if#raw>1 and math.max(keptShare,baseShare)>=0.6 then
v.rules[rule]=keptShare>=baseShare and{kept=true,k=kept}or{kept=false,k=base}
elseif#raw==1 and not v.rules[rule]then
if math.abs(kept-1)<0.08 then
return 1,"podle jednoho dalšího"
elseif math.abs(base-1)<0.08 then
return 1/model:GetScale(),"podle jednoho dalšího"
end
end
local known=v.rules[rule]
if known then
return known.kept and known.k or known.k/model:GetScale(),"podle ostatních, vzorků "..#raw
end
if index and src=="gui"then
local q={}
for en,template in pairs(bx)do
if f.src[en]=="gui"and template:IsA("Model")and#q<80 then
local size=template:GetExtentsSize()
insert(q,math.max(size.X,size.Y,size.Z))
end
end
if#q>9 and f.middle(q,0.8)/f.middle(q,0.2)<1.3 then
return 1/model:GetScale(),"Index je zmenšuje, vráceno zpět"
end
end
return 1,"původní z hry"
end
f.kid=function(root,name,head,strict)
local want,K,count=am(name),nil,0
for g,c in ipairs(root and root:GetChildren()or{})do
local p=c.Name
if head then
p=string.match(p,"^_Trait%.(.+)$")
end
p=p and am(p)or""
if p==want then
return c
elseif not strict and math.min(#p,#want)>math.max(#p,#want)*0.6 and(find(p,want,1,true)or find(want,p,1,true))then
K,count=c,count+1
end
end
return count==1 and K or nil
end
f.got=function(model,name)
return model:FindFirstChild("_Trait."..name)or f.kid(model,name,true)
end
f.ends=function(dt)
if dt:IsA("JointInstance")or dt:IsA("WeldConstraint")then
return"Part0","Part1"
elseif dt:IsA("Constraint")or dt:IsA("Beam")or dt:IsA("Trail")then
return"Attachment0","Attachment1"
end
return nil
end
f.shift=function(c,cR)
if c:IsA("PVInstance")then
c:PivotTo(cR*c:GetPivot())
else
for g,c in ipairs(c:GetChildren())do
f.shift(c,cR)
end
end
end
f.parts=function(root,most)
local q=root:IsA("BasePart")and{root}or{}
for g,c in ipairs(B(root))do
if c:IsA("BasePart")and c.Transparency<(most or 2)then
insert(q,c)
end
end
return q
end
f.finish=function(model,c)
for g,part in ipairs(f.parts(c))do
part.Anchored,part.CanCollide,part.CanTouch,part.CanQuery=true,false,false,false
end
for g,x in ipairs(B(c))do
if x:IsA("LuaSourceContainer")then
x:Destroy()
end
end
c.Parent=model
return true
end
f.graft=function(from,model,name)
local whole=cc(from)
local T=whole and f.got(whole,name)
if not T then
return false
end
whole:PivotTo(model:GetPivot())
local function body(root,cx)
local skip,count={},{}
for g,c in ipairs(B(root))do
if skip[c.Parent]or string.sub(c.Name,1,7)=="_Trait."then
skip[c]=true
elseif c:IsA("BasePart")or c:IsA("Attachment")then
local ab=c.ClassName..c.Name
count[ab]=(count[ab]or 0)+1
cx(c,ab..count[ab])
end
end
end
local box,map,links,moved={},{},{},false
body(model,function(c,ab)
box[ab]=c
end)
body(whole,function(c,ab)
map[c]=box[ab]
end)
local function mine(c)
return c~=nil and(c==T or c:IsDescendantOf(T))
end
for g,dt in ipairs(B(whole))do
local R,ao=f.ends(dt)
if R and(mine(dt)or mine(dt[R])or mine(dt[ao]))then
insert(links,dt)
local out=map[dt[R]or 0]and dt[R]or map[dt[ao]or 0]and dt[ao]
if out and not moved and not dt:IsA("Beam")and not dt:IsA("Trail")then
moved=true
f.shift(T,fZ(map[out])*fZ(out):Inverse())
end
end
end
for g,dt in ipairs(links)do
for g,ab in ipairs({f.ends(dt)})do
local c=map[dt[ab]or 0]
if c then
dt[ab]=c
end
end
if not mine(dt)then
dt.Parent=T
end
end
f.finish(model,T)
whole:Destroy()
return true
end
f.hold=function(model,c,one)
local eU,q,done={},{},{}
for g,dt in ipairs(B(c))do
if f.ends(dt)=="Part0"then
local R,ao=dt.Part0,dt.Part1
if R and ao and R:IsDescendantOf(c)and ao:IsDescendantOf(c)then
eU[R],eU[ao]=eU[R]or{},eU[ao]or{}
insert(eU[R],ao)
insert(eU[ao],R)
else
dt:Destroy()
end
end
end
for g,part in ipairs(f.parts(c))do
if not done[part]then
done[part]=true
insert(q,part)
local fV={part}
while#fV>0 do
for g,aV in ipairs(eU[table.remove(fV)]or{})do
if not done[aV]then
done[aV]=true
insert(fV,aV)
end
end
end
end
end
for g,part in ipairs(q)do
local gg=Instance.new("WeldConstraint")
gg.Part0=one or aq(ee(model),function(aV)
return aV.Transparency<0.9 and-(aV.Position-part.Position).Magnitude or nil
end)or bt(model)
gg.Part1=part
gg.Parent=part
end
end
f.crown=function(model)
return aq(ee(model),function(part)
return part.Transparency<0.7 and(select(2,ej(part))).Y or nil
end)or bt(model)
end
f.wrap=function(T,name)
local c=cc(T)
if c and not c:IsA("Model")then
local O=c
c=Instance.new("Model")
O.Parent=c
end
if c then
c.Name="_Trait."..name
end
return c
end
f.put=function(model,c,into,P)
local aw,ad=ej(c,into*ef(c))
f.shift(c,model:GetPivot()*CFrame.new(P-(aw+ad)/2)*into)
end
f.trans=function(from,T,model,name)
local into,zero=from:GetPivot():Inverse(),CFrame.new()
local aw,ad=ej(from,zero)
local bP,bU=ej(model,zero)
local cP,cU=ej(T,into*ef(T))
local c=f.wrap(T,name)
if not c or not aw or not bP then
return false
elseif not cP then
return f.finish(model,c)
end
local C,S,to,Z=(aw+ad)/2,(ad-aw)/2,(bP+bU)/2,(bU-bP)/2
local P,half=(cP+cU)/2,(cU-cP)/2
local x,z,one=P.X-C.X,P.Z-C.Z,bt(model)
if#f.parts(T,0.95)==0 then
local k=math.clamp(Z.Magnitude/S.Magnitude,0.4,3)
c:ScaleTo(c:GetScale()*k)
f.put(model,c,into,aQ(to.X+x*k,bP.Y+(P.Y-aw.Y)/S.Y*Z.Y,to.Z+z*k))
elseif math.abs(x)>S.X or math.abs(z)>S.Z then
local function side(at,R,ao)
return math.abs(at)>R and at+(ao-R)*math.sign(at)or at/R*ao
end
local y=P.Y-aw.Y
f.put(model,c,into,aQ(to.X+side(x,S.X,Z.X),bP.Y+(y-half.Y<S.Y*0.7 and y or y/S.Y*Z.Y),to.Z+side(z,S.Z,Z.Z)))
elseif P.Y>ad.Y-S.Y*0.5 then
one=f.crown(model)
local k=math.clamp((Z.X+Z.Z)/(S.X+S.Z),0.5,2)
c:ScaleTo(c:GetScale()*k)
local head=model:GetPivot():PointToObjectSpace(one.Position)
f.put(model,c,into,aQ(head.X,bU.Y+(cP.Y-ad.Y+half.Y)*k,head.Z))
else
return false
end
f.hold(model,c,one)
return f.finish(model,c)
end
f.boxes=function()
if not f.crates then
f.crates={}
local function look(root,depth)
for g,c in ipairs(root:GetChildren())do
cA()
if aI(c.Name,{"trait"})and not c:IsA("LuaSourceContainer")then
if root.Name~="Animations"then
insert(f.crates,c)
end
elseif depth<3 and c:IsA("Folder")then
look(c,depth+1)
end
end
end
look(fJ,1)
end
return f.crates
end
f.find=function(box,e,name)
local function own(root)
return f.kid(root,e.ab,false,true)or f.kid(root,e.name,false,true)
end
local mine=own(box)
local c=mine and f.kid(mine,name)
if c then
return c,true
end
local all=f.kid(box,name)
if all then
c=own(all)
if c then
return c,true
end
for g,c in ipairs(all:GetChildren())do
if f.bM[am(c.Name)]or c.Name=="_Template"then
return all:FindFirstChild("_Template"),false
end
end
end
return all,false
end
f.fit=function(model,name,asset,own,l)
local c=f.wrap(asset,name)
if not c then
return false
end
local kin=nil
for g,part in ipairs(c:GetChildren())do
local spot=part:IsA("BasePart")and model:FindFirstChild(part.Name,true)
if spot and spot:IsA("Attachment")then
kin=kin or{}
kin[part]=spot
end
end
for g,part in ipairs(f.parts(c))do
local stem,n=string.match(part.Name,"^(.-)%s?(%d)$")
if part.Name=="VfxInstance"then
part.Transparency=1
elseif kin and kin[part]then
part.CFrame=fZ(kin[part])
elseif kin or not own and stem and n~="1"and c:FindFirstChild(stem)then
part:Destroy()
end
end
if kin then
f.hold(model,c)
return f.finish(model,c)
end
local aw,ad=ej(model,CFrame.new())
local mid,size=(aw+ad)/2,ad-aw
if#f.parts(c)==0 then
local part=gH("Area",size)
part.CFrame=model:GetPivot()*CFrame.new(mid)
for g,O in ipairs(c:GetChildren())do
for g,x in ipairs(O:IsA("Folder")and O:GetChildren()or{O})do
x.Parent=part
end
end
part.Parent=c
f.hold(model,c,bt(model))
return f.finish(model,c)
end
for g,x in ipairs(B(c))do
if x:IsA("ParticleEmitter")or x:IsA("Beam")or x:IsA("Trail")or x:IsA("Light")then
x.Enabled=true
end
end
if own then
local near,twins=nil,{}
for g,part in ipairs(f.parts(c))do
for g,aV in ipairs(ee(model))do
if aV.Name==part.Name and(aV.Size-part.Size).Magnitude<aV.Size.Magnitude*0.03 then
if not near then
near=true
f.shift(c,aV.CFrame*part.CFrame:Inverse())
end
insert(twins,part)
break
end
end
end
for g,part in ipairs(#twins>1 and twins or{})do
part.Transparency=1
end
if not near then
c:PivotTo(model:GetPivot())
end
local bP,bU=ej(c,model:GetPivot():Inverse()*ef(c))
local off,room=((bP+bU)/2-mid),(bU-bP+size)/2
if math.abs(off.X)>room.X+size.X or math.abs(off.Y)>room.Y+size.Y*0.5 or math.abs(off.Z)>room.Z+size.Z then
return false
end
f.hold(model,c)
return f.finish(model,c)
end
local p,g,box=am(name),c:GetBoundingBox()
if#f.parts(c,0.95)==0 then
c:ScaleTo(c:GetScale()*math.clamp(size.Magnitude/box.Magnitude,0.4,3))
f.put(model,c,CFrame.new(),mid)
f.hold(model,c,bt(model))
return f.finish(model,c)
end
local k=math.min(1,size.Magnitude*0.6/box.Magnitude)
local one=bt(model)
if aI(p,{"taco","hat","ears","grave","tomb","skibidi","gum","halo","ufo","sombrero","10b","26","year","1yr","strawberry","horn"})then
one=f.crown(model)
c:ScaleTo(c:GetScale()*k)
local head=model:GetPivot():PointToObjectSpace(one.Position)
f.put(model,c,CFrame.new(),aQ(head.X,ad.Y+box.Y*k*(aI(p,{"halo","ufo","10b","26","year","1yr"})and 0.7 or 0.35),head.Z))
elseif aI(p,{"pet","egg","bee","ball","granny","burger","key","bull","lightning","sun","bear","vampire","witchsk"})then
c:ScaleTo(c:GetScale()*k)
local side=model:GetPivot():VectorToObjectSpace(l.RightVector)*(aI(p,{"balloon","sun"})and 1 or-1)
local wide=math.abs(side.X)*size.X+math.abs(side.Z)*size.Z+math.max(box.X,box.Z)*k
f.put(model,c,CFrame.new(),mid+side*wide*0.5+aQ(0,(aI(p,{"bee","balloon","sun"})and size.Y*0.8 or box.Y*k)/2-(aI(p,{"bee","balloon","sun"})and 0 or size.Y/2),0))
else
return false
end
f.hold(model,c,one)
return f.finish(model,c)
end
f.charm=function(e,model,name,l)
local from,other=nil,nil
for g,r in ipairs(f.D.r)do
local c=r.model.Parent and f.got(r.model,name)
if c then
if r.e==e.base then
from=r.model
break
end
other=other or{r.model,c}
end
end
if from and f.graft(from,model,name)then
return"přesně podle skutečného"
end
local how=nil
for g,box in ipairs(f.boxes())do
local asset,own=f.find(box,e,name)
if asset and f.fit(model,name,asset,own,l)then
how=(how and how.." + "or"")..box:GetFullName()..(own and" pro tento druh"or"")
end
end
if how then
return how
end
return other and f.trans(other[1],other[2],model,name)and"podle "..other[1].Name or nil
end
f.has=function(fn,depth)
local Q,T=pcall((debug::any).getconstants or getconstants,fn)
for g,S in pairs(Q and type(T)=="table"and T or{})do
if type(S)=="string"and string.sub(S,1,6)=="_Trait"then
return true
end
end
if depth>0 then
Q,T=pcall((debug::any).getprotos or getprotos,fn)
for g,p in pairs(Q and type(T)=="table"and T or{})do
if f.has(p,depth-1)then
return true
end
end
end
return false
end
f.names=function()
local q={}
for g,root in ipairs({f.AS,bg or{},gQ("Shared","Traits")or{}})do
for g,T in ipairs({root,(getmetatable(root)or{}).__index or{}})do
for name,fn in pairs(type(T)=="table"and T or{})do
if type(name)=="string"and type(fn)=="function"and not aI(name,{"remove","clear","get","has","random","roll"})then
local score=(f.has(fn,1)and 3 or 0)+(aI(name,{"trait"})and aI(name,{"apply","attach","add","create","equip","set"})and 1 or 0)
if score>0 then
insert(q,{fn=fn,T=root,name=name,score=score})
end
end
end
end
end
return q
end
f.deep=function()
while f.busy do
task.wait(0.1)
end
if not f.found then
f.busy,f.found=true,{}
pcall(function()
local own,rest,at=debug.info(1,"s"),{},os.clock()
for round=1,2 do
for g,fn in ipairs(round==1 and getgc()or rest)do
if os.clock()-at>0.004 then
task.wait()
at=os.clock()
end
local src=type(fn)=="function"and debug.info(fn,"s")or"[C]"
if src~="[C]"and src~=own and not(type(isexecutorclosure)=="function"and isexecutorclosure(fn))then
if round==1 and not aI(src,{"animal","trait","plot","brainrot"})then
insert(rest,fn)
elseif f.has(fn,1)then
insert(f.found,{fn=fn,T={},name=string.match(src,"[^%.]+$").."."..debug.info(fn,"n"),score=0})
end
end
end
if#f.found>0 then
break
end
end
end)
f.busy=false
end
return f.found
end
f.args=function(ai,o,e,model,name,list)
local q,map={},{}
for g,name in ipairs(list)do
map[name]=true
end
local with={T=ai.T,M=model,A=e.ab,N=name,L=list,D=map,U=e.mutation}
for m=1,#o do
q[m]=with[string.sub(o,m,m)]
end
return table.unpack(q,1,#o)
end
f.test=function(ai,e,model,name)
local Q,n=pcall(debug.info,ai.fn,"a")
n=Q and tonumber(n)or 4
for g,T in ipairs(ai.T and{"T",""}or{""})do
local runs,win={},nil
local k=n-#T
for g,o in ipairs(k==2 and{"MN","ML","NM","LM","MD"}or k>2 and{"MAN","MAL","MNA","MLA","MAD","AMN","AML",k>3 and"MAUN"or nil,k>3 and"MAUL"or nil}or{})do
local c=je(e)
if c then
local run={c=c,o=T..o}
insert(runs,run)
c:PivotTo(model:GetPivot()+aQ(#runs*80,1500,0))
c.Parent=bC
task.spawn(function()
if type(setthreadidentity)=="function"then
setthreadidentity(2)
end
run.ok,run.why=pcall(function()
ai.fn(f.args(ai,run.o,e,c,name,{name}))
end)
end)
end
end
local stop,over=os.clock()+9,nil
while#runs>0 and not win and os.clock()<(over or stop)do
task.wait()
local dead,ended=0,0
for g,run in ipairs(runs)do
if f.got(run.c,name)then
win=run
break
end
dead,ended=dead+(run.ok==false and 1 or 0),ended+(run.ok~=nil and 1 or 0)
end
if dead==#runs then
break
elseif ended==#runs then
over=over or os.clock()+0.7
end
end
for g,run in ipairs(runs)do
ai.why=ai.why or run.why
run.c:Destroy()
end
if win then
f.way={ai=ai,o=win.o}
return true
end
end
return false
end
f.wear=function(e,model,l)
local how={}
local function miss()
local q={}
for g,name in ipairs(e.traits)do
if not f.got(model,name)then
insert(q,name)
end
end
return q
end
if f.AS and not f.way and(f.tries or 0)<3 then
f.tries=(f.tries or 0)+1
for g,get in ipairs({f.names,f.deep})do
local q=get()
table.sort(q,function(R,ao)
return R.score>ao.score
end)
for m=1,math.min(#q,6)do
if f.test(q[m],e,model,e.traits[1])then
break
end
end
if f.way then
break
end
end
local q={}
for g,box in ipairs({f.names(),f.found or{}})do
for g,ai in ipairs(box)do
insert(q,ai.name..(ai.why and" ("..string.sub(ai.why,1,80)..")"or""))
end
end
H["Funkce traitů"]=f.way and f.way.ai.name.." "..f.way.o or"nenalezena, zkoušel jsem: "..table.concat(q,", ")
end
if f.way then
local ai,o=f.way.ai,f.way.o
for g,name in ipairs(find(o,"[LD]")and{"*"}or miss())do
local got=f.call(function()
return ai.fn(f.args(ai,o,e,model,name,e.traits))
end,true)
if got[1]then
f.undo(model,got[2])
end
end
local stop=os.clock()+5
while#miss()>0 and os.clock()<stop do
task.wait()
end
insert(how,"funkce hry")
for g,c in ipairs(model:GetChildren())do
if string.sub(c.Name,1,7)=="_Trait."then
for g,part in ipairs(f.parts(c))do
part.CanCollide,part.CanTouch,part.CanQuery=false,false,false
end
end
end
end
for g,name in ipairs(miss())do
local Q,aX=pcall(f.charm,e,model,name,l)
insert(how,name..": "..(Q and(aX or"není ve hře vidět")or tostring(aX)))
end
local left=miss()
f.bare=#left>0 and table.concat(left,", ")or nil
H["Traity"]=table.concat(e.traits,", ").." | "..table.concat(how,", ")
end
local function hr(e,slot,jG)
local model=je(e)
if not model then
return"Model tohoto Brainrota se nedá zkopírovat."
end
local ae,bO=kx(e,model)
f.safe("Mutace",f.dress,e,model)
if math.abs(ae-1)>0.05 then
model:ScaleTo(model:GetScale()*ae)
end
H["Model"]=tostring(e.w)
H["Velikost"]=string.format("%.2f× předlohy, %s",ae,bO)
local placed={model=model,e=e,cy={},G=false}
hH(placed,slot)
hb(placed)
kf(placed)
if e.traits and#e.traits>0 then
model.Parent=bC
f.safe("Traity",f.wear,e,model,slot.l)
end
iV(model)
gR(placed)
model.Parent=bC
insert(f.placed,placed)
ii(placed)
if not jG then
bz(iN(e)or br("place"))
end
gc(G==nil)
return nil
end
local function hx()
local count=#f.placed
while#f.placed>0 do
eK(f.placed[#f.placed])
end
return count
end
local hQ="BrainrotSpawnerLook"
local gh=0
dR:BindToRenderStep(hQ,Enum.RenderPriority.Camera.Value+1,function()
gh=gh+1
local camera=by.CurrentCamera
for g,sign in pairs(dV)do
if sign.bT and camera then
sign.s.CFrame=CFrame.new(sign.P)
*jb[sign.bT.eb](sign.P,camera.CFrame)
*sign.bT.aY
end
end
local gone=math.min(os.clock()-(f.tick or 0),0.1)
f.tick=os.clock()
for m,placed in ipairs(f.placed)do
if placed.tag and placed.gauge and not placed.G and placed.model.Parent then
if(gh+m)%2==0 then
local Q,top=pcall(placed.gauge)
placed.goal=Q and top and top-placed.model:GetPivot().Position.Y or placed.goal
end
if placed.goal then
local old=placed.top or placed.goal
placed.top=old+(placed.goal-old)*(1-math.exp(-gone*(placed.goal>old and 40 or 10)))
placed.tag.P=f.tagAt(placed)
placed.tag.s.Position=placed.tag.P
end
end
end
for d,src in pairs(f.live)do
if not d.Parent then
f.live[d]=nil
else
d.TextColor3=src and src.Parent and am(U(src.Text))=="rainbow"and src.TextColor3 or Color3.fromHSV(os.clock()*0.25%1,0.85,1)
end
end
if gh%(bs and 4 or 2)==0 then
local color=Color3.fromHSV(os.clock()*0.2%1,0.87,0.95)
for model,q in pairs(f.rain)do
for g,part in ipairs(q)do
part.Color=color
end
end
end
for m=#di,1,-1 do
local dT=di[m]
local aJ,to=dT.aJ,dT.to
if not to.Parent then
table.remove(di,m)
elseif aJ and aJ.Parent and dT.stuck then
local turn=math.abs(math.sin(math.rad(to.Rotation)))>0.7
local at=(os.clock()*0.6)%2-1
to.Offset=Vector2.new(turn and 0 or at,turn and at or 0)
if aJ.Offset~=dT.was then
dT.stuck,dT.at=nil,os.clock()
end
elseif aJ and aJ.Parent then
dT.fX=dT.fX or to.Offset~=aJ.Offset
if aJ.Offset~=dT.was or not dT.at then
dT.was,dT.at=aJ.Offset,os.clock()
elseif os.clock()-dT.at>1.5 then
dT.stuck=true
end
to.Offset,to.Rotation=aJ.Offset,aJ.Rotation
if gh%12==0 then
to.Color=aJ.Color
end
elseif dT.fX then
to.Offset=Vector2.new(0,(os.clock()*0.6)%2-1)
end
end
end)
ba(dR.Heartbeat:Connect(function()
if not G then
return
end
local g,root,ah=fh(LocalPlayer)
if not root or ah~=G.ah then
fn(G.placed.slot)
return
end
if not G.speed or math.abs(ah.WalkSpeed-G.speed)>0.05 then
G.hW=ah.WalkSpeed
G.speed=ah.WalkSpeed*G.ratio
ah.WalkSpeed=G.speed
end
G.placed.model:PivotTo(root.CFrame*G.l)
end))
local jh=nil
local function kz(da)
local P=ft()
fq()
for g,placed in pairs(f.placed)do
if placed.jj and placed.jj.Parent then
f.ink(placed.jj,0.78)
end
if placed.inked and placed.inked.Parent then
f.ink(placed.inked,1.24)
end
end
for g,placed in pairs(f.placed)do
if not placed.G then
local eC=math.floor(os.clock()-placed.iR)
local cv=(placed.e.income or 0)*eC
local bF=P and placed.slot.av and gl(placed.slot.av,P,6)
if bF and not placed.bF and cv>0 then
placed.iR,cv=os.clock(),0
bz(br("collect"))
end
placed.bF=bF
if cv~=placed.cv then
placed.cv=cv
fy(placed)
end
end
end
local av=P and aq(f.D.r,function(r)
local slot=r.slot
return slot and slot.A==f.A and slot.av and slot.av.Parent and gl(slot.av,P,6)and 1 or nil
end)
if av and av~=jh then
task.spawn(cJ,"collect")
elseif not av and not bs and da%150==0 then
task.spawn(cJ,"noise")
end
jh=av
if da%(bs and 20 or 6)==0 then
for g,player in pairs(cP:GetPlayers())do
kK(player)
end
end
if da%5==0 and f.A and#f.placed>0 then
for g,model in pairs(f.A:GetChildren())do
if model:IsA("Model")and cl(model)then
local slot=dm(f.W,model:GetPivot().Position,6)
for m=#f.placed,1,-1 do
local placed=f.placed[m]
if slot and not placed.G and placed.slot.aA==slot.aA then
eK(placed)
end
end
end
end
end
if da%75==0 then
ev()
end
end
local eo,eN=k(132,236,52),k(168,160,200)
local jF,eS=aB("TweenService"),aB("UserInputService")
local iA,bQ=Enum.Font.FredokaOne,Enum.Font.GothamBold
local aG,dd,io=184,22,80
local function N(fG,eB,aH)
local c=Instance.new(fG)
for name,S in pairs(eB)do
c[name]=S
end
c.Parent=aH
return c
end
local function ar(aH,color,gE,le)
return N("UIStroke",{
Color=color,
Thickness=gE,
Transparency=le or 0,
ApplyStrokeMode=aH:IsA("TextLabel")and Enum.ApplyStrokeMode.Contextual or Enum.ApplyStrokeMode.Border,
},aH)
end
local function M(fG,aH,bd,color,eY,eB)
local c=N(fG,eB or{},nil)
c.Position=UDim2.fromOffset(bd[1],bd[2])
c.Size=UDim2.fromOffset(bd[3],bd[4])
c.BackgroundColor3=color or af
c.BackgroundTransparency=color and c.BackgroundTransparency or 1
c.BorderSizePixel=0
if eY then
N("UICorner",{CornerRadius=UDim.new(0,eY)},c)
end
c.Parent=aH
return c
end
local function bI(aH,bd,ck,size,ey,color,eB)
local d=M("TextLabel",aH,bd,nil,nil,eB)
d.Text,d.TextSize,d.Font,d.TextColor3=ck,size,ey,color or af
d.TextTruncate=Enum.TextTruncate.AtEnd
return d
end
local function bW(c,kI,lo,kY)
jF:Create(c,TweenInfo.new(kI,kY or Enum.EasingStyle.Quint,Enum.EasingDirection.Out),lo):Play()
end
local function fi(aH,bP,cq,cH)
return N("UIGradient",{Color=ColorSequence.new(bP,cq),Rotation=cH or 90},aH)
end
local function bo(aH,bd,color,eY,cW)
local c=M("TextButton",aH,bd,color,eY,{Text="",AutoButtonColor=false})
local dk=N("UIScale",{},c)
c.Activated:Connect(function()
dk.Scale=0.9
bW(dk,0.3,{Scale=1},Enum.EasingStyle.Back)
cW()
end)
return c
end
local cn=N("ScreenGui",{
Name="BrainrotSpawnerGui",
ResetOnSpawn=false,
IgnoreGuiInset=true,
DisplayOrder=999,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
},nil)
eT(cn)
local z,dl,fd,gb,eP
do
f.fits={}
f.dx,f.dy=math.clamp(tonumber(v.window.w)or 0,0,2000),math.clamp(tonumber(v.window.h)or 0,0,2000)
f.lay=function(i)
i.c.Position=UDim2.fromOffset(i.x+i.kx*f.dx,i.y+i.ky*f.dy)
i.c.Size=UDim2.fromOffset(i.w+i.kw*f.dx,i.h+i.kh*f.dy)
end
f.fit=function(c,kx,kw,ky,kh)
local at,size=c.Position,c.Size
local i={c=c,kx=kx,kw=kw,ky=ky or 0,kh=kh or 0,x=at.X.Offset,y=at.Y.Offset,w=size.X.Offset,h=size.Y.Offset}
insert(f.fits,i)
f.lay(i)
return c
end
local an=M("Frame",cn,{0,0,aG+f.dx,aG+21+f.dy},nil,nil)
local ko=eS.TouchEnabled and 1 or 1.5
local cU=N("UIScale",{Scale=tonumber(v.window.size)or ko},an)
f.fit(M("Frame",an,{-4,-4,aG+8,aG+32},aj,17,{BackgroundTransparency=0.35}),0,1,0,1)
z=f.fit(M("Frame",an,{0,0,aG,aG+21},af,13,{Active=true}),0,1,0,1)
fi(z,k(46,32,82),k(15,11,28))
local du=ar(z,af,1.6)
local lC=N("UIGradient",{
Color=gF({k(255,92,158),k(255,208,60),k(120,245,90),k(70,190,255)}),
},du)
local gf=f.fit(M("Frame",z,{0,0,aG,26},nil,nil,{Active=true}),0,1)
local title=bI(gf,{9,4,78,19},"Brainrot",15,iA,af,{TextXAlignment=Enum.TextXAlignment.Left})
ar(title,aj,1.6)
bI(M("Frame",gf,{82,7,34,13},k(205,30,45),4),{0,0,34,13},"FAKE",9,bQ)
eP=function(place,cz,color,cW)
local c=f.fit(bo(gf,{aG-5-place*20,5,18,18},color,6,cW),1,0)
ar(c,aj,1.2,0.3)
bI(c,{0,0,18,18},cz,10,bQ)
return c
end
local fc=M("TextBox",z,{7,48,112,18},k(9,6,18),7,{
BackgroundTransparency=0.25,
ClearTextOnFocus=false,
Font=bQ,
PlaceholderColor3=eN,
PlaceholderText="Hledat…",
Text="",
TextColor3=af,
TextSize=10,
TextXAlignment=Enum.TextXAlignment.Left,
})
f.fit(fc,0,1)
N("UIPadding",{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,5)},fc)
ar(fc,eN,1,0.75)
local q=M("ScrollingFrame",z,{7,90,aG-14,io},nil,nil,{
ScrollBarThickness=2,
ScrollBarImageColor3=eo,
ScrollingDirection=Enum.ScrollingDirection.Y,
ElasticBehavior=Enum.ElasticBehavior.Never,
CanvasSize=UDim2.new(),
})
f.fit(q,0,1,0,1)
local ir=f.fit(bI(z,{14,109,aG-28,40},"Načítám…",10,bQ,eN,{TextWrapped=true}),0,1,0.5)
local dK=M("TextButton",z,{7,143,aG-14,26},k(8,5,16),8,{
Text="",
AutoButtonColor=false,
Visible=false,
ZIndex=20,
BackgroundTransparency=0.05,
})
f.fit(dK,0,1,1)
local kW=ar(dK,eo,1.2)
local kn=bI(dK,{7,1,aG-28,24},"",9,bQ,af,{
TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Left,
ZIndex=21,
})
f.fit(kn,0,1)
local ld={good=eo,info=k(96,190,255),work=k(190,140,255),warn=k(255,205,60),bad=k(255,84,96)}
local gu=0
J=function(o,cO)
gu+=1
local gg=gu
kn.Text,kW.Color,dK.Visible=cO,ld[o],true
if o~="work"then
task.delay(5,function()
if gg==gu then
dK.Visible=false
end
end)
end
end
dK.Activated:Connect(function()
dK.Visible=false
end)
df=function(cx)
if f.bV or not f.cE then
return
end
f.bV=true
task.spawn(function()
local Q,aE=xpcall(cx,function(cO)
return tostring(cO).."\n"..debug.traceback()
end)
f.bV=false
if not Q then
H["Chyba"]=aE
warn("[BrainrotSpawner] "..aE)
J("bad","Něco se nepovedlo. Pošli mi zprávu z 📋.")
end
end)
end
local dL,aU={},{}
local eF=0
dl=function()
local ae=math.max(q.AbsoluteSize.Y/(io+f.dy),0.01)
local bP=math.floor(q.CanvasPosition.Y/(dd*ae))
for m,C in pairs(dL)do
local j=aU[bP+m]
C.l.Visible=j~=nil
C.j=j
if j then
local cj=j==(f.bK and f.fs or not f.bK and f.fB)
C.l.Position=UDim2.fromOffset(1,(bP+m-1)*dd+1)
C.l.BackgroundColor3=j.ag.color
C.ed.BackgroundColor3=j.ag.color
C.du.Transparency=cj and 0 or 1
C.title.Text=j.name
C.detail.Text=j.detail
end
end
end
fd=function()
aU={}
local aR,rarity=am(fc.Text),er[eF]
for g,e in pairs(f.bX)do
if(not rarity or e.ag==rarity)and find(am(e.name..e.ab),aR,1,true)then
e.detail="$"..dM(f.pay(e)).."/s"
insert(aU,e)
end
end
q.CanvasSize=UDim2.fromOffset(0,#aU*dd)
q.CanvasPosition=Vector2.zero
ir.Visible=#aU==0
ir.Text=#f.bX==0 and"Seznam ještě není. Zkus to za chvilku."or"Nic takového tu není."
dl()
if f.draw then
f.draw()
end
end
local function lp(j)
if f.bK then
f.fs=f.fs~=j and j or nil
else
f.fB=j
end
dl()
task.spawn(pcall,fY,j,10)
end
f.row=function(m)
local C={}
C.l=f.fit(bo(q,{1,0,aG-20,dd-2},af,6,function()
if C.j then
lp(C.j)
end
end),0,1)
N("UIGradient",{Transparency=NumberSequence.new(0.5,0.9)},C.l)
C.du=ar(C.l,eo,1.4,1)
C.ed=M("Frame",C.l,{3,4,3,dd-10},af,2)
C.title=f.fit(bI(C.l,{10,0,90,dd-2},"",9,bQ,af,{TextXAlignment=Enum.TextXAlignment.Left}),0,1)
C.detail=f.fit(bI(C.l,{100,0,aG-125,dd-2},"",9,bQ,k(255,230,80),{TextXAlignment=Enum.TextXAlignment.Right}),1,0)
ar(C.title,aj,0.8,0.4)
ar(C.detail,aj,0.8,0.4)
dL[m]=C
end
f.rows=function()
while#dL<math.ceil((io+f.dy)/dd)+2 do
f.row(#dL+1)
end
end
f.rows()
ba(q:GetPropertyChangedSignal("CanvasPosition"):Connect(dl))
ba(q:GetPropertyChangedSignal("AbsoluteSize"):Connect(dl))
ba(fc:GetPropertyChangedSignal("Text"):Connect(fd))
local gx
local gC=bo(z,{122,48,55,18},k(9,6,18),7,function()
eF=(eF+1)%(#er+1)
local rarity=er[eF]
gx.Text=rarity and string.gsub(rarity.d,"Brainrot ","")or"Vše"
gx.TextColor3=rarity and rarity.color or af
fd()
end)
f.fit(gC,1,0)
gC.BackgroundTransparency=0.25
ar(gC,eN,1,0.75)
gx=bI(gC,{2,0,51,18},"Vše",9,bQ)
local pq=M("ScrollingFrame",z,{7,90,aG-14,io},nil,nil,{
ScrollBarThickness=2,
ScrollBarImageColor3=eo,
ScrollingDirection=Enum.ScrollingDirection.Y,
ElasticBehavior=Enum.ElasticBehavior.Never,
CanvasSize=UDim2.new(),
Visible=false,
})
f.fit(pq,0,1,0,1)
local open,kept,tabs=nil,"",{}
local function flip(m)
if not f.M then
return
end
local was=open
open=m~=open and m or nil
if not was then
kept=fc.Text
end
fc.PlaceholderText=open==1 and"Hledat mutaci…"or open and"Hledat trait…"or"Hledat…"
fc.Text=open and""or kept
pq.CanvasPosition=Vector2.zero
fd()
end
for m=1,2 do
tabs[m]=bo(z,{7+(m-1)*86,69,84,18},k(34,25,62),6,function()
flip(m)
end)
f.fit(tabs[m],(m-1)*0.5,0.5)
ar(tabs[m],eN,1,0.6)
ar(f.fit(bI(tabs[m],{2,0,80,18},m==1 and"Mutace"or"Traity",9,bQ,af,{Name="T"}),0,0.5),aj,1,0.4)
end
f.draw=function()
if not f.M then
return
end
local T,n=f.M[f.mut],f.times()
local d,O=(tabs[1]::any).T,(tabs[2]::any).T
d.Text,d.TextColor3=T and T.show or"Mutace",T and T.color or af
O.Text=#f.tr>0 and"Traity "..#f.tr.." · ×"..(string.gsub(string.format("%.2f",n),"%.?0+$",""))or"Traity"
for m,l in ipairs(tabs)do
l.BackgroundColor3=open==m and k(116,86,200)or k(34,25,62)
end
q.Visible,pq.Visible=not open,open~=nil
ir.Visible=ir.Visible and not open
for g,c in ipairs(pq:GetChildren())do
c:Destroy()
end
if not open then
return
end
local aR,count=am(fc.Text),0
local wide=math.max(math.floor((aG-14+f.dx)/85),2)
local step=(aG-14+f.dx)/wide
local function chip(ck,color,on,icon,cW)
local c=bo(pq,{count%wide*step,math.floor(count/wide)*22,step-2,20},on and k(48,104,38)or k(34,25,62),6,cW)
count=count+1
ar(c,on and eo or eN,1.2,on and 0 or 0.7)
if icon then
M("ImageLabel",c,{3,3,14,14},nil,nil,{Image=icon,ScaleType=Enum.ScaleType.Fit})
end
ar(bI(c,{icon and 20 or 5,0,step-(icon and 24 or 9),20},ck,9,bQ,color,{TextXAlignment=Enum.TextXAlignment.Left}),aj,0.8,0.4)
end
chip(open==1 and"Bez mutace"or"Bez traitů",af,open==1 and not f.mut or open==2 and#f.tr==0,nil,function()
if open==1 then
f.mut=nil
flip(1)
else
f.tr={}
fd()
end
end)
for g,j in ipairs(open==1 and f.muts or f.charms)do
if find(am(j.show),aR,1,true)then
local m=table.find(f.tr,j.name)
chip(j.show,j.color or af,open==1 and f.mut==j.name or m~=nil,open==2 and f.icon(j.name)or nil,function()
if open==1 then
f.mut=j.name
flip(1)
elseif m then
table.remove(f.tr,m)
fd()
else
insert(f.tr,j.name)
fd()
if f.AS then
task.spawn(pcall,f.deep)
end
end
end)
end
end
pq.CanvasSize=UDim2.fromOffset(0,math.ceil(count/wide)*22)
end
local bZ=M("Frame",cn,{0,0,36,36},af,11,{Active=true,Visible=false})
fi(bZ,k(170,250,80),k(60,190,40))
ar(bZ,aj,2)
bI(bZ,{0,0,36,36},"🧠",19,bQ)
local function eR(cm,x,y)
local i,size=cn.AbsoluteSize,cm.AbsoluteSize
if cm==an then
size=Vector2.new(aG+f.dx+16,aG+f.dy+37)*cU.Scale
end
cm.Position=UDim2.fromOffset(
math.clamp(x,6,math.max(i.X-size.X-6,6)),
math.clamp(y,6,math.max(i.Y-size.Y-6,6))
)
end
local function hA(ha,jR,kr,gT)
local cj,aJ,db=nil,nil,false
ba(ha.InputBegan:Connect(function(ax)
local o=ax.UserInputType
if not cj and(o==Enum.UserInputType.Touch or o==Enum.UserInputType.MouseButton1)then
cj,aJ,db=ax,ax.Position,false
jR()
end
end))
ba(eS.InputChanged:Connect(function(ax)
if cj and(ax==cj or cj.UserInputType==Enum.UserInputType.MouseButton1
and ax.UserInputType==Enum.UserInputType.MouseMovement)then
local co=ax.Position-aJ
db=db or co.Magnitude>6
if db then
kr(co)
end
end
end))
ba(eS.InputEnded:Connect(function(ax)
if ax==cj then
cj=nil
gT(db)
end
end))
end
local fr=Vector2.zero
local function jf()
v.window={x=an.Position.X.Offset,y=an.Position.Y.Offset,size=cU.Scale,w=f.dx,h=f.dy}
ev()
end
local function jC(ha,cm,gT)
hA(ha,function()
fr=Vector2.new(cm.Position.X.Offset,cm.Position.Y.Offset)
end,function(co)
eR(cm,fr.X+co.X,fr.Y+co.Y)
end,gT)
end
gb=function(cu)
an.Visible,bZ.Visible=cu,not cu
if cu then
eR(an,bZ.Position.X.Offset,bZ.Position.Y.Offset)
local size=cU.Scale
cU.Scale=size*0.8
bW(cU,0.3,{Scale=size},Enum.EasingStyle.Back)
else
eR(bZ,an.Position.X.Offset,an.Position.Y.Offset)
end
end
jC(gf,an,jf)
jC(bZ,bZ,function(db)
if not db then
gb(true)
end
end)
f.size=function(x,y)
local i=cn.AbsoluteSize
if i.X<50 then
return
end
local most=math.min((i.X-12)/(aG+16),(i.Y-12)/(aG+37),3)
local size=math.clamp(math.min(x/aG,y/(aG+21)),math.min(0.6,most),most)
cU.Scale,f.grip.Scale=size,math.max(1/size,1)
f.dx=math.clamp(x/size-aG,0,math.max((i.X-12)/size-aG-16,0))
f.dy=math.clamp(y/size-aG-21,0,math.max((i.Y-12)/size-aG-37,0))
an.Size=UDim2.fromOffset(aG+f.dx,aG+21+f.dy)
for g,j in ipairs(f.fits)do
f.lay(j)
end
f.rows()
eR(an,an.Position.X.Offset,an.Position.Y.Offset)
dl()
end
local iG=f.fit(M("TextButton",an,{aG-10,aG+11,38,38},nil,nil,{Text="",ZIndex=30}),1,0,1)
f.grip=N("UIScale",{},iG)
local dot=M("Frame",iG,{4,4,20,20},eo,7,{ZIndex=31})
ar(dot,aj,1.8)
for m=1,2 do
M("Frame",dot,{m==1 and 3 or 8,m==1 and 9 or 12,m==1 and 14 or 8,2},aj,1,{ZIndex=32,Rotation=-45})
end
hA(iG,function()
fr=Vector2.new(aG+f.dx,aG+21+f.dy)*cU.Scale
end,function(co)
f.size(fr.X+co.X,fr.Y+co.Y)
end,function()
jf()
f.draw()
end)
for g=1,90 do
if cn.AbsoluteSize.X>50 then
break
end
task.wait()
end
local i=cn.AbsoluteSize
f.size((aG+f.dx)*cU.Scale,(aG+21+f.dy)*cU.Scale)
eR(an,tonumber(v.window.x)or i.X-aG*cU.Scale-110,tonumber(v.window.y)or 56)
ba(dR.RenderStepped:Connect(function()
lC.Rotation=os.clock()*45%360
end))
end
local ht,dP
local function kS()
local eG,hi,lx=k(86,170,85),k(219,47,69),k(110,110,110)
local jk="rbxasset://fonts/families/Montserrat.json"
local bw,dY=Font.new(jk,Enum.FontWeight.Bold),Font.new(jk,Enum.FontWeight.ExtraBold)
local dw="BrainrotSpawnerTrade"
local aT=N("ScreenGui",{
Name=dw,
ResetOnSpawn=false,
IgnoreGuiInset=true,
DisplayOrder=60,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
},nil)
eT(aT)
local ae,dx=1,0
local function ak(root,dS)
local bf={}
for g,c in ipairs(B(root))do
if(c:IsA("TextLabel")or c:IsA("TextButton"))and find(string.lower(U((c::any).Text)),dS)
and not c:FindFirstAncestor(dw)then
insert(bf,c)
end
end
return bf
end
local function au(c)
return c.AbsolutePosition+c.AbsoluteSize/2
end
local function kM(hp)
table.sort(hp,function(R,ao)
return au(R).X<au(ao).X
end)
return hp
end
local function dH(c)
while c and not c:IsA("LayerCollector")do
if c:IsA("GuiObject")then
c.Visible=true
end
c=c.Parent
end
end
local function dE(c)
local size,aa,t=aT.AbsoluteSize,au(c)-Vector2.new(dx,0),c
while t and not t:IsA("LayerCollector")do
if t:IsA("GuiObject")and not t.Visible then
return false
end
t=t.Parent
end
return t~=nil and(t::any).Enabled and c.AbsoluteSize.X>8 and c.AbsoluteSize.Y>8
and aa.X>0 and aa.X<size.X and aa.Y>-60 and aa.Y<size.Y
end
local function cX(d)
local t=d
for g=1,3 do
if not t or not t:IsA("GuiObject")then
break
elseif t:IsA("GuiButton")then
return t
end
local bF=t:FindFirstChildWhichIsA("GuiButton")
if bF then
return bF
end
t=t.Parent
end
return nil
end
local function dO(aA)
local O=cc(aA)
for g,c in ipairs(B(O))do
if c:IsA("LuaSourceContainer")then
c:Destroy()
end
end
return O
end
local function kH(bo)
local bh=bo
for g,c in ipairs({bo,bo.Parent,bo:FindFirstChildWhichIsA("Frame")})do
if c and c:IsA("GuiObject")and c.BackgroundTransparency<0.9
and c.AbsoluteSize.X<=bo.AbsoluteSize.X*1.4 then
bh=c
break
end
end
local bL=bh.BackgroundColor3
return function(color)
bh.BackgroundColor3=color or bL
end
end
local function aD(aH,bd,ck,ey,color,kJ,gE)
local d=M("TextLabel",aH,bd,nil,nil,{
Text=ck,
FontFace=ey,
TextColor3=color or af,
TextScaled=true,
TextXAlignment=Enum.TextXAlignment[kJ or"Center"],
})
ar(d,aj,(gE or 1.3)*ae)
return d
end
local function cQ(aH,bd,color,ck,ds)
local c=M("TextButton",aH,bd,color,nil,{Text=""})
ar(c,aj,ae,0.4)
return c,aD(c,{0,(bd[4]-ds)/2,bd[3],ds},ck,bw)
end
local function dj(aZ)
local dS=type(v.trade.avatar)=="string"and v.trade.avatar or"rbxthumb://type=AvatarHeadShot&id={id}&w=150&h=150"
return(string.gsub(dS,"{id}",tostring(aZ.UserId)))
end
local function portrait(i,e,card)
i:ClearAllChildren()
local model=e.model and je(e)
if not model then
return
end
f.safe("Mutace",f.dress,e,model)
local L,bR=cC(e),v.trade.card or{}
local pose,aL=fl(L.pose),L.portrait
model:PivotTo(pose and pose.Rotation or CFrame.new())
local l,size=model:GetBoundingBox()
local longest=math.max(size.X,size.Y,size.Z)
local camera=Instance.new("Camera")
camera.FieldOfView=aL and aL.fov or bR.fov or 30
local side=bR.toward or f.cam[e.base or e]
local toward=side and model:GetPivot():VectorToWorldSpace(aQ(table.unpack(side)))or aQ(-0.62,0.24,-0.75).Unit
local function jy()
local aY=aL and fl(aL.camera)
if aY then
camera.CFrame=model:GetPivot()*(aY.Rotation+aY.Position*(longest/aL.longest))
return
end
local ratio=card.AbsoluteSize.Y>1 and i.AbsoluteSize.Y/card.AbsoluteSize.Y or 0.75
local lr=longest*ratio/(bR.share or 0.478)/(2*math.tan(math.rad(camera.FieldOfView/2)))
camera.CFrame=CFrame.lookAt(l.Position+toward*lr,l.Position)
end
jy()
i:GetPropertyChangedSignal("AbsoluteSize"):Connect(jy)
local D=Instance.new("WorldModel")
D.Parent,camera.Parent=i,i
i.CurrentCamera=camera
iV(model)
model.Parent=D
task.spawn(function()
for g=1,30 do
if model:IsDescendantOf(game)then
break
end
task.wait()
end
task.wait()
pcall(ii,{e=e,model=model})
end)
end
local function jv(q,e)
local card=M("TextButton",q,{0,0,108,112},k(35,44,51),nil,{Text="",AutoButtonColor=false})
local du=ar(card,aj,1.6*ae)
portrait(M("ViewportFrame",card,{4,14,100,84},nil,nil),e,card)
f.icons(card,e.traits,0.257,0.125,0.115,0.15,9)
aD(card,{3,3,102,14.5},e.name,dY)
aD(card,{2,88,105,22.5},"$"..dM(e.income).."/s",bw,nil,"Right")
return card,function(dr)
card.BackgroundColor3=dr and k(13,57,14)or k(35,44,51)
du.Color,du.Thickness=dr and k(40,255,40)or aj,(dr and 2.2 or 1.6)*ae
end
end
local gy
do
local jP={
opening={{0,0,0,0.55},{0.07,0,0,0.88},{0.14,0,0,1.04},{0.2,0,0,1.03},{0.28,0,0,1}},
closing={{0,0,0,1},{0.05,0,0,0.92},{0.1,0,0,0.6},{0.15,0,0,0.01}},
}
gy=function(window,name,bY)
local bq=v.trade[name]or jP[name]
local bb=window:FindFirstChildWhichIsA("UIScale")or N("UIScale",{},window)
local bL,place,size,kb,dh=bb.Scale,window.Position,aT.AbsoluteSize,os.clock(),nil
local function hG()
local cS,bU=os.clock()-kb,bq[#bq]
local R,ao=bU,bU
for m=2,#bq do
if bq[m][1]>cS then
R,ao=bq[m-1],bq[m]
break
end
end
local part=ao[1]>R[1]and math.clamp((cS-R[1])/(ao[1]-R[1]),0,1)or 1
window.Position=place+UDim2.fromOffset((R[2]+(ao[2]-R[2])*part)*size.X,(R[3]+(ao[3]-R[3])*part)*size.Y)
bb.Scale=math.max(bL*(R[4]+(ao[4]-R[4])*part),0.001)
if cS>=bU[1]or not window.Parent then
if dh then
dh:Disconnect()
end
if bY then
bY()
bY=nil
end
end
end
dh=dR.RenderStepped:Connect(hG)
hG()
end
end
local function kq(window)
local kZ,ge,size=au(window),window.AnchorPoint,window.Size
local x,y=0.5-ge.X,0.5-ge.Y
window.AnchorPoint=Vector2.new(0.5,0.5)
window.Position=window.Position+UDim2.new(size.X.Scale*x,size.X.Offset*x,size.Y.Scale*y,size.Y.Offset*y)
task.wait()
local hZ=kZ-au(window)
window.Position=window.Position+UDim2.fromOffset(hZ.X,hZ.Y)
end
local function gW()
local gr=v.trade.quick
return type(gr)=="table"and#gr>1 and gr
or{"➕ Add More","❌ L Trade","📄 Last Offer","🤝 Deal?","✅ Fair Trade","🙅 No Thanks"}
end
local function iI(aH,x,y,i)
local chat=M("Frame",aH,{x,y,204,313},aj,nil,{BackgroundTransparency=0.35,Active=true})
M("Frame",chat,{0,0,204,39},k(88,111,125),nil)
aD(chat,{10,6,184,27},"Trade Chat",bw)
local iT=M("Frame",chat,{7,45,190,172},nil,nil,{ClipsDescendants=true})
N("UIListLayout",{Padding=UDim.new(0,3),VerticalAlignment=Enum.VerticalAlignment.Bottom,SortOrder=Enum.SortOrder.LayoutOrder},iT)
i.dA={}
for m,p in ipairs(gW())do
if m<=6 then
i.dA[p]=cQ(chat,{6+(m-1)%2*97,222+math.floor((m-1)/2)*29,95,27},k(68,85,96),p,17)
end
end
local gs=0
i.jc=function(p)
gs=gs+1
local C=M("Frame",iT,{0,0,190,41},k(16,14,20),nil,{BackgroundTransparency=0.3,LayoutOrder=gs})
aD(C,{6,9,140,23},p,bw,nil,"Left")
M("ImageLabel",C,{150,1,39,39},nil,nil,{Image=dj(LocalPlayer)})
end
return chat
end
local iz
do
local km={
{-1.5,-1.5,54,40,0,true},{49,24,9,14,0,true},{0,0,51,4},{2,0,4.5,36.5},{44.5,0,4.5,36.5},
{0,16,51,4},{2,32.5,54,4},{49,26,3,8},{49,29,5,5},{17,36,17,3.5},{4.5,6.5,9.5,2,45},
{37,6.5,9.5,2,-45},{4.5,28,9.5,2,-45},{37,28,9.5,2,45},{12,10,27,1.8},{12,25.3,27,1.8},
{10.5,13,30,10.5},{11.7,14.2,27.6,8.1,0,true},{13,15.5,25,5.5},
}
iz=function(partner)
local size=aT.AbsoluteSize
ae=math.min(size.Y*0.605/434,size.X*0.6/760)
local window=M("Frame",aT,{0,0,760,434},aj,nil,{
BackgroundTransparency=0.33,
Active=true,
AnchorPoint=Vector2.new(0.5,0.5),
})
window.Position=UDim2.fromScale(0.5,0.5)
N("UIScale",{Scale=ae},window)
M("Frame",window,{0,0,760,66.5},k(86,112,125),nil)
aD(window,{17,7,300,32.5},"Trade",dY,nil,"Left",1.7)
aD(window,{17,40.5,420,20},"Select Brainrots to offer",bw,k(211,211,213),"Left")
local i={root=window,aM={},bE={},cg={},bl={},dA={},card=jv}
i.bG=cQ(window,{694.5,8,51,51},k(141,25,34),"X",31)
for al,place in ipairs({
{x=16,bH=122,cz=185,q={8,121,367,300},cb={4,118,375,306},player=LocalPlayer,p="Your Offer"},
{x=379,bH=192,cz=619,q={387,121,372,223},cb={384,118,373,224},player=partner,p="@"..partner.Name.."'s Offer"},
})do
M("ImageLabel",window,{place.x,78,32,32},k(30,32,36),nil,{Image=dj(place.player)})
aD(window,{place.x+41,82,place.bH,24.5},place.p,bw,nil,"Left")
local cz=M("Frame",window,{place.cz+1,82,0,0},nil,nil)
N("UIScale",{Scale=0.6},cz)
for g,ed in ipairs(km)do
M("Frame",cz,ed,ed[6]and aj or af,nil,{Rotation=ed[5]or 0})
end
i.bE[al]=aD(window,{place.cz+41,81,72,26},"",bw,nil,"Left")
local q=M("ScrollingFrame",window,place.q,nil,nil,{
ScrollBarThickness=6*ae,
ScrollBarImageColor3=k(215,215,215),
ScrollingDirection=Enum.ScrollingDirection.Y,
CanvasSize=UDim2.new(),
})
N("UIGridLayout",{
CellSize=UDim2.fromOffset(108,112),
CellPadding=UDim2.fromOffset(11,8),
SortOrder=Enum.SortOrder.LayoutOrder,
},q)
N("UIPadding",{PaddingTop=UDim.new(0,2),PaddingLeft=UDim.new(0,2)},q)
i.aM[al]=q
local cb=M("TextButton",window,place.cb,k(55,200,20),nil,{
Text="",
AutoButtonColor=false,
BackgroundTransparency=0.75,
Visible=false,
ZIndex=5,
})
local d=aD(cb,{0,place.cb[4]/2-31,place.cb[3],62},"",dY,nil,nil,2.6)
i.cg[al]=function(p)
cb.Visible,d.Text=p~=nil,p or""
end
end
i.ready,i.cK=cQ(window,{404.5,354,160,37.5},eG,"READY",26)
i.cancel=cQ(window,{581.5,354,160,37.5},hi,"CANCEL",26)
i.bN=aD(window,{405,399,337,26},"",bw)
for m,name in ipairs({"Brainrots","Base Skins","Gears"})do
i.bl[m]=cQ(window,{-187,96+(m-1)*50.5,178,42},m==1 and eG or k(68,85,96),name,28)
end
iI(window,775,77,i)
i.window=window
return i
end
end
local eq=nil
local function gm()
if f.fv and f.fv:IsDescendantOf(aS)then
return f.dU,f.fv
end
for g,d in ipairs(ak(aS,"^your offer$"))do
local h=d:FindFirstAncestorWhichIsA("LayerCollector")
if h and#ak(h,"brainrots to offer")>0 and#ak(h,"^cancel$")>0 then
f.dU,f.fv=h,d
return h,d
end
end
return nil,nil
end
local function iO(d)
local window=d
while window.Parent:IsA("GuiObject")and window.Parent.AbsoluteSize.X<aT.AbsoluteSize.X*0.9 do
window=window.Parent
end
return window
end
local function hv(h,fI)
for g,dS in ipairs({"^trade chat","chat"})do
for g,d in ipairs(ak(h,dS))do
local z=d
while z.Parent:IsA("GuiObject")and not fI:IsDescendantOf(z.Parent)do
z=z.Parent
end
if z~=d then
return z
end
end
end
return nil
end
local jg
do
local function it(c,z)
while c.Parent~=z and c.Parent:IsA("GuiObject")
and not c.Parent:FindFirstChildWhichIsA("UIListLayout")and not c.Parent:FindFirstChildWhichIsA("UIGridLayout")do
c=c.Parent
end
return c
end
local function hS(j,p)
local dq=ak(j,"")
if j:IsA("TextLabel")or j:IsA("TextButton")then
insert(dq,j)
end
local d=aq(dq,function(c)
return(U(c.Text)=="Template"and 100 or 0)+#c.Text
end)
if d then
d.Text=p
end
end
local function lB(z,i)
local quick,C=nil,nil
for g,c in ipairs(B(z))do
local p=(c:IsA("TextLabel")or c:IsA("TextButton"))and U(c.Text)or""
if c:IsA("GuiObject")and(c.Name=="Template"or p=="Template")then
local j=it(c,z)
if j:IsA("ImageLabel")or j:FindFirstChildWhichIsA("ImageLabel",true)then
C=C or j
else
quick=quick or j
end
j.Visible=false
end
end
if not quick or not C then
return false
end
local aU={}
for m,p in ipairs(gW())do
local O=quick:Clone()
O.Name,O.Visible,O.LayoutOrder="Quick",true,m
hS(O,p)
O.Parent=quick.Parent
i.dA[p]=cX(O)or O:FindFirstChildWhichIsA("GuiButton",true)
insert(aU,O)
end
task.wait()
task.wait()
local de=0
for m,O in ipairs(aU)do
de=de+(dE(O)and i.dA[gW()[m]]and 1 or 0)
end
if de<4 then
for g,O in ipairs(aU)do
O:Destroy()
end
return false
end
i.jc=function(p)
local cd=C:Clone()
cd.Name,cd.Visible="Line",true
hS(cd,p)
local az=cd:IsA("ImageLabel")and cd or cd:FindFirstChildWhichIsA("ImageLabel",true)
az.Image=dj(LocalPlayer)
cd.Parent=C.Parent
end
return true
end
local function jT(az,aZ)
az.Image,az.ImageRectSize,az.ImageRectOffset=dj(aZ),Vector2.zero,Vector2.zero
az.ImageColor3,az.ImageTransparency,az.Visible=af,0,true
end
f.cardOf=function(template,q,e)
if not template then
return jv(q,e)
end
local card=template:Clone()
card.Visible=true
if card:IsA("GuiButton")then
card.AutoButtonColor=false
end
local dq=ak(card,"")
local income=aq(dq,function(d)
return aI(d.Name,{"generation","income"})and 2 or find(d.Text,"[%$/]")and 1 or nil
end)
local title=aq(dq,function(d)
return d~=income and(aI(d.Name,{"name","title"})and 1 or 0)or nil
end)
for g,d in ipairs(dq)do
d.Visible=d==income or d==title
end
for g,c in ipairs(B(card))do
if c:IsA("GuiObject")and aI(c.Name,{"trait","mutation","serial","crown","ribbon"})then
c.Visible=false
end
end
if income then
income.Text="$"..dM(e.income).."/s"
end
if title then
title.Text=e.name
end
local gi=card:FindFirstChildWhichIsA("ViewportFrame",true)
if not gi then
local az=card:FindFirstChildWhichIsA("ImageLabel",true)
gi=N("ViewportFrame",{
BackgroundTransparency=1,
AnchorPoint=az and az.AnchorPoint or Vector2.zero,
Position=az and az.Position or UDim2.new(),
Size=az and az.Size or UDim2.fromScale(1,1),
},az and az.Parent or card)
if az then
az.Visible=false
end
end
portrait(gi,e,card)
f.icons(card,e.traits,0.257,0.125,0.115,0.15,50)
local ci=N("TextButton",{Name="Tap",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=60},card)
local eL={}
local eh=N("Frame",{
Name="Glow",
Size=UDim2.fromScale(1,1),
BackgroundColor3=k(20,120,20),
BackgroundTransparency=1,
BorderSizePixel=0,
Visible=false,
ZIndex=55,
},card)
local lines={}
card.Parent=q
task.spawn(function()
task.wait()
for g,c in ipairs({card,table.unpack(card:GetChildren())})do
if c:IsA("GuiObject")and c~=eh and c~=ci and c.BackgroundTransparency<0.95
and c.AbsoluteSize.X>card.AbsoluteSize.X*0.85 and c.AbsoluteSize.Y>card.AbsoluteSize.Y*0.85 then
eL[c]=c.BackgroundColor3
end
end
eh.BackgroundTransparency=next(eL)and 1 or 0.6
for g,ay in ipairs(B(card))do
local aH=ay:IsA("UIStroke")and ay.Parent
if aH and aH:IsA("GuiObject")and not aH:IsA("TextLabel")and aH~=eh and aH~=ci
and aH.AbsoluteSize.X>card.AbsoluteSize.X*0.85 and aH.AbsoluteSize.Y>card.AbsoluteSize.Y*0.85 and not next(lines)then
lines[ay]=ay.Color
end
end
if not next(lines)then
local ay=ar(next(eL)or card,aj,1.4*ae)
lines[ay]=aj
end
if eh.Visible then
for bh in pairs(eL)do
bh.BackgroundColor3=k(13,57,14)
end
for ay in pairs(lines)do
ay.Color=k(40,255,40)
end
end
end)
return ci,function(dr)
eh.Visible=dr
for bh,bL in pairs(eL)do
bh.BackgroundColor3=dr and k(13,57,14)or bL
end
for ay,color in pairs(lines)do
ay.Color=dr and k(40,255,40)or color
end
end
end
jg=function(partner)
local w=gm()
if not w then
return nil,"okno trade v PlayerGui nevidím"
end
ae=aT.AbsoluteSize.Y/720
local h=dO(w)
eq=h
h.Enabled,h.ResetOnSpawn,h.DisplayOrder=true,false,60
for g,c in ipairs(B(h))do
if c:IsA("UIScale")and c.Scale<0.2 then
c.Scale=1
elseif c:IsA("CanvasGroup")then
c.GroupTransparency=0
end
end
local bv=N("Frame",{Name="Layer",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(2,0)},nil)
for g,V in ipairs(h:GetChildren())do
V.Parent=bv
end
bv.Parent=h
dx=aT.AbsoluteSize.X*2
eT(h)
local ei=ak(h,"^your offer$")[1]
dH(ei)
task.wait()
task.wait()
local window=iO(ei)
kq(window)
if not dE(window)then
window.Position=UDim2.fromScale(0.5,0.5)
end
task.wait()
local i={root=h,window=window,bv=bv,aM={},bE={},cg={},bl={},dA={}}
local aa,fP=au(window).X,{}
for g,c in ipairs(B(h))do
if c:IsA("ScrollingFrame")and c:FindFirstChildWhichIsA("UIGridLayout")then
insert(fP,c)
end
end
for al=1,2 do
i.aM[al]=aq(fP,function(q)
local dn=au(q).X<aa
return dn==(al==1)and(dE(q)and 2 or 0)+(aI(q.Name,{"brainrot","animal"})and 1 or 0)or nil
end)
end
i.cK=ak(h,"^ready$")[1]or ak(h,"^accept$")[1]
local cancel,bG=ak(h,"^cancel$")[1],ak(h,"^x$")[1]
i.ready=i.cK and cX(i.cK)
i.cancel,i.bG=cX(cancel),bG and cX(bG)
i.kC,i.kl=cancel,bG
if not(i.aM[1]and i.aM[2]and i.ready and i.cancel)then
return nil,"v okně ze hry chybí "..(i.ready and"seznamy"or"tlačítka")
end
dH(i.ready)
dH(i.cK)
local template=nil
for g,q in ipairs(i.aM)do
dH(q)
for g,aV in ipairs(fP)do
if aV~=i.aM[1]and aV~=i.aM[2]then
aV.Visible=false
end
end
for g,V in ipairs(q:GetChildren())do
if V:IsA("GuiObject")then
template=template or dO(V)
V:Destroy()
end
end
end
for g,c in ipairs(B(h))do
if c.Name=="Template"and c:IsA("GuiObject")and c:FindFirstChildWhichIsA("ViewportFrame",true)then
template=template or dO(c)
c.Visible=false
end
end
i.card=function(q,e)
return f.cardOf(template,q,e)
end
local ea=nil
for g,d in ipairs(ak(h,"offer$"))do
if d~=ei and not find(string.lower(d.Text),"last offer")and not find(string.lower(d.Text),"to offer")then
ea=ea or d
end
end
for al,d in pairs({ei,ea})do
local avatar=aq(B(h),function(c)
if not c:IsA("ImageLabel")and not c:IsA("ImageButton")then
return nil
end
local size,ad=c.AbsoluteSize,window.AbsoluteSize.Y
local gap=math.abs(au(c).X-d.AbsolutePosition.X)
local fb=math.abs(au(c).Y-au(d).Y)
local jS=size.Y>ad*0.03 and size.Y<ad*0.16 and size.X/size.Y>0.7 and size.X/size.Y<1.4
return jS and gap<window.AbsoluteSize.X*0.12 and fb<ad*0.06 and-gap or nil
end)
local aZ=al==1 and LocalPlayer or partner
if avatar then
local ch,bH=au(avatar),avatar.AbsoluteSize.X
for g,c in ipairs(B(h))do
local hY=c:IsA("GuiObject")and(au(c)-ch).Magnitude<bH*0.4
and c.AbsoluteSize.X>bH*0.4 and c.AbsoluteSize.X<bH*1.7
if hY and(c:IsA("ImageLabel")or c:IsA("ImageButton"))then
jT(c,aZ)
elseif hY and c:IsA("ViewportFrame")then
c.Visible=false
end
end
N("ImageLabel",{
Name="Face",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
Image=dj(aZ),
ZIndex=50,
},avatar)
H["Fotka "..al]=avatar:GetFullName()
else
local ad=d.AbsoluteSize.Y*1.3
local dF=d.AbsolutePosition-bv.AbsolutePosition
N("ImageLabel",{
Name="Face",
BackgroundColor3=k(30,32,36),
BorderSizePixel=0,
Position=UDim2.fromOffset(dF.X-ad*1.25,dF.Y-d.AbsoluteSize.Y*0.15),
Size=UDim2.fromOffset(ad,ad),
Image=dj(aZ),
ZIndex=50,
},bv)
H["Fotka "..al]="nakreslená, ve vzoru není"
end
end
if ea then
ea.Text="@"..partner.Name.."'s Offer"
end
local bE=kM(ak(h,"^%d+/%d+$"))
i.bE[1],i.bE[2]=bE[1]or{},#bE>1 and bE[#bE]or{}
local hV=ak(h,"^confirmed!")
for g,d in ipairs(ak(h,"^ready!"))do
insert(hV,d)
end
for al=1,2 do
local q=i.aM[al]
local d=aq(hV,function(c)
return(au(c).X<aa)==(al==1)and 1 or nil
end)
local es=nil
if d and d.Parent:IsA("GuiObject")and not q:IsDescendantOf(d.Parent)and not i.ready:IsDescendantOf(d.Parent)then
es=d.Parent
elseif not d then
es=N("TextButton",{
Text="",
AutoButtonColor=false,
BackgroundColor3=k(55,200,20),
BackgroundTransparency=0.75,
BorderSizePixel=0,
AnchorPoint=q.AnchorPoint,
Position=q.Position,
Size=q.Size,
ZIndex=q.ZIndex+5,
},q.Parent)
d=aD(es,{0,0,0,0},"",dY,nil,nil,2.6)
d.Size,d.Position=UDim2.fromScale(1,0.24),UDim2.fromScale(0,0.38)
end
i.cg[al]=function(p)
d.Visible,d.Text=p~=nil,p or""
if es then
es.Visible=p~=nil
end
end
end
i.bN=ak(h,"s left$")[1]or ak(h,"^processing")[1]
if not i.bN then
local ready,cs=i.ready,bv.AbsolutePosition
i.bN=aD(bv,{0,0,0,0},"",bw)
i.bN.Size=UDim2.fromOffset(au(i.cancel).X-au(ready).X+ready.AbsoluteSize.X,ready.AbsoluteSize.Y*0.7)
i.bN.Position=UDim2.fromOffset(ready.AbsolutePosition.X-cs.X,ready.AbsolutePosition.Y-cs.Y+ready.AbsoluteSize.Y*1.15)
end
dH(i.bN)
for g,name in ipairs({"brainrots","base skins","gears"})do
local d=ak(h,"^"..name.."$")[1]
insert(i.bl,d and cX(d))
end
i.bl=#i.bl==3 and i.bl or{}
local z=hv(h,ei)
if z then
dH(z)
task.wait()
end
if z and lB(z,i)then
H["Chat"]="přímo ze hry"
else
local kw=window.AbsolutePosition-bv.AbsolutePosition
local ce=window.AbsoluteSize.Y/434
local dF=kw+Vector2.new(window.AbsoluteSize.X+15*ce,77*ce)
if z and z.AbsoluteSize.X>60 then
dF,ce=z.AbsolutePosition-bv.AbsolutePosition,z.AbsoluteSize.X/204
end
if z then
z.Visible=false
end
local an=M("Frame",bv,{dF.X,dF.Y,0,0},nil,nil)
N("UIScale",{Scale=ce},an)
ae=ce
iI(an,0,0,i)
ae=aT.AbsoluteSize.Y/720
i.chat=an
H["Chat"]=z and"moje kopie, vzory ve hře nesedí"or"moje kopie, chat ve hře nevidím"
end
for g,d in ipairs(ak(h,"^template$"))do
if dE(d)then
it(d,h).Visible=false
end
end
bv.Position,dx=UDim2.new(),0
eq=nil
return i
end
end
local function iw(d)
local t=d
for g=1,4 do
t=t.Parent
if not t or not t:IsA("GuiObject")then
return nil
elseif#ak(t,"^accept$")>0 and#ak(t,"^decline$")>0 then
return t
end
end
return nil
end
f.fake={}
f.window=function()
local gui=aS:FindFirstChild("TradeLiveTrade")
local main=gui and gui.Enabled and gui:FindFirstChildWhichIsA("Frame")
local your=main and dE(main)and main:FindFirstChild("Your")
return your and your:FindFirstChildWhichIsA("ScrollingFrame"),main
end
f.overlay=function()
local q,main=f.window()
if not q then
if next(f.fake)then
local list={}
for placed,ai in pairs(f.fake)do
if ai.on then
insert(list,placed)
end
ai.card:Destroy()
end
f.fake,f.gone={},{list=list,at=os.clock()}
end
return
end
local choosing=#ak(main,"select")>0
for placed,ai in pairs(f.fake)do
if not table.find(f.placed,placed)then
ai.card:Destroy()
f.fake[placed]=nil
end
end
for m,placed in ipairs(f.placed)do
local ai=f.fake[placed]
if not placed.G and not(ai and ai.card.Parent)then
local like=q:FindFirstChild("Template")or aq(q:GetChildren(),function(c)
return c:IsA("GuiObject")and c:FindFirstChildWhichIsA("ViewportFrame",true)and 1 or nil
end)
if like then
local tap,set=f.cardOf(dO(like),q,placed.e)
ai={card=tap.Parent,set=set,on=ai~=nil and ai.on}
ai.card.Name,ai.card.LayoutOrder="FakeCard",m-1000
f.fake[placed]=ai
local mine=ai
tap.Activated:Connect(function()
mine.on=not mine.on
mine.set(mine.on)
bz(br("click"))
end)
set(ai.on)
end
end
if ai then
ai.card.Visible=choosing or ai.on
end
end
end
f.seal=function()
local list={}
for placed,ai in pairs(f.fake)do
if ai.on then
insert(list,placed)
end
end
if#list==0 and f.gone and os.clock()-f.gone.at<12 then
list=f.gone.list
end
f.gone=nil
for g,placed in ipairs(list)do
eK(placed)
end
if#list>0 then
J("info","Vizuálních brainrotů pryč ze základny: "..#list..". Druhý hráč od nich nic nedostal.")
end
end
task.spawn(function()
while f.cE do
task.wait(0.5)
local Q,aE=pcall(f.overlay)
if not Q then
H["Skutečný trade"]=tostring(aE)
end
end
end)
local function jO(p)
local ai=f.gB
if not ai and os.clock()>(f.ki or 0)then
f.ki=os.clock()+60
for g,d in ipairs(ak(aS,"^decline$"))do
local card=iw(d)
ai=ai or card and{card=card,cI=card.Parent}
end
end
if not ai or not ai.cI.Parent then
return nil
end
local card=dO(ai.card)
card.Name=dw
card.Visible=true
local dv,dC,cL=nil,nil,{}
for g,d in ipairs(B(card))do
if d:IsA("TextLabel")or d:IsA("TextButton")then
local ck=string.lower(U(d.Text))
if ck=="accept"then
dv=d
elseif ck=="decline"then
dC=d
elseif ck~=""then
insert(cL,d)
end
end
end
local bD=aq(cL,function(d)
return#d.Text+(find(d.Text,"@",1,true)and 100 or 0)
end)
bD.Text=p
for g,d in ipairs(cL)do
if d~=bD and U(d.Text)~="Trade Request"then
d.Text,d.TextColor3="Trade Request",k(178,140,250)
end
end
local bb=card:FindFirstChildWhichIsA("UIScale")or N("UIScale",{},card)
local bL,jA=bb.Scale,0.05
bb.Scale=bL*jA
card.Parent=ai.cI
task.wait()
task.wait()
local bH,aa=card.AbsoluteSize.X/jA,au(card)
local gO=aT.AbsoluteSize
if bH<60 or bH>gO.X*0.4 or aa.X<0 or aa.X>gO.X or aa.Y<-60 or aa.Y>gO.Y then
card:Destroy()
return nil
end
bW(bb,0.3,{Scale=bL},Enum.EasingStyle.Back)
return card,cX(dv),cX(dC)
end
local function kF(p)
local size,ju=aT.AbsoluteSize,eS.TouchEnabled
ae=size.Y*(ju and 0.128 or 0.121)/87
local card=M("Frame",aT,{0,0,217,87},aj,nil,{BackgroundTransparency=0.5,Active=true,AnchorPoint=Vector2.new(1,1)})
local fW=0
pcall(function()
fW=aB("GuiService"):GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets).Max.X
end)
card.Position=UDim2.new(0,(fW>100 and math.min(fW,size.X)or size.X)-6*ae,ju and 0.77 or 0.98,0)
N("UIScale",{Scale=ae},card)
ar(card,aj,ae,0.5)
aD(card,{10.8,3,196,20.2},"Trade Request",dY,k(178,140,250),"Left")
local bD=aD(card,{10.8,25,197,30},p,bw,nil,"Left",1)
bD.TextScaled,bD.TextWrapped,bD.TextSize=false,true,14
local cI=card.Position
card.Position=cI+UDim2.fromOffset(260*ae,0)
bW(card,0.35,{Position=cI})
return card,cQ(card,{9.6,56.8,94.6,23.6},k(82,169,88),"Accept",16.4),cQ(card,{113.4,56.8,94.2,23.6},hi,"Decline",16.4)
end
local function hm(p,color,o)
bz(br(o))
local d=nil
pcall(function()
for g,h in ipairs(aS:GetChildren())do
local ai=h:IsA("ScreenGui")and h.Enabled and aI(h.Name,{"notif"})
and(h:FindFirstChild("Template",true)or h:FindFirstChildWhichIsA("TextLabel",true))
if ai and ai:IsA("TextLabel")and not d then
local O=dO(ai)
O.Name,O.Visible,O.Text=dw,true,p
O.TextColor3,O.TextTransparency=color,0
O.Parent=ai.Parent
task.wait()
if dE(O)then
d=O
else
O:Destroy()
end
end
end
end)
H["Hláška"]=d and"přímo ze hry"or"moje kopie"
if not d then
ae=aT.AbsoluteSize.Y/720
d=aD(aT,{0,0,0,0},p,bw,color,nil,2)
d.Font=Enum.Font.SourceSansBold
d.AnchorPoint=Vector2.new(0.5,0.5)
d.Position,d.Size=UDim2.fromScale(0.5,0.865),UDim2.new(0.9,0,0,38*ae)
end
local bb=d:FindFirstChildWhichIsA("UIScale")or N("UIScale",{Scale=1},d)
local bL=bb.Scale
bb.Scale=bL*0.7
bW(bb,0.2,{Scale=bL},Enum.EasingStyle.Back)
task.delay(4,function()
bW(d,0.35,{TextTransparency=1})
local ay=d:FindFirstChildWhichIsA("UIStroke")
if ay then
bW(ay,0.35,{Transparency=1})
end
task.wait(0.4)
d:Destroy()
end)
end
local dX,gU=nil,{}
dP=function(fM)
local trade=f.trade
f.trade=nil
if trade then
trade.ca=false
local root=trade.i.root
if trade.i.chat then
trade.i.chat:Destroy()
end
if fM then
root:Destroy()
else
gy(trade.i.window,"closing",function()
root:Destroy()
end)
end
end
if f.request then
f.request:Destroy()
f.request=nil
end
if dX then
local bi=dX
dX=nil
bW(bi,0.2,{Size=0})
task.delay(fM and 0 or 0.25,function()
bi:Destroy()
end)
end
for g,h in ipairs(gU)do
h.Enabled=true
end
gU={}
cn.Enabled=true
if fM then
aT:Destroy()
end
end
local function lF(aZ)
for g,A in ipairs(aZ.player and fO()or{})do
if jd(A,aZ.player)>0 then
local ek=0
for g,model in ipairs(A:GetChildren())do
ek=ek+(model:IsA("Model")and cl(model)and 1 or 0)
end
return ek,#fF(A)
end
end
return 6+aZ.UserId%13,21+aZ.UserId%8
end
local function jJ(partner,e)
local i,bO=nil,"vybrané ručně"
if not f.fL then
local Q,aX,lg=pcall(jg,partner)
i,bO,dx=Q and aX or nil,Q and lg or aX,0
if eq then
eq:Destroy()
eq=nil
end
end
H["Okno trade"]=i and"přímo ze hry"or"moje kopie, "..tostring(bO)
i=i or iz(partner)
local trade={ca=true,i=i,ready=false,em=os.clock()+5,ia=-math.huge}
f.trade=trade
local fresh=false
task.spawn(function()
pcall(jU)
fresh=true
end)
cn.Enabled=false
gy(i.window,"opening")
dX=N("BlurEffect",{Size=0},aB("Lighting"))
bW(dX,0.25,{Size=18})
local al=aS:FindFirstChild("LeftCenter")
if al and al:IsA("ScreenGui")and al.Enabled then
al.Enabled=false
insert(gU,al)
end
local cY,iX,cq,bV={},false,false,false
local given={}
local eu=i.window.AbsoluteSize
local function hB(c)
return c:IsA("GuiObject")and c.AbsoluteSize.X<eu.X*0.4 and c.AbsoluteSize.Y<eu.Y*0.2
end
local function iY(d)
local t=d
for g=1,4 do
if not t or not t:IsA("GuiObject")or not hB(t)then
break
elseif t.BackgroundTransparency<0.9 then
return t
end
for g,aV in ipairs(t.Parent:GetChildren())do
if hB(aV)and aV.BackgroundTransparency<0.9 and(au(aV)-au(d)).Magnitude<eu.Y*0.03 then
return aV
end
end
t=t.Parent
end
return d
end
local function cW(c,cx)
local bU=-1
local function kp()
if trade.ca and os.clock()-bU>0.3 then
bU=os.clock()
cx()
end
end
c.Activated:Connect(kp)
end
local function fQ(d,dD,cx)
local bh=iY(d)
local ci=N("TextButton",{Name="Tap",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=60},bh)
cW(ci,cx)
if dD and dD:IsA("GuiButton")and dD~=ci
and dD.AbsoluteSize.X<=bh.AbsoluteSize.X*1.15 and dD.AbsoluteSize.Y<=bh.AbsoluteSize.Y*1.3 then
cW(dD,cx)
end
return bh
end
local ek,dp=lF(partner)
local jX=iY(i.cK)
local hh=nil
local function lu(color)
if color~=hh then
hh,jX.BackgroundColor3=color,color
end
end
local function fH()
local eO=0
for g in pairs(cY)do
eO=eO+1
end
local dN=iX and 1 or 0
i.bE[1].Text=(#f.W-#f.bp-eO+dN).."/"..#f.W
i.bE[2].Text=(ek-dN+eO).."/"..dp
end
local function iZ(q)
task.spawn(function()
task.wait()
local iW=q:FindFirstChildWhichIsA("UIGridLayout")
local ce,t=1,q
while t and t:IsA("GuiObject")do
local bb=t:FindFirstChildWhichIsA("UIScale")
ce,t=ce*(bb and bb.Scale or 1),t.Parent
end
if iW and q.AutomaticCanvasSize==Enum.AutomaticSize.None then
q.CanvasSize=UDim2.fromOffset(0,iW.AbsoluteContentSize.Y/ce+6)
end
end)
end
local function hl(q)
for g,V in ipairs(q:GetChildren())do
if V:IsA("GuiObject")then
V:Destroy()
end
end
end
local function hM()
hl(i.aM[1])
for g,placed in ipairs(f.placed)do
if cq and given[placed]or not cq and not placed.G then
local ci,hK=i.card(i.aM[1],placed.e)
hK(not cq and cY[placed]==true)
cW(ci,function()
if cq or trade.ready then
return
end
cY[placed]=not cY[placed]or nil
hK(cY[placed]==true)
trade.ia,trade.em,trade.they=os.clock(),os.clock()+5,false
bz(br("click"))
fH()
end)
end
end
iZ(i.aM[1])
end
local function cancel()
dP()
hm("@"..LocalPlayer.Name.." canceled",k(230,14,30),"error")
end
fQ(i.kC or i.cancel,i.cancel,cancel)
if i.bG then
fQ(i.kl or i.bG,i.bG,cancel)
end
fQ(i.cK,i.ready,function()
if not trade.ready and os.clock()>trade.em then
trade.ready=true
if not cq then
given=table.clone(cY)
end
if not trade.they then
trade.em=os.clock()+5
end
bz(br("click"))
i.cg[1](cq and"Confirmed!"or"Ready!")
end
end)
local jp={}
for m,cr in ipairs(i.bl)do
jp[m]=kH(cr)
cr.Activated:Connect(function()
for aV,cb in ipairs(jp)do
cb(aV==m and eG or k(68,85,96))
end
i.aM[1].Visible=m==1
end)
end
for p,ci in pairs(i.dA)do
ci.Activated:Connect(function()
i.jc(p)
end)
end
i.cg[1](nil)
i.cg[2](nil)
hl(i.aM[2])
hM()
fH()
task.spawn(function()
while trade.ca and f.cE do
if LocalPlayer:GetAttribute("IsTrading")then
dP()
J("info","Přišel skutečný trade, falešný jsem zavřel.")
return
end
local dn=trade.em-os.clock()
local ll=dn>0 or trade.ready
lu(ll and lx or eG)
local im=cq and"ACCEPT"or"READY"
if i.cK.Text~=im then
i.cK.Text=im
end
local clock=bV and"Processing..."or"⏰"..string.gsub(string.format("%.1f",math.max(dn,0)),"%.0$","").."s Left"
if i.bN.Text~=clock then
i.bN.Text=clock
end
if i.bN.Visible~=(dn>0 or bV)then
i.bN.Visible=dn>0 or bV
end
task.wait()
end
end)
local function en(eC)
local kB=os.clock()+eC
while trade.ca and os.clock()<kB do
task.wait()
end
end
local function jD(p)
local shown,after=nil,1.5+math.random()
trade.they=false
while trade.ca and not(trade.they and trade.ready)do
if not trade.they and os.clock()>=trade.em+after then
trade.they=true
if not trade.ready then
trade.em=os.clock()+5
end
end
if trade.they~=shown then
shown=trade.they
i.cg[2](shown and p or nil)
end
task.wait()
end
end
if e then
en(1.2)
if trade.ca then
i.card(i.aM[2],e)
iZ(i.aM[2])
iX,trade.em=true,os.clock()+5
fH()
end
end
en(2.5)
jD("Ready!")
if not trade.ca then
return
end
en(0.25)
if not trade.ca then
return
end
if next(cY)then
given=table.clone(cY)
end
cq,trade.ready,trade.em=true,false,os.clock()+5
i.cg[1](nil)
i.cg[2](nil)
for g,cr in ipairs(i.bl)do
local fp=cr.Parent
local holds=i.aM[1]:IsDescendantOf(cr)or i.aM[1]:IsDescendantOf(fp)or i.ready:IsDescendantOf(fp)
if not holds and fp:IsA("GuiObject")and fp.AbsoluteSize.X<=cr.AbsoluteSize.X*1.2 then
fp.Visible=false
end
cr.Visible=holds
end
dH(i.aM[1])
i.aM[1].CanvasPosition=Vector2.zero
hM()
task.spawn(function()
task.wait(0.4)
local shown,count=false,0
for g,V in ipairs(i.aM[1]:GetChildren())do
if V:IsA("GuiObject")then
count=count+1
shown=shown or dE(V)
end
end
if count>0 and not shown and trade.ca then
local other,window=i.aM[2],i.window
local O=other:Clone()
hl(O)
O.AnchorPoint=Vector2.zero
O.Position=UDim2.fromOffset(2*window.AbsolutePosition.X+window.AbsoluteSize.X-other.AbsolutePosition.X-other.AbsoluteSize.X-other.Parent.AbsolutePosition.X,other.AbsolutePosition.Y-other.Parent.AbsolutePosition.Y)
O.Visible,O.Parent=true,other.Parent
i.aM[1]=O
hM()
end
H["Trade fáze 2"]=string.format("dáváš %d, vidět %s",count,shown and"ano"or"ne, kreslím znovu")
end)
en(1.5)
jD("Confirmed!")
bV=true
en(1.6)
if not trade.ca then
return
end
dP()
while f.bV do
task.wait()
end
df(function()
local gone=0
for placed in pairs(given)do
local m=table.find(f.placed,placed)
if not m then
for g,aV in ipairs(f.placed)do
if aV.e==placed.e and not given[aV]then
placed=aV
break
end
end
end
pcall(eK,placed)
pcall(function()
placed.model:Destroy()
end)
gone=gone+1
end
H["Trade odebráno"]=gone
local kB=os.clock()+10
while not fresh and os.clock()<kB do
task.wait()
end
cw()
local aE=e and(f.bp[1]and hr(e,f.bp[1],true)or not f.bp[1]and"V základně není volné místo.")
cw()
if aE then
J("warn",aE)
end
end)
ev()
hm("Trade with @"..partner.Name.." completed! 🎉",k(128,250,108),"success")
end
local iM
do
local lD={lN=true,player=true,lL=true,name=true,lK=true,displayname=true,template=true}
local function hw(name,id)
local player=cP:FindFirstChild(name)
if player and player:IsA("Player")then
return{Name=name,UserId=player.UserId,player=player}
end
local Q,bf=pcall(function()
return id or cP:GetUserIdFromNameAsync(name)
end)
return Q and tonumber(bf)and{Name=name,UserId=tonumber(bf)}or nil
end
iM=function()
local here=ft()
local near=aq(cP:GetPlayers(),function(player)
if player==LocalPlayer then
return nil
end
local g,root=fh(player)
return here and root and-(root.Position-here).Magnitude or-1e6
end)
if near then
return hw(near.Name)
end
local gY={}
for g,d in ipairs(f.dU and f.dU.Parent and ak(f.dU,"^@.+offer$")or{})do
local name=string.match(U(d.Text),"^@([%w_]+)%s?'s")
if name and name~=LocalPlayer.Name and not lD[string.lower(name)]then
insert(gY,name)
end
end
insert(gY,v.trade.partner)
for g,name in ipairs(gY)do
local aZ=hw(name,name==v.trade.partner and v.trade.partnerId or nil)
if aZ then
return aZ
end
end
local cL={}
for g,player in ipairs(cP:GetPlayers())do
if player~=LocalPlayer then
insert(cL,player)
end
end
if#cL>0 then
return hw(cL[math.random(#cL)].Name)
end
for g=1,10 do
local id=math.floor(1e9+math.random()*5e9)
local Q,name=pcall(function()
return cP:GetNameFromUserIdAsync(id)
end)
if Q and type(name)=="string"then
return{Name=name,UserId=id}
end
end
return nil
end
end
ht=function()
if f.trade or f.request then
J("warn","Trade už běží.")
return
elseif LocalPlayer:GetAttribute("IsTrading")then
J("warn","Máš otevřený skutečný trade, nejdřív ho dokonči.")
return
end
J("work","Připravuju žádost…")
local partner,e=iM(),f.fs
if not partner then
J("bad","Nepodařilo se vybrat hráče. Zkus to ještě jednou.")
return
end
cw()
if e and not fY(e,10)then
J("bad",jm(e))
return
end
e=f.mk(e)
local p="@"..partner.Name.." wants to trade with you"
local Q,card,dv,dC=pcall(jO,p)
local hD=Q and card and dv and dC
H["Žádost"]=hD and"přímo ze hry"or"moje kopie"
if not hD then
if Q and card then
card:Destroy()
end
card,dv,dC=kF(p)
end
f.request=card
bz(br("request"))
J("good","Žádost od @"..partner.Name.." je vpravo dole.")
local function fA(lG)
if f.request~=card then
return
end
f.request=nil
local bb=card:FindFirstChildWhichIsA("UIScale")or N("UIScale",{},card)
bW(bb,0.15,{Scale=0.01})
task.delay(0.16,function()
card:Destroy()
end)
bz(br("click"))
if lG then
task.spawn(function()
local de,aE=xpcall(jJ,function(cO)
return tostring(cO).."\n"..debug.traceback()
end,partner,e)
if not de then
H["Chyba trade"]=aE
dP()
J("bad","Trade se nepovedl. Pošli mi zprávu z 📋.")
end
end)
end
end
dv.Activated:Connect(function()
fA(true)
end)
dC.Activated:Connect(function()
fA(false)
end)
task.delay(30,fA,false)
end
do
local function ks(h)
for g,i in ipairs(B(h))do
local camera=i:IsA("ViewportFrame")and i.CurrentCamera
local model=camera and hI(i)
local e,card=nil,i.Parent
for g=1,model and bt(model)and 3 or 0 do
for g,d in ipairs(B(card))do
e=e or d:IsA("TextLabel")and f.bM[am(U(d.Text))]or nil
end
if e or not card.Parent:IsA("GuiObject")then
break
end
card=card.Parent
end
if e and card.AbsoluteSize.Y>1 then
local aC,l,size=model:GetPivot(),model:GetBoundingBox()
local longest,iB=math.max(size.X,size.Y,size.Z),camera.CFrame.Position-l.Position
local toward=aC:VectorToObjectSpace(iB.Unit)
cC(e).portrait={camera=gt(aC:ToObjectSpace(camera.CFrame)),fov=camera.FieldOfView,longest=longest}
v.trade.card={
fov=camera.FieldOfView,
toward={toward.X,toward.Y,toward.Z},
share=longest/(2*iB.Magnitude*math.tan(math.rad(camera.FieldOfView/2)))*i.AbsoluteSize.Y/card.AbsoluteSize.Y,
}
end
end
end
local function jE()
local h,fI=gm()
if not h then
return
end
ks(h)
local id=tostring(LocalPlayer.UserId)
for g,c in ipairs(B(h))do
if c:IsA("ImageLabel")and find(c.Image,id,1,true)and find(string.lower(c.Image),"avatar")then
v.trade.avatar=string.gsub(c.Image,id,"{id}")
end
end
for g,d in ipairs(ak(h,"^@.+offer$"))do
local name=string.match(U(d.Text),"^@([%w_]+)%s?'s")
local player=name and cP:FindFirstChild(name)
if player and player~=LocalPlayer then
v.trade.partner,v.trade.partnerId=name,player.UserId
end
end
local z,gG=hv(h,fI),{}
for g,c in ipairs(z and B(z)or{})do
local d=c:IsA("GuiButton")and c.Visible and(c:IsA("TextButton")and c.Text~=""and c or c:FindFirstChildWhichIsA("TextLabel",true))
if d and U(d.Text)~="Template"and#U(d.Text)>2 then
insert(gG,U(d.Text))
end
end
v.trade.quick=#gG>3 and gG or v.trade.quick
end
local ct,aF,cu,cV=nil,{},false,nil
local function hR(name,gw)
local size,bq,go=aT.AbsoluteSize,{},false
for g,ai in ipairs(aF)do
local l={ai[1],(ai[2]-gw[2])/size.X,(ai[3]-gw[3])/size.Y,ai[4]/math.max(gw[4],1)}
go=go or math.abs(l[2])>0.01 or math.abs(l[3])>0.01 or math.abs(l[4]-1)>0.03
if go then
insert(bq,l)
end
end
for g,l in ipairs(bq)do
l[1]=l[1]-(name=="opening"and aF[1][1]or bq[1][1])
end
v.trade[name]=#bq>2 and bq or{{0,0,0,1}}
end
ba(dR.RenderStepped:Connect(function()
if bs or not ct or not ct.Parent then
return
end
local cS,bR=os.clock(),dE(ct)
if bR then
local window=iO(ct)
local aa=au(window)
aF=cu and aF or{}
cV=not cu and cS or cV
insert(aF,{cS,aa.X,aa.Y,window.AbsoluteSize.Y})
if cV and cS-cV>0.8 then
hR("opening",aF[#aF])
cV=nil
elseif not cV and#aF>40 then
table.remove(aF,1)
end
elseif cu and not cV and#aF>5 then
hR("closing",aF[1])
end
cu=bR
end))
task.spawn(function()
while f.cE do
if LocalPlayer:GetAttribute("IsTrading")then
pcall(jE)
end
if not bs and(not ct or not ct.Parent)then
local Q,g,d=pcall(gm)
ct=Q and d or nil
end
task.wait(bs and 3 or ct and 1 or 20)
end
end)
end
ba(aS.DescendantAdded:Connect(function(c)
if not c:IsA("TextLabel")then
return
end
task.wait(0.1)
local p=U(c.Text)
if c.Name==dw or c:FindFirstAncestor(dw)then
return
elseif find(p,"wants to trade with you",1,true)then
local card=iw(c)
if card then
f.gB={card=dO(card),cI=card.Parent}
end
cJ("request")
elseif find(p,"^Trade with @")then
local name=string.match(p,"^Trade with @([%w_]+)")
if name~=v.trade.partner then
v.trade.partner,v.trade.partnerId=name,nil
end
cJ("success")
pcall(f.seal)
elseif find(p,"^@%S+ canceled$")then
cJ("error")
end
end))
end
kS()
local function hJ()
cw()
jU()
cw()
end
local function jI()
J("work","Načítám data ze hry…")
kP()
fd()
H["Modely"]=bg and bg.getModel and"getModel"or"jen co hra načte"
iq()
hJ()
ev()
if#f.bX==0 then
J("bad","Seznam Brainrotů se nenačetl. Pošli mi zprávu z 📋.")
elseif not f.A then
J("warn","Základnu nevidím. Postav se do ní a dej SPAWN.")
else
if bg and bg.getModel or next(bx)then
J("good",#f.bX.." Brainrotů, volných míst "..#f.bp..".")
else
J("warn","Teď otevři Index. Modely si z něj načtu sám.")
end
end
end
local function lw()
local e=f.fB
if not e then
J("warn","Nejdřív ťukni na Brainrota v seznamu.")
return
end
if os.clock()-f.D.iu>40 or#f.D.aW==0 then
J("work","Dívám se, jak vypadají skuteční…")
hJ()
end
if not f.A then
J("bad","Základnu nevidím. Postav se do ní a zkus to znovu.")
return
elseif#f.W==0 then
J("bad","V základně nevidím žádná místa.")
return
elseif#f.bp==0 then
J("warn","Základna je plná, žádné volné místo.")
return
end
if not(e.model and e.w=="getModel")then
J("work","Beru model ze hry…")
end
if not fY(e,10)then
J("bad",jm(e))
return
end
e,f.bare=f.mk(e),nil
if e.traits and#e.traits>0 then
J("work","Přidávám traity ze hry… poprvé to chvilku trvá.")
end
local aE=hr(e,f.bp[1])
cw()
if aE then
J("bad",aE)
elseif f.bare then
J("warn","Vzhled traitu "..f.bare.." jsem ve hře nenašel, ikona a peníze sedí. Pošli mi zprávu z 📋.")
else
J("good",(e.mutation and f.M[e.mutation].show.." "or"")..e.name.." stojí v základně.")
end
end
local function kE()
local cG={
"Brainrot Spawner v28",
"Exekutor: "..ih..(bs and" (úsporný režim)"or""),
"Place "..game.PlaceId.." verze "..game.PlaceVersion,
string.format("Brainrotů %d, míst %d, volných %d",#f.bX,#f.W,#f.bp),
"Základna: "..(f.A and f.A:GetFullName()or"-").." ("..f.gk..")",
string.format("Ve světě: živých %d, nápisů %d, Collect %d, promptů %d",#f.D.r,#f.D.aW,#f.D.money,#f.D.cy),
}
for name,kG in pairs(H)do
insert(cG,name..": "..tostring(kG))
end
local function keys(name,T)
local q={}
for ab,S in pairs(type(T)=="table"and T or{})do
insert(q,tostring(ab).."="..(type(S)=="table"and"{}"or type(S)=="function"and"fn"or tostring(S)))
end
insert(cG,name..": "..string.sub(table.concat(q,", "),1,900))
end
keys("Shared.Animals",f.AS)
keys("BrainrotAssets",bg)
for g,ai in ipairs({{"Mutations","Rainbow"},{"Mutations","YinYang"},{"Traits","Fire"},{"Traits","Taco"}})do
keys(ai[1].." "..ai[2],(gQ("Datas",ai[1])or{})[ai[2]])
end
for o in pairs(fw)do
local T,cs=br(o)
insert(cG,"Zvuk "..o..": "..(T and T.id or"-").." ("..cs..")")
end
local function cT(kt,root,ka,eu)
insert(cG,"== "..kt..": "..(root and root:GetFullName()or"nenalezeno"))
local count=0
local function hz(c,gd)
for g,V in pairs(c:GetChildren())do
count+=1
if count>(eu or 60)then
return
end
insert(cG,string.rep(" ",gd)..V.Name.." ["..V.ClassName.."]"..(V:IsA("TextLabel")and" "..V.Text or""))
if gd<ka then
hz(V,gd+1)
end
end
end
if root then
hz(root,1)
end
end
for g,name in ipairs({"trade","detail","heard","sounds"})do
insert(cG,"Zápisník "..name..": "..string.sub(aB("HttpService"):JSONEncode(v[name]),1,1500))
end
cT("Nápis",f.D.aW[1]and f.D.aW[1].s,4)
cT("Collect",f.D.money[1]and f.D.money[1].s,3)
for g,j in pairs(f.D.cy)do
if j.slot.A==f.A and#cG<260 then
insert(cG,"Prompt: "..j.u.ObjectText.." | "..j.u.ActionText.." | "..aB("HttpService"):JSONEncode(j.u:GetAttributes()))
end
end
cT("Podium",f.W[1]and f.W[1].aA,3)
for g,r in ipairs(f.D.r)do
local c=aq(r.model:GetChildren(),function(c)
return string.sub(c.Name,1,7)=="_Trait."and 1 or nil
end)
if c then
cT("Skutečný trait",c,4)
break
end
end
for g,box in ipairs(f.boxes())do
cT("Složka traitů",box,2,40)
end
cT("Okno trade",f.dU,8,220)
cT("Žádost",f.gB and f.gB.card,4)
cT("PlayerGui",aS,1,90)
for g,name in pairs({"Sounds","Animations","Shared","Models","MutationSurfaces"})do
cT(name,dc(name),1)
end
return table.concat(cG,"\n")
end
local function jB()
if not f.cE then
return
end
dP(true)
hx()
ev()
f.cE=false
dR:UnbindFromRenderStep(hQ)
for g,dh in pairs(hg)do
dh:Disconnect()
end
cn:Destroy()
bC:Destroy()
eE.BrainrotSpawnerCleanup=nil
end
eE.BrainrotSpawnerCleanup=jB
eP(1,"✕",k(214,52,70),jB)
eP(2,"–",k(92,74,150),function()
gb(false)
end)
eP(3,"📋",k(92,74,150),function()
local kk,bm=pcall(kE)
bm=kk and bm or"Zpráva se nepovedla: "..tostring(bm)
pcall(function()
writefile("BrainrotSpawner_zprava.txt",bm)
end)
local hy=type(setclipboard)=="function"and pcall(setclipboard,bm)
J(hy and"good"or"info",hy and"Zpráva je zkopírovaná, vlož ji do chatu."or"Zpráva je v souboru BrainrotSpawner_zprava.txt.")
end)
local fK=bo(z,{7,173,138,26},af,9,function()
if f.bV then
J("work","Ještě chvilku…")
end
df(f.bK and ht or lw)
end)
f.fit(fK,0,1,1)
local ky=fi(fK,af,af)
ar(fK,aj,1.8)
local hd=f.fit(bI(fK,{0,0,138,26},"",15,iA),0,1)
ar(hd,aj,1.8)
local gV=bo(z,{149,173,28,26},af,9,function()
if f.bK then
f.fL=not f.fL
J("info",f.fL and"Okno trade teď kreslím sám podle videí."or"Okno trade teď beru přímo ze hry.")
return
end
df(function()
J("info","Uklizeno: "..hx())
cw()
end)
end)
f.fit(gV,1,0,1)
fi(gV,k(255,112,120),k(200,36,58))
ar(gV,aj,1.8)
local kc=bI(gV,{0,0,28,26},"",13,bQ)
local bl={}
local function jw(bK)
f.bK=bK
hd.Text=bK and"LAUNCH"or"SPAWN"
ky.Color=bK and ColorSequence.new(k(196,150,255),k(112,62,226))or ColorSequence.new(k(186,255,84),k(58,196,38))
kc.Text=bK and"🪟"or"🧹"
for m,cr in ipairs(bl)do
cr.BackgroundColor3=(m==2)==bK and k(116,86,200)or k(34,25,62)
end
dl()
end
for m,name in ipairs({"SPAWN","FAKE TRADE"})do
bl[m]=bo(z,{7+(m-1)*86,27,84,18},af,6,function()
jw(m==2)
if m==2 then
J("info","Vyber, co ti druhý dá (nemusíš nic), a dej LAUNCH.")
end
end)
f.fit(bl[m],(m-1)*0.5,0.5)
ar(bl[m],aj,1.2,0.3)
ar(f.fit(bI(bl[m],{0,0,84,18},name,9,bQ),0,0.5),aj,1,0.4)
end
jw(false)
df(jI)
task.spawn(function()
while f.cE do
task.wait(5)
if not f.bV and not f.jt then
local el={by}
for g,A in ipairs(fO())do
insert(el,A)
end
for g,root in ipairs(el)do
for g,model in ipairs(root:GetChildren())do
cA()
local e=model:IsA("Model")and cl(model)
if e and bt(model)and not cC(e).sizes then
local first=f.sig(model)
task.wait(1)
local ratio=model.Parent and f.ratio(f.sig(model),first)
if ratio and math.abs(ratio-1)<0.01 then
cC(e).sizes=f.top(first)
end
end
end
end
end
end
end)
task.spawn(function()
local last,done,ready=nil,{},0
while f.cE do
task.wait(next(done)and 4 or 1)
if not f.bV and not(bg and bg.getModel)and not f.jt and#f.bX>0 and not f.trade and not f.request then
local q=iJ(nil,true)or nil
if q then
local i=q:FindFirstChildWhichIsA("ViewportFrame",true)
local model=i and hI(i)
local m=model and f.mutOf(model)or"-"
f.tabs[q]=f.tabs[q]or{}
f.tabs[q][m]=f.tabs[q][m]or{}
q=f.tabs[q][m]
end
if not q then
last=nil
elseif q~=last and not done[q]then
last=q
task.wait(0.3)
local Q=iJ(nil,function(kL)
J("work","Načítám modely z Indexu… "..kL.." %. Nezavírej ho.")
end)
local count=0
for g,box in pairs({bx,table.unpack((function()
local q={}
for g,box in pairs(f.vars)do
insert(q,box)
end
return q
end)())})do
for g,model in pairs(box)do
count=count+(cp(model)and 1 or 0)
end
end
done[q]=Q and count>0 or nil
ready=count
H["Index"]=(Q and"načtený"or"zavřený před koncem")..", modelů "..ready
if not Q then
last=nil
J("warn","Index se zavřel moc brzy, modelů "..ready..". Otevři ho znovu.")
elseif ready>0 then
J("good","Index načtený, modelů "..ready..". Můžeš ho zavřít a dát SPAWN.")
else
J("bad","V Indexu nevidím žádné modely. Pošli mi zprávu z 📋.")
end
end
end
end
end)
task.spawn(function()
local da=0
while f.cE do
task.wait(0.2)
da+=1
local Q,aE=pcall(kz,da)
if not Q and not H["Chyba smyčky"]then
H["Chyba smyčky"]=tostring(aE)
warn("[BrainrotSpawner] "..tostring(aE))
end
end
end)
end
local Q,aE=xpcall(li,function(cO)
return tostring(cO).."\n"..debug.traceback()
end)
if Q then
dJ:Destroy()
else
warn("[BrainrotSpawner] "..aE)
bk.Size,bk.TextSize=UDim2.fromOffset(420,130),11
bk.Text="Chyba, vyfoť ji a pošli: "..string.sub(aE,1,420)
end
]====]
local function say(p)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification",{Title="Brainrot Spawner v28",Text=p,Duration=8})
end)
end
local who=type(identifyexecutor)=="function"and string.lower(tostring((identifyexecutor())))or""
if string.find(who,"xeno",1,true)or not string.find(who,"delta",1,true)and type(getgc)~="function"then
say("Verze pro Xeno: načítá se schválně pomalu, asi 15 sekund.")
forXeno()
else
say("Verze pro Deltu, spouštím…")
local fn,err=loadstring(DELTA)
if fn then
fn()
else
say("Chyba: "..tostring(err))
end
end
