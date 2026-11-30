library(tidyverse)
library(sf)
library(leaflet)
library(DiagrammeR)
library(DiagrammeRsvg)


#// Buslijn 20, CST - Centraal Station, DUZ - Duinzigt
#// Buslijn 21, VRR - Vrederust, SNO - Scheveningen Noord
#// Buslijn 22, RSC - Rijswijk De Schilp, DUD - Den Haag Duindorp
#// Buslijn 23, KDU - Den Haag Kijkduin, SNO - Scheveningen Noord
#// Buslijn 24, KDU - Den Haag Kijkduin, SMA - Station Mariahoeve
#// Buslijn 25, VRR - Vrederust, GMA - Grote Markt

#// Buslijn 28, VST - Voorburg, ZUS- Zuiderstrand
#// Buslijn 29, RST - Rijswijk Station, OWW - Oude Waalsdorperweg

# 60 , popraw

nodes <- tribble(
  ~lat, ~lon, ~label, ~extras, 
  # buslijn 23
  52.06645284743616, 4.218143740522172, "KDU", NA,
  52.068861569855976, 4.222277959259188, NA, NA,
  52.06131791465108, 4.226484140564559, NA, NA,
  52.06748851514987, 4.246567473266859, NA, NA,
  52.06460532466256, 4.252909759811674, NA, NA,
  52.06274471189544, 4.259675153541983, NA, NA,
  52.06192044471389, 4.26157902068823, NA, NA,
  52.05863753456012, 4.264437312250868, NA, NA,
  52.05018691697299, 4.274108519490129, NA, NA,
  52.05144852107177, 4.2768423710876435, NA, NA,
  52.05255617405486, 4.278866473441438, NA, NA,
  52.03715661213703, 4.301576772963956, NA, NA,
  52.039506818642565, 4.314655395454949, NA, NA,
  52.035396158591986, 4.318614535427504, NA, NA,
  52.03751302613852, 4.322238578843925, "RST", NA,
  52.03992212344465, 4.325472515150396, NA, NA,
  52.042419995943746, 4.320902412613791, NA, NA,
  52.05546588792632, 4.3390746551630315, NA, NA,
  52.05683901772906, 4.33787501605611, NA, NA,
  52.06738400961281, 4.358190368318563, "VST", NA,
  52.07034016111739, 4.36546653185685, NA, NA,
  52.07377041345365, 4.36052093564037, NA, NA,
  52.07555943142908, 4.3623213501164, NA, NA,
  52.07849144614288, 4.3586916904963395, NA, NA,
  52.07687382778711, 4.35506364623967, NA, NA,
  52.079071209292565, 4.345451410159258, NA, NA,
  52.086239408286595, 4.33713835663515, NA, NA,
  52.09526621109601, 4.327448960517839, NA, NA,
  52.104041108576034, 4.317285170706608, NA, NA,
  52.11181940695462, 4.300347716308498, NA, NA,
  52.11048299609636, 4.290419846986008, NA, NA,
  52.112268119242096, 4.287893426079244, NA, NA,
  52.1115992283323, 4.2846436502835346, NA, NA,
  52.11251592329618, 4.283022860477695, NA, NA,
  52.116631101401175, 4.288497071318602, "SNO", NA,
  # buslijn 25
  52.03182213237109, 4.262896683922074, "VRR", NA,
  52.03003375403822, 4.258975104663794, NA, NA,
  52.03792032534333, 4.250946421166738, NA, NA,
  52.04373122442896, 4.2611552252826765, NA, NA,
  52.05490154119147, 4.273289537088283, NA, NA,
  52.056089571189176, 4.275633669695759, NA, NA,
  52.05699398008982, 4.274764950381664, NA, NA,
  52.06139803198149, 4.28300958751435, NA, NA,
  52.06366986747581, 4.289565553549828, NA, NA,
  52.067007057164155, 4.297571463568092, NA, NA,
  52.07046820526075, 4.300712907961012, NA, NA,
  52.07234322781494, 4.299901044034853, NA, NA,
  52.074894957467244, 4.307454790311113, "GMA", NA,
  # buslijn 21
  52.03619059722475, 4.2719024032767505, NA, NA,
  52.05351903684582, 4.270604693572426, NA, NA,
  52.054049176683066, 4.2568690962807425, NA, NA,
  52.06105554442666, 4.246569948194685, NA, NA,
  52.072471080500144, 4.275443815624398, NA, NA,
  52.07870361339763, 4.277148632984741, NA, NA,
  52.08389217225, 4.279595603959568, NA, NA,
  52.08771745971429, 4.277811119439451, NA, NA,
  52.08855186337468, 4.279844283404565, NA, NA,
  52.092780511398814, 4.275870356322299, NA, NA,
  52.099377724555644, 4.2820764218316, NA, NA,
  52.099951992362875, 4.2812814103882, NA, NA,
  52.103175941859696, 4.2865069317474935, NA, NA,
  52.10424959901327, 4.286069380636292, NA, NA,
  52.10837087743532, 4.290323960751022, NA, NA,
  # buslijn 22
  52.038997120036115, 4.300038270590188, "RSC", NA,
  52.02657684851509, 4.308118518084501, NA, NA,
  52.028430877772486, 4.31332411961957, NA, NA,
  52.03064562035709, 4.311736275844683, NA, NA,
  52.032654511572204, 4.317659934943437, NA, NA,
  52.034364464577386, 4.316036003823622, NA, NA,
  52.0523299984256, 4.313090265747609, NA, NA,
  52.05350757599318, 4.31847981402949, NA, NA,
  52.05382919967334, 4.31819281766745, NA, NA,
  52.05591199128298, 4.324028300758467, NA, NA,
  52.06334821148327, 4.3131354043946315, NA, NA,
  52.06872051171127, 4.32278113620393, "SHS", NA,
  52.07012609432338, 4.326050686891339, NA, NA,
  52.067360794530785, 4.328624206479269, NA, NA,
  52.06952951407348, 4.336738606398646, NA, NA,
  52.079387705984146, 4.324865842672349, "CST", NA,
  52.07608797294764, 4.317909835618613, NA, NA,
  52.08117645891795, 4.3088841023594595, NA, NA,
  52.081509182093754, 4.3095902976506935, NA, NA,
  52.08781541945102, 4.30328122564203, NA, NA,
  52.088597277370106, 4.306711664227057, NA, NA,
  52.102359631416775, 4.300873822338169, NA, NA,
  52.10614682282549, 4.302390577120626, NA, NA,
  52.109991665646, 4.29674346239955, NA, NA,
  52.11116960762506, 4.298003499375432, NA, NA,
  52.10229154326181, 4.278634615003911, NA, NA,
  52.09686304797173, 4.270566759845541, NA, NA,
  52.09192454989291, 4.265447810867805, NA, NA,
  52.09119530486788, 4.265144782669229, NA, NA,
  52.09030059868833, 4.262627445866668, NA, NA,
  52.09006147186341, 4.258156288790878, NA, NA,
  52.08710206086659, 4.253937009770381, NA, NA,
  52.088049303183055, 4.252038704867292, "DUD", NA,
  # buslijn 28
  52.06596217482235, 4.355723235115545, NA, NA,
  52.06750027742246, 4.353334698441314, NA, NA,
  52.06566382847457, 4.3499293676919555, NA, NA,
  52.068667251551076, 4.345553885818606, NA, NA,
  52.06662825203775, 4.3399594586594805, NA, NA,
  52.086917435237446, 4.30069057743426, NA, NA,
  52.08603738374845, 4.29854327234878, NA, NA,
  52.08720847866462, 4.297765138667696, NA, NA,
  52.09578730312146, 4.286374058145798, NA, NA,
  52.09507674508881, 4.285641453884565, NA, NA,
  52.09529817967602, 4.284891873905936, NA, NA,
  52.09063442429234, 4.278697688434002, NA, NA,
  52.095772724256896, 4.261277935813561, "ZUS", NA,
  # buslijn 29
  52.07290204160086, 4.324139983172997, NA, NA,
  52.0859727364758, 4.315763911130353, NA, NA,
  52.08713580054201, 4.319057565708708, NA, NA,
  52.08806745484671, 4.321023829390301, NA, NA,
  52.090878710999746, 4.318429633143588, NA, NA,
  52.09238892912594, 4.319646945900172, NA, NA,
  52.1071799136981, 4.3234490540297505, NA, NA,
  52.10887246504107, 4.322972266699014, "OWW", NA,
  52.09097467865109, 4.315598369982811, NA, NA,
  # buslijn 20
  52.096612105286766, 4.3116108524308885, NA, NA,
  52.09924647827617, 4.317330376574952, NA, NA,
  52.10199249516108, 4.313859893326074, NA, NA,
  52.10453401295247, 4.318160583192861, NA, NA,
  52.10563085237022, 4.3228933984631395, "DUZ", NA,
  52.104975744809714, 4.324090703631196, NA, NA,
  52.106201286610755, 4.326850582182983, NA, NA,
  52.106911377956706, 4.325694749099672, NA, NA,
  # buslijn 24
  52.06607154458135, 4.22400290388312, NA, NA,
  52.06863643762562, 4.231767197531017, NA, NA,
  52.0680985599852, 4.232407459788695, NA, NA,
  52.07178571921262, 4.241282253127006, NA, NA,
  52.072260537478115, 4.24087455736056, NA, NA,
  52.085338606981104, 4.272478144023726, NA, NA,
  52.08465553520565, 4.272522086226163, NA, NA, #  4.2729219503352915
  52.08531879447981, 4.273957498397484, NA, NA,
  52.085870045029964, 4.273538347992754, NA, NA,
  52.087089342249676, 4.278304103575726, NA, NA,
  52.08501503561534, 4.283207712845507, NA, NA,
  52.081248812994936, 4.330436565828274, NA, NA,
  52.08230602373862, 4.328591284989012, NA, NA,
  52.09678981186296, 4.361146857605966, NA, NA,
  52.09073367460737, 4.366830118684247, "SMA", NA,
  52.102703687525505, 4.284748482489056, NA, NA,
  # buslijn 26
  52.05756081318843, 4.22661969024213, NA, NA,
  52.05782466964611, 4.227703338370401, NA, NA,
  52.05427681958315, 4.23340322877256, NA, NA,
  52.05518478371614, 4.241328102952764, NA, NA,
  52.05757236055924, 4.249266131719319, NA, NA,
  52.059352034583725, 4.292359731432047, NA, NA,
  52.055272455234494, 4.307502754348271, NA, NA,
  52.061304578864245, 4.316197307099568, NA, NA,
) %>%
  mutate(id = row_number())

