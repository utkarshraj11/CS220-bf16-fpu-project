/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : W-2024.09-SP5-4
// Date      : Sun Nov 29 15:23:24 2026
/////////////////////////////////////////////////////////////


module bf16_addsub_pipeline ( clk, opa, opb, subtract, rmode, result, invalid, 
        inexact, overflow, underflow );
  input [15:0] opa;
  input [15:0] opb;
  input [1:0] rmode;
  output [15:0] result;
  input clk, subtract;
  output invalid, inexact, overflow, underflow;
  wire   special_c, special_invalid_c, sign_a_s1, sign_b_s1, sign_c, bypass_s3,
         \mode_s3[1] , sign_s3, invalid_c, underflow_c, bypass_invalid_s3,
         special_s1, special_invalid_s1, sign_s2, special_s2, N467,
         special_invalid_s2, N468, N476, N485, n421, \C1/DATA2_0 , n422, n423,
         n424, n425, n426, n427, n428, n429, n430, n431, n432, n433, n434,
         n435, n436, n437, n438, n439, n440, n441, n442, n443, n444, n445,
         n446, n447, n448, n449, n450, n451, n452, n453, n454, n455, n456,
         n457, n458, n459, n460, n461, n462, n463, n464, n465, n466, n467,
         n468, n469, n470, n471, n472, n473, n474, n475, n476, n477, n478,
         n479, n480, n481, n482, n483, n484, n485, n486, n487, n488, n489,
         n490, n491, n492, n493, n494, n495, n496, n497, n498, n499, n500,
         n501, n502, n503, n504, n505, n506, n507, n508, n509, n510, n511,
         n512, n513, n514, n515, n516, n517, n518, n519, n520, n521, n522,
         n523, n524, n525, n526, n527, n528, n529, n530, n531, n532, n533,
         n534, n535, n536, n537, n538, n539, n540, n541, n542, n543, n544,
         n545, n546, n547, n548, n549, n550, n551, n552, n553, n554, n555,
         n556, n557, n558, n559, n560, n561, n562, n563, n564, n565, n566,
         n567, n568, n569, n570, n571, n572, n573, n574, n575, n576, n577,
         n578, n579, n580, n581, n582, n583, n584, n585, n586, n587, n588,
         n589, n590, n591, n592, n593, n594, n595, n596, n597, n598, n599,
         n600, n601, n602, n603, n604, n605, n606, n607, n608, n609, n610,
         n611, n612, n613, n614, n615, n616, n617, n618, n619, n620, n621,
         n622, n623, n624, n625, n626, n627, n628, n629, n630, n631, n632,
         n633, n634, n635, n636, n637, n638, n639, n640, n641, n642, n643,
         n644, n645, n646, n647, n648, n649, n650, n651, n652, n653, n654,
         n655, n656, n657, n658, n659, n660, n661, n662, n663, n664, n665,
         n666, n667, n668, n669, n670, n671, n672, n673, n674, n675, n676,
         n677, n678, n679, n680, n681, n682, n683, n684, n685, n686, n687,
         n688, n689, n690, n691, n692, n693, n694, n695, n696, n697, n698,
         n699, n700, n701, n702, n703, n704, n705, n706, n707, n708, n709,
         n710, n711, n712, n713, n714, n715, n716, n717, n718, n719, n720,
         n721, n722, n723, n724, n725, n726, n727, n728, n729, n730, n731,
         n732, n733, n734, n735, n736, n737, n738, n739, n740, n741, n742,
         n743, n744, n745, n746, n747, n748, n749, n750, n751, n752, n753,
         n754, n755, n756, n757, n758, n759, n760, n761, n762, n763, n764,
         n765, n766, n767, n768, n769, n770, n771, n772, n773, n774, n775,
         n776, n777, n778, n779, n780, n781, n782, n783, n784, n785, n786,
         n787, n788, n789, n790, n791, n792, n793, n794, n795, n796, n797,
         n798, n799, n800, n801, n802, n803, n804, n805, n806, n807, n808,
         n809, n810, n811, n812, n813, n814, n815, n816, n817, n818, n819,
         n820, n821, n822, n823, n824, n825, n826, n827, n828, n829, n830,
         n831, n832, n833, n834, n835, n836, n837, n838, n839, n840, n841,
         n842, n843, n844, n845, n846, n847, n848, n849, n850, n851, n852,
         n853, n854, n855, n856, n857, n858, n859, n860, n861, n862, n863,
         n864, n865, n866, n867, n868, n869, n870, n871, n872, n873, n874,
         n875, n876, n877, n878, n879, n880, n881, n882, n883, n884, n885,
         n886, n887, n888, n889, n890, n891, n892, n893, n894, n895, n896,
         n897, n898, n899, n900, n901, n902, n903, n904, n905, n906, n907,
         n908, n909, n910, n911, n912, n913, n914, n915, n916, n917, n918,
         n919, n920, n921, n922, n923, n924, n925, n926, n927, n928, n929,
         n930, n931, n932, n933, n934, n935, n936, n937, n938, n939, n940,
         n941, n942, n943, n944, n945, n946, n947, n948, n949, n950, n951,
         n952, n953, n954, n955, n956, n957, n958, n959, n960, n961, n962,
         n963, n964, n965, n966, n967, n968, n969, n970, n971, n972, n973,
         n974, n975, n976, n977, n978, n979, n980, n981, n982, n983, n984,
         n985, n986, n987, n988, n989, n990, n991, n992, n993, n994, n995,
         n996, n997, n998, n999, n1000, n1001, n1002, n1003, n1004, n1005,
         n1006, n1007, n1008, n1009, n1010, n1011, n1012, n1013, n1014, n1015,
         n1016, n1017, n1018, n1019, n1020, n1021, n1022, n1023, n1024, n1025,
         n1026, n1027, n1028, n1029, n1030, n1031, n1032, n1033, n1034, n1035,
         n1036, n1037, n1038, n1039, n1040, n1041, n1042, n1043, n1044, n1045,
         n1046, n1047, n1048, n1049, n1050, n1051, n1052, n1053, n1054, n1055,
         n1056, n1057, n1058, n1059, n1060, n1061, n1062, n1063, n1064, n1065,
         n1066, n1067, n1068, n1069, n1070, n1071, n1072, n1073, n1074, n1075,
         n1076, n1077, n1078, n1079, n1080, n1081, n1082, n1083, n1084, n1085,
         n1086, n1087, n1088, n1089, n1090, n1091, n1092, n1093, n1094, n1095,
         n1096, n1097, n1098, n1099, n1100, n1101, n1102, n1103, n1104, n1105,
         n1106, n1107, n1108, n1109, n1110, n1111, n1112, n1113, n1114, n1115,
         n1116, n1117, n1118, n1119, n1120, n1121, n1122, n1123, n1124, n1125,
         n1126, n1127, n1128, n1129, n1130, n1131, n1132, n1133, n1134, n1135,
         n1136, n1137, n1138, n1139, n1140, n1141, n1142, n1143, n1144, n1145,
         n1146, n1147, n1148, n1149, n1150, n1151, n1152, n1153, n1154, n1155,
         n1156, n1157, n1158, n1159, n1160, n1161, n1162, n1163, n1164, n1165,
         n1166, n1167, n1168, n1169, n1170, n1171, n1172, n1173, n1174, n1175,
         n1176, n1177, n1178, n1179, n1180, n1181, n1182, n1183, n1184, n1185,
         n1186, n1187, n1188, n1189, n1190, n1191, n1192, n1193, n1194, n1195,
         n1196, n1197, n1198, n1199, n1200, n1201, n1202, n1203, n1204, n1205,
         n1206, n1207, n1208, n1209, n1210, n1211, n1212, n1213, n1214, n1215,
         n1216, n1217, n1218, n1219, n1220, n1221, n1222, n1223, n1224, n1225,
         n1226, n1227, n1228, n1229, n1230, n1231, n1232, n1233, n1234, n1235,
         n1236, n1237, n1238, n1239, n1240, n1241, n1242, n1243, n1244, n1245,
         n1246, n1247, n1248, n1249, n1250, n1251, n1252, n1253, n1254, n1255,
         n1256, n1257, n1258, n1259, n1260, n1261, n1262, n1263, n1264, n1265,
         n1266, n1267, n1268, n1269, n1270, n1271, n1272, n1273, n1274, n1275,
         n1276, n1278, n1279, n1280, n1281, n1282, n1283, n1284, n1285, n1286,
         n1287, n1288, n1289, n1290, n1291, n1292, n1293, n1294, n1295, n1296,
         n1297, n1298, n1299, n1300, n1301, n1302, n1303, n1304, n1305, n1306,
         n1307, n1308, n1309, n1310, n1311, n1312, n1313, n1314, n1315, n1316,
         n1317, n1318, n1319, n1320, n1321, n1322, n1323, n1324, n1325, n1326,
         n1327, n1328, n1329, n1330, n1331, n1332, n1333, n1334, n1335, n1336,
         n1337, n1338, n1339, n1340, n1341, n1342, n1343, n1344, n1345, n1346,
         n1347;
  wire   [15:6] special_result_c;
  wire   [7:0] exp_c;
  wire   [10:0] aligned_a_c;
  wire   [10:0] aligned_b_c;
  wire   [10:0] aligned_a_s1;
  wire   [10:0] aligned_b_s1;
  wire   [11:0] sum_c;
  wire   [1:0] mode_s1;
  wire   [11:0] sum_s2;
  wire   [8:0] exp_s2;
  wire   [10:0] magnitude_c;
  wire   [8:0] exp_norm_c;
  wire   [8:0] exp_s3;
  wire   [10:0] magnitude_s3;
  wire   [15:0] final_result_c;
  wire   [15:0] bypass_result_s3;
  wire   [15:0] special_result_s1;
  wire   [8:0] exp_s1;
  wire   [1:0] mode_s2;
  wire   [15:0] special_result_s2;

  DFFX1_RVT \special_result_s1_reg[15]  ( .D(special_result_c[15]), .CLK(clk), 
        .Q(special_result_s1[15]) );
  DFFX1_RVT \special_result_s2_reg[15]  ( .D(special_result_s1[15]), .CLK(clk), 
        .Q(special_result_s2[15]) );
  DFFX1_RVT \special_result_s1_reg[10]  ( .D(special_result_c[14]), .CLK(clk), 
        .Q(special_result_s1[10]) );
  DFFX1_RVT \special_result_s2_reg[10]  ( .D(special_result_s1[10]), .CLK(clk), 
        .Q(special_result_s2[10]) );
  DFFX1_RVT \special_result_s1_reg[6]  ( .D(special_result_c[6]), .CLK(clk), 
        .Q(special_result_s1[6]) );
  DFFX1_RVT \special_result_s2_reg[6]  ( .D(special_result_s1[6]), .CLK(clk), 
        .Q(special_result_s2[6]) );
  DFFX1_RVT special_invalid_s1_reg ( .D(special_invalid_c), .CLK(clk), .Q(
        special_invalid_s1) );
  DFFX1_RVT special_invalid_s2_reg ( .D(special_invalid_s1), .CLK(clk), .Q(
        special_invalid_s2) );
  DFFX1_RVT \exp_s1_reg[6]  ( .D(exp_c[6]), .CLK(clk), .Q(exp_s1[6]) );
  DFFX1_RVT \exp_s1_reg[5]  ( .D(exp_c[5]), .CLK(clk), .Q(exp_s1[5]) );
  DFFX1_RVT \exp_s1_reg[4]  ( .D(exp_c[4]), .CLK(clk), .Q(exp_s1[4]) );
  DFFX1_RVT \exp_s1_reg[3]  ( .D(exp_c[3]), .CLK(clk), .Q(exp_s1[3]) );
  DFFX1_RVT \exp_s1_reg[2]  ( .D(exp_c[2]), .CLK(clk), .Q(exp_s1[2]) );
  DFFX1_RVT \exp_s1_reg[1]  ( .D(exp_c[1]), .CLK(clk), .Q(exp_s1[1]) );
  DFFX1_RVT \exp_s1_reg[0]  ( .D(exp_c[0]), .CLK(clk), .Q(exp_s1[0]) );
  DFFX1_RVT \mode_s1_reg[1]  ( .D(rmode[1]), .CLK(clk), .Q(mode_s1[1]), .QN(
        n1284) );
  DFFX1_RVT \mode_s2_reg[1]  ( .D(mode_s1[1]), .CLK(clk), .Q(mode_s2[1]) );
  DFFX1_RVT \mode_s1_reg[0]  ( .D(rmode[0]), .CLK(clk), .Q(mode_s1[0]), .QN(
        n1325) );
  DFFX1_RVT \mode_s2_reg[0]  ( .D(mode_s1[0]), .CLK(clk), .Q(mode_s2[0]) );
  DFFX1_RVT special_s1_reg ( .D(special_c), .CLK(clk), .Q(special_s1) );
  DFFX1_RVT special_s2_reg ( .D(special_s1), .CLK(clk), .Q(special_s2) );
  DFFX1_RVT \aligned_a_s1_reg[10]  ( .D(aligned_a_c[10]), .CLK(clk), .Q(
        aligned_a_s1[10]), .QN(n1315) );
  DFFX1_RVT \aligned_a_s1_reg[9]  ( .D(aligned_a_c[9]), .CLK(clk), .Q(
        aligned_a_s1[9]), .QN(n1283) );
  DFFX1_RVT \aligned_a_s1_reg[8]  ( .D(aligned_a_c[8]), .CLK(clk), .Q(
        aligned_a_s1[8]), .QN(n1319) );
  DFFX1_RVT \aligned_a_s1_reg[7]  ( .D(aligned_a_c[7]), .CLK(clk), .Q(
        aligned_a_s1[7]), .QN(n1301) );
  DFFX1_RVT \aligned_a_s1_reg[6]  ( .D(aligned_a_c[6]), .CLK(clk), .Q(
        aligned_a_s1[6]), .QN(n1302) );
  DFFX1_RVT \aligned_a_s1_reg[5]  ( .D(aligned_a_c[5]), .CLK(clk), .Q(
        aligned_a_s1[5]), .QN(n1296) );
  DFFX1_RVT \aligned_a_s1_reg[4]  ( .D(aligned_a_c[4]), .CLK(clk), .Q(
        aligned_a_s1[4]), .QN(n1297) );
  DFFX1_RVT \aligned_a_s1_reg[3]  ( .D(aligned_a_c[3]), .CLK(clk), .Q(
        aligned_a_s1[3]), .QN(n1299) );
  DFFX1_RVT \aligned_a_s1_reg[2]  ( .D(aligned_a_c[2]), .CLK(clk), .Q(
        aligned_a_s1[2]), .QN(n1300) );
  DFFX1_RVT \aligned_a_s1_reg[1]  ( .D(aligned_a_c[1]), .CLK(clk), .Q(
        aligned_a_s1[1]), .QN(n1305) );
  DFFX1_RVT \aligned_a_s1_reg[0]  ( .D(aligned_a_c[0]), .CLK(clk), .Q(
        aligned_a_s1[0]), .QN(n1298) );
  DFFX1_RVT \aligned_b_s1_reg[10]  ( .D(aligned_b_c[10]), .CLK(clk), .Q(
        aligned_b_s1[10]), .QN(n1307) );
  DFFX1_RVT \aligned_b_s1_reg[9]  ( .D(aligned_b_c[9]), .CLK(clk), .Q(
        aligned_b_s1[9]), .QN(n1306) );
  DFFX1_RVT \aligned_b_s1_reg[8]  ( .D(aligned_b_c[8]), .CLK(clk), .Q(
        aligned_b_s1[8]), .QN(n1308) );
  DFFX1_RVT \aligned_b_s1_reg[7]  ( .D(aligned_b_c[7]), .CLK(clk), .Q(
        aligned_b_s1[7]), .QN(n1309) );
  DFFX1_RVT \aligned_b_s1_reg[6]  ( .D(aligned_b_c[6]), .CLK(clk), .Q(
        aligned_b_s1[6]), .QN(n1303) );
  DFFX1_RVT \aligned_b_s1_reg[5]  ( .D(aligned_b_c[5]), .CLK(clk), .Q(
        aligned_b_s1[5]), .QN(n1314) );
  DFFX1_RVT \aligned_b_s1_reg[4]  ( .D(aligned_b_c[4]), .CLK(clk), .Q(
        aligned_b_s1[4]), .QN(n1311) );
  DFFX1_RVT \aligned_b_s1_reg[3]  ( .D(aligned_b_c[3]), .CLK(clk), .Q(
        aligned_b_s1[3]), .QN(n1313) );
  DFFX1_RVT \aligned_b_s1_reg[2]  ( .D(aligned_b_c[2]), .CLK(clk), .Q(
        aligned_b_s1[2]), .QN(n1295) );
  DFFX1_RVT \aligned_b_s1_reg[1]  ( .D(aligned_b_c[1]), .CLK(clk), .Q(
        aligned_b_s1[1]), .QN(n1293) );
  DFFX1_RVT \aligned_b_s1_reg[0]  ( .D(aligned_b_c[0]), .CLK(clk), .Q(
        aligned_b_s1[0]), .QN(n1292) );
  DFFX1_RVT sign_a_s1_reg ( .D(opa[15]), .CLK(clk), .Q(sign_a_s1), .QN(n1334)
         );
  DFFX1_RVT sign_b_s1_reg ( .D(n421), .CLK(clk), .Q(sign_b_s1), .QN(n1318) );
  DFFX1_RVT \sum_s2_reg[0]  ( .D(\C1/DATA2_0 ), .CLK(clk), .Q(sum_s2[0]) );
  DFFX1_RVT \sum_s2_reg[1]  ( .D(sum_c[1]), .CLK(clk), .Q(sum_s2[1]), .QN(
        n1287) );
  DFFX1_RVT \sum_s2_reg[2]  ( .D(sum_c[2]), .CLK(clk), .Q(sum_s2[2]), .QN(
        n1279) );
  DFFX1_RVT \sum_s2_reg[3]  ( .D(sum_c[3]), .CLK(clk), .Q(sum_s2[3]), .QN(
        n1288) );
  DFFX1_RVT \sum_s2_reg[4]  ( .D(sum_c[4]), .CLK(clk), .Q(sum_s2[4]), .QN(
        n1338) );
  DFFX1_RVT \sum_s2_reg[5]  ( .D(sum_c[5]), .CLK(clk), .Q(sum_s2[5]), .QN(
        n1337) );
  DFFX1_RVT \sum_s2_reg[6]  ( .D(n1294), .CLK(clk), .Q(sum_s2[6]), .QN(n1282)
         );
  DFFX1_RVT \sum_s2_reg[7]  ( .D(sum_c[7]), .CLK(clk), .Q(sum_s2[7]), .QN(
        n1290) );
  DFFX1_RVT \sum_s2_reg[8]  ( .D(sum_c[8]), .CLK(clk), .Q(sum_s2[8]), .QN(
        n1289) );
  DFFX1_RVT \sum_s2_reg[9]  ( .D(sum_c[9]), .CLK(clk), .Q(sum_s2[9]), .QN(
        n1281) );
  DFFX1_RVT sign_s2_reg ( .D(sign_c), .CLK(clk), .Q(sign_s2) );
  DFFX1_RVT \exp_s2_reg[7]  ( .D(exp_s1[7]), .CLK(clk), .Q(exp_s2[7]), .QN(
        n1321) );
  DFFX1_RVT \exp_s2_reg[6]  ( .D(exp_s1[6]), .CLK(clk), .Q(exp_s2[6]), .QN(
        n1312) );
  DFFX1_RVT \exp_s2_reg[5]  ( .D(exp_s1[5]), .CLK(clk), .Q(exp_s2[5]), .QN(
        n1341) );
  DFFX1_RVT \exp_s2_reg[3]  ( .D(exp_s1[3]), .CLK(clk), .Q(exp_s2[3]), .QN(
        n1286) );
  DFFX1_RVT \exp_s2_reg[2]  ( .D(exp_s1[2]), .CLK(clk), .Q(exp_s2[2]), .QN(
        n1340) );
  DFFX1_RVT \exp_s2_reg[1]  ( .D(exp_s1[1]), .CLK(clk), .Q(exp_s2[1]), .QN(
        n1339) );
  DFFX1_RVT \magnitude_s3_reg[10]  ( .D(magnitude_c[10]), .CLK(clk), .Q(
        magnitude_s3[10]), .QN(n1317) );
  DFFX1_RVT \magnitude_s3_reg[9]  ( .D(magnitude_c[9]), .CLK(clk), .Q(
        magnitude_s3[9]), .QN(n1322) );
  DFFX1_RVT \magnitude_s3_reg[7]  ( .D(n1280), .CLK(clk), .Q(magnitude_s3[7]), 
        .QN(n1331) );
  DFFX1_RVT \magnitude_s3_reg[6]  ( .D(magnitude_c[6]), .CLK(clk), .Q(
        magnitude_s3[6]), .QN(n1316) );
  DFFX1_RVT \magnitude_s3_reg[5]  ( .D(magnitude_c[5]), .CLK(clk), .Q(
        magnitude_s3[5]), .QN(n1333) );
  DFFX1_RVT \magnitude_s3_reg[4]  ( .D(magnitude_c[4]), .CLK(clk), .Q(
        magnitude_s3[4]), .QN(n1285) );
  DFFX1_RVT \magnitude_s3_reg[3]  ( .D(magnitude_c[3]), .CLK(clk), .Q(
        magnitude_s3[3]), .QN(n1304) );
  DFFX1_RVT \magnitude_s3_reg[2]  ( .D(n1160), .CLK(clk), .Q(magnitude_s3[2])
         );
  DFFX1_RVT \magnitude_s3_reg[1]  ( .D(n1162), .CLK(clk), .Q(magnitude_s3[1])
         );
  DFFX1_RVT \magnitude_s3_reg[0]  ( .D(magnitude_c[0]), .CLK(clk), .Q(
        magnitude_s3[0]) );
  DFFX1_RVT \exp_s3_reg[8]  ( .D(exp_norm_c[8]), .CLK(clk), .QN(n1324) );
  DFFX1_RVT \exp_s3_reg[7]  ( .D(exp_norm_c[7]), .CLK(clk), .Q(exp_s3[7]), 
        .QN(n1328) );
  DFFX1_RVT \exp_s3_reg[6]  ( .D(exp_norm_c[6]), .CLK(clk), .Q(exp_s3[6]), 
        .QN(n1320) );
  DFFX1_RVT \exp_s3_reg[5]  ( .D(exp_norm_c[5]), .CLK(clk), .Q(exp_s3[5]), 
        .QN(n1327) );
  DFFX1_RVT \exp_s3_reg[4]  ( .D(exp_norm_c[4]), .CLK(clk), .Q(exp_s3[4]), 
        .QN(n1329) );
  DFFX1_RVT \exp_s3_reg[3]  ( .D(exp_norm_c[3]), .CLK(clk), .Q(exp_s3[3]), 
        .QN(n1326) );
  DFFX1_RVT \exp_s3_reg[2]  ( .D(exp_norm_c[2]), .CLK(clk), .Q(exp_s3[2]), 
        .QN(n1330) );
  DFFX1_RVT \exp_s3_reg[1]  ( .D(exp_norm_c[1]), .CLK(clk), .Q(exp_s3[1]), 
        .QN(n1332) );
  DFFX1_RVT \exp_s3_reg[0]  ( .D(exp_norm_c[0]), .CLK(clk), .Q(exp_s3[0]), 
        .QN(n1310) );
  DFFX1_RVT sign_s3_reg ( .D(sign_s2), .CLK(clk), .Q(sign_s3) );
  DFFX1_RVT \mode_s3_reg[1]  ( .D(mode_s2[1]), .CLK(clk), .Q(\mode_s3[1] ), 
        .QN(n1323) );
  DFFX1_RVT bypass_s3_reg ( .D(N467), .CLK(clk), .Q(bypass_s3) );
  DFFX1_RVT underflow_reg ( .D(underflow_c), .CLK(clk), .Q(underflow) );
  DFFX1_RVT overflow_reg ( .D(n1335), .CLK(clk), .Q(overflow) );
  DFFX1_RVT bypass_invalid_s3_reg ( .D(N468), .CLK(clk), .Q(bypass_invalid_s3)
         );
  DFFX1_RVT \bypass_result_s3_reg[15]  ( .D(N485), .CLK(clk), .Q(
        bypass_result_s3[15]) );
  DFFX1_RVT \bypass_result_s3_reg[10]  ( .D(n1347), .CLK(clk), .Q(
        bypass_result_s3[10]) );
  DFFX1_RVT \bypass_result_s3_reg[6]  ( .D(N476), .CLK(clk), .Q(
        bypass_result_s3[6]) );
  DFFX1_RVT \result_reg[15]  ( .D(final_result_c[15]), .CLK(clk), .Q(
        result[15]) );
  DFFX1_RVT \result_reg[14]  ( .D(final_result_c[14]), .CLK(clk), .Q(
        result[14]) );
  DFFX1_RVT \result_reg[13]  ( .D(final_result_c[13]), .CLK(clk), .Q(
        result[13]) );
  DFFX1_RVT \result_reg[12]  ( .D(final_result_c[12]), .CLK(clk), .Q(
        result[12]) );
  DFFX1_RVT \result_reg[11]  ( .D(final_result_c[11]), .CLK(clk), .Q(
        result[11]) );
  DFFX1_RVT \result_reg[10]  ( .D(final_result_c[10]), .CLK(clk), .Q(
        result[10]) );
  DFFX1_RVT \result_reg[9]  ( .D(final_result_c[9]), .CLK(clk), .Q(result[9])
         );
  DFFX1_RVT \result_reg[8]  ( .D(final_result_c[8]), .CLK(clk), .Q(result[8])
         );
  DFFX1_RVT \result_reg[7]  ( .D(final_result_c[7]), .CLK(clk), .Q(result[7])
         );
  DFFX1_RVT \result_reg[6]  ( .D(final_result_c[6]), .CLK(clk), .Q(result[6])
         );
  DFFX1_RVT \result_reg[5]  ( .D(final_result_c[5]), .CLK(clk), .Q(result[5])
         );
  DFFX1_RVT \result_reg[4]  ( .D(final_result_c[4]), .CLK(clk), .Q(result[4])
         );
  DFFX1_RVT \result_reg[3]  ( .D(final_result_c[3]), .CLK(clk), .Q(result[3])
         );
  DFFX1_RVT \result_reg[2]  ( .D(final_result_c[2]), .CLK(clk), .Q(result[2])
         );
  DFFX1_RVT \result_reg[1]  ( .D(final_result_c[1]), .CLK(clk), .Q(result[1])
         );
  DFFX1_RVT \result_reg[0]  ( .D(final_result_c[0]), .CLK(clk), .Q(result[0])
         );
  DFFX1_RVT invalid_reg ( .D(invalid_c), .CLK(clk), .Q(invalid) );
  DFFX2_RVT \mode_s3_reg[0]  ( .D(mode_s2[0]), .CLK(clk), .QN(n1291) );
  DFFX2_RVT \sum_s2_reg[11]  ( .D(sum_c[11]), .CLK(clk), .Q(sum_s2[11]), .QN(
        n1343) );
  DFFSSRX1_RVT \exp_s1_reg[7]  ( .D(opb[14]), .SETB(n524), .RSTB(1'b1), .CLK(
        clk), .Q(exp_s1[7]) );
  DFFSSRX1_RVT inexact_reg ( .D(n1344), .SETB(n1346), .RSTB(n1345), .CLK(clk), 
        .QN(inexact) );
  DFFX1_RVT \magnitude_s3_reg[8]  ( .D(magnitude_c[8]), .CLK(clk), .Q(
        magnitude_s3[8]) );
  DFFX1_RVT \sum_s2_reg[10]  ( .D(sum_c[10]), .CLK(clk), .Q(sum_s2[10]), .QN(
        n1278) );
  DFFX2_RVT \exp_s2_reg[4]  ( .D(exp_s1[4]), .CLK(clk), .Q(exp_s2[4]), .QN(
        n1336) );
  DFFX2_RVT \exp_s2_reg[0]  ( .D(exp_s1[0]), .CLK(clk), .Q(exp_s2[0]), .QN(
        n1342) );
  OAI21X1_RVT U510 ( .A1(n809), .A2(n808), .A3(n807), .Y(n1170) );
  XOR2X1_RVT U511 ( .A1(n1049), .A2(n1059), .Y(n1062) );
  XOR2X1_RVT U512 ( .A1(n1013), .A2(n1012), .Y(n1014) );
  XOR2X1_RVT U513 ( .A1(n782), .A2(n811), .Y(n814) );
  OAI21X1_RVT U514 ( .A1(n978), .A2(n977), .A3(n976), .Y(n1021) );
  INVX1_RVT U515 ( .A(n476), .Y(n1157) );
  OR2X1_RVT U516 ( .A1(n590), .A2(n906), .Y(n855) );
  OR2X1_RVT U517 ( .A1(n590), .A2(n589), .Y(n878) );
  INVX1_RVT U518 ( .A(n851), .Y(n583) );
  XNOR2X1_RVT U519 ( .A1(n562), .A2(n711), .Y(n590) );
  INVX0_RVT U520 ( .A(opa[9]), .Y(n568) );
  INVX1_RVT U521 ( .A(opa[10]), .Y(n569) );
  NBUFFX2_RVT U522 ( .A(n657), .Y(n1132) );
  AOI21X1_RVT U523 ( .A1(n1117), .A2(n1125), .A3(n657), .Y(n424) );
  XNOR2X1_RVT U524 ( .A1(n633), .A2(n1312), .Y(n644) );
  INVX0_RVT U525 ( .A(opa[8]), .Y(n475) );
  XOR2X2_RVT U526 ( .A1(n587), .A2(n586), .Y(n932) );
  NOR2X2_RVT U527 ( .A1(n712), .A2(n566), .Y(n587) );
  OR2X2_RVT U528 ( .A1(n751), .A2(n822), .Y(n1138) );
  INVX4_RVT U529 ( .A(n749), .Y(n822) );
  NOR3X2_RVT U530 ( .A1(n436), .A2(n435), .A3(n434), .Y(n1259) );
  INVX1_RVT U531 ( .A(n453), .Y(n468) );
  INVX1_RVT U532 ( .A(n639), .Y(n429) );
  INVX1_RVT U533 ( .A(opa[7]), .Y(n474) );
  XOR2X1_RVT U534 ( .A1(n997), .A2(n996), .Y(n998) );
  NAND2X0_RVT U535 ( .A1(n630), .A2(n446), .Y(n422) );
  OAI21X1_RVT U536 ( .A1(n464), .A2(n424), .A3(n668), .Y(n423) );
  OR2X2_RVT U537 ( .A1(n646), .A2(n430), .Y(n651) );
  OR2X2_RVT U538 ( .A1(n632), .A2(n637), .Y(n638) );
  OA22X1_RVT U539 ( .A1(n854), .A2(n855), .A3(n847), .A4(n425), .Y(n842) );
  OAI22X1_RVT U540 ( .A1(n618), .A2(n425), .A3(n622), .A4(n843), .Y(n594) );
  INVX2_RVT U541 ( .A(n927), .Y(n425) );
  XNOR2X2_RVT U542 ( .A1(n561), .A2(n560), .Y(n900) );
  XOR2X1_RVT U543 ( .A1(n556), .A2(n549), .Y(n907) );
  INVX1_RVT U544 ( .A(n977), .Y(n1047) );
  XNOR2X1_RVT U545 ( .A1(n1291), .A2(sign_s3), .Y(n721) );
  INVX2_RVT U546 ( .A(opa[10]), .Y(n473) );
  INVX2_RVT U547 ( .A(opa[12]), .Y(n472) );
  XOR2X1_RVT U548 ( .A1(n840), .A2(n839), .Y(exp_norm_c[1]) );
  INVX1_RVT U549 ( .A(n692), .Y(n818) );
  INVX0_RVT U550 ( .A(exp_s2[5]), .Y(n494) );
  INVX4_RVT U551 ( .A(opa[14]), .Y(n524) );
  INVX2_RVT U552 ( .A(opa[8]), .Y(n544) );
  INVX2_RVT U553 ( .A(opa[11]), .Y(n536) );
  INVX4_RVT U554 ( .A(opb[8]), .Y(n543) );
  INVX2_RVT U555 ( .A(opa[11]), .Y(n573) );
  INVX4_RVT U556 ( .A(opa[9]), .Y(n514) );
  INVX2_RVT U557 ( .A(opa[12]), .Y(n574) );
  INVX2_RVT U558 ( .A(opa[12]), .Y(n530) );
  INVX1_RVT U559 ( .A(n938), .Y(n913) );
  INVX0_RVT U560 ( .A(n886), .Y(n866) );
  INVX1_RVT U561 ( .A(n750), .Y(n751) );
  AND2X1_RVT U562 ( .A1(n644), .A2(n460), .Y(n459) );
  INVX0_RVT U563 ( .A(n669), .Y(n670) );
  OR2X1_RVT U564 ( .A1(opb[7]), .A2(n1259), .Y(n711) );
  INVX0_RVT U565 ( .A(n641), .Y(n445) );
  INVX0_RVT U566 ( .A(sum_s2[3]), .Y(n433) );
  INVX0_RVT U567 ( .A(exp_s2[2]), .Y(n664) );
  INVX0_RVT U568 ( .A(exp_s2[1]), .Y(n488) );
  INVX0_RVT U569 ( .A(sum_s2[4]), .Y(n641) );
  INVX4_RVT U570 ( .A(opa[13]), .Y(n746) );
  INVX1_RVT U571 ( .A(opa[12]), .Y(n526) );
  INVX4_RVT U572 ( .A(opa[10]), .Y(n519) );
  INVX1_RVT U573 ( .A(opa[8]), .Y(n517) );
  XOR2X1_RVT U574 ( .A1(n823), .A2(n834), .Y(exp_norm_c[2]) );
  NOR2X0_RVT U575 ( .A1(n1165), .A2(n1158), .Y(magnitude_c[3]) );
  AO22X1_RVT U576 ( .A1(n1157), .A2(n1154), .A3(n1153), .A4(n1155), .Y(
        magnitude_c[5]) );
  AO22X1_RVT U577 ( .A1(n1157), .A2(n1163), .A3(n1156), .A4(n1155), .Y(
        magnitude_c[4]) );
  NOR2X0_RVT U578 ( .A1(n1165), .A2(n1159), .Y(n1160) );
  NOR3X0_RVT U579 ( .A1(n1124), .A2(n1123), .A3(n1122), .Y(n1153) );
  OR2X1_RVT U580 ( .A1(n1111), .A2(n1110), .Y(n1152) );
  INVX0_RVT U581 ( .A(n836), .Y(n838) );
  INVX0_RVT U582 ( .A(n1161), .Y(n1154) );
  INVX0_RVT U583 ( .A(n823), .Y(n827) );
  NOR2X0_RVT U584 ( .A1(n1165), .A2(n1161), .Y(n1162) );
  NOR3X0_RVT U585 ( .A1(n1136), .A2(n1135), .A3(n1134), .Y(n1156) );
  OR2X1_RVT U586 ( .A1(n1126), .A2(n1159), .Y(n1118) );
  NOR2X0_RVT U587 ( .A1(n939), .A2(n938), .Y(aligned_b_c[0]) );
  NOR2X0_RVT U588 ( .A1(n912), .A2(n583), .Y(aligned_a_c[0]) );
  OAI22X1_RVT U589 ( .A1(n1109), .A2(n1138), .A3(n1132), .A4(n1140), .Y(n1110)
         );
  INVX0_RVT U590 ( .A(n1165), .Y(n1155) );
  OR2X1_RVT U591 ( .A1(n1139), .A2(n1138), .Y(n1148) );
  OAI22X1_RVT U592 ( .A1(n640), .A2(n1138), .A3(n1133), .A4(n1140), .Y(n1134)
         );
  NOR2X0_RVT U593 ( .A1(n1143), .A2(n1144), .Y(n756) );
  OAI22X1_RVT U594 ( .A1(n477), .A2(n1140), .A3(n1141), .A4(n1138), .Y(n755)
         );
  OR2X1_RVT U595 ( .A1(n1145), .A2(n1144), .Y(n1146) );
  OAI22X1_RVT U596 ( .A1(n1143), .A2(n1140), .A3(n1145), .A4(n1138), .Y(n1113)
         );
  OA22X1_RVT U597 ( .A1(n1139), .A2(n1140), .A3(n1143), .A4(n1138), .Y(n1129)
         );
  NOR2X0_RVT U598 ( .A1(n1121), .A2(n1144), .Y(n1123) );
  OAI22X1_RVT U599 ( .A1(n640), .A2(n1140), .A3(n1132), .A4(n1138), .Y(n1122)
         );
  OAI22X1_RVT U600 ( .A1(n1133), .A2(n1138), .A3(n1116), .A4(n1140), .Y(n752)
         );
  NOR2X0_RVT U601 ( .A1(n1109), .A2(n1144), .Y(n1135) );
  AO21X1_RVT U602 ( .A1(n890), .A2(n870), .A3(n853), .Y(aligned_a_c[6]) );
  AO21X1_RVT U603 ( .A1(n890), .A2(n889), .A3(n888), .Y(aligned_a_c[1]) );
  AO21X1_RVT U604 ( .A1(n890), .A2(n877), .A3(n876), .Y(aligned_a_c[2]) );
  AO21X1_RVT U605 ( .A1(n890), .A2(n901), .A3(n861), .Y(aligned_a_c[4]) );
  AO21X1_RVT U606 ( .A1(n890), .A2(n868), .A3(n867), .Y(aligned_a_c[3]) );
  INVX1_RVT U607 ( .A(n480), .Y(n833) );
  OR2X1_RVT U608 ( .A1(n749), .A2(n751), .Y(n1140) );
  OR2X1_RVT U609 ( .A1(n1151), .A2(n1157), .Y(n1165) );
  AOI21X1_RVT U610 ( .A1(n685), .A2(n679), .A3(n678), .Y(n696) );
  XNOR2X1_RVT U611 ( .A1(n822), .A2(n821), .Y(exp_norm_c[0]) );
  INVX0_RVT U612 ( .A(n824), .Y(n825) );
  AO22X1_RVT U613 ( .A1(opb[5]), .A2(n938), .A3(n917), .A4(n934), .Y(
        aligned_b_c[8]) );
  AO22X1_RVT U614 ( .A1(n866), .A2(n908), .A3(opa[1]), .A4(n583), .Y(n861) );
  AO22X1_RVT U615 ( .A1(opb[6]), .A2(n938), .A3(n917), .A4(n914), .Y(
        aligned_b_c[9]) );
  INVX0_RVT U616 ( .A(n614), .Y(n629) );
  OAI22X1_RVT U617 ( .A1(n875), .A2(n886), .A3(n874), .A4(n884), .Y(n876) );
  AO21X1_RVT U618 ( .A1(n583), .A2(opa[3]), .A3(n852), .Y(n853) );
  NOR2X0_RVT U619 ( .A1(n904), .A2(n903), .Y(n911) );
  OAI22X1_RVT U620 ( .A1(n938), .A2(n602), .A3(n601), .A4(n614), .Y(n603) );
  OAI22X1_RVT U621 ( .A1(n887), .A2(n886), .A3(n885), .A4(n884), .Y(n888) );
  INVX0_RVT U622 ( .A(n1193), .Y(final_result_c[4]) );
  OR2X1_RVT U623 ( .A1(n481), .A2(n479), .Y(n480) );
  INVX0_RVT U624 ( .A(n1199), .Y(final_result_c[5]) );
  INVX0_RVT U625 ( .A(n1180), .Y(final_result_c[0]) );
  INVX0_RVT U626 ( .A(n1182), .Y(final_result_c[1]) );
  INVX0_RVT U627 ( .A(n1187), .Y(final_result_c[2]) );
  INVX0_RVT U628 ( .A(n1191), .Y(final_result_c[3]) );
  INVX0_RVT U629 ( .A(n817), .Y(n685) );
  INVX0_RVT U630 ( .A(n673), .Y(n452) );
  INVX0_RVT U631 ( .A(n881), .Y(n887) );
  INVX0_RVT U632 ( .A(n615), .Y(n610) );
  NOR2X0_RVT U633 ( .A1(n585), .A2(n938), .Y(n917) );
  INVX0_RVT U634 ( .A(n870), .Y(n875) );
  NOR2X0_RVT U635 ( .A1(n872), .A2(n886), .Y(n852) );
  INVX0_RVT U636 ( .A(n600), .Y(n601) );
  OR3X1_RVT U637 ( .A1(n926), .A2(n930), .A3(n938), .Y(n614) );
  INVX0_RVT U638 ( .A(n674), .Y(n451) );
  INVX1_RVT U639 ( .A(n751), .Y(n426) );
  NOR2X0_RVT U640 ( .A1(n841), .A2(n583), .Y(n890) );
  OR2X1_RVT U641 ( .A1(n592), .A2(n591), .Y(n600) );
  NAND3X0_RVT U642 ( .A1(n851), .A2(n850), .A3(n900), .Y(n886) );
  INVX0_RVT U643 ( .A(n915), .Y(n934) );
  AO21X1_RVT U644 ( .A1(n860), .A2(opa[3]), .A3(n859), .Y(n901) );
  OR2X1_RVT U645 ( .A1(n609), .A2(n608), .Y(n615) );
  OR2X1_RVT U646 ( .A1(n857), .A2(n856), .Y(n881) );
  AO21X1_RVT U647 ( .A1(opb[3]), .A2(n860), .A3(n594), .Y(n922) );
  OR2X1_RVT U648 ( .A1(n849), .A2(n848), .Y(n870) );
  NOR2X0_RVT U649 ( .A1(n1202), .A2(n1241), .Y(n1198) );
  OR2X1_RVT U650 ( .A1(n900), .A2(n895), .Y(n841) );
  INVX0_RVT U651 ( .A(n895), .Y(n850) );
  INVX1_RVT U652 ( .A(n878), .Y(n860) );
  OA222X1_RVT U653 ( .A1(n843), .A2(n606), .A3(n855), .A4(n617), .A5(n878), 
        .A6(n1259), .Y(n915) );
  AO22X1_RVT U654 ( .A1(opa[0]), .A2(n896), .A3(n895), .A4(n894), .Y(n904) );
  NOR2X0_RVT U655 ( .A1(n1201), .A2(n1200), .Y(n1240) );
  INVX1_RVT U656 ( .A(n1151), .Y(n1126) );
  INVX1_RVT U657 ( .A(n671), .Y(n497) );
  OR2X1_RVT U658 ( .A1(n855), .A2(n1258), .Y(n872) );
  NAND3X0_RVT U659 ( .A1(n899), .A2(n898), .A3(n897), .Y(n902) );
  INVX0_RVT U660 ( .A(n921), .Y(n923) );
  OR2X1_RVT U661 ( .A1(n900), .A2(n871), .Y(n894) );
  OR2X1_RVT U662 ( .A1(n873), .A2(n583), .Y(n884) );
  OR2X1_RVT U663 ( .A1(n855), .A2(n1259), .Y(n599) );
  INVX0_RVT U664 ( .A(n925), .Y(n607) );
  OR2X1_RVT U665 ( .A1(n598), .A2(n926), .Y(n585) );
  OR2X1_RVT U666 ( .A1(n624), .A2(n425), .Y(n921) );
  INVX0_RVT U667 ( .A(n906), .Y(n589) );
  OR2X1_RVT U668 ( .A1(n598), .A2(n597), .Y(n925) );
  OR2X1_RVT U669 ( .A1(n933), .A2(n597), .Y(n926) );
  INVX0_RVT U670 ( .A(n1197), .Y(n726) );
  OR2X1_RVT U671 ( .A1(n1322), .A2(n1195), .Y(n1205) );
  OAI21X1_RVT U672 ( .A1(magnitude_s3[8]), .A2(n1196), .A3(n1195), .Y(n498) );
  INVX0_RVT U673 ( .A(n1195), .Y(n720) );
  OAI21X2_RVT U674 ( .A1(sign_a_s1), .A2(n1172), .A3(sign_b_s1), .Y(n1173) );
  OR2X1_RVT U675 ( .A1(n862), .A2(n843), .Y(n899) );
  OR4X1_RVT U676 ( .A1(n542), .A2(n541), .A3(n540), .A4(n539), .Y(n597) );
  INVX0_RVT U677 ( .A(n598), .Y(n930) );
  INVX0_RVT U678 ( .A(n843), .Y(n896) );
  AOI21X1_RVT U679 ( .A1(n662), .A2(n661), .A3(n660), .Y(n496) );
  INVX0_RVT U680 ( .A(n1201), .Y(n1178) );
  OA21X1_RVT U681 ( .A1(n1169), .A2(n1167), .A3(n810), .Y(n1172) );
  INVX0_RVT U682 ( .A(n1194), .Y(n1188) );
  OR2X1_RVT U683 ( .A1(n719), .A2(n1194), .Y(n1195) );
  INVX1_RVT U684 ( .A(n559), .Y(n564) );
  OA21X1_RVT U685 ( .A1(n577), .A2(n576), .A3(n575), .Y(n581) );
  OR2X1_RVT U686 ( .A1(n1316), .A2(n1189), .Y(n1194) );
  XOR2X2_RVT U687 ( .A1(n984), .A2(n996), .Y(n999) );
  NOR2X0_RVT U688 ( .A1(n1132), .A2(n464), .Y(n456) );
  XOR2X1_RVT U689 ( .A1(n950), .A2(n955), .Y(n958) );
  XOR2X1_RVT U690 ( .A1(n956), .A2(n955), .Y(n957) );
  XOR2X2_RVT U691 ( .A1(n1006), .A2(n1008), .Y(n1016) );
  NOR2X0_RVT U692 ( .A1(n482), .A2(n656), .Y(n652) );
  INVX0_RVT U693 ( .A(n656), .Y(n461) );
  INVX0_RVT U694 ( .A(n1189), .Y(n1185) );
  XOR2X1_RVT U695 ( .A1(n1060), .A2(n1059), .Y(n1061) );
  XOR2X2_RVT U696 ( .A1(n970), .A2(n983), .Y(n1000) );
  XOR2X2_RVT U697 ( .A1(n1009), .A2(n1012), .Y(n1015) );
  INVX0_RVT U698 ( .A(n1176), .Y(n1346) );
  OA21X1_RVT U699 ( .A1(n572), .A2(n571), .A3(n570), .Y(n576) );
  INVX0_RVT U700 ( .A(n590), .Y(n588) );
  OAI21X1_RVT U701 ( .A1(n587), .A2(n572), .A3(n532), .Y(n521) );
  OAI21X1_RVT U702 ( .A1(n513), .A2(n587), .A3(n518), .Y(n516) );
  OR2X1_RVT U703 ( .A1(n718), .A2(n1183), .Y(n1189) );
  OR2X1_RVT U704 ( .A1(bypass_s3), .A2(n713), .Y(n1176) );
  OAI21X1_RVT U705 ( .A1(n1076), .A2(n1089), .A3(n1075), .Y(n1078) );
  INVX0_RVT U706 ( .A(n754), .Y(n1143) );
  OAI21X2_RVT U707 ( .A1(n740), .A2(n759), .A3(n739), .Y(n1019) );
  OAI21X1_RVT U708 ( .A1(n1082), .A2(n1085), .A3(n1083), .Y(n1068) );
  INVX0_RVT U709 ( .A(n962), .Y(n963) );
  INVX1_RVT U710 ( .A(n759), .Y(n1035) );
  INVX0_RVT U711 ( .A(n1112), .Y(n1127) );
  OAI21X1_RVT U712 ( .A1(n1071), .A2(n1087), .A3(n1070), .Y(n1073) );
  INVX0_RVT U713 ( .A(n1008), .Y(n1012) );
  INVX0_RVT U714 ( .A(n646), .Y(n493) );
  INVX0_RVT U715 ( .A(n802), .Y(n793) );
  OR2X1_RVT U716 ( .A1(n1304), .A2(n1175), .Y(n1183) );
  INVX1_RVT U717 ( .A(n990), .Y(n1058) );
  INVX0_RVT U718 ( .A(n1048), .Y(n1059) );
  INVX0_RVT U719 ( .A(n1086), .Y(n1088) );
  INVX0_RVT U720 ( .A(n781), .Y(n811) );
  INVX0_RVT U721 ( .A(n663), .Y(n490) );
  INVX0_RVT U722 ( .A(n1097), .Y(n1100) );
  INVX0_RVT U723 ( .A(n949), .Y(n955) );
  INVX0_RVT U724 ( .A(n1020), .Y(n1022) );
  OAI21X2_RVT U725 ( .A1(n991), .A2(n990), .A3(n989), .Y(n1023) );
  INVX0_RVT U726 ( .A(n1175), .Y(n722) );
  INVX0_RVT U727 ( .A(n1072), .Y(n1077) );
  INVX1_RVT U728 ( .A(n712), .Y(n562) );
  INVX1_RVT U729 ( .A(n711), .Y(n566) );
  XOR2X1_RVT U730 ( .A1(n579), .A2(n550), .Y(n551) );
  XNOR2X1_RVT U731 ( .A1(n529), .A2(n552), .Y(n541) );
  XOR2X1_RVT U732 ( .A1(n505), .A2(n553), .Y(n554) );
  XNOR2X1_RVT U733 ( .A1(n501), .A2(n550), .Y(n542) );
  INVX0_RVT U734 ( .A(n1251), .Y(n1261) );
  INVX0_RVT U735 ( .A(n1250), .Y(n1262) );
  INVX0_RVT U736 ( .A(n477), .Y(n1109) );
  INVX0_RVT U737 ( .A(n983), .Y(n996) );
  INVX0_RVT U738 ( .A(n975), .Y(n791) );
  INVX0_RVT U739 ( .A(n1139), .Y(n1107) );
  INVX0_RVT U740 ( .A(n1125), .Y(n1133) );
  INVX0_RVT U741 ( .A(n1074), .Y(n1089) );
  INVX0_RVT U742 ( .A(n1069), .Y(n1087) );
  MUX21X1_RVT U743 ( .A1(sum_s2[10]), .A2(n463), .S0(n448), .Y(n1112) );
  MUX21X1_RVT U744 ( .A1(sum_s2[8]), .A2(sum_s2[7]), .S0(n448), .Y(n754) );
  INVX0_RVT U745 ( .A(n1121), .Y(n1141) );
  INVX0_RVT U746 ( .A(n1064), .Y(n1085) );
  AND2X1_RVT U747 ( .A1(n1139), .A2(n1121), .Y(n659) );
  INVX0_RVT U748 ( .A(n462), .Y(n666) );
  AND2X1_RVT U749 ( .A1(n694), .A2(n693), .Y(n695) );
  MUX21X1_RVT U750 ( .A1(n717), .A2(n716), .S0(\mode_s3[1] ), .Y(n1175) );
  INVX0_RVT U751 ( .A(n1116), .Y(n1137) );
  OAI21X2_RVT U752 ( .A1(n1310), .A2(n706), .A3(n1324), .Y(n723) );
  INVX0_RVT U753 ( .A(n1259), .Y(n621) );
  INVX0_RVT U754 ( .A(n532), .Y(n533) );
  INVX0_RVT U755 ( .A(n1258), .Y(n846) );
  INVX0_RVT U756 ( .A(n558), .Y(n438) );
  OR2X1_RVT U757 ( .A1(opa[7]), .A2(n1258), .Y(n712) );
  XOR2X1_RVT U758 ( .A1(n507), .A2(n552), .Y(n500) );
  INVX0_RVT U759 ( .A(n786), .Y(n980) );
  INVX0_RVT U760 ( .A(n804), .Y(n993) );
  INVX0_RVT U761 ( .A(n971), .Y(n1040) );
  INVX0_RVT U762 ( .A(n806), .Y(n788) );
  OAI21X2_RVT U763 ( .A1(n1099), .A2(n795), .A3(n775), .Y(n1074) );
  OAI21X2_RVT U764 ( .A1(n946), .A2(n771), .A3(n783), .Y(n1041) );
  OAI21X2_RVT U765 ( .A1(n1098), .A2(n766), .A3(n765), .Y(n1069) );
  OAI21X2_RVT U766 ( .A1(n1096), .A2(n1093), .A3(n1094), .Y(n1064) );
  INVX0_RVT U767 ( .A(n787), .Y(n1007) );
  OAI21X1_RVT U768 ( .A1(n1070), .A2(n768), .A3(n767), .Y(n769) );
  AO21X1_RVT U769 ( .A1(n667), .A2(sum_s2[1]), .A3(sum_s2[0]), .Y(n1116) );
  INVX0_RVT U770 ( .A(n693), .Y(n684) );
  INVX0_RVT U771 ( .A(n683), .Y(n694) );
  INVX0_RVT U772 ( .A(n1001), .Y(n1018) );
  INVX0_RVT U773 ( .A(n1344), .Y(n733) );
  OAI21X2_RVT U774 ( .A1(n960), .A2(n942), .A3(n943), .Y(n1029) );
  OAI21X2_RVT U775 ( .A1(n952), .A2(n780), .A3(n779), .Y(n1052) );
  INVX0_RVT U776 ( .A(n940), .Y(n961) );
  INVX0_RVT U777 ( .A(n1222), .Y(n1216) );
  OAI21X1_RVT U778 ( .A1(n563), .A2(n546), .A3(n545), .Y(n547) );
  NOR3X0_RVT U779 ( .A1(n510), .A2(n509), .A3(n508), .Y(n1258) );
  INVX0_RVT U780 ( .A(n546), .Y(n515) );
  AND2X1_RVT U781 ( .A1(aligned_b_s1[9]), .A2(n1283), .Y(n992) );
  INVX0_RVT U782 ( .A(sum_s2[4]), .Y(n446) );
  INVX0_RVT U783 ( .A(exp_s2[0]), .Y(n663) );
  INVX0_RVT U784 ( .A(exp_s2[4]), .Y(n495) );
  INVX1_RVT U785 ( .A(sum_s2[6]), .Y(n444) );
  INVX0_RVT U786 ( .A(exp_s2[7]), .Y(n460) );
  XNOR2X1_RVT U787 ( .A1(n1318), .A2(sign_a_s1), .Y(n810) );
  NAND2X0_RVT U788 ( .A1(exp_s2[4]), .A2(n1341), .Y(n693) );
  NOR2X0_RVT U789 ( .A1(exp_s2[5]), .A2(n1312), .Y(n688) );
  NOR3X0_RVT U790 ( .A1(magnitude_s3[1]), .A2(magnitude_s3[0]), .A3(
        magnitude_s3[2]), .Y(n1344) );
  AND2X1_RVT U791 ( .A1(aligned_a_s1[8]), .A2(n1308), .Y(n979) );
  NBUFFX2_RVT U792 ( .A(exp_s2[1]), .Y(n672) );
  NOR2X0_RVT U793 ( .A1(opb[9]), .A2(n514), .Y(n546) );
  INVX0_RVT U794 ( .A(opb[4]), .Y(n618) );
  INVX0_RVT U795 ( .A(opb[5]), .Y(n617) );
  INVX0_RVT U796 ( .A(opb[3]), .Y(n624) );
  INVX0_RVT U797 ( .A(opa[2]), .Y(n869) );
  INVX0_RVT U798 ( .A(opb[2]), .Y(n622) );
  INVX0_RVT U799 ( .A(opb[6]), .Y(n606) );
  INVX0_RVT U800 ( .A(subtract), .Y(n702) );
  OR2X1_RVT U801 ( .A1(opb[14]), .A2(opb[13]), .Y(n512) );
  OR2X1_RVT U802 ( .A1(opa[14]), .A2(opa[13]), .Y(n510) );
  OR2X1_RVT U803 ( .A1(opa[11]), .A2(opa[9]), .Y(n509) );
  INVX1_RVT U804 ( .A(opa[11]), .Y(n522) );
  INVX0_RVT U805 ( .A(opa[5]), .Y(n854) );
  INVX0_RVT U806 ( .A(opa[4]), .Y(n858) );
  INVX0_RVT U807 ( .A(opb[13]), .Y(n747) );
  INVX0_RVT U808 ( .A(opa[13]), .Y(n527) );
  INVX0_RVT U809 ( .A(opa[6]), .Y(n847) );
  INVX0_RVT U810 ( .A(opa[3]), .Y(n862) );
  OR2X1_RVT U811 ( .A1(n428), .A2(n427), .Y(n482) );
  OA21X1_RVT U812 ( .A1(n429), .A2(exp_s2[1]), .A3(n664), .Y(n427) );
  NOR3X0_RVT U813 ( .A1(exp_s2[1]), .A2(n664), .A3(n429), .Y(n428) );
  AND2X1_RVT U814 ( .A1(n1343), .A2(n1342), .Y(n639) );
  NAND2X0_RVT U815 ( .A1(n430), .A2(n646), .Y(n647) );
  OR2X1_RVT U816 ( .A1(n657), .A2(n638), .Y(n430) );
  NAND3X0_RVT U817 ( .A1(n432), .A2(n431), .A3(n634), .Y(n633) );
  AND2X1_RVT U818 ( .A1(n1343), .A2(n1341), .Y(n431) );
  NAND2X0_RVT U819 ( .A1(n432), .A2(n1343), .Y(n467) );
  AND3X1_RVT U820 ( .A1(n1339), .A2(n1342), .A3(n1340), .Y(n432) );
  NOR2X0_RVT U821 ( .A1(n433), .A2(sum_s2[11]), .Y(n636) );
  INVX1_RVT U822 ( .A(sum_s2[5]), .Y(n443) );
  AO22X1_RVT U823 ( .A1(n449), .A2(n1287), .A3(n1279), .A4(sum_s2[11]), .Y(
        n1125) );
  INVX2_RVT U824 ( .A(sum_s2[11]), .Y(n449) );
  AO21X1_RVT U825 ( .A1(sum_s2[4]), .A2(sum_s2[11]), .A3(n636), .Y(n657) );
  MUX21X2_RVT U826 ( .A1(n1288), .A2(n1279), .S0(n449), .Y(n1117) );
  OR2X1_RVT U827 ( .A1(opb[7]), .A2(opb[8]), .Y(n434) );
  OR2X1_RVT U828 ( .A1(n511), .A2(n512), .Y(n435) );
  OR2X1_RVT U829 ( .A1(opb[10]), .A2(opb[12]), .Y(n436) );
  OR2X1_RVT U830 ( .A1(n907), .A2(n871), .Y(n895) );
  OR2X1_RVT U831 ( .A1(n470), .A2(n437), .Y(n871) );
  XNOR2X2_RVT U832 ( .A1(n439), .A2(n438), .Y(n437) );
  OA21X1_RVT U833 ( .A1(n557), .A2(n556), .A3(n555), .Y(n439) );
  AO21X1_RVT U834 ( .A1(n658), .A2(n1117), .A3(n657), .Y(n662) );
  AND2X1_RVT U835 ( .A1(n932), .A2(n590), .Y(n927) );
  OR2X2_RVT U836 ( .A1(n426), .A2(n478), .Y(n837) );
  INVX0_RVT U837 ( .A(n465), .Y(n440) );
  NBUFFX2_RVT U838 ( .A(n665), .Y(n476) );
  OA21X1_RVT U839 ( .A1(n828), .A2(n824), .A3(n829), .Y(n675) );
  OA21X1_RVT U840 ( .A1(n835), .A2(n839), .A3(n837), .Y(n823) );
  OA21X1_RVT U841 ( .A1(n676), .A2(n441), .A3(n675), .Y(n458) );
  OA21X1_RVT U842 ( .A1(n839), .A2(n835), .A3(n837), .Y(n441) );
  OR2X1_RVT U843 ( .A1(n828), .A2(n833), .Y(n676) );
  XNOR2X2_RVT U844 ( .A1(n442), .A2(n695), .Y(exp_norm_c[5]) );
  OA21X1_RVT U845 ( .A1(n692), .A2(n458), .A3(n817), .Y(n442) );
  AND2X1_RVT U846 ( .A1(n444), .A2(n443), .Y(n630) );
  NAND2X0_RVT U847 ( .A1(n630), .A2(n445), .Y(n486) );
  AO22X1_RVT U848 ( .A1(n465), .A2(n659), .A3(n447), .A4(n466), .Y(n660) );
  AO21X1_RVT U849 ( .A1(n1145), .A2(n754), .A3(n1112), .Y(n447) );
  MUX21X2_RVT U850 ( .A1(n1281), .A2(n1289), .S0(n448), .Y(n1145) );
  INVX2_RVT U851 ( .A(n667), .Y(n448) );
  NAND3X0_RVT U852 ( .A1(n449), .A2(n642), .A3(n631), .Y(n637) );
  OR2X1_RVT U853 ( .A1(sum_s2[10]), .A2(sum_s2[11]), .Y(n1114) );
  OA21X1_RVT U854 ( .A1(n676), .A2(n450), .A3(n675), .Y(n816) );
  OA21X1_RVT U855 ( .A1(n839), .A2(n835), .A3(n837), .Y(n450) );
  OA21X1_RVT U856 ( .A1(n697), .A2(n816), .A3(n696), .Y(n701) );
  AND2X1_RVT U857 ( .A1(n478), .A2(n426), .Y(n835) );
  NAND2X0_RVT U858 ( .A1(n481), .A2(n479), .Y(n824) );
  AND2X1_RVT U859 ( .A1(n452), .A2(n451), .Y(n828) );
  NAND4X0_RVT U860 ( .A1(n1343), .A2(n1339), .A3(n1340), .A4(n1342), .Y(n453)
         );
  NAND2X0_RVT U861 ( .A1(n468), .A2(n1286), .Y(n635) );
  AO21X1_RVT U862 ( .A1(n655), .A2(n654), .A3(n653), .Y(n454) );
  NBUFFX2_RVT U863 ( .A(n1108), .Y(n477) );
  NBUFFX2_RVT U864 ( .A(n639), .Y(n462) );
  AOI21X1_RVT U865 ( .A1(n486), .A2(n642), .A3(n485), .Y(n455) );
  INVX1_RVT U866 ( .A(n1117), .Y(n640) );
  NBUFFX2_RVT U867 ( .A(n638), .Y(n464) );
  INVX0_RVT U868 ( .A(n464), .Y(n661) );
  NBUFFX2_RVT U869 ( .A(sum_s2[9]), .Y(n463) );
  OA21X2_RVT U870 ( .A1(n676), .A2(n823), .A3(n675), .Y(n457) );
  AO22X1_RVT U871 ( .A1(n1258), .A2(n1261), .A3(n911), .A4(n910), .Y(n912) );
  OA21X1_RVT U872 ( .A1(n902), .A2(n901), .A3(n900), .Y(n903) );
  AO21X1_RVT U873 ( .A1(n669), .A2(n663), .A3(n638), .Y(n487) );
  OA21X1_RVT U874 ( .A1(n636), .A2(n422), .A3(n465), .Y(n656) );
  NOR3X0_RVT U875 ( .A1(n440), .A2(n1105), .A3(n422), .Y(n1106) );
  INVX0_RVT U876 ( .A(n637), .Y(n465) );
  INVX0_RVT U877 ( .A(n1114), .Y(n466) );
  NAND2X0_RVT U878 ( .A1(n634), .A2(n468), .Y(n491) );
  XNOR2X2_RVT U879 ( .A1(n467), .A2(exp_s2[3]), .Y(n646) );
  XNOR2X2_RVT U880 ( .A1(n488), .A2(n639), .Y(n669) );
  AND2X1_RVT U881 ( .A1(n644), .A2(n645), .Y(n648) );
  AOI22X1_RVT U882 ( .A1(n455), .A2(exp_s2[0]), .A3(n656), .A4(n482), .Y(n469)
         );
  AND2X1_RVT U883 ( .A1(n469), .A2(n651), .Y(n654) );
  NAND3X0_RVT U884 ( .A1(n554), .A2(n551), .A3(n500), .Y(n470) );
  INVX2_RVT U885 ( .A(n471), .Y(n938) );
  OA21X1_RVT U886 ( .A1(n584), .A2(n895), .A3(n583), .Y(n471) );
  NAND4X0_RVT U887 ( .A1(n475), .A2(n474), .A3(n473), .A4(n472), .Y(n508) );
  AOI21X1_RVT U888 ( .A1(n559), .A2(n548), .A3(n547), .Y(n556) );
  OAI22X1_RVT U889 ( .A1(n624), .A2(n913), .A3(n599), .A4(n614), .Y(n593) );
  OAI22X1_RVT U890 ( .A1(n623), .A2(n913), .A3(n915), .A4(n614), .Y(n595) );
  AND2X1_RVT U891 ( .A1(n1281), .A2(n1278), .Y(n631) );
  XNOR2X2_RVT U892 ( .A1(n489), .A2(n672), .Y(n478) );
  XNOR2X2_RVT U893 ( .A1(n665), .A2(n664), .Y(n479) );
  OA22X1_RVT U894 ( .A1(n482), .A2(n454), .A3(n461), .A4(n497), .Y(n665) );
  AND2X1_RVT U895 ( .A1(exp_s2[1]), .A2(n489), .Y(n481) );
  OA21X2_RVT U896 ( .A1(n462), .A2(n489), .A3(n820), .Y(n839) );
  OA22X1_RVT U897 ( .A1(n490), .A2(n671), .A3(n496), .A4(n497), .Y(n489) );
  AO21X1_RVT U898 ( .A1(n423), .A2(n454), .A3(n483), .Y(n750) );
  NOR2X0_RVT U899 ( .A1(n670), .A2(n454), .Y(n483) );
  OA22X1_RVT U900 ( .A1(n424), .A2(n487), .A3(n669), .A4(n484), .Y(n655) );
  NOR2X0_RVT U901 ( .A1(exp_s2[0]), .A2(n455), .Y(n484) );
  OR2X1_RVT U902 ( .A1(n463), .A2(n1114), .Y(n485) );
  XNOR2X2_RVT U903 ( .A1(n491), .A2(n494), .Y(n643) );
  AND2X1_RVT U904 ( .A1(n492), .A2(n456), .Y(n1151) );
  NAND4X0_RVT U905 ( .A1(n459), .A2(n493), .A3(n643), .A4(n645), .Y(n492) );
  XNOR2X2_RVT U906 ( .A1(n635), .A2(n495), .Y(n645) );
  AND2X1_RVT U907 ( .A1(n1286), .A2(n1336), .Y(n634) );
  AO21X1_RVT U908 ( .A1(n654), .A2(n655), .A3(n653), .Y(n671) );
  AND2X1_RVT U909 ( .A1(n1290), .A2(n1289), .Y(n642) );
  OR2X1_RVT U910 ( .A1(n753), .A2(n752), .Y(n1158) );
  NAND3X0_RVT U911 ( .A1(n1120), .A2(n1119), .A3(n1118), .Y(magnitude_c[10])
         );
  AO21X1_RVT U912 ( .A1(n1153), .A2(n1157), .A3(n1131), .Y(magnitude_c[9]) );
  NAND3X0_RVT U913 ( .A1(n1130), .A2(n1129), .A3(n1128), .Y(n1131) );
  NOR3X0_RVT U914 ( .A1(n757), .A2(n756), .A3(n755), .Y(n758) );
  OAI22X1_RVT U915 ( .A1(n1159), .A2(n476), .A3(n1165), .A4(n1152), .Y(
        magnitude_c[6]) );
  OR2X1_RVT U916 ( .A1(n476), .A2(n1152), .Y(n1120) );
  OA22X1_RVT U917 ( .A1(n1143), .A2(n1142), .A3(n1141), .A4(n1140), .Y(n1147)
         );
  OAI22X1_RVT U918 ( .A1(n640), .A2(n1142), .A3(n1132), .A4(n1144), .Y(n753)
         );
  NOR2X0_RVT U919 ( .A1(n1132), .A2(n1142), .Y(n1136) );
  OA22X1_RVT U920 ( .A1(n1145), .A2(n1142), .A3(n1127), .A4(n1144), .Y(n1128)
         );
  NOR2X0_RVT U921 ( .A1(n1109), .A2(n1142), .Y(n1124) );
  NOR2X0_RVT U922 ( .A1(n1127), .A2(n1142), .Y(n1115) );
  NOR2X0_RVT U923 ( .A1(n1139), .A2(n1142), .Y(n757) );
  OA22X1_RVT U924 ( .A1(n1137), .A2(n1142), .A3(n1125), .A4(n1144), .Y(n1161)
         );
  OA222X1_RVT U925 ( .A1(n1125), .A2(n1142), .A3(n1117), .A4(n1144), .A5(n1138), .A6(n1137), .Y(n1159) );
  OR2X1_RVT U926 ( .A1(aligned_b_s1[10]), .A2(aligned_a_s1[10]), .Y(n499) );
  NAND2X0_RVT U927 ( .A1(n523), .A2(n502), .Y(n501) );
  AND2X1_RVT U928 ( .A1(n522), .A2(n577), .Y(n502) );
  AND2X1_RVT U929 ( .A1(n700), .A2(n699), .Y(n503) );
  AND2X1_RVT U930 ( .A1(n690), .A2(n689), .Y(n504) );
  OR2X1_RVT U931 ( .A1(opb[11]), .A2(n536), .Y(n505) );
  AND2X1_RVT U932 ( .A1(aligned_a_s1[9]), .A2(n1306), .Y(n506) );
  OR2X1_RVT U933 ( .A1(opb[12]), .A2(n530), .Y(n507) );
  OR2X1_RVT U934 ( .A1(bypass_s3), .A2(n710), .Y(n1345) );
  AND2X1_RVT U935 ( .A1(opa[8]), .A2(n543), .Y(n567) );
  NOR2X0_RVT U936 ( .A1(opb[10]), .A2(n519), .Y(n557) );
  AOI21X1_RVT U937 ( .A1(n545), .A2(n567), .A3(n546), .Y(n532) );
  OR2X1_RVT U938 ( .A1(n1344), .A2(n721), .Y(n716) );
  NOR3X0_RVT U939 ( .A1(n712), .A2(n567), .A3(n566), .Y(n571) );
  OR2X1_RVT U940 ( .A1(n1317), .A2(n1205), .Y(n1200) );
  NOR3X0_RVT U941 ( .A1(n924), .A2(n923), .A3(n922), .Y(n929) );
  OAI22X1_RVT U942 ( .A1(n624), .A2(n843), .A3(n618), .A4(n878), .Y(n608) );
  NAND3X0_RVT U943 ( .A1(n1148), .A2(n1147), .A3(n1146), .Y(n1149) );
  AND2X1_RVT U944 ( .A1(n1200), .A2(n1178), .Y(n1241) );
  NOR2X0_RVT U945 ( .A1(n1336), .A2(n677), .Y(n692) );
  OAI22X1_RVT U946 ( .A1(n1121), .A2(n1142), .A3(n1107), .A4(n1144), .Y(n1111)
         );
  OR2X1_RVT U947 ( .A1(n1126), .A2(n1161), .Y(n1130) );
  OA21X1_RVT U948 ( .A1(n930), .A2(n929), .A3(n928), .Y(n937) );
  OR2X1_RVT U949 ( .A1(opb[11]), .A2(opb[9]), .Y(n511) );
  OAI22X1_RVT U950 ( .A1(n858), .A2(n843), .A3(n869), .A4(n425), .Y(n859) );
  AO21X1_RVT U951 ( .A1(n1151), .A2(n1163), .A3(n1149), .Y(n1150) );
  AND2X1_RVT U952 ( .A1(n1240), .A2(n1227), .Y(n1229) );
  NOR2X0_RVT U953 ( .A1(n1137), .A2(n1144), .Y(n1163) );
  OAI22X1_RVT U954 ( .A1(n938), .A2(n611), .A3(n610), .A4(n614), .Y(n612) );
  AO22X1_RVT U955 ( .A1(n866), .A2(n865), .A3(opa[0]), .A4(n583), .Y(n867) );
  AO21X1_RVT U956 ( .A1(n1156), .A2(n1157), .A3(n1150), .Y(magnitude_c[8]) );
  AO21X1_RVT U957 ( .A1(n728), .A2(n1205), .A3(n727), .Y(final_result_c[6]) );
  NOR2X0_RVT U958 ( .A1(n1165), .A2(n1164), .Y(magnitude_c[0]) );
  AO22X1_RVT U959 ( .A1(opb[4]), .A2(n938), .A3(n917), .A4(n916), .Y(
        aligned_b_c[7]) );
  NOR2X0_RVT U961 ( .A1(opa[8]), .A2(n543), .Y(n513) );
  NAND2X0_RVT U962 ( .A1(opa[8]), .A2(n543), .Y(n518) );
  NAND2X0_RVT U963 ( .A1(opb[9]), .A2(n514), .Y(n545) );
  NAND2X0_RVT U964 ( .A1(n515), .A2(n545), .Y(n560) );
  XNOR2X1_RVT U965 ( .A1(n516), .A2(n560), .Y(n598) );
  AO22X1_RVT U966 ( .A1(n517), .A2(opb[8]), .A3(opb[9]), .A4(n568), .Y(n572)
         );
  INVX0_RVT U967 ( .A(n557), .Y(n520) );
  NAND2X0_RVT U968 ( .A1(opb[10]), .A2(n519), .Y(n555) );
  NAND2X0_RVT U969 ( .A1(n520), .A2(n555), .Y(n549) );
  XNOR2X1_RVT U970 ( .A1(n521), .A2(n549), .Y(n933) );
  OR2X1_RVT U971 ( .A1(opb[13]), .A2(n746), .Y(n579) );
  AND2X1_RVT U972 ( .A1(n579), .A2(n526), .Y(n523) );
  AO22X1_RVT U973 ( .A1(n573), .A2(opb[11]), .A3(opb[10]), .A4(n569), .Y(n577)
         );
  OR2X1_RVT U974 ( .A1(opb[14]), .A2(n524), .Y(n745) );
  NAND2X0_RVT U975 ( .A1(opb[14]), .A2(n524), .Y(n525) );
  NAND2X0_RVT U976 ( .A1(n745), .A2(n525), .Y(n550) );
  NAND2X0_RVT U977 ( .A1(n526), .A2(n502), .Y(n529) );
  NAND2X0_RVT U978 ( .A1(opb[13]), .A2(n527), .Y(n528) );
  NAND2X0_RVT U979 ( .A1(n579), .A2(n528), .Y(n552) );
  NAND2X0_RVT U980 ( .A1(opb[12]), .A2(n530), .Y(n531) );
  NAND2X0_RVT U981 ( .A1(n507), .A2(n531), .Y(n553) );
  XOR2X1_RVT U982 ( .A1(n502), .A2(n553), .Y(n540) );
  INVX0_RVT U983 ( .A(n555), .Y(n535) );
  AOI21X1_RVT U984 ( .A1(n533), .A2(n555), .A3(n557), .Y(n534) );
  OAI21X1_RVT U985 ( .A1(n535), .A2(n587), .A3(n534), .Y(n538) );
  NAND2X0_RVT U986 ( .A1(opb[11]), .A2(n536), .Y(n537) );
  NAND2X0_RVT U987 ( .A1(n505), .A2(n537), .Y(n558) );
  XNOR2X1_RVT U988 ( .A1(n538), .A2(n558), .Y(n539) );
  OR2X1_RVT U989 ( .A1(n711), .A2(n562), .Y(n559) );
  NOR2X0_RVT U990 ( .A1(n546), .A2(n567), .Y(n548) );
  NAND2X0_RVT U991 ( .A1(opb[8]), .A2(n544), .Y(n563) );
  OAI21X1_RVT U992 ( .A1(n567), .A2(n564), .A3(n563), .Y(n561) );
  NAND2X0_RVT U993 ( .A1(n518), .A2(n563), .Y(n586) );
  XOR2X1_RVT U994 ( .A1(n564), .A2(n586), .Y(n906) );
  OR2X1_RVT U995 ( .A1(n900), .A2(n855), .Y(n584) );
  AND2X1_RVT U996 ( .A1(opb[14]), .A2(n524), .Y(n578) );
  AO22X1_RVT U997 ( .A1(n746), .A2(opb[13]), .A3(opb[12]), .A4(n574), .Y(n565)
         );
  OR2X1_RVT U998 ( .A1(n578), .A2(n565), .Y(n582) );
  OA22X1_RVT U999 ( .A1(n569), .A2(opb[10]), .A3(opb[9]), .A4(n568), .Y(n570)
         );
  OA22X1_RVT U1000 ( .A1(n574), .A2(opb[12]), .A3(opb[11]), .A4(n573), .Y(n575) );
  OA21X1_RVT U1001 ( .A1(n579), .A2(n578), .A3(n745), .Y(n580) );
  OA21X2_RVT U1002 ( .A1(n582), .A2(n581), .A3(n580), .Y(n851) );
  OAI22X1_RVT U1003 ( .A1(n624), .A2(n855), .A3(n606), .A4(n425), .Y(n592) );
  OR2X2_RVT U1004 ( .A1(n932), .A2(n588), .Y(n843) );
  OAI22X1_RVT U1005 ( .A1(n618), .A2(n843), .A3(n617), .A4(n878), .Y(n591) );
  AO21X1_RVT U1006 ( .A1(n917), .A2(n600), .A3(n593), .Y(aligned_b_c[6]) );
  INVX0_RVT U1007 ( .A(opb[1]), .Y(n623) );
  AO21X1_RVT U1008 ( .A1(n917), .A2(n922), .A3(n595), .Y(aligned_b_c[4]) );
  INVX0_RVT U1009 ( .A(opb[0]), .Y(n605) );
  OAI22X1_RVT U1010 ( .A1(n622), .A2(n425), .A3(n605), .A4(n843), .Y(n596) );
  AO21X1_RVT U1011 ( .A1(n860), .A2(opb[1]), .A3(n596), .Y(n604) );
  OR2X1_RVT U1012 ( .A1(n925), .A2(n599), .Y(n602) );
  AO21X1_RVT U1013 ( .A1(n917), .A2(n604), .A3(n603), .Y(aligned_b_c[2]) );
  OAI22X1_RVT U1014 ( .A1(n623), .A2(n425), .A3(n605), .A4(n878), .Y(n613) );
  OAI22X1_RVT U1015 ( .A1(n606), .A2(n855), .A3(n843), .A4(n1259), .Y(n914) );
  NAND3X0_RVT U1016 ( .A1(n914), .A2(n607), .A3(n933), .Y(n611) );
  OAI22X1_RVT U1017 ( .A1(n622), .A2(n855), .A3(n617), .A4(n425), .Y(n609) );
  AO21X1_RVT U1018 ( .A1(n917), .A2(n613), .A3(n612), .Y(aligned_b_c[1]) );
  AO22X1_RVT U1019 ( .A1(opb[2]), .A2(n938), .A3(n917), .A4(n615), .Y(n616) );
  AO21X1_RVT U1020 ( .A1(n629), .A2(n914), .A3(n616), .Y(aligned_b_c[5]) );
  OAI22X1_RVT U1021 ( .A1(n618), .A2(n855), .A3(n617), .A4(n843), .Y(n619) );
  AO21X1_RVT U1022 ( .A1(opb[6]), .A2(n860), .A3(n619), .Y(n620) );
  AO21X1_RVT U1023 ( .A1(n621), .A2(n927), .A3(n620), .Y(n916) );
  OR2X1_RVT U1024 ( .A1(n622), .A2(n878), .Y(n626) );
  OR2X1_RVT U1025 ( .A1(n623), .A2(n843), .Y(n625) );
  NAND3X0_RVT U1026 ( .A1(n626), .A2(n625), .A3(n921), .Y(n627) );
  AO22X1_RVT U1027 ( .A1(opb[0]), .A2(n938), .A3(n917), .A4(n627), .Y(n628) );
  AO21X1_RVT U1028 ( .A1(n629), .A2(n916), .A3(n628), .Y(aligned_b_c[3]) );
  NOR2X0_RVT U1029 ( .A1(exp_s2[6]), .A2(n1321), .Y(n698) );
  NOR2X0_RVT U1030 ( .A1(exp_s2[4]), .A2(n1341), .Y(n683) );
  NOR2X0_RVT U1031 ( .A1(n688), .A2(n683), .Y(n679) );
  MUX21X2_RVT U1032 ( .A1(n1337), .A2(n1338), .S0(n1343), .Y(n1108) );
  NAND2X0_RVT U1033 ( .A1(n1108), .A2(n630), .Y(n632) );
  NAND2X0_RVT U1034 ( .A1(n679), .A2(n818), .Y(n697) );
  OR2X1_RVT U1035 ( .A1(n698), .A2(n697), .Y(n681) );
  HADDX1_RVT U1036 ( .A0(exp_s2[3]), .B0(n1126), .C1(n677), .SO(n674) );
  AND2X1_RVT U1037 ( .A1(n1321), .A2(n643), .Y(n649) );
  NAND3X0_RVT U1038 ( .A1(n649), .A2(n648), .A3(n647), .Y(n650) );
  AO21X1_RVT U1039 ( .A1(n652), .A2(n651), .A3(n650), .Y(n653) );
  AND2X1_RVT U1040 ( .A1(exp_s2[2]), .A2(n665), .Y(n673) );
  NBUFFX8_RVT U1041 ( .A(sum_s2[11]), .Y(n667) );
  NAND2X0_RVT U1042 ( .A1(n1125), .A2(n1116), .Y(n658) );
  MUX21X1_RVT U1043 ( .A1(n1282), .A2(n1290), .S0(n667), .Y(n1139) );
  MUX21X1_RVT U1044 ( .A1(sum_s2[5]), .A2(sum_s2[6]), .S0(n667), .Y(n1121) );
  NAND2X0_RVT U1045 ( .A1(exp_s2[0]), .A2(n667), .Y(n820) );
  INVX0_RVT U1046 ( .A(n455), .Y(n668) );
  NAND2X0_RVT U1047 ( .A1(n674), .A2(n673), .Y(n829) );
  NAND2X0_RVT U1048 ( .A1(n1336), .A2(n677), .Y(n817) );
  NAND2X0_RVT U1049 ( .A1(exp_s2[5]), .A2(n1312), .Y(n689) );
  OAI21X1_RVT U1050 ( .A1(n693), .A2(n688), .A3(n689), .Y(n678) );
  NAND2X0_RVT U1051 ( .A1(exp_s2[6]), .A2(n1321), .Y(n699) );
  OA21X1_RVT U1052 ( .A1(n698), .A2(n696), .A3(n699), .Y(n680) );
  OA21X1_RVT U1053 ( .A1(n681), .A2(n458), .A3(n680), .Y(n682) );
  XNOR2X2_RVT U1054 ( .A1(n682), .A2(n460), .Y(exp_norm_c[8]) );
  NAND2X0_RVT U1055 ( .A1(n694), .A2(n818), .Y(n687) );
  AOI21X1_RVT U1056 ( .A1(n685), .A2(n694), .A3(n684), .Y(n686) );
  OA21X1_RVT U1057 ( .A1(n687), .A2(n816), .A3(n686), .Y(n691) );
  INVX0_RVT U1058 ( .A(n688), .Y(n690) );
  XNOR2X2_RVT U1059 ( .A1(n691), .A2(n504), .Y(exp_norm_c[6]) );
  INVX0_RVT U1060 ( .A(n698), .Y(n700) );
  XNOR2X2_RVT U1061 ( .A1(n701), .A2(n503), .Y(exp_norm_c[7]) );
  XNOR2X1_RVT U1062 ( .A1(n702), .A2(opb[15]), .Y(n421) );
  AND3X1_RVT U1063 ( .A1(exp_s3[1]), .A2(exp_s3[2]), .A3(exp_s3[4]), .Y(n705)
         );
  AND2X1_RVT U1064 ( .A1(exp_s3[7]), .A2(exp_s3[3]), .Y(n704) );
  AND2X1_RVT U1065 ( .A1(exp_s3[5]), .A2(exp_s3[6]), .Y(n703) );
  NAND3X0_RVT U1066 ( .A1(n705), .A2(n704), .A3(n703), .Y(n706) );
  NAND4X0_RVT U1067 ( .A1(magnitude_s3[3]), .A2(magnitude_s3[6]), .A3(
        magnitude_s3[8]), .A4(magnitude_s3[7]), .Y(n708) );
  AND2X1_RVT U1068 ( .A1(magnitude_s3[4]), .A2(magnitude_s3[5]), .Y(n714) );
  NAND3X0_RVT U1069 ( .A1(n714), .A2(magnitude_s3[9]), .A3(magnitude_s3[10]), 
        .Y(n707) );
  NOR4X0_RVT U1070 ( .A1(n708), .A2(n1344), .A3(n707), .A4(n706), .Y(n709) );
  OR2X1_RVT U1071 ( .A1(n723), .A2(n709), .Y(n713) );
  INVX0_RVT U1072 ( .A(n713), .Y(n710) );
  INVX1_RVT U1073 ( .A(n1345), .Y(n1335) );
  MUX21X1_RVT U1074 ( .A1(opa[9]), .A2(opb[9]), .S0(n851), .Y(exp_c[2]) );
  MUX21X1_RVT U1075 ( .A1(opa[10]), .A2(opb[10]), .S0(n851), .Y(exp_c[3]) );
  MUX21X1_RVT U1076 ( .A1(opa[11]), .A2(opb[11]), .S0(n851), .Y(exp_c[4]) );
  MUX21X1_RVT U1077 ( .A1(opa[8]), .A2(opb[8]), .S0(n851), .Y(exp_c[1]) );
  MUX21X1_RVT U1078 ( .A1(opa[12]), .A2(opb[12]), .S0(n851), .Y(exp_c[5]) );
  MUX21X1_RVT U1079 ( .A1(n712), .A2(n711), .S0(n851), .Y(exp_c[0]) );
  NAND2X0_RVT U1080 ( .A1(magnitude_s3[8]), .A2(magnitude_s3[7]), .Y(n719) );
  INVX0_RVT U1081 ( .A(n714), .Y(n718) );
  OR3X1_RVT U1082 ( .A1(magnitude_s3[3]), .A2(magnitude_s3[1]), .A3(
        magnitude_s3[0]), .Y(n715) );
  NAND3X0_RVT U1083 ( .A1(n715), .A2(magnitude_s3[2]), .A3(n1291), .Y(n717) );
  OA21X1_RVT U1084 ( .A1(magnitude_s3[9]), .A2(n720), .A3(n1346), .Y(n728) );
  INVX0_RVT U1085 ( .A(n721), .Y(n725) );
  OA21X1_RVT U1086 ( .A1(n723), .A2(n722), .A3(n1291), .Y(n724) );
  MUX21X1_RVT U1087 ( .A1(n725), .A2(n724), .S0(n1323), .Y(n1203) );
  OR2X1_RVT U1088 ( .A1(n1345), .A2(n1203), .Y(n1197) );
  AO21X1_RVT U1089 ( .A1(bypass_s3), .A2(bypass_result_s3[6]), .A3(n726), .Y(
        n727) );
  XNOR2X1_RVT U1090 ( .A1(n1298), .A2(aligned_b_s1[0]), .Y(\C1/DATA2_0 ) );
  MUX21X1_RVT U1091 ( .A1(sign_s2), .A2(special_result_s2[15]), .S0(special_s2), .Y(N485) );
  MUX21X1_RVT U1092 ( .A1(sign_s3), .A2(bypass_result_s3[15]), .S0(bypass_s3), 
        .Y(final_result_c[15]) );
  OR2X1_RVT U1093 ( .A1(exp_s3[5]), .A2(exp_s3[3]), .Y(n731) );
  AND2X1_RVT U1094 ( .A1(n1329), .A2(exp_s3[0]), .Y(n729) );
  NAND4X0_RVT U1095 ( .A1(n729), .A2(n1320), .A3(n1332), .A4(n1317), .Y(n730)
         );
  NOR4X0_RVT U1096 ( .A1(exp_s3[7]), .A2(exp_s3[2]), .A3(n731), .A4(n730), .Y(
        n1177) );
  INVX0_RVT U1097 ( .A(n1177), .Y(n732) );
  NOR2X0_RVT U1098 ( .A1(n732), .A2(n1176), .Y(n1202) );
  AND2X1_RVT U1099 ( .A1(n1202), .A2(n733), .Y(n734) );
  AND2X1_RVT U1100 ( .A1(n1205), .A2(n734), .Y(underflow_c) );
  NOR2X0_RVT U1101 ( .A1(aligned_b_s1[5]), .A2(aligned_a_s1[5]), .Y(n942) );
  NOR2X0_RVT U1102 ( .A1(aligned_b_s1[4]), .A2(aligned_a_s1[4]), .Y(n940) );
  NOR2X0_RVT U1103 ( .A1(n942), .A2(n940), .Y(n1027) );
  NOR2X0_RVT U1104 ( .A1(aligned_b_s1[7]), .A2(aligned_a_s1[7]), .Y(n1036) );
  NOR2X0_RVT U1105 ( .A1(aligned_b_s1[6]), .A2(aligned_a_s1[6]), .Y(n1032) );
  NOR2X0_RVT U1106 ( .A1(n1036), .A2(n1032), .Y(n738) );
  NAND2X0_RVT U1107 ( .A1(n1027), .A2(n738), .Y(n740) );
  NAND2X0_RVT U1108 ( .A1(aligned_b_s1[0]), .A2(aligned_a_s1[0]), .Y(n1096) );
  NOR2X0_RVT U1109 ( .A1(aligned_b_s1[1]), .A2(aligned_a_s1[1]), .Y(n1093) );
  NAND2X0_RVT U1110 ( .A1(aligned_b_s1[1]), .A2(aligned_a_s1[1]), .Y(n1094) );
  NOR2X0_RVT U1111 ( .A1(aligned_b_s1[2]), .A2(aligned_a_s1[2]), .Y(n1082) );
  NOR2X0_RVT U1112 ( .A1(aligned_b_s1[3]), .A2(aligned_a_s1[3]), .Y(n1065) );
  NOR2X0_RVT U1113 ( .A1(n1082), .A2(n1065), .Y(n736) );
  NAND2X0_RVT U1114 ( .A1(aligned_b_s1[2]), .A2(aligned_a_s1[2]), .Y(n1083) );
  NAND2X0_RVT U1115 ( .A1(aligned_b_s1[3]), .A2(aligned_a_s1[3]), .Y(n1066) );
  OAI21X1_RVT U1116 ( .A1(n1083), .A2(n1065), .A3(n1066), .Y(n735) );
  AOI21X1_RVT U1117 ( .A1(n1064), .A2(n736), .A3(n735), .Y(n759) );
  NAND2X0_RVT U1118 ( .A1(aligned_b_s1[4]), .A2(aligned_a_s1[4]), .Y(n960) );
  NAND2X0_RVT U1119 ( .A1(aligned_b_s1[5]), .A2(aligned_a_s1[5]), .Y(n943) );
  NAND2X0_RVT U1120 ( .A1(aligned_b_s1[6]), .A2(aligned_a_s1[6]), .Y(n1030) );
  NAND2X0_RVT U1121 ( .A1(aligned_b_s1[7]), .A2(aligned_a_s1[7]), .Y(n1037) );
  OAI21X1_RVT U1122 ( .A1(n1030), .A2(n1036), .A3(n1037), .Y(n737) );
  AOI21X1_RVT U1123 ( .A1(n1029), .A2(n738), .A3(n737), .Y(n739) );
  NOR2X0_RVT U1124 ( .A1(aligned_b_s1[8]), .A2(aligned_a_s1[8]), .Y(n1001) );
  NOR2X0_RVT U1125 ( .A1(aligned_b_s1[9]), .A2(aligned_a_s1[9]), .Y(n1003) );
  NOR2X0_RVT U1126 ( .A1(n1001), .A2(n1003), .Y(n968) );
  AND2X1_RVT U1127 ( .A1(n968), .A2(n499), .Y(n743) );
  NAND2X0_RVT U1128 ( .A1(aligned_b_s1[8]), .A2(aligned_a_s1[8]), .Y(n1017) );
  NAND2X0_RVT U1129 ( .A1(aligned_b_s1[9]), .A2(aligned_a_s1[9]), .Y(n1004) );
  OAI21X1_RVT U1130 ( .A1(n1017), .A2(n1003), .A3(n1004), .Y(n967) );
  NAND2X0_RVT U1131 ( .A1(aligned_b_s1[10]), .A2(aligned_a_s1[10]), .Y(n969)
         );
  INVX0_RVT U1132 ( .A(n969), .Y(n741) );
  AO21X1_RVT U1133 ( .A1(n967), .A2(n499), .A3(n741), .Y(n742) );
  AOI21X1_RVT U1134 ( .A1(n1019), .A2(n743), .A3(n742), .Y(n744) );
  NOR2X0_RVT U1135 ( .A1(n744), .A2(n810), .Y(sum_c[11]) );
  INVX0_RVT U1136 ( .A(n745), .Y(n748) );
  OAI22X1_RVT U1137 ( .A1(n748), .A2(n747), .A3(n746), .A4(n851), .Y(exp_c[6])
         );
  AND2X1_RVT U1138 ( .A1(n583), .A2(n846), .Y(aligned_a_c[10]) );
  NBUFFX2_RVT U1139 ( .A(n489), .Y(n749) );
  OR2X2_RVT U1140 ( .A1(n749), .A2(n750), .Y(n1142) );
  OR2X2_RVT U1141 ( .A1(n750), .A2(n822), .Y(n1144) );
  OAI21X2_RVT U1142 ( .A1(n476), .A2(n1158), .A3(n758), .Y(n1280) );
  INVX1_RVT U1143 ( .A(n810), .Y(n1166) );
  AOI21X1_RVT U1144 ( .A1(n1035), .A2(n1027), .A3(n1029), .Y(n761) );
  INVX0_RVT U1145 ( .A(n1032), .Y(n760) );
  NAND2X0_RVT U1146 ( .A1(n760), .A2(n1030), .Y(n781) );
  XOR2X1_RVT U1147 ( .A1(n761), .A2(n781), .Y(n815) );
  NOR2X0_RVT U1148 ( .A1(aligned_b_s1[10]), .A2(n1315), .Y(n762) );
  NOR2X0_RVT U1149 ( .A1(aligned_b_s1[9]), .A2(n1283), .Y(n804) );
  OR2X1_RVT U1150 ( .A1(n762), .A2(n804), .Y(n773) );
  INVX0_RVT U1151 ( .A(n773), .Y(n764) );
  NOR2X0_RVT U1152 ( .A1(aligned_a_s1[8]), .A2(n1308), .Y(n787) );
  NOR2X0_RVT U1153 ( .A1(aligned_a_s1[9]), .A2(n1306), .Y(n786) );
  INVX0_RVT U1154 ( .A(n762), .Y(n805) );
  NOR2X0_RVT U1155 ( .A1(aligned_a_s1[10]), .A2(n1307), .Y(n806) );
  AO21X1_RVT U1156 ( .A1(n786), .A2(n805), .A3(n806), .Y(n763) );
  AO21X1_RVT U1157 ( .A1(n764), .A2(n787), .A3(n763), .Y(n1169) );
  NOR2X0_RVT U1158 ( .A1(aligned_a_s1[7]), .A2(n1309), .Y(n973) );
  NOR2X0_RVT U1159 ( .A1(aligned_a_s1[6]), .A2(n1303), .Y(n1044) );
  NOR2X0_RVT U1160 ( .A1(n973), .A2(n1044), .Y(n975) );
  NOR2X0_RVT U1161 ( .A1(aligned_a_s1[0]), .A2(n1292), .Y(n1098) );
  NOR2X0_RVT U1162 ( .A1(aligned_a_s1[1]), .A2(n1293), .Y(n766) );
  NAND2X0_RVT U1163 ( .A1(aligned_a_s1[1]), .A2(n1293), .Y(n765) );
  NOR2X0_RVT U1164 ( .A1(aligned_a_s1[2]), .A2(n1295), .Y(n1071) );
  NOR2X0_RVT U1165 ( .A1(aligned_a_s1[3]), .A2(n1313), .Y(n768) );
  NOR2X0_RVT U1166 ( .A1(n1071), .A2(n768), .Y(n770) );
  NAND2X0_RVT U1167 ( .A1(aligned_a_s1[2]), .A2(n1295), .Y(n1070) );
  NAND2X0_RVT U1168 ( .A1(aligned_a_s1[3]), .A2(n1313), .Y(n767) );
  AOI21X1_RVT U1169 ( .A1(n1069), .A2(n770), .A3(n769), .Y(n977) );
  OA22X1_RVT U1170 ( .A1(aligned_a_s1[4]), .A2(n1311), .A3(aligned_a_s1[5]), 
        .A4(n1314), .Y(n971) );
  NAND2X0_RVT U1171 ( .A1(aligned_a_s1[4]), .A2(n1311), .Y(n946) );
  NOR2X0_RVT U1172 ( .A1(aligned_a_s1[5]), .A2(n1314), .Y(n771) );
  NAND2X0_RVT U1173 ( .A1(aligned_a_s1[5]), .A2(n1314), .Y(n783) );
  AOI21X1_RVT U1174 ( .A1(n1047), .A2(n971), .A3(n1041), .Y(n812) );
  NOR2X0_RVT U1175 ( .A1(aligned_b_s1[6]), .A2(n1302), .Y(n1055) );
  NAND2X0_RVT U1176 ( .A1(aligned_b_s1[7]), .A2(n1301), .Y(n985) );
  AO22X1_RVT U1177 ( .A1(n1308), .A2(aligned_a_s1[8]), .A3(aligned_a_s1[7]), 
        .A4(n1309), .Y(n785) );
  AO21X1_RVT U1178 ( .A1(n1055), .A2(n985), .A3(n785), .Y(n772) );
  NOR2X0_RVT U1179 ( .A1(n773), .A2(n772), .Y(n774) );
  OA21X1_RVT U1180 ( .A1(n791), .A2(n812), .A3(n774), .Y(n1167) );
  NOR2X0_RVT U1181 ( .A1(aligned_b_s1[0]), .A2(n1298), .Y(n1099) );
  NOR2X0_RVT U1182 ( .A1(aligned_b_s1[1]), .A2(n1305), .Y(n795) );
  NAND2X0_RVT U1183 ( .A1(aligned_b_s1[1]), .A2(n1305), .Y(n775) );
  NOR2X0_RVT U1184 ( .A1(aligned_b_s1[2]), .A2(n1300), .Y(n1076) );
  NOR2X0_RVT U1185 ( .A1(aligned_b_s1[3]), .A2(n1299), .Y(n776) );
  NOR2X0_RVT U1186 ( .A1(n1076), .A2(n776), .Y(n778) );
  NAND2X0_RVT U1187 ( .A1(aligned_b_s1[2]), .A2(n1300), .Y(n1075) );
  NAND2X0_RVT U1188 ( .A1(aligned_b_s1[3]), .A2(n1299), .Y(n796) );
  OAI21X1_RVT U1189 ( .A1(n1075), .A2(n776), .A3(n796), .Y(n777) );
  AOI21X1_RVT U1190 ( .A1(n1074), .A2(n778), .A3(n777), .Y(n990) );
  NOR2X0_RVT U1191 ( .A1(aligned_b_s1[4]), .A2(n1297), .Y(n951) );
  NOR2X0_RVT U1192 ( .A1(aligned_b_s1[5]), .A2(n1296), .Y(n780) );
  NOR2X0_RVT U1193 ( .A1(n951), .A2(n780), .Y(n1050) );
  NAND2X0_RVT U1194 ( .A1(aligned_b_s1[4]), .A2(n1297), .Y(n952) );
  NAND2X0_RVT U1195 ( .A1(aligned_b_s1[5]), .A2(n1296), .Y(n779) );
  AOI21X1_RVT U1196 ( .A1(n1058), .A2(n1050), .A3(n1052), .Y(n782) );
  INVX0_RVT U1197 ( .A(n783), .Y(n784) );
  OR3X1_RVT U1198 ( .A1(n784), .A2(n1055), .A3(n785), .Y(n802) );
  INVX0_RVT U1199 ( .A(n785), .Y(n790) );
  NAND3X0_RVT U1200 ( .A1(n788), .A2(n980), .A3(n1007), .Y(n789) );
  AO21X1_RVT U1201 ( .A1(n791), .A2(n790), .A3(n789), .Y(n792) );
  AO21X1_RVT U1202 ( .A1(n793), .A2(n1040), .A3(n792), .Y(n809) );
  AO22X1_RVT U1203 ( .A1(n1313), .A2(aligned_a_s1[3]), .A3(aligned_a_s1[4]), 
        .A4(n1311), .Y(n794) );
  AO21X1_RVT U1204 ( .A1(n1076), .A2(n796), .A3(n794), .Y(n803) );
  NOR2X0_RVT U1205 ( .A1(n1099), .A2(n795), .Y(n800) );
  INVX0_RVT U1206 ( .A(n796), .Y(n798) );
  AO22X1_RVT U1207 ( .A1(n1300), .A2(aligned_b_s1[2]), .A3(aligned_b_s1[1]), 
        .A4(n1305), .Y(n797) );
  OR2X1_RVT U1208 ( .A1(n798), .A2(n797), .Y(n799) );
  NOR2X0_RVT U1209 ( .A1(n800), .A2(n799), .Y(n801) );
  NOR3X0_RVT U1210 ( .A1(n803), .A2(n802), .A3(n801), .Y(n808) );
  OA21X1_RVT U1211 ( .A1(n993), .A2(n806), .A3(n805), .Y(n807) );
  AND2X1_RVT U1212 ( .A1(n1170), .A2(n810), .Y(n1103) );
  XOR2X1_RVT U1213 ( .A1(n812), .A2(n811), .Y(n813) );
  AO222X1_RVT U1214 ( .A1(n1166), .A2(n815), .A3(n1172), .A4(n814), .A5(n1103), 
        .A6(n813), .Y(n1294) );
  NAND2X0_RVT U1215 ( .A1(n818), .A2(n817), .Y(n819) );
  XOR2X2_RVT U1216 ( .A1(n457), .A2(n819), .Y(exp_norm_c[4]) );
  NAND2X0_RVT U1217 ( .A1(n666), .A2(n820), .Y(n821) );
  INVX1_RVT U1218 ( .A(n833), .Y(n826) );
  AO21X1_RVT U1219 ( .A1(n827), .A2(n826), .A3(n825), .Y(n832) );
  INVX0_RVT U1220 ( .A(n828), .Y(n830) );
  NAND2X0_RVT U1221 ( .A1(n830), .A2(n829), .Y(n831) );
  XNOR2X2_RVT U1222 ( .A1(n832), .A2(n831), .Y(exp_norm_c[3]) );
  NAND2X0_RVT U1223 ( .A1(n826), .A2(n824), .Y(n834) );
  NBUFFX2_RVT U1224 ( .A(n835), .Y(n836) );
  NAND2X0_RVT U1225 ( .A1(n838), .A2(n837), .Y(n840) );
  OAI22X1_RVT U1226 ( .A1(n855), .A2(n847), .A3(n425), .A4(n1258), .Y(n883) );
  AO22X1_RVT U1227 ( .A1(opa[6]), .A2(n583), .A3(n890), .A4(n883), .Y(
        aligned_a_c[9]) );
  OAI21X1_RVT U1228 ( .A1(n878), .A2(n1258), .A3(n842), .Y(n908) );
  AO22X1_RVT U1229 ( .A1(opa[5]), .A2(n583), .A3(n890), .A4(n908), .Y(
        aligned_a_c[8]) );
  OAI22X1_RVT U1230 ( .A1(n858), .A2(n855), .A3(n854), .A4(n425), .Y(n844) );
  AO21X1_RVT U1231 ( .A1(opa[6]), .A2(n860), .A3(n844), .Y(n845) );
  AO21X1_RVT U1232 ( .A1(n846), .A2(n896), .A3(n845), .Y(n865) );
  AO22X1_RVT U1233 ( .A1(opa[4]), .A2(n583), .A3(n890), .A4(n865), .Y(
        aligned_a_c[7]) );
  OAI22X1_RVT U1234 ( .A1(n862), .A2(n855), .A3(n847), .A4(n843), .Y(n849) );
  OAI22X1_RVT U1235 ( .A1(n858), .A2(n425), .A3(n854), .A4(n878), .Y(n848) );
  OAI22X1_RVT U1236 ( .A1(n869), .A2(n855), .A3(n854), .A4(n843), .Y(n857) );
  OAI22X1_RVT U1237 ( .A1(n862), .A2(n425), .A3(n858), .A4(n878), .Y(n856) );
  AO222X1_RVT U1238 ( .A1(n583), .A2(opa[2]), .A3(n883), .A4(n866), .A5(n881), 
        .A6(n890), .Y(aligned_a_c[5]) );
  OR2X1_RVT U1239 ( .A1(n869), .A2(n878), .Y(n864) );
  INVX0_RVT U1240 ( .A(opa[1]), .Y(n880) );
  OR2X1_RVT U1241 ( .A1(n880), .A2(n425), .Y(n863) );
  NAND3X0_RVT U1242 ( .A1(n864), .A2(n863), .A3(n899), .Y(n868) );
  INVX0_RVT U1243 ( .A(opa[0]), .Y(n879) );
  OAI222X1_RVT U1244 ( .A1(n869), .A2(n843), .A3(n879), .A4(n425), .A5(n880), 
        .A6(n878), .Y(n877) );
  OR2X1_RVT U1245 ( .A1(n894), .A2(n872), .Y(n874) );
  INVX0_RVT U1246 ( .A(n907), .Y(n873) );
  OAI22X1_RVT U1247 ( .A1(n880), .A2(n843), .A3(n879), .A4(n878), .Y(n889) );
  INVX0_RVT U1248 ( .A(n894), .Y(n882) );
  NAND2X0_RVT U1249 ( .A1(n883), .A2(n882), .Y(n885) );
  OR2X1_RVT U1250 ( .A1(opa[1]), .A2(opa[0]), .Y(n891) );
  OR2X1_RVT U1251 ( .A1(n891), .A2(opa[5]), .Y(n893) );
  OR2X1_RVT U1252 ( .A1(opa[3]), .A2(opa[2]), .Y(n892) );
  OR3X1_RVT U1253 ( .A1(opa[4]), .A2(n893), .A3(n892), .Y(n905) );
  OR2X1_RVT U1254 ( .A1(opa[6]), .A2(n905), .Y(n1251) );
  NOR2X0_RVT U1255 ( .A1(opa[1]), .A2(opa[0]), .Y(n898) );
  NAND2X0_RVT U1256 ( .A1(n906), .A2(opa[2]), .Y(n897) );
  OR2X1_RVT U1257 ( .A1(n906), .A2(n905), .Y(n909) );
  OAI21X2_RVT U1258 ( .A1(n909), .A2(n908), .A3(n907), .Y(n910) );
  NOR2X0_RVT U1259 ( .A1(n1259), .A2(n913), .Y(aligned_b_c[10]) );
  OR2X1_RVT U1260 ( .A1(opb[1]), .A2(opb[0]), .Y(n920) );
  OR2X1_RVT U1261 ( .A1(n920), .A2(opb[5]), .Y(n919) );
  OR2X1_RVT U1262 ( .A1(opb[3]), .A2(opb[2]), .Y(n918) );
  OR3X1_RVT U1263 ( .A1(opb[4]), .A2(n919), .A3(n918), .Y(n931) );
  OR2X1_RVT U1264 ( .A1(opb[6]), .A2(n931), .Y(n1250) );
  AO21X1_RVT U1265 ( .A1(n932), .A2(opb[2]), .A3(n920), .Y(n924) );
  AOI22X1_RVT U1266 ( .A1(opb[0]), .A2(n927), .A3(n926), .A4(n925), .Y(n928)
         );
  OR2X1_RVT U1267 ( .A1(n932), .A2(n931), .Y(n935) );
  OAI21X1_RVT U1268 ( .A1(n935), .A2(n934), .A3(n933), .Y(n936) );
  AO22X1_RVT U1269 ( .A1(n1259), .A2(n1262), .A3(n937), .A4(n936), .Y(n939) );
  INVX0_RVT U1270 ( .A(n960), .Y(n941) );
  AOI21X1_RVT U1271 ( .A1(n1035), .A2(n961), .A3(n941), .Y(n945) );
  INVX0_RVT U1272 ( .A(n942), .Y(n944) );
  NAND2X0_RVT U1273 ( .A1(n944), .A2(n943), .Y(n949) );
  XOR2X1_RVT U1274 ( .A1(n945), .A2(n949), .Y(n959) );
  OR2X1_RVT U1275 ( .A1(aligned_a_s1[4]), .A2(n1311), .Y(n948) );
  INVX0_RVT U1276 ( .A(n946), .Y(n947) );
  AOI21X1_RVT U1277 ( .A1(n1047), .A2(n948), .A3(n947), .Y(n950) );
  INVX0_RVT U1278 ( .A(n951), .Y(n954) );
  INVX0_RVT U1279 ( .A(n952), .Y(n953) );
  AOI21X1_RVT U1280 ( .A1(n1058), .A2(n954), .A3(n953), .Y(n956) );
  AO222X1_RVT U1281 ( .A1(n1166), .A2(n959), .A3(n1103), .A4(n958), .A5(n957), 
        .A6(n1172), .Y(sum_c[5]) );
  NAND2X0_RVT U1282 ( .A1(n961), .A2(n960), .Y(n962) );
  XNOR2X1_RVT U1283 ( .A1(n1035), .A2(n962), .Y(n966) );
  XNOR2X1_RVT U1284 ( .A1(n1047), .A2(n963), .Y(n965) );
  XNOR2X1_RVT U1285 ( .A1(n1058), .A2(n963), .Y(n964) );
  AO222X1_RVT U1286 ( .A1(n1166), .A2(n966), .A3(n1103), .A4(n965), .A5(n964), 
        .A6(n1172), .Y(sum_c[4]) );
  AOI21X1_RVT U1287 ( .A1(n1019), .A2(n968), .A3(n967), .Y(n970) );
  NAND2X0_RVT U1288 ( .A1(n499), .A2(n969), .Y(n983) );
  NAND2X0_RVT U1289 ( .A1(n975), .A2(n971), .Y(n978) );
  NAND2X0_RVT U1290 ( .A1(aligned_a_s1[6]), .A2(n1303), .Y(n1042) );
  NAND2X0_RVT U1291 ( .A1(aligned_a_s1[7]), .A2(n1309), .Y(n972) );
  OAI21X1_RVT U1292 ( .A1(n1042), .A2(n973), .A3(n972), .Y(n974) );
  AOI21X1_RVT U1293 ( .A1(n1041), .A2(n975), .A3(n974), .Y(n976) );
  AND2X1_RVT U1294 ( .A1(n980), .A2(n1007), .Y(n982) );
  AO21X1_RVT U1295 ( .A1(n980), .A2(n979), .A3(n506), .Y(n981) );
  AOI21X1_RVT U1296 ( .A1(n1021), .A2(n982), .A3(n981), .Y(n984) );
  NOR2X0_RVT U1297 ( .A1(aligned_b_s1[7]), .A2(n1301), .Y(n986) );
  NOR2X0_RVT U1298 ( .A1(n986), .A2(n1055), .Y(n988) );
  NAND2X0_RVT U1299 ( .A1(n988), .A2(n1050), .Y(n991) );
  NAND2X0_RVT U1300 ( .A1(aligned_b_s1[6]), .A2(n1302), .Y(n1053) );
  OAI21X1_RVT U1301 ( .A1(n1053), .A2(n986), .A3(n985), .Y(n987) );
  AOI21X1_RVT U1302 ( .A1(n1052), .A2(n988), .A3(n987), .Y(n989) );
  OR2X1_RVT U1303 ( .A1(aligned_b_s1[8]), .A2(n1319), .Y(n1011) );
  AND2X1_RVT U1304 ( .A1(n993), .A2(n1011), .Y(n995) );
  AND2X1_RVT U1305 ( .A1(aligned_b_s1[8]), .A2(n1319), .Y(n1010) );
  AO21X1_RVT U1306 ( .A1(n993), .A2(n1010), .A3(n992), .Y(n994) );
  AOI21X1_RVT U1307 ( .A1(n1023), .A2(n995), .A3(n994), .Y(n997) );
  AO222X1_RVT U1308 ( .A1(n1166), .A2(n1000), .A3(n1103), .A4(n999), .A5(n998), 
        .A6(n1172), .Y(sum_c[10]) );
  INVX0_RVT U1309 ( .A(n1017), .Y(n1002) );
  AOI21X1_RVT U1310 ( .A1(n1019), .A2(n1018), .A3(n1002), .Y(n1006) );
  INVX0_RVT U1311 ( .A(n1003), .Y(n1005) );
  NAND2X0_RVT U1312 ( .A1(n1005), .A2(n1004), .Y(n1008) );
  AOI21X1_RVT U1313 ( .A1(n1021), .A2(n1007), .A3(n979), .Y(n1009) );
  AOI21X1_RVT U1314 ( .A1(n1023), .A2(n1011), .A3(n1010), .Y(n1013) );
  AO222X1_RVT U1315 ( .A1(n1166), .A2(n1016), .A3(n1103), .A4(n1015), .A5(
        n1014), .A6(n1172), .Y(sum_c[9]) );
  NAND2X0_RVT U1316 ( .A1(n1018), .A2(n1017), .Y(n1020) );
  XNOR2X1_RVT U1317 ( .A1(n1019), .A2(n1020), .Y(n1026) );
  XNOR2X1_RVT U1318 ( .A1(n1021), .A2(n1022), .Y(n1025) );
  XNOR2X1_RVT U1319 ( .A1(n1023), .A2(n1022), .Y(n1024) );
  AO222X1_RVT U1320 ( .A1(n1166), .A2(n1026), .A3(n1103), .A4(n1025), .A5(
        n1024), .A6(n1172), .Y(sum_c[8]) );
  INVX0_RVT U1321 ( .A(n1027), .Y(n1028) );
  NOR2X0_RVT U1322 ( .A1(n1032), .A2(n1028), .Y(n1034) );
  INVX0_RVT U1323 ( .A(n1029), .Y(n1031) );
  OAI21X1_RVT U1324 ( .A1(n1032), .A2(n1031), .A3(n1030), .Y(n1033) );
  AOI21X1_RVT U1325 ( .A1(n1035), .A2(n1034), .A3(n1033), .Y(n1039) );
  INVX0_RVT U1326 ( .A(n1036), .Y(n1038) );
  NAND2X0_RVT U1327 ( .A1(n1038), .A2(n1037), .Y(n1048) );
  XOR2X1_RVT U1328 ( .A1(n1039), .A2(n1048), .Y(n1063) );
  NOR2X0_RVT U1329 ( .A1(n1044), .A2(n1040), .Y(n1046) );
  INVX0_RVT U1330 ( .A(n1041), .Y(n1043) );
  OAI21X1_RVT U1331 ( .A1(n1044), .A2(n1043), .A3(n1042), .Y(n1045) );
  AOI21X1_RVT U1332 ( .A1(n1047), .A2(n1046), .A3(n1045), .Y(n1049) );
  INVX0_RVT U1333 ( .A(n1050), .Y(n1051) );
  NOR2X0_RVT U1334 ( .A1(n1055), .A2(n1051), .Y(n1057) );
  INVX0_RVT U1335 ( .A(n1052), .Y(n1054) );
  OAI21X1_RVT U1336 ( .A1(n1055), .A2(n1054), .A3(n1053), .Y(n1056) );
  AOI21X1_RVT U1337 ( .A1(n1058), .A2(n1057), .A3(n1056), .Y(n1060) );
  AO222X1_RVT U1338 ( .A1(n1166), .A2(n1063), .A3(n1103), .A4(n1062), .A5(
        n1061), .A6(n1172), .Y(sum_c[7]) );
  INVX0_RVT U1339 ( .A(n1065), .Y(n1067) );
  NAND2X0_RVT U1340 ( .A1(n1067), .A2(n1066), .Y(n1072) );
  XNOR2X1_RVT U1341 ( .A1(n1068), .A2(n1072), .Y(n1081) );
  XNOR2X1_RVT U1342 ( .A1(n1073), .A2(n1077), .Y(n1080) );
  XNOR2X1_RVT U1343 ( .A1(n1078), .A2(n1077), .Y(n1079) );
  AO222X1_RVT U1344 ( .A1(n1166), .A2(n1081), .A3(n1103), .A4(n1080), .A5(
        n1079), .A6(n1172), .Y(sum_c[3]) );
  INVX0_RVT U1345 ( .A(n1082), .Y(n1084) );
  NAND2X0_RVT U1346 ( .A1(n1084), .A2(n1083), .Y(n1086) );
  XOR2X1_RVT U1347 ( .A1(n1085), .A2(n1086), .Y(n1092) );
  XOR2X1_RVT U1348 ( .A1(n1087), .A2(n1088), .Y(n1091) );
  XOR2X1_RVT U1349 ( .A1(n1089), .A2(n1088), .Y(n1090) );
  AO222X1_RVT U1350 ( .A1(n1166), .A2(n1092), .A3(n1103), .A4(n1091), .A5(
        n1090), .A6(n1172), .Y(sum_c[2]) );
  INVX0_RVT U1351 ( .A(n1093), .Y(n1095) );
  NAND2X0_RVT U1352 ( .A1(n1095), .A2(n1094), .Y(n1097) );
  XOR2X1_RVT U1353 ( .A1(n1097), .A2(n1096), .Y(n1104) );
  XOR2X1_RVT U1354 ( .A1(n1100), .A2(n1098), .Y(n1102) );
  XOR2X1_RVT U1355 ( .A1(n1100), .A2(n1099), .Y(n1101) );
  AO222X1_RVT U1356 ( .A1(n1166), .A2(n1104), .A3(n1103), .A4(n1102), .A5(
        n1101), .A6(n1172), .Y(sum_c[1]) );
  OR4X1_RVT U1357 ( .A1(sum_s2[3]), .A2(sum_s2[1]), .A3(sum_s2[2]), .A4(
        sum_s2[0]), .Y(n1105) );
  OR2X1_RVT U1358 ( .A1(special_s2), .A2(n1106), .Y(N467) );
  NOR3X4_RVT U1359 ( .A1(n1115), .A2(n1114), .A3(n1113), .Y(n1119) );
  INVX0_RVT U1360 ( .A(n1163), .Y(n1164) );
  OR3X1_RVT U1361 ( .A1(n1284), .A2(n1325), .A3(n1166), .Y(n1168) );
  OR3X1_RVT U1362 ( .A1(n1169), .A2(n1168), .A3(n1167), .Y(n1171) );
  MUX21X1_RVT U1363 ( .A1(n1171), .A2(n1334), .S0(n1170), .Y(n1174) );
  NAND2X0_RVT U1364 ( .A1(n1174), .A2(n1173), .Y(sign_c) );
  XNOR2X1_RVT U1365 ( .A1(n1175), .A2(n1304), .Y(n1179) );
  OR2X1_RVT U1366 ( .A1(n1177), .A2(n1176), .Y(n1201) );
  OA21X1_RVT U1367 ( .A1(n1179), .A2(n1198), .A3(n1197), .Y(n1180) );
  XNOR2X1_RVT U1368 ( .A1(n1183), .A2(n1285), .Y(n1181) );
  OA21X1_RVT U1369 ( .A1(n1181), .A2(n1198), .A3(n1197), .Y(n1182) );
  OA21X1_RVT U1370 ( .A1(n1285), .A2(n1183), .A3(n1333), .Y(n1184) );
  OR2X1_RVT U1371 ( .A1(n1185), .A2(n1184), .Y(n1186) );
  OA21X1_RVT U1372 ( .A1(n1186), .A2(n1198), .A3(n1197), .Y(n1187) );
  AO21X1_RVT U1373 ( .A1(n1189), .A2(n1316), .A3(n1188), .Y(n1190) );
  OA21X1_RVT U1374 ( .A1(n1190), .A2(n1198), .A3(n1197), .Y(n1191) );
  XNOR2X1_RVT U1375 ( .A1(n1194), .A2(n1331), .Y(n1192) );
  OA21X1_RVT U1376 ( .A1(n1192), .A2(n1198), .A3(n1197), .Y(n1193) );
  NOR2X0_RVT U1377 ( .A1(n1331), .A2(n1194), .Y(n1196) );
  OA21X1_RVT U1378 ( .A1(n498), .A2(n1198), .A3(n1197), .Y(n1199) );
  NAND2X0_RVT U1379 ( .A1(n1240), .A2(n1310), .Y(n1209) );
  NAND2X0_RVT U1380 ( .A1(n1241), .A2(exp_s3[0]), .Y(n1208) );
  INVX0_RVT U1381 ( .A(n1202), .Y(n1206) );
  AOI22X1_RVT U1382 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1203), 
        .A4(n1335), .Y(n1204) );
  OA21X1_RVT U1383 ( .A1(n1206), .A2(n1205), .A3(n1204), .Y(n1207) );
  NAND3X0_RVT U1384 ( .A1(n1209), .A2(n1208), .A3(n1207), .Y(final_result_c[7]) );
  AND2X1_RVT U1385 ( .A1(special_result_s2[10]), .A2(special_s2), .Y(n1347) );
  XNOR2X1_RVT U1386 ( .A1(n1332), .A2(exp_s3[0]), .Y(n1210) );
  AND2X1_RVT U1387 ( .A1(n1240), .A2(n1210), .Y(n1212) );
  AO22X1_RVT U1388 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[1]), .Y(n1211) );
  OR3X1_RVT U1389 ( .A1(n1212), .A2(n1335), .A3(n1211), .Y(final_result_c[8])
         );
  NAND2X0_RVT U1390 ( .A1(exp_s3[0]), .A2(exp_s3[1]), .Y(n1222) );
  XNOR2X1_RVT U1391 ( .A1(n1216), .A2(n1330), .Y(n1213) );
  AND2X1_RVT U1392 ( .A1(n1240), .A2(n1213), .Y(n1215) );
  AO22X1_RVT U1393 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[2]), .Y(n1214) );
  OR3X1_RVT U1394 ( .A1(n1215), .A2(n1335), .A3(n1214), .Y(final_result_c[9])
         );
  NAND2X0_RVT U1395 ( .A1(exp_s3[2]), .A2(n1216), .Y(n1217) );
  XOR2X1_RVT U1396 ( .A1(n1217), .A2(n1326), .Y(n1218) );
  AND2X1_RVT U1397 ( .A1(n1240), .A2(n1218), .Y(n1220) );
  AO22X1_RVT U1398 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[3]), .Y(n1219) );
  OR3X1_RVT U1399 ( .A1(n1220), .A2(n1335), .A3(n1219), .Y(final_result_c[10])
         );
  NAND2X0_RVT U1400 ( .A1(exp_s3[2]), .A2(exp_s3[3]), .Y(n1221) );
  NOR2X0_RVT U1401 ( .A1(n1222), .A2(n1221), .Y(n1237) );
  XNOR2X1_RVT U1402 ( .A1(n1237), .A2(n1329), .Y(n1223) );
  AND2X1_RVT U1403 ( .A1(n1240), .A2(n1223), .Y(n1225) );
  AO22X1_RVT U1404 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[4]), .Y(n1224) );
  OR3X1_RVT U1405 ( .A1(n1225), .A2(n1335), .A3(n1224), .Y(final_result_c[11])
         );
  NAND2X0_RVT U1406 ( .A1(exp_s3[4]), .A2(n1237), .Y(n1226) );
  XOR2X1_RVT U1407 ( .A1(n1226), .A2(n1327), .Y(n1227) );
  AO22X1_RVT U1408 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[5]), .Y(n1228) );
  OR3X1_RVT U1409 ( .A1(n1229), .A2(n1335), .A3(n1228), .Y(final_result_c[12])
         );
  NAND2X0_RVT U1410 ( .A1(exp_s3[4]), .A2(exp_s3[5]), .Y(n1235) );
  INVX0_RVT U1411 ( .A(n1235), .Y(n1230) );
  NAND2X0_RVT U1412 ( .A1(n1230), .A2(n1237), .Y(n1231) );
  XOR2X1_RVT U1413 ( .A1(n1231), .A2(n1320), .Y(n1232) );
  AND2X1_RVT U1414 ( .A1(n1240), .A2(n1232), .Y(n1234) );
  AO22X1_RVT U1415 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[6]), .Y(n1233) );
  OR3X1_RVT U1416 ( .A1(n1234), .A2(n1335), .A3(n1233), .Y(final_result_c[13])
         );
  NOR2X0_RVT U1417 ( .A1(n1320), .A2(n1235), .Y(n1236) );
  NAND2X0_RVT U1418 ( .A1(n1237), .A2(n1236), .Y(n1238) );
  XOR2X1_RVT U1419 ( .A1(n1238), .A2(n1328), .Y(n1239) );
  AND2X1_RVT U1420 ( .A1(n1240), .A2(n1239), .Y(n1243) );
  AO22X1_RVT U1421 ( .A1(bypass_s3), .A2(bypass_result_s3[10]), .A3(n1241), 
        .A4(exp_s3[7]), .Y(n1242) );
  OR3X1_RVT U1422 ( .A1(n1243), .A2(n1335), .A3(n1242), .Y(final_result_c[14])
         );
  AND2X1_RVT U1423 ( .A1(special_s2), .A2(special_invalid_s2), .Y(N468) );
  NAND4X0_RVT U1424 ( .A1(opa[9]), .A2(opa[8]), .A3(opa[10]), .A4(opa[11]), 
        .Y(n1245) );
  NAND4X0_RVT U1425 ( .A1(opa[14]), .A2(opa[12]), .A3(opa[7]), .A4(opa[13]), 
        .Y(n1244) );
  OR2X1_RVT U1426 ( .A1(n1245), .A2(n1244), .Y(n1274) );
  INVX0_RVT U1427 ( .A(n1274), .Y(n1246) );
  NAND2X0_RVT U1428 ( .A1(n1246), .A2(n1251), .Y(n1255) );
  NAND4X0_RVT U1429 ( .A1(opb[9]), .A2(opb[8]), .A3(opb[10]), .A4(opb[11]), 
        .Y(n1248) );
  NAND4X0_RVT U1430 ( .A1(opb[14]), .A2(opb[12]), .A3(opb[7]), .A4(opb[13]), 
        .Y(n1247) );
  OR2X1_RVT U1431 ( .A1(n1248), .A2(n1247), .Y(n1275) );
  INVX0_RVT U1432 ( .A(n1275), .Y(n1249) );
  NAND2X0_RVT U1433 ( .A1(n1249), .A2(n1250), .Y(n1256) );
  OA22X1_RVT U1434 ( .A1(opa[6]), .A2(n1255), .A3(opb[6]), .A4(n1256), .Y(
        n1254) );
  NOR2X0_RVT U1435 ( .A1(n1250), .A2(n1275), .Y(n1263) );
  NOR2X0_RVT U1436 ( .A1(n1251), .A2(n1274), .Y(n1267) );
  INVX0_RVT U1437 ( .A(opa[15]), .Y(n1253) );
  INVX0_RVT U1438 ( .A(n421), .Y(n1252) );
  AO22X1_RVT U1439 ( .A1(opa[15]), .A2(n421), .A3(n1253), .A4(n1252), .Y(n1265) );
  INVX0_RVT U1440 ( .A(n1265), .Y(n1269) );
  NAND3X0_RVT U1441 ( .A1(n1263), .A2(n1267), .A3(n1269), .Y(n1257) );
  NAND2X0_RVT U1442 ( .A1(n1254), .A2(n1257), .Y(special_invalid_c) );
  NAND3X0_RVT U1443 ( .A1(n1257), .A2(n1256), .A3(n1255), .Y(
        special_result_c[6]) );
  NAND3X0_RVT U1444 ( .A1(n1263), .A2(n421), .A3(n1274), .Y(n1273) );
  AND2X1_RVT U1445 ( .A1(n1259), .A2(n1258), .Y(n1260) );
  NAND3X0_RVT U1446 ( .A1(n1262), .A2(n1261), .A3(n1260), .Y(n1276) );
  NAND2X0_RVT U1447 ( .A1(n1263), .A2(n1267), .Y(n1264) );
  NAND2X0_RVT U1448 ( .A1(n1276), .A2(n1264), .Y(n1266) );
  AO22X1_RVT U1449 ( .A1(n1267), .A2(n1275), .A3(n1266), .A4(n1265), .Y(n1268)
         );
  NAND2X0_RVT U1450 ( .A1(n1268), .A2(opa[15]), .Y(n1272) );
  INVX0_RVT U1451 ( .A(n1276), .Y(n1270) );
  NAND4X0_RVT U1452 ( .A1(n1270), .A2(n1269), .A3(rmode[1]), .A4(rmode[0]), 
        .Y(n1271) );
  NAND3X0_RVT U1453 ( .A1(n1273), .A2(n1272), .A3(n1271), .Y(
        special_result_c[15]) );
  NAND2X0_RVT U1454 ( .A1(n1275), .A2(n1274), .Y(special_result_c[14]) );
  NAND3X0_RVT U1455 ( .A1(n1276), .A2(n1275), .A3(n1274), .Y(special_c) );
  AND2X1_RVT U1456 ( .A1(bypass_s3), .A2(bypass_invalid_s3), .Y(invalid_c) );
  AND2X1_RVT U1457 ( .A1(special_s2), .A2(special_result_s2[6]), .Y(N476) );
endmodule