edges <- tribble(
  ~from, ~to, ~lines, ~label, ~extras,
  1, 2, "23,24,26", "Hoek van Hollandlaan
  Deltaplein", NA,
  2, 127, "23,24,26", "Kijkduinsestraat", NA,
  127, 3, "23,26", "Kijkduinsestraat", NA,
  3, 4, "23", "Laan van Meerdervoort
  De Sav. Lohmanplein", NA,
  4, 5, "23", "Thorbeckelaann", NA,
  5, 6, "23", "Thorbeckelaann", NA,
  6, 7, "23", "Volendamlaan", NA,
  7, 8, "23", "Leyweg", NA,
  8, 50, "21,23,26", "Leyweg", NA,
  50, 9, "21,23", "Leyweg", NA,
  
  9, 10, "23,25", "Hengelolaan", NA,
  10, 11, "23", "Hengelolaan", NA,
  11, 64, "23", "Loevesteinlaan
  Schaapweg", NA,
  64, 12, "22,23", "Schaapweg", NA,
  12, 13, "23", "Generaal Spoorlaan", NA,
  13, 14, "23", "Steenvoordelaan", NA,
  14, 15, "22,23", "Sir Winston Churchilllaan
  Generaal Eisenhowerplein", NA,
  15, 16, "22,23,29", "Sir Winston Churchilllaan", NA,
  16, 17, "22,23,29", "Huis te Landelaan", NA,
  17, 18, "23", "Generaal Spoorlaan
  Hendrik Ravesteijnplein
  Lindelaan", NA,
  18, 19, "23", "Haagweg", NA,
  19, 97, "23", "Geestbrugweg
  Pr. Mariannelaan", NA,
  20, 21, "23", "Parkweg", NA,
  21, 22, "23", "Rozenboomlaan", NA,
  22, 23, "23", "Prins Bernhardlaan", NA,
  23, 24, "23", "Spinozalaan", NA,
  24, 25, "23", "Monseigneur van Steelaan", NA,
  25, 26, "23", "Kon. Julianalaan", NA,
  26, 27, "23", "Laan van Nieuw Oost-Indië", NA,
  27, 28, "23", "Laan van Nieuw Oost-Indië
  Willem Witsenplein
  Van Alkemadelaan", NA,
  28, 29, "23,29", "Van Alkemadelaan", NA,
  29, 30, "23", "Van Alkemadelaan", NA,
  30, 88, "23", "Stevinstraat", NA,
  88, 31, "22,23", "Stevinstraat", NA,
  31, 32, "22,23", "Gentsestraat", NA,
  32, 33, "22,23", "Harstenhoekweg", NA,
  33, 34, "21,22,23", "Badhuisweg
  Kurhausweg", NA,
  34, 35, "21,23", "Gevers Deynootweg
  Zwarte Pad", NA,
  
  36, 37, "25", "Erasmusweg", NA,
  37, 38, "25", "Lozerlaan", NA,
  38, 39, "25", "Hengelolaan", NA,
  39,  9, "21,25", "Hengelolaan", NA,
  10, 40, "25", "Maartensdijklaan", NA,
  40, 41, "25,26", "Meppelweg
  Almeloplein", NA,
  41, 42, "25,26", "Loevesteinlaan", NA,
  42, 43, "25,26", "Vreeswijkstraat
  Soestdijksekade", NA,
  43, 44, "25,26", "Soestdijkseplein
  Schaarsbergenstraat
  Terletstraat", NA,
  44, 45, "25", "Kempstraat
  Hobbemaplein", NA,
  45, 46, "25", "Ruijsdaelstraat
  Vaillantplein", NA,
  46, 47, "25", "Buitenom", NA,
  47, 48, "25", "Prinsegracht", NA,
  
  
  36, 49, "21", "Erasmusweg", NA,
  49, 39, "21", "Vrederustlaan", NA,
   8, 51, "21,26", "Escamplaan", NA,
  51, 147, "21,26", "Houtwijklaan", NA,
  147, 52, "21", "Groen van Prinstererlaan", NA,
  
  52, 5, "21", "Albardastraat", NA,
   5, 53, "21", "Appelstraat
  Mient
  Weimarstraat", NA,
  53, 54, "21", "Valkenboslaan", NA,
  54, 55, "21", "Beeklaan
  Groot Hertoginnelaan", NA,
  55, 136, "21", "Valeriusstraat", NA,
  136, 56, "21,24", "Aert van der Goesstraat", NA,
  
  
  56, 57, "21,24", "Cornelis de Wittlaan", NA,
  57, 108, "21", "Stadhouderslaan", NA,
  108, 58, "21,28", "Stadhouderslaan
  Statenplein", NA,
  58, 59, "21", "Frederik Hendriklaan
  Frankenslag", NA,
  59, 60, "21", "Scheveningseweg", NA,
  60, 142, "21", "Kanaalweg", NA,
  142, 61, "21", "Kanaalweg", NA,
  62, 142, "21", "Pansierstraat
  Symonszstraat", "style=\"dashed\"",
  
  61, 62, "21", "Duinweg", NA,
  62, 63, "21", "Nieuwe Duinweg", NA,
  63, 33, "21", "Badhuisweg", NA,
  
  12, 65, "22", "Schaapweg
  Monseigneur Bekkerslaan", NA,
  65, 66, "22", "Dr. H.J. van Mooklaan", NA,
  66, 67, "22", "Dr. H.J. van Mooklaan", NA,
  67, 68, "22", "Wethouder Brederodelaan", NA,
  68, 69, "22", "Prinses Beatrixlaan", NA,
  69, 14, "22", "Sir Winston Churchilllaan", NA,
  17, 70, "22,29", "Huis te Landelaan
  Alberdingk Thijmstraat", NA,
  70, 71, "22,29", "Hasebroekstraat
  Van Meursstraat
  Ledeganckplein", NA,
  71, 72, "22,29", "Van Zeggelenlaan", NA,
  72, 73, "22,29", "Jan van Beersstraat", NA,
  73, 150, "22,29", "De Genestetlaan
  Slachthuislaan", NA,
  150, 74, "22,26,29", "Calandstraat ", NA,
  
  74, 75, "22,26,29", "Waldorpstraat", NA,
  75, 76, "22,26,29", "Waldorpstraat", NA,
  76, 77, "22,26", "Rijswijkseweg", NA,
  77, 78, "22,26", "Neherkade
  Trekvlietbrug
  Mercuriusweg", NA,
  78, 79, "22,28", "Binckhorstlaan
  Lekstraat
  (via Schedeldoekshaven
  korte oprit
  Prins Bernhardviaduct)", NA,
  79, 80, "22,24,28,29", "(via Prins Bernhardviaduct)
  Schedeldoekshaven", NA,
  80, 81, "22,24,28", "Spui
  Hofweg
  Buitenhof
  Kneuterdijk", NA,
  81, 82, "22,24,28", "Lange Voorhout", NA,
  82, 83, "22,24,28", "Parkstraat
  Alexanderstraat
  (via Plein 1813)", NA,
  83, 84, "22", "Javastraat", NA,
  84, 85, "22", "Nassauplein
  Bankastraat
  Dr. Aletta Jacobsweg
  (via George Maduroplein)
  Plesmanweg
  Badhuisweg", NA,
  85, 86, "22", "Pompstationsweg", NA,
  86, 87, "22", "Doorniksestraat", NA,
  87, 88, "22", "Gentsestraat", NA,
  34, 89, "22", "Gevers Deynootweg
  Badhuiskade
  Juriaan Kokstraat
  Prins Willemstraat", NA,
  89, 90, "22", "Duinstraat
  Westduinweg", NA,
  90, 91, "22,28", "Westduinweg", NA,
  91, 92, "22", "Duindorpdam", NA,
  92, 93, "22", "Nierboerweg", NA,
  93, 94, "22", "Tesselsestraat
  Tesselseplein", NA,
  94, 95, "22", "Pluvierstraat", NA,
  95, 96, "22", "Duivelandsestraat", NA,
  
  20, 97, "23,26,28", "Prinses Mariannelaan", NA,
  97, 98, "26,28", "Westenburgstraat
  Regulusweg", NA,
  98, 99, "26,28", "Maanweg", NA,
  99, 100, "26,28", "Melkwegstraat", NA,
  100, 101, "26,28", "Zonweg", NA,
  101, 78, "26,28", "Binckhorstlaan", NA,
  83, 102, "24,28", "Javastraat", NA,
  102, 104, "24,28", "Scheveningseweg", NA,
  104, 103, "24,28", "Carnegieplein
  Anna Paulownastraat", "style=\"dashed\"",
  103, 102, "24,28", "Laan van Meerdervoort", "style=\"dashed\"",
  104, 105, "28", "Scheveningseweg", NA,
  105, 106, "28", "Johan de Wittlaan", NA,
  106, 107, "28", "Eisenhouwelaan", NA,
  107, 108, "28", "Eisenhouwelaan", NA,
  58, 90, "28", "Statenlaan", NA,
  91, 109, "28", "Kranenburgweg", NA,
  
  76, 110, "29", "Rijswijkseweg
  Rijswijkseplein", NA,
  110, 80, "29", "Pletterijkade
  Spui", NA,
  79, 111, "20,29", "(via Prins Bernhardviaduct 
  korte afrit)
  Koningstunnel
  Koningskade", NA,
  111, 112, "20,29", "Zuid-Hollandlaan", NA,
  112, 113, "20,29", "Zuid-Hollandlaan", NA,
  113, 114, "20,29", "Jozef Israëlslaan", NA,
  114, 115, "29", "Jozef Israëlsplein", NA,
  115, 28,  "29", "Wassenaarseweg", NA,
  122, 116,  "29", "Oude Waalsdorperweg", NA,
  116, 117,  "29", "Oude Waalsdorperweg", NA,
  115, 118, "29", "Wassenaarseweg", "style=\"dashed\"",
  118, 112, "29", "Jan van Nassaustraat", "style=\"dashed\"",
  
  114, 118, "20", "Jozef Israëlsplein", NA,
  118, 119, "20", "Oostduinlaan", NA,
  119, 120, "20", "Ruychrocklaan", NA,
  120, 121, "20", "Van Hogenhoucklaan", NA,
  121, 29, "20", "Waalsdorperweg", NA,
  29, 122, "20,29", "Waalsdorperweg", NA,
  122, 123, "20", "Waalsdorperweg", NA,
  123, 124, "20", "Theo Mann-Bouwmeesterlaan", NA,
  124, 125, "20", "Theo Mann-Bouwmeesterlaan", NA,
  125, 126, "20", "Cees Laseurlaan", NA,
  126, 123, "20", "Else Mauhslaan", NA,
  
  127, 128, "24", "Machiel Vrijenhoeklaan", NA,
  128, 129, "24", "Muurbloemweg", NA,
  129, 130, "24", "Balsemienlaan", NA,
  130, 131, "24", "De Sav. Lohmanlaan", NA,
  131, 132, "24", "Sportlaan", NA,
  132, 133, "24", "Houtrustweg", NA,
  133, 134, "24", "Houtrustbrug", NA,
  134, 135, "24", "Conradkade",  "style=\"dashed\"",
  135,  56, "24", "Cornelis de Wittlaan",  "style=\"dashed\"",
  136, 134, "24", "Pres. Kennedylaan", NA,
  57,  137, "24", "Stadhouderslaan", NA,
  137, 104, "24", "Groot Hertoginnelaan", NA,
   79, 138, "24", "Prins Bernhardviaduct", NA,
  138, 139, "24", "Prins Clauslaan", NA,
  139,  27, "24", "Theresiastraat", NA,
   27, 140, "24", "Theresiastraat
  De Eerensplein
  Vlaskamp
  Diamanthorst", NA,
  140, 141, "24", "Hofzichtlaan", NA,
  
    3, 143, "26", "Ockenburghstraat", NA,
  143, 144, "26", "Beethovenlaan", NA,
  144, 145, "26", "Pisuissestraat", NA,
  145, 146, "26", "Arnold Spoelplein
  Lisztstraat", NA,
  146, 147, "26", "Oude Haagweg", NA,
  50, 40, "26", "Meppelweg", NA,
  44, 148, "26", "De la Reyweg
  Veluweplein", NA,
  148, 149, "26", "Troelstrakade", NA,
  149, 150, "26", "Hildebrandplein
  Neherkade", NA,
  
)  %>% rowwise() %>%
  mutate(label = glue::glue("{label} \n [{lines}]")) %>%
  mutate(label = htmltools::HTML(gsub("\n", "<br>", label))) %>%
  ungroup()

edges <- edges %>%
  left_join(nodes %>% select(-c("label", "extras")), by = c("from" = "id")) %>%
  rename(from_lat = lat, from_lon = lon) %>%
  left_join(nodes %>%  select(-c("label", "extras")), by = c("to" = "id")) %>%
  rename(to_lat = lat, to_lon = lon) %>%
  mutate(
    geometry = pmap(
      list(from_lon, from_lat, to_lon, to_lat),
      ~ st_linestring(matrix(c(..1, ..2, ..3, ..4), ncol = 2, byrow = TRUE))
    )
  ) %>%
  st_as_sf(crs = 4326)

nodes <- st_as_sf(nodes, coords = c("lon","lat"), crs = 4326)

leaflet() %>%
  addTiles() %>%
  addPolylines(data = edges, 
               label = ~label,
               labelOptions = labelOptions(noHide = TRUE)) %>%
  addCircleMarkers(data = nodes, label = ~ifelse(is.na(label), id, label))

#
# select lines
selected_lines <- as.character(setdiff(20:29, 27)) # 
cell_size <- 100

all_edges <- edges %>% st_drop_geometry() %>% select(c("from", "to", "label", "lines", "extras")) %>%
  mutate(label = gsub("<br>", "\n", label)) %>% mutate(lines = strsplit(lines, ","))

all_nodes <- nodes%>% st_transform(28992)
coords <- st_coordinates(all_nodes)

all_nodes$x <- coords[,1]
all_nodes$y <- coords[,2]

all_nodes <- all_nodes %>% st_drop_geometry() 

all_nodes$x <- floor((all_nodes$x - min(all_nodes$x)) / cell_size) + 1
all_nodes$y <- floor((all_nodes$y - min(all_nodes$y)) / cell_size) + 1


# 1. Filter Edges
edges <- all_edges %>%
  filter(map_lgl(lines, ~ any(.x %in% selected_lines)))

# 2. Filter Nodes (based on the filtered edges)
active_nodes <- unique(c(edges$from, edges$to))

nodes <- all_nodes %>%
  filter(id %in% active_nodes)


node_lines <- glue::glue(
  '{nodes$id} [pos="{nodes$x},{nodes$y}!" , label = "{ifelse(is.na(nodes$label), "", nodes$label)}" {ifelse(is.na(nodes$extras), "", paste0(", ", nodes$extras))}]'
)

edge_lines <- glue::glue(
  '{edges$from} -> {edges$to} [label = "{ifelse(is.na(edges$label), "", edges$label)}" {ifelse(is.na(edges$extras), "", paste0(", ", edges$extras))}]'
)


graph_code <- glue::glue('
digraph {{
  layout = neato
  node [shape = circle, style = filled, fillcolor = lightgray, color = gray, height=0.1, label = "", fontsize = 40, fontname = "Arial"]
  edge [color = gray, fontsize = 30, fontname = "Arial", dir = none, penwidth=10]
  
  {paste(node_lines, collapse = "\n")}
  
  {paste(edge_lines, collapse = "\n")}
}}
')

graph_code
grViz(graph_code)

graph_code %>% writeLines("htm_bus_routes.gv")
graph <- readLines("htm_bus_routes.gv")
graph <- graph %>% grViz() %>% export_svg()

str = paste(selected_lines, collapse = "_")
file = glue::glue("htm_bus_routes_{str}.svg")

graph %>% writeLines(file)

system2(
  "inkscape",
  args = c(
    file,
    "--export-type=pdf",
    "--actions=select-all;transform-rotate:0;page-fit-to-selection;export-do"
  ),
  stdout = FALSE,
  stderr = FALSE
)


