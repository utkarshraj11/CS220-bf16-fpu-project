/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : W-2024.09-SP5-4
// Date      : Sun Nov 29 15:02:01 2026
/////////////////////////////////////////////////////////////


module bf16_addsub_pipeline ( clk, opa, opb, subtract, rmode, result, invalid, 
        inexact, overflow, underflow );
  input [15:0] opa;
  input [15:0] opb;
  input [1:0] rmode;
  output [15:0] result;
  input clk, subtract;
  output invalid, inexact, overflow, underflow;
  wire   special_c, special_invalid_c, sign_a_s1, sign_b_s1, sign_c, sign_s2,
         \mode_s2[1] , invalid_c, underflow_c, special_s2, special_invalid_s2,
         special_s1, special_invalid_s1, n436, \C1/DATA2_0 ,
         \DP_OP_138J1_122_6209/n229 , \DP_OP_138J1_122_6209/n226 ,
         \DP_OP_138J1_122_6209/n5 , n437, n438, n439, n440, n441, n442, n443,
         n444, n445, n446, n447, n448, n449, n451, n452, n453, n454, n455,
         n456, n457, n458, n460, n461, n462, n463, n464, n465, n466, n467,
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
         n611, n612, n613, n614, n615, n616, n617, n618, n619, n621, n623,
         n624, n625, n626, n627, n628, n629, n630, n631, n632, n633, n634,
         n635, n636, n637, n638, n639, n640, n641, n642, n643, n644, n645,
         n646, n647, n648, n649, n650, n651, n652, n653, n654, n655, n656,
         n657, n658, n659, n660, n661, n662, n663, n664, n665, n666, n667,
         n668, n669, n670, n671, n672, n673, n674, n675, n676, n677, n678,
         n679, n680, n681, n682, n683, n684, n685, n686, n687, n688, n689,
         n690, n691, n692, n693, n694, n695, n696, n697, n698, n699, n700,
         n701, n702, n703, n704, n705, n706, n707, n708, n709, n710, n711,
         n712, n713, n714, n715, n716, n717, n718, n719, n720, n721, n722,
         n723, n724, n725, n726, n727, n728, n729, n730, n731, n732, n733,
         n734, n735, n736, n737, n738, n739, n740, n741, n743, n744, n745,
         n746, n747, n748, n749, n750, n751, n752, n753, n754, n755, n756,
         n757, n758, n759, n760, n761, n762, n763, n764, n765, n766, n767,
         n768, n769, n770, n771, n772, n773, n774, n775, n776, n777, n778,
         n779, n780, n781, n782, n783, n784, n785, n786, n787, n788, n789,
         n790, n791, n792, n793, n794, n795, n796, n797, n798, n799, n800,
         n801, n802, n803, n804, n805, n806, n807, n808, n809, n810, n811,
         n812, n813, n814, n815, n816, n817, n818, n819, n820, n821, n822,
         n823, n824, n825, n826, n827, n828, n829, n830, n831, n832, n833,
         n834, n835, n836, n837, n838, n839, n840, n841, n842, n843, n844,
         n845, n846, n847, n848, n849, n850, n851, n852, n853, n854, n855,
         n856, n857, n858, n859, n860, n861, n862, n863, n864, n865, n866,
         n867, n868, n869, n870, n871, n872, n873, n874, n875, n876, n877,
         n878, n879, n880, n881, n882, n883, n884, n885, n886, n887, n888,
         n889, n890, n891, n892, n893, n894, n895, n896, n897, n898, n899,
         n900, n901, n902, n903, n904, n905, n906, n907, n908, n909, n910,
         n911, n912, n913, n914, n915, n916, n917, n918, n919, n920, n921,
         n922, n923, n924, n925, n926, n927, n928, n929, n930, n931, n932,
         n933, n934, n935, n936, n937, n938, n939, n940, n941, n942, n943,
         n944, n945, n946, n947, n948, n949, n950, n951, n952, n953, n954,
         n955, n956, n957, n958, n959, n960, n961, n962, n963, n964, n965,
         n966, n967, n968, n969, n970, n971, n972, n973, n974, n975, n976,
         n977, n978, n979, n980, n981, n982, n983, n984, n985, n986, n987,
         n988, n989, n990, n991, n992, n993, n994, n995, n996, n997, n998,
         n999, n1000, n1001, n1002, n1003, n1004, n1005, n1006, n1007, n1008,
         n1009, n1010, n1011, n1012, n1013, n1014, n1015, n1016, n1017, n1018,
         n1019, n1020, n1021, n1022, n1023, n1024, n1025, n1026, n1027, n1028,
         n1029, n1030, n1031, n1032, n1033, n1034, n1035, n1036, n1037, n1038,
         n1039, n1040, n1041, n1042, n1043, n1044, n1045, n1046, n1047, n1048,
         n1049, n1050, n1051, n1052, n1053, n1054, n1055, n1056, n1057, n1058,
         n1059, n1060, n1061, n1062, n1063, n1064, n1065, n1066, n1067, n1068,
         n1069, n1070, n1071, n1072, n1073, n1074, n1075, n1076, n1077, n1078,
         n1079, n1080, n1081, n1082, n1083, n1084, n1085, n1086, n1087, n1088,
         n1089, n1090, n1091, n1092, n1093, n1094, n1095, n1096, n1097, n1098,
         n1099, n1100, n1101, n1102, n1103, n1104, n1105, n1106, n1107, n1108,
         n1109, n1110, n1111, n1112, n1113, n1114, n1115, n1116, n1117, n1118,
         n1119, n1120, n1121, n1122, n1123, n1124, n1125, n1126, n1127, n1128,
         n1129, n1130, n1131, n1132, n1133, n1134, n1135, n1136, n1137, n1138,
         n1139, n1140, n1141, n1142, n1143, n1144, n1145, n1146, n1147, n1148,
         n1149, n1150, n1151, n1152, n1153, n1154, n1155, n1156, n1157, n1158,
         n1159, n1160, n1161, n1162, n1163, n1164, n1165, n1166, n1167, n1168,
         n1169, n1170, n1171, n1172, n1173, n1174, n1175, n1176, n1177, n1178,
         n1179, n1180, n1181, n1182, n1183, n1184, n1185, n1186, n1187, n1188,
         n1189, n1190, n1191, n1192, n1193, n1194, n1195, n1196, n1197, n1198,
         n1199, n1200, n1201, n1202, n1203, n1204, n1205, n1206, n1207, n1208,
         n1209, n1210, n1211, n1212, n1213, n1214, n1215, n1216, n1217, n1218,
         n1219, n1220, n1221, n1222, n1223, n1224, n1225, n1226, n1227, n1228,
         n1229, n1230, n1231, n1232, n1233, n1234, n1235, n1236, n1237, n1238,
         n1239, n1240, n1241, n1242, n1243, n1244, n1245, n1246, n1247, n1248,
         n1249, n1250, n1251, n1252, n1253, n1254, n1255, n1256, n1257, n1258,
         n1259, n1260, n1261, n1262, n1263, n1264, n1265, n1266, n1267, n1268,
         n1269, n1270, n1271, n1272, n1273, n1274, n1275, n1276, n1277, n1278,
         n1279, n1280, n1281, n1282, n1283, n1284, n1285, n1286, n1287, n1288,
         n1289, n1290, n1291, n1292, n1293, n1294, n1295, n1296, n1297, n1298,
         n1299, n1300, n1301, n1302, n1303, n1304, n1305, n1306, n1307, n1308,
         n1309, n1310, n1311, n1312, n1313, n1314, n1315, n1316, n1317, n1318,
         n1319, n1320, n1321, n1322, n1323, n1324, n1325, n1326, n1327, n1328,
         n1329, n1330, n1331, n1332, n1333, n1334, n1335, n1336, n1337, n1338,
         n1339, n1340, n1341, n1342, n1343, n1344, n1345, n1346, n1347, n1348,
         n1349, n1350, n1351, n1352, n1353, n1354, n1355, n1356, n1357, n1358,
         n1359, n1360, n1361, n1362, n1363, n1364, n1365, n1366, n1367, n1368,
         n1369, n1370, n1371, n1372, n1373, n1374, n1375, n1376, n1377, n1378,
         n1379, n1380, n1381, n1382, n1383, n1384, n1385, n1386, n1387, n1388,
         n1389, n1390, n1391, n1392, n1393, n1394, n1395, n1396, n1397, n1398,
         n1399, n1400, n1401, n1402, n1403, n1404, n1405, n1406, n1407, n1408,
         n1409, n1410, n1411, n1412, n1413, n1414, n1415, n1416, n1417, n1418,
         n1419, n1420, n1421, n1422, n1423, n1424, n1425, n1426, n1427, n1428,
         n1429, n1430, n1431, n1432, n1433, n1434, n1435, n1436, n1437, n1438,
         n1439, n1441, n1442, n1443, n1444, n1445, n1446, n1447, n1448, n1449,
         n1450, n1451, n1452, n1453, n1454, n1455, n1456, n1457, n1458, n1459,
         n1460, n1461, n1462, n1463, n1464, n1465, n1466, n1467, n1468, n1469,
         n1470, n1471, n1472, n1473, n1474, n1475, n1476, n1477, n1478, n1479,
         n1480, n1481, n1482, n1483, n1484, n1485, n1486, n1487, n1488, n1489,
         n1490, n1495, n1496, n1497, n1498, n1499, n1500, n1501, n1502, n1503,
         n1504, n1505, n1506, n1507, n1508, n1509, n1510, n1511, n1512, n1513,
         n1514, n1515, n1516, n1517, n1518, n1519, n1520, n1521, n1522, n1523,
         n1524, n1525, n1526, n1527, n1528, n1529, n1530, n1531, n1532;
  wire   [15:6] special_result_c;
  wire   [7:0] exp_c;
  wire   [10:0] aligned_a_c;
  wire   [10:0] aligned_b_c;
  wire   [10:0] aligned_a_s1;
  wire   [10:0] aligned_b_s1;
  wire   [11:0] sum_c;
  wire   [1:0] mode_s1;
  wire   [8:0] exp_s2;
  wire   [11:0] sum_s2;
  wire   [15:0] final_result_c;
  wire   [15:0] special_result_s2;
  wire   [19:0] stage3_packet;
  wire   [8:0] exp_s1;
  wire   [15:0] special_result_s1;

  DFFX1_RVT \special_result_s1_reg[15]  ( .D(special_result_c[15]), .CLK(clk), 
        .Q(special_result_s1[15]) );
  DFFX1_RVT \special_result_s1_reg[10]  ( .D(special_result_c[14]), .CLK(clk), 
        .Q(special_result_s1[10]) );
  DFFX1_RVT \special_result_s1_reg[6]  ( .D(special_result_c[6]), .CLK(clk), 
        .Q(special_result_s1[6]) );
  DFFX1_RVT special_invalid_s1_reg ( .D(special_invalid_c), .CLK(clk), .Q(
        special_invalid_s1) );
  DFFX1_RVT special_s1_reg ( .D(special_c), .CLK(clk), .Q(special_s1) );
  DFFX1_RVT \mode_s1_reg[1]  ( .D(rmode[1]), .CLK(clk), .Q(mode_s1[1]) );
  DFFX1_RVT \mode_s1_reg[0]  ( .D(rmode[0]), .CLK(clk), .Q(mode_s1[0]) );
  DFFX1_RVT \exp_s1_reg[7]  ( .D(exp_c[7]), .CLK(clk), .Q(exp_s1[7]) );
  DFFX1_RVT \exp_s1_reg[6]  ( .D(exp_c[6]), .CLK(clk), .Q(exp_s1[6]) );
  DFFX1_RVT \exp_s1_reg[5]  ( .D(exp_c[5]), .CLK(clk), .Q(exp_s1[5]) );
  DFFX1_RVT \exp_s1_reg[4]  ( .D(exp_c[4]), .CLK(clk), .Q(exp_s1[4]) );
  DFFX1_RVT \exp_s1_reg[3]  ( .D(exp_c[3]), .CLK(clk), .Q(exp_s1[3]) );
  DFFX1_RVT \exp_s1_reg[2]  ( .D(exp_c[2]), .CLK(clk), .Q(exp_s1[2]) );
  DFFX1_RVT \exp_s1_reg[1]  ( .D(exp_c[1]), .CLK(clk), .Q(exp_s1[1]) );
  DFFX1_RVT \exp_s1_reg[0]  ( .D(exp_c[0]), .CLK(clk), .Q(exp_s1[0]) );
  DFFX1_RVT \aligned_a_s1_reg[10]  ( .D(aligned_a_c[10]), .CLK(clk), .Q(
        aligned_a_s1[10]) );
  DFFX1_RVT \aligned_a_s1_reg[9]  ( .D(aligned_a_c[9]), .CLK(clk), .Q(
        aligned_a_s1[9]), .QN(n1524) );
  DFFX1_RVT \aligned_a_s1_reg[8]  ( .D(aligned_a_c[8]), .CLK(clk), .Q(
        aligned_a_s1[8]), .QN(n1521) );
  DFFX1_RVT \aligned_a_s1_reg[7]  ( .D(aligned_a_c[7]), .CLK(clk), .Q(
        aligned_a_s1[7]), .QN(n1514) );
  DFFX1_RVT \aligned_a_s1_reg[6]  ( .D(aligned_a_c[6]), .CLK(clk), .Q(
        aligned_a_s1[6]), .QN(n1519) );
  DFFX1_RVT \aligned_a_s1_reg[5]  ( .D(aligned_a_c[5]), .CLK(clk), .Q(
        aligned_a_s1[5]), .QN(n1513) );
  DFFX1_RVT \aligned_a_s1_reg[4]  ( .D(aligned_a_c[4]), .CLK(clk), .Q(
        aligned_a_s1[4]), .QN(n1520) );
  DFFX1_RVT \aligned_a_s1_reg[3]  ( .D(aligned_a_c[3]), .CLK(clk), .Q(
        aligned_a_s1[3]), .QN(n1505) );
  DFFX1_RVT \aligned_a_s1_reg[2]  ( .D(aligned_a_c[2]), .CLK(clk), .Q(
        aligned_a_s1[2]), .QN(n1506) );
  DFFX1_RVT \aligned_a_s1_reg[1]  ( .D(aligned_a_c[1]), .CLK(clk), .Q(
        aligned_a_s1[1]), .QN(n1504) );
  DFFX1_RVT \aligned_a_s1_reg[0]  ( .D(aligned_a_c[0]), .CLK(clk), .Q(
        aligned_a_s1[0]), .QN(n1508) );
  DFFX1_RVT \aligned_b_s1_reg[10]  ( .D(aligned_b_c[10]), .CLK(clk), .Q(
        aligned_b_s1[10]), .QN(n1527) );
  DFFX1_RVT \aligned_b_s1_reg[9]  ( .D(aligned_b_c[9]), .CLK(clk), .Q(
        aligned_b_s1[9]), .QN(n1525) );
  DFFX1_RVT \aligned_b_s1_reg[8]  ( .D(aligned_b_c[8]), .CLK(clk), .Q(
        aligned_b_s1[8]), .QN(n1526) );
  DFFX1_RVT \aligned_b_s1_reg[7]  ( .D(aligned_b_c[7]), .CLK(clk), .Q(
        aligned_b_s1[7]), .QN(n1523) );
  DFFX1_RVT \aligned_b_s1_reg[6]  ( .D(aligned_b_c[6]), .CLK(clk), .Q(
        aligned_b_s1[6]), .QN(n1516) );
  DFFX1_RVT \aligned_b_s1_reg[5]  ( .D(aligned_b_c[5]), .CLK(clk), .Q(
        aligned_b_s1[5]), .QN(n1517) );
  DFFX1_RVT \aligned_b_s1_reg[4]  ( .D(aligned_b_c[4]), .CLK(clk), .Q(
        aligned_b_s1[4]), .QN(n1512) );
  DFFX1_RVT \aligned_b_s1_reg[3]  ( .D(aligned_b_c[3]), .CLK(clk), .Q(
        aligned_b_s1[3]), .QN(n1507) );
  DFFX1_RVT \aligned_b_s1_reg[2]  ( .D(aligned_b_c[2]), .CLK(clk), .Q(
        aligned_b_s1[2]), .QN(n1515) );
  DFFX1_RVT \aligned_b_s1_reg[1]  ( .D(aligned_b_c[1]), .CLK(clk), .Q(
        aligned_b_s1[1]), .QN(n1509) );
  DFFX1_RVT sign_a_s1_reg ( .D(opa[15]), .CLK(clk), .Q(sign_a_s1), .QN(n1529)
         );
  DFFX1_RVT sign_b_s1_reg ( .D(n436), .CLK(clk), .Q(sign_b_s1), .QN(n1528) );
  DFFX1_RVT \sum_s2_reg[10]  ( .D(sum_c[10]), .CLK(clk), .Q(sum_s2[10]), .QN(
        n519) );
  DFFX1_RVT \sum_s2_reg[9]  ( .D(sum_c[9]), .CLK(clk), .Q(sum_s2[9]), .QN(
        n1501) );
  DFFX1_RVT \sum_s2_reg[7]  ( .D(sum_c[7]), .CLK(clk), .Q(sum_s2[7]), .QN(n525) );
  DFFX1_RVT \sum_s2_reg[5]  ( .D(sum_c[5]), .CLK(clk), .Q(sum_s2[5]), .QN(
        n1496) );
  DFFX1_RVT \sum_s2_reg[3]  ( .D(sum_c[3]), .CLK(clk), .Q(sum_s2[3]), .QN(
        n1499) );
  DFFX1_RVT \sum_s2_reg[2]  ( .D(sum_c[2]), .CLK(clk), .Q(sum_s2[2]), .QN(
        n1498) );
  DFFX1_RVT \sum_s2_reg[0]  ( .D(\C1/DATA2_0 ), .CLK(clk), .Q(sum_s2[0]), .QN(
        n1502) );
  DFFX1_RVT \exp_s2_reg[6]  ( .D(exp_s1[6]), .CLK(clk), .Q(exp_s2[6]), .QN(
        n721) );
  DFFX1_RVT \exp_s2_reg[5]  ( .D(exp_s1[5]), .CLK(clk), .Q(exp_s2[5]), .QN(
        n724) );
  DFFX1_RVT \exp_s2_reg[3]  ( .D(exp_s1[3]), .CLK(clk), .Q(exp_s2[3]), .QN(
        n455) );
  DFFX1_RVT \exp_s2_reg[2]  ( .D(exp_s1[2]), .CLK(clk), .Q(exp_s2[2]), .QN(
        n454) );
  DFFX1_RVT \exp_s2_reg[1]  ( .D(exp_s1[1]), .CLK(clk), .Q(exp_s2[1]), .QN(
        n456) );
  DFFX1_RVT \mode_s2_reg[0]  ( .D(mode_s1[0]), .CLK(clk), .QN(n1503) );
  DFFX1_RVT special_s2_reg ( .D(special_s1), .CLK(clk), .Q(special_s2), .QN(
        n1522) );
  DFFX1_RVT \stage3_packet_reg[16]  ( .D(underflow_c), .CLK(clk), .Q(
        stage3_packet[16]) );
  DFFX1_RVT underflow_reg ( .D(stage3_packet[16]), .CLK(clk), .Q(underflow) );
  DFFX1_RVT \stage3_packet_reg[0]  ( .D(final_result_c[0]), .CLK(clk), .Q(
        stage3_packet[0]) );
  DFFX1_RVT \stage3_packet_reg[1]  ( .D(final_result_c[1]), .CLK(clk), .Q(
        stage3_packet[1]) );
  DFFX1_RVT \stage3_packet_reg[2]  ( .D(final_result_c[2]), .CLK(clk), .Q(
        stage3_packet[2]) );
  DFFX1_RVT \stage3_packet_reg[3]  ( .D(final_result_c[3]), .CLK(clk), .Q(
        stage3_packet[3]) );
  DFFX1_RVT \stage3_packet_reg[4]  ( .D(final_result_c[4]), .CLK(clk), .Q(
        stage3_packet[4]) );
  DFFX1_RVT \stage3_packet_reg[5]  ( .D(final_result_c[5]), .CLK(clk), .Q(
        stage3_packet[5]) );
  DFFX1_RVT \stage3_packet_reg[17]  ( .D(n1500), .CLK(clk), .Q(
        stage3_packet[17]) );
  DFFX1_RVT \stage3_packet_reg[18]  ( .D(n1532), .CLK(clk), .Q(
        stage3_packet[18]) );
  DFFX1_RVT special_invalid_s2_reg ( .D(special_invalid_s1), .CLK(clk), .Q(
        special_invalid_s2) );
  DFFX1_RVT \stage3_packet_reg[19]  ( .D(invalid_c), .CLK(clk), .Q(
        stage3_packet[19]) );
  DFFX1_RVT \special_result_s2_reg[15]  ( .D(special_result_s1[15]), .CLK(clk), 
        .Q(special_result_s2[15]) );
  DFFX1_RVT \stage3_packet_reg[15]  ( .D(final_result_c[15]), .CLK(clk), .Q(
        stage3_packet[15]) );
  DFFX1_RVT \stage3_packet_reg[14]  ( .D(final_result_c[14]), .CLK(clk), .Q(
        stage3_packet[14]) );
  DFFX1_RVT \stage3_packet_reg[13]  ( .D(final_result_c[13]), .CLK(clk), .Q(
        stage3_packet[13]) );
  DFFX1_RVT \stage3_packet_reg[12]  ( .D(final_result_c[12]), .CLK(clk), .Q(
        stage3_packet[12]) );
  DFFX1_RVT \stage3_packet_reg[11]  ( .D(final_result_c[11]), .CLK(clk), .Q(
        stage3_packet[11]) );
  DFFX1_RVT \special_result_s2_reg[10]  ( .D(special_result_s1[10]), .CLK(clk), 
        .Q(special_result_s2[10]) );
  DFFX1_RVT \stage3_packet_reg[10]  ( .D(final_result_c[10]), .CLK(clk), .Q(
        stage3_packet[10]) );
  DFFX1_RVT \stage3_packet_reg[9]  ( .D(final_result_c[9]), .CLK(clk), .Q(
        stage3_packet[9]) );
  DFFX1_RVT \stage3_packet_reg[8]  ( .D(final_result_c[8]), .CLK(clk), .Q(
        stage3_packet[8]) );
  DFFX1_RVT \stage3_packet_reg[7]  ( .D(final_result_c[7]), .CLK(clk), .Q(
        stage3_packet[7]) );
  DFFX1_RVT \special_result_s2_reg[6]  ( .D(special_result_s1[6]), .CLK(clk), 
        .QN(n452) );
  DFFX1_RVT \stage3_packet_reg[6]  ( .D(final_result_c[6]), .CLK(clk), .Q(
        stage3_packet[6]) );
  DFFX1_RVT \result_reg[15]  ( .D(stage3_packet[15]), .CLK(clk), .Q(result[15]) );
  DFFX1_RVT \result_reg[14]  ( .D(stage3_packet[14]), .CLK(clk), .Q(result[14]) );
  DFFX1_RVT \result_reg[13]  ( .D(stage3_packet[13]), .CLK(clk), .Q(result[13]) );
  DFFX1_RVT \result_reg[12]  ( .D(stage3_packet[12]), .CLK(clk), .Q(result[12]) );
  DFFX1_RVT \result_reg[11]  ( .D(stage3_packet[11]), .CLK(clk), .Q(result[11]) );
  DFFX1_RVT \result_reg[10]  ( .D(stage3_packet[10]), .CLK(clk), .Q(result[10]) );
  DFFX1_RVT \result_reg[9]  ( .D(stage3_packet[9]), .CLK(clk), .Q(result[9])
         );
  DFFX1_RVT \result_reg[8]  ( .D(stage3_packet[8]), .CLK(clk), .Q(result[8])
         );
  DFFX1_RVT \result_reg[7]  ( .D(stage3_packet[7]), .CLK(clk), .Q(result[7])
         );
  DFFX1_RVT \result_reg[6]  ( .D(stage3_packet[6]), .CLK(clk), .Q(result[6])
         );
  DFFX1_RVT \result_reg[5]  ( .D(stage3_packet[5]), .CLK(clk), .Q(result[5])
         );
  DFFX1_RVT \result_reg[4]  ( .D(stage3_packet[4]), .CLK(clk), .Q(result[4])
         );
  DFFX1_RVT \result_reg[3]  ( .D(stage3_packet[3]), .CLK(clk), .Q(result[3])
         );
  DFFX1_RVT \result_reg[2]  ( .D(stage3_packet[2]), .CLK(clk), .Q(result[2])
         );
  DFFX1_RVT \result_reg[1]  ( .D(stage3_packet[1]), .CLK(clk), .Q(result[1])
         );
  DFFX1_RVT \result_reg[0]  ( .D(stage3_packet[0]), .CLK(clk), .Q(result[0])
         );
  DFFX1_RVT invalid_reg ( .D(stage3_packet[19]), .CLK(clk), .Q(invalid) );
  DFFX1_RVT inexact_reg ( .D(stage3_packet[18]), .CLK(clk), .Q(inexact) );
  DFFX1_RVT overflow_reg ( .D(stage3_packet[17]), .CLK(clk), .Q(overflow) );
  DFFX2_RVT \sum_s2_reg[11]  ( .D(sum_c[11]), .CLK(clk), .Q(sum_s2[11]), .QN(
        n1531) );
  DFFSSRX1_RVT \mode_s2_reg[1]  ( .D(1'b0), .SETB(mode_s1[1]), .RSTB(1'b1), 
        .CLK(clk), .Q(n1511), .QN(\mode_s2[1] ) );
  DFFX1_RVT sign_s2_reg ( .D(sign_c), .CLK(clk), .Q(sign_s2) );
  DFFX1_RVT \aligned_b_s1_reg[0]  ( .D(aligned_b_c[0]), .CLK(clk), .Q(
        aligned_b_s1[0]) );
  DFFX1_RVT \exp_s2_reg[7]  ( .D(exp_s1[7]), .CLK(clk), .Q(exp_s2[7]), .QN(
        \DP_OP_138J1_122_6209/n229 ) );
  DFFSSRX1_RVT \sum_s2_reg[1]  ( .D(1'b0), .SETB(sum_c[1]), .RSTB(1'b1), .CLK(
        clk), .Q(n1518), .QN(sum_s2[1]) );
  DFFX1_RVT \sum_s2_reg[4]  ( .D(sum_c[4]), .CLK(clk), .QN(n1495) );
  DFFX1_RVT \exp_s2_reg[4]  ( .D(exp_s1[4]), .CLK(clk), .Q(
        \DP_OP_138J1_122_6209/n5 ), .QN(n453) );
  DFFX2_RVT \sum_s2_reg[8]  ( .D(sum_c[8]), .CLK(clk), .Q(sum_s2[8]), .QN(
        n1497) );
  DFFX2_RVT \sum_s2_reg[6]  ( .D(sum_c[6]), .CLK(clk), .Q(sum_s2[6]), .QN(
        n1510) );
  DFFX1_RVT \exp_s2_reg[0]  ( .D(exp_s1[0]), .CLK(clk), .Q(
        \DP_OP_138J1_122_6209/n226 ), .QN(n1530) );
  NOR2X0_RVT U501 ( .A1(n975), .A2(n1231), .Y(n1227) );
  NOR2X0_RVT U502 ( .A1(n1074), .A2(n1211), .Y(n1214) );
  INVX1_RVT U503 ( .A(n1382), .Y(n1231) );
  NOR2X0_RVT U504 ( .A1(n1409), .A2(n1116), .Y(n1407) );
  OAI21X1_RVT U505 ( .A1(n1060), .A2(n1175), .A3(n1204), .Y(n1061) );
  OR2X1_RVT U506 ( .A1(n1021), .A2(n1002), .Y(n1181) );
  XOR2X1_RVT U507 ( .A1(n1047), .A2(n1035), .Y(n1204) );
  XNOR2X1_RVT U508 ( .A1(n509), .A2(n867), .Y(n528) );
  OR2X1_RVT U509 ( .A1(n1138), .A2(n1133), .Y(n1114) );
  OAI21X1_RVT U510 ( .A1(n977), .A2(n980), .A3(n978), .Y(n937) );
  OAI21X1_RVT U511 ( .A1(n1016), .A2(n1026), .A3(n1031), .Y(n1018) );
  XOR2X1_RVT U512 ( .A1(n952), .A2(n1035), .Y(n1151) );
  XOR2X1_RVT U513 ( .A1(n980), .A2(n1019), .Y(n1002) );
  XNOR2X1_RVT U514 ( .A1(n976), .A2(n1383), .Y(n1021) );
  INVX0_RVT U515 ( .A(opa[10]), .Y(n964) );
  INVX0_RVT U516 ( .A(n461), .Y(n449) );
  INVX0_RVT U517 ( .A(n559), .Y(n447) );
  INVX0_RVT U518 ( .A(n759), .Y(n824) );
  OAI21X1_RVT U519 ( .A1(n800), .A2(n799), .A3(n798), .Y(n801) );
  INVX1_RVT U520 ( .A(opa[12]), .Y(n968) );
  INVX0_RVT U521 ( .A(n895), .Y(n893) );
  MUX21X1_RVT U522 ( .A1(n603), .A2(n604), .S0(n584), .Y(n817) );
  AOI21X1_RVT U523 ( .A1(n451), .A2(n847), .A3(n846), .Y(n888) );
  NBUFFX2_RVT U524 ( .A(n1530), .Y(n451) );
  INVX1_RVT U525 ( .A(n815), .Y(n440) );
  INVX1_RVT U526 ( .A(n816), .Y(n439) );
  INVX1_RVT U527 ( .A(n814), .Y(n438) );
  OR2X1_RVT U528 ( .A1(n685), .A2(n712), .Y(n779) );
  NBUFFX4_RVT U529 ( .A(n597), .Y(n550) );
  INVX0_RVT U530 ( .A(n554), .Y(n851) );
  NBUFFX2_RVT U531 ( .A(n527), .Y(n474) );
  OAI22X1_RVT U532 ( .A1(n740), .A2(n743), .A3(n820), .A4(n437), .Y(n744) );
  OA21X1_RVT U533 ( .A1(n440), .A2(n439), .A3(n438), .Y(n437) );
  NAND3X0_RVT U534 ( .A1(n441), .A2(n792), .A3(n623), .Y(n624) );
  OR2X1_RVT U535 ( .A1(n793), .A2(n683), .Y(n441) );
  NAND2X1_RVT U536 ( .A1(n915), .A2(n650), .Y(n562) );
  OR2X1_RVT U537 ( .A1(n563), .A2(n648), .Y(final_result_c[6]) );
  AND2X1_RVT U538 ( .A1(n464), .A2(n476), .Y(n488) );
  NAND4X0_RVT U539 ( .A1(n1452), .A2(n540), .A3(n1465), .A4(n1451), .Y(
        final_result_c[10]) );
  NAND3X0_RVT U540 ( .A1(n444), .A2(n445), .A3(n1465), .Y(final_result_c[8])
         );
  INVX2_RVT U541 ( .A(n494), .Y(n508) );
  AND3X1_RVT U542 ( .A1(n691), .A2(n476), .A3(n460), .Y(n911) );
  NAND3X0_RVT U543 ( .A1(n442), .A2(n621), .A3(n838), .Y(n625) );
  OR2X1_RVT U544 ( .A1(n836), .A2(n683), .Y(n442) );
  INVX2_RVT U545 ( .A(n1454), .Y(n1434) );
  NAND2X0_RVT U546 ( .A1(n826), .A2(n718), .Y(n656) );
  AO21X1_RVT U547 ( .A1(n658), .A2(n657), .A3(n1420), .Y(n826) );
  NBUFFX4_RVT U548 ( .A(n813), .Y(n443) );
  OA21X1_RVT U549 ( .A1(n514), .A2(n446), .A3(n683), .Y(n719) );
  AND2X1_RVT U550 ( .A1(n661), .A2(n463), .Y(n568) );
  AND2X1_RVT U551 ( .A1(n703), .A2(n1439), .Y(n444) );
  INVX2_RVT U552 ( .A(n487), .Y(n1465) );
  OR2X1_RVT U553 ( .A1(n1436), .A2(n1454), .Y(n445) );
  NBUFFX4_RVT U554 ( .A(n684), .Y(n446) );
  OA21X1_RVT U555 ( .A1(n534), .A2(n448), .A3(n447), .Y(n1431) );
  OR2X1_RVT U556 ( .A1(n535), .A2(n449), .Y(n448) );
  INVX2_RVT U557 ( .A(n668), .Y(n847) );
  AO22X1_RVT U558 ( .A1(n602), .A2(n472), .A3(n593), .A4(n605), .Y(n668) );
  OA21X1_RVT U559 ( .A1(n784), .A2(n570), .A3(n466), .Y(n514) );
  OA21X1_RVT U560 ( .A1(n646), .A2(n580), .A3(n728), .Y(n570) );
  INVX1_RVT U561 ( .A(n593), .Y(n584) );
  OR2X1_RVT U562 ( .A1(n468), .A2(n762), .Y(n766) );
  OA22X1_RVT U563 ( .A1(n1502), .A2(n813), .A3(n495), .A4(n531), .Y(n762) );
  AND2X1_RVT U564 ( .A1(n522), .A2(n1496), .Y(n685) );
  OAI21X1_RVT U565 ( .A1(n978), .A2(n939), .A3(n938), .Y(n940) );
  OR2X1_RVT U566 ( .A1(n532), .A2(n533), .Y(n615) );
  XNOR2X1_RVT U567 ( .A1(n937), .A2(n1017), .Y(n1064) );
  OAI21X1_RVT U568 ( .A1(n1004), .A2(n1146), .A3(n1151), .Y(n1005) );
  NAND2X0_RVT U569 ( .A1(n580), .A2(n772), .Y(n457) );
  INVX4_RVT U570 ( .A(n847), .Y(n580) );
  INVX1_RVT U571 ( .A(n824), .Y(n461) );
  INVX1_RVT U572 ( .A(n461), .Y(n493) );
  INVX2_RVT U573 ( .A(n537), .Y(n916) );
  AND3X1_RVT U574 ( .A1(n481), .A2(n479), .A3(n480), .Y(n458) );
  INVX2_RVT U575 ( .A(n831), .Y(n589) );
  OR2X2_RVT U576 ( .A1(n566), .A2(n697), .Y(n831) );
  INVX1_RVT U577 ( .A(n502), .Y(n1427) );
  OAI21X2_RVT U578 ( .A1(n825), .A2(n783), .A3(n718), .Y(n460) );
  INVX1_RVT U579 ( .A(n581), .Y(n466) );
  AO22X1_RVT U580 ( .A1(n751), .A2(n611), .A3(n750), .A4(n749), .Y(n755) );
  OR2X4_RVT U581 ( .A1(sum_s2[10]), .A2(sum_s2[11]), .Y(n820) );
  NBUFFX2_RVT U582 ( .A(n738), .Y(n541) );
  NAND2X0_RVT U583 ( .A1(n855), .A2(n878), .Y(n856) );
  INVX1_RVT U584 ( .A(n527), .Y(n614) );
  OAI21X2_RVT U585 ( .A1(n953), .A2(n952), .A3(n951), .Y(n957) );
  INVX1_RVT U586 ( .A(n737), .Y(n470) );
  INVX1_RVT U587 ( .A(n925), .Y(n473) );
  INVX0_RVT U588 ( .A(sum_s2[7]), .Y(n711) );
  INVX2_RVT U589 ( .A(opa[14]), .Y(n946) );
  INVX1_RVT U590 ( .A(n1415), .Y(n647) );
  OR2X1_RVT U591 ( .A1(n592), .A2(n1426), .Y(n1449) );
  NAND2X0_RVT U592 ( .A1(n692), .A2(n695), .Y(n626) );
  NAND2X0_RVT U593 ( .A1(n498), .A2(n892), .Y(n555) );
  INVX0_RVT U594 ( .A(n462), .Y(n566) );
  INVX1_RVT U595 ( .A(n828), .Y(n462) );
  OR2X1_RVT U596 ( .A1(n759), .A2(n761), .Y(n828) );
  INVX1_RVT U597 ( .A(n1171), .Y(n1229) );
  XNOR2X2_RVT U598 ( .A1(n957), .A2(n1049), .Y(n958) );
  INVX0_RVT U599 ( .A(n760), .Y(n524) );
  NAND2X0_RVT U600 ( .A1(\DP_OP_138J1_122_6209/n229 ), .A2(n883), .Y(n884) );
  OA21X1_RVT U601 ( .A1(n1432), .A2(n465), .A3(n1435), .Y(n1433) );
  INVX0_RVT U602 ( .A(n1449), .Y(n914) );
  INVX1_RVT U603 ( .A(n557), .Y(n476) );
  INVX0_RVT U604 ( .A(n1442), .Y(n486) );
  INVX0_RVT U605 ( .A(n915), .Y(n699) );
  OR3X1_RVT U606 ( .A1(n843), .A2(n689), .A3(n1446), .Y(n921) );
  OR2X1_RVT U607 ( .A1(n469), .A2(n490), .Y(n857) );
  INVX0_RVT U608 ( .A(n1441), .Y(n655) );
  INVX0_RVT U609 ( .A(n639), .Y(n1424) );
  INVX0_RVT U610 ( .A(n903), .Y(n861) );
  OA21X1_RVT U611 ( .A1(n879), .A2(n878), .A3(n877), .Y(n880) );
  OR2X1_RVT U612 ( .A1(n468), .A2(n767), .Y(n770) );
  INVX0_RVT U613 ( .A(n785), .Y(n681) );
  INVX1_RVT U614 ( .A(n467), .Y(n718) );
  OA22X1_RVT U615 ( .A1(n816), .A2(n819), .A3(n781), .A4(n817), .Y(n768) );
  OA22X1_RVT U616 ( .A1(n763), .A2(n819), .A3(n778), .A4(n817), .Y(n764) );
  NOR2X0_RVT U617 ( .A1(n814), .A2(n443), .Y(n823) );
  OAI22X1_RVT U618 ( .A1(n820), .A2(n819), .A3(n818), .A4(n817), .Y(n821) );
  INVX0_RVT U619 ( .A(n888), .Y(n497) );
  INVX1_RVT U620 ( .A(n1208), .Y(n1083) );
  INVX0_RVT U621 ( .A(n852), .Y(n545) );
  INVX1_RVT U622 ( .A(n817), .Y(n501) );
  HADDX1_RVT U623 ( .A0(exp_s2[3]), .B0(n468), .C1(n858), .SO(n852) );
  INVX1_RVT U624 ( .A(n761), .Y(n468) );
  OR4X1_RVT U625 ( .A1(n961), .A2(n960), .A3(n959), .A4(n958), .Y(n992) );
  INVX0_RVT U626 ( .A(n755), .Y(n601) );
  NAND2X0_RVT U627 ( .A1(n753), .A2(n472), .Y(n604) );
  XNOR2X1_RVT U628 ( .A1(n472), .A2(exp_s2[1]), .Y(n549) );
  NAND2X0_RVT U629 ( .A1(n902), .A2(n900), .Y(n865) );
  INVX0_RVT U630 ( .A(n777), .Y(n771) );
  OR3X1_RVT U631 ( .A1(n628), .A2(n543), .A3(n542), .Y(n737) );
  NAND2X0_RVT U632 ( .A1(n804), .A2(n837), .Y(n805) );
  INVX1_RVT U633 ( .A(n757), .Y(n472) );
  INVX0_RVT U634 ( .A(n749), .Y(n636) );
  NAND2X0_RVT U635 ( .A1(n794), .A2(n798), .Y(n795) );
  INVX1_RVT U636 ( .A(n541), .Y(n775) );
  INVX1_RVT U637 ( .A(n954), .Y(n956) );
  INVX0_RVT U638 ( .A(sum_s2[5]), .Y(n713) );
  NOR3X2_RVT U639 ( .A1(n930), .A2(n929), .A3(n928), .Y(n1219) );
  INVX1_RVT U640 ( .A(opa[14]), .Y(n962) );
  INVX2_RVT U641 ( .A(opa[12]), .Y(n950) );
  INVX4_RVT U642 ( .A(opa[13]), .Y(n1097) );
  INVX4_RVT U643 ( .A(opa[10]), .Y(n943) );
  INVX2_RVT U644 ( .A(opa[11]), .Y(n967) );
  INVX2_RVT U645 ( .A(opb[8]), .Y(n927) );
  INVX4_RVT U646 ( .A(opa[9]), .Y(n935) );
  INVX2_RVT U647 ( .A(opa[9]), .Y(n963) );
  INVX1_RVT U648 ( .A(opb[9]), .Y(n1028) );
  INVX0_RVT U649 ( .A(opb[13]), .Y(n1098) );
  INVX2_RVT U650 ( .A(opb[10]), .Y(n1045) );
  INVX4_RVT U651 ( .A(opa[8]), .Y(n934) );
  INVX2_RVT U652 ( .A(opb[8]), .Y(n1015) );
  OR2X1_RVT U653 ( .A1(n1454), .A2(n1441), .Y(n1445) );
  OR2X1_RVT U654 ( .A1(n1447), .A2(n1454), .Y(n1452) );
  NOR2X0_RVT U655 ( .A1(n1428), .A2(n1422), .Y(n1423) );
  AOI21X1_RVT U656 ( .A1(n1418), .A2(n1417), .A3(n644), .Y(n1419) );
  NOR2X0_RVT U657 ( .A1(n1421), .A2(n644), .Y(n1422) );
  AND2X1_RVT U658 ( .A1(n647), .A2(n1216), .Y(n563) );
  OA22X1_RVT U659 ( .A1(n1462), .A2(n1461), .A3(n1460), .A4(n1459), .Y(n1466)
         );
  NOR2X0_RVT U660 ( .A1(n1432), .A2(n1429), .Y(n1430) );
  NOR2X0_RVT U661 ( .A1(n1435), .A2(n490), .Y(n1412) );
  OR2X1_RVT U662 ( .A1(n1442), .A2(n1463), .Y(n1443) );
  NAND2X0_RVT U663 ( .A1(n914), .A2(n913), .Y(n579) );
  OR2X1_RVT U664 ( .A1(n1438), .A2(n1463), .Y(n1439) );
  NAND2X0_RVT U665 ( .A1(n914), .A2(n910), .Y(n569) );
  OR2X1_RVT U666 ( .A1(n458), .A2(n1463), .Y(n1464) );
  NAND2X0_RVT U667 ( .A1(n1449), .A2(n924), .Y(n662) );
  NOR2X0_RVT U668 ( .A1(n925), .A2(n921), .Y(n720) );
  NOR2X0_RVT U669 ( .A1(n626), .A2(n643), .Y(n644) );
  OR2X1_RVT U670 ( .A1(n1450), .A2(n1449), .Y(n1451) );
  INVX0_RVT U671 ( .A(n921), .Y(n463) );
  INVX0_RVT U672 ( .A(n1426), .Y(n1432) );
  INVX0_RVT U673 ( .A(n528), .Y(n913) );
  INVX0_RVT U674 ( .A(n680), .Y(n653) );
  INVX0_RVT U675 ( .A(n1446), .Y(n1447) );
  NBUFFX2_RVT U676 ( .A(n491), .Y(n490) );
  INVX1_RVT U677 ( .A(n912), .Y(n464) );
  AOI21X1_RVT U678 ( .A1(n773), .A2(n916), .A3(n828), .Y(n1410) );
  AOI22X1_RVT U679 ( .A1(n600), .A2(exp_s2[7]), .A3(n599), .A4(n840), .Y(n598)
         );
  INVX1_RVT U680 ( .A(n556), .Y(n523) );
  INVX0_RVT U681 ( .A(n678), .Y(n652) );
  INVX1_RVT U682 ( .A(n773), .Y(n830) );
  INVX0_RVT U683 ( .A(n677), .Y(n676) );
  INVX1_RVT U684 ( .A(n826), .Y(n588) );
  AOI21X1_RVT U685 ( .A1(n903), .A2(n902), .A3(n901), .Y(n904) );
  INVX0_RVT U686 ( .A(n640), .Y(n607) );
  INVX0_RVT U687 ( .A(n899), .Y(n862) );
  INVX0_RVT U688 ( .A(n1420), .Y(n1421) );
  INVX0_RVT U689 ( .A(n1431), .Y(n465) );
  NAND2X0_RVT U690 ( .A1(n681), .A2(n581), .Y(n680) );
  NAND2X0_RVT U691 ( .A1(n784), .A2(n681), .Y(n678) );
  INVX0_RVT U692 ( .A(n784), .Y(n679) );
  INVX0_RVT U693 ( .A(n870), .Y(n855) );
  INVX0_RVT U694 ( .A(n697), .Y(n565) );
  AND2X1_RVT U695 ( .A1(n810), .A2(n809), .Y(n811) );
  INVX0_RVT U696 ( .A(n840), .Y(n600) );
  NAND2X0_RVT U697 ( .A1(n841), .A2(exp_s2[7]), .Y(n599) );
  OR2X1_RVT U698 ( .A1(n879), .A2(n870), .Y(n881) );
  AND2X1_RVT U699 ( .A1(n869), .A2(n871), .Y(n867) );
  INVX0_RVT U700 ( .A(n517), .Y(n516) );
  INVX0_RVT U701 ( .A(n808), .Y(n810) );
  NOR2X0_RVT U702 ( .A1(n854), .A2(n853), .Y(n870) );
  NAND2X0_RVT U703 ( .A1(n806), .A2(n517), .Y(n496) );
  OR2X1_RVT U704 ( .A1(n497), .A2(n499), .Y(n890) );
  INVX0_RVT U705 ( .A(n886), .Y(n887) );
  INVX0_RVT U706 ( .A(n866), .Y(n869) );
  NOR2X0_RVT U707 ( .A1(n917), .A2(n828), .Y(n829) );
  AND2X1_RVT U708 ( .A1(n797), .A2(n789), .Y(n756) );
  OAI22X1_RVT U709 ( .A1(n776), .A2(n817), .A3(n775), .A4(n813), .Y(n535) );
  NOR2X0_RVT U710 ( .A1(n778), .A2(n819), .Y(n782) );
  INVX1_RVT U711 ( .A(n922), .Y(n467) );
  INVX0_RVT U712 ( .A(n789), .Y(n803) );
  OR3X1_RVT U713 ( .A1(n580), .A2(n776), .A3(n495), .Y(n506) );
  INVX1_RVT U714 ( .A(n547), .Y(n885) );
  INVX0_RVT U715 ( .A(n854), .Y(n544) );
  NOR2X0_RVT U716 ( .A1(n860), .A2(n859), .Y(n866) );
  OR3X1_RVT U717 ( .A1(n1072), .A2(n1067), .A3(n1211), .Y(n1208) );
  HADDX1_RVT U718 ( .A0(n453), .B0(n858), .C1(n859), .SO(n854) );
  NBUFFX4_RVT U719 ( .A(n641), .Y(n494) );
  NAND2X0_RVT U720 ( .A1(n755), .A2(n605), .Y(n603) );
  INVX0_RVT U721 ( .A(n1143), .Y(n1144) );
  INVX0_RVT U722 ( .A(n1207), .Y(n1209) );
  INVX0_RVT U723 ( .A(n1198), .Y(n1187) );
  INVX0_RVT U724 ( .A(n1191), .Y(n1175) );
  OR4X2_RVT U725 ( .A1(n1054), .A2(n1053), .A3(n1052), .A4(n1051), .Y(n1055)
         );
  OAI21X2_RVT U726 ( .A1(n1141), .A2(n1140), .A3(n1139), .Y(n1257) );
  XNOR2X1_RVT U727 ( .A1(n1050), .A2(n1049), .Y(n1051) );
  OAI222X1_RVT U728 ( .A1(n1161), .A2(n1159), .A3(n1157), .A4(n1163), .A5(
        n1158), .A6(n1199), .Y(n1156) );
  INVX0_RVT U729 ( .A(n1151), .Y(n1152) );
  OAI21X2_RVT U730 ( .A1(n1199), .A2(n1218), .A3(n1003), .Y(n1146) );
  XOR2X1_RVT U731 ( .A1(n1326), .A2(n1329), .Y(n1332) );
  XOR2X1_RVT U732 ( .A1(n1278), .A2(n1286), .Y(n1289) );
  NAND2X0_RVT U733 ( .A1(n716), .A2(n736), .Y(n612) );
  INVX0_RVT U734 ( .A(n1238), .Y(n1140) );
  XOR2X1_RVT U735 ( .A1(n1344), .A2(n1349), .Y(n1352) );
  XOR2X1_RVT U736 ( .A1(n1300), .A2(n1302), .Y(n1305) );
  INVX1_RVT U737 ( .A(n993), .Y(n1159) );
  OAI21X2_RVT U738 ( .A1(n1048), .A2(n1047), .A3(n1046), .Y(n1050) );
  INVX1_RVT U739 ( .A(n1070), .Y(n1201) );
  OR2X2_RVT U740 ( .A1(n1021), .A2(n981), .Y(n1199) );
  OR2X1_RVT U741 ( .A1(n524), .A2(n741), .Y(n743) );
  XNOR2X1_RVT U742 ( .A1(n1358), .A2(n1359), .Y(n1362) );
  XNOR2X1_RVT U743 ( .A1(n1373), .A2(n1377), .Y(n1380) );
  XOR2X1_RVT U744 ( .A1(n1287), .A2(n1286), .Y(n1288) );
  XOR2X1_RVT U745 ( .A1(n1296), .A2(n1299), .Y(n1306) );
  XOR2X1_RVT U746 ( .A1(n1330), .A2(n1329), .Y(n1331) );
  XOR2X1_RVT U747 ( .A1(n1269), .A2(n1277), .Y(n1290) );
  XOR2X1_RVT U748 ( .A1(n1255), .A2(n1254), .Y(n1258) );
  XOR2X1_RVT U749 ( .A1(n1236), .A2(n1237), .Y(n1260) );
  XOR2X1_RVT U750 ( .A1(n1303), .A2(n1302), .Y(n1304) );
  XOR2X1_RVT U751 ( .A1(n1350), .A2(n1349), .Y(n1351) );
  XOR2X1_RVT U752 ( .A1(n1339), .A2(n1343), .Y(n1353) );
  OR2X1_RVT U753 ( .A1(n1059), .A2(n1022), .Y(n1183) );
  XNOR2X1_RVT U754 ( .A1(n1018), .A2(n1017), .Y(n1073) );
  INVX0_RVT U755 ( .A(n1002), .Y(n981) );
  OR2X1_RVT U756 ( .A1(n1002), .A2(n1022), .Y(n1163) );
  XNOR2X1_RVT U757 ( .A1(n1313), .A2(n1312), .Y(n1314) );
  XOR2X1_RVT U758 ( .A1(n1390), .A2(n1391), .Y(n1394) );
  OAI21X1_RVT U759 ( .A1(n1371), .A2(n1390), .A3(n1370), .Y(n1373) );
  OAI21X2_RVT U760 ( .A1(n1132), .A2(n1270), .A3(n1131), .Y(n1311) );
  XOR2X1_RVT U761 ( .A1(n1403), .A2(n1402), .Y(n1405) );
  XNOR2X1_RVT U762 ( .A1(n1356), .A2(n1357), .Y(n1363) );
  XNOR2X1_RVT U763 ( .A1(n1368), .A2(n1372), .Y(n1381) );
  XNOR2X1_RVT U764 ( .A1(n1378), .A2(n1377), .Y(n1379) );
  INVX0_RVT U765 ( .A(n748), .Y(n750) );
  AO21X1_RVT U766 ( .A1(n771), .A2(sum_s2[0]), .A3(n776), .Y(n739) );
  INVX0_RVT U767 ( .A(n1270), .Y(n1358) );
  XOR2X1_RVT U768 ( .A1(n1026), .A2(n1019), .Y(n1059) );
  INVX0_RVT U769 ( .A(n980), .Y(n942) );
  INVX0_RVT U770 ( .A(n1026), .Y(n1034) );
  INVX0_RVT U771 ( .A(n1021), .Y(n1022) );
  INVX0_RVT U772 ( .A(n1215), .Y(n469) );
  INVX0_RVT U773 ( .A(n1299), .Y(n1302) );
  INVX0_RVT U774 ( .A(n1261), .Y(n1356) );
  INVX0_RVT U775 ( .A(n1372), .Y(n1377) );
  OAI21X1_RVT U776 ( .A1(n1376), .A2(n1392), .A3(n1375), .Y(n1378) );
  OAI21X2_RVT U777 ( .A1(n1091), .A2(n1261), .A3(n1090), .Y(n1309) );
  OAI21X1_RVT U778 ( .A1(n1319), .A2(n1263), .A3(n1320), .Y(n1264) );
  INVX0_RVT U779 ( .A(n1310), .Y(n1312) );
  OAI21X2_RVT U780 ( .A1(n1251), .A2(n1279), .A3(n1250), .Y(n1313) );
  AND2X1_RVT U781 ( .A1(n908), .A2(n907), .Y(n909) );
  OAI21X1_RVT U782 ( .A1(n1274), .A2(n1273), .A3(n1272), .Y(n1275) );
  INVX0_RVT U783 ( .A(n1389), .Y(n1391) );
  OAI21X1_RVT U784 ( .A1(n1385), .A2(n1388), .A3(n1386), .Y(n1368) );
  INVX0_RVT U785 ( .A(n1279), .Y(n1360) );
  INVX0_RVT U786 ( .A(n1369), .Y(n1390) );
  INVX0_RVT U787 ( .A(n776), .Y(n772) );
  XOR2X1_RVT U788 ( .A1(n1388), .A2(n1389), .Y(n1395) );
  OAI21X1_RVT U789 ( .A1(n1283), .A2(n1282), .A3(n1281), .Y(n1284) );
  INVX0_RVT U790 ( .A(n1277), .Y(n1286) );
  INVX0_RVT U791 ( .A(n1343), .Y(n1349) );
  INVX0_RVT U792 ( .A(n1400), .Y(n1403) );
  INVX0_RVT U793 ( .A(n1357), .Y(n1359) );
  INVX0_RVT U794 ( .A(n1325), .Y(n1329) );
  XOR2X1_RVT U795 ( .A1(n1400), .A2(n1399), .Y(n1408) );
  INVX0_RVT U796 ( .A(n688), .Y(n734) );
  INVX0_RVT U797 ( .A(n771), .Y(n471) );
  NOR2X0_RVT U798 ( .A1(n1384), .A2(n1014), .Y(n1026) );
  NOR2X0_RVT U799 ( .A1(n1383), .A2(n976), .Y(n980) );
  INVX0_RVT U800 ( .A(n1374), .Y(n1392) );
  AND2X1_RVT U801 ( .A1(n791), .A2(n800), .Y(n788) );
  NAND2X0_RVT U802 ( .A1(\DP_OP_138J1_122_6209/n226 ), .A2(n550), .Y(n728) );
  INVX0_RVT U803 ( .A(n1327), .Y(n1282) );
  INVX0_RVT U804 ( .A(n1323), .Y(n1273) );
  AO21X1_RVT U805 ( .A1(n550), .A2(sum_s2[2]), .A3(sum_s2[1]), .Y(n777) );
  INVX0_RVT U806 ( .A(n747), .Y(n646) );
  INVX0_RVT U807 ( .A(n1317), .Y(n1263) );
  INVX0_RVT U808 ( .A(n868), .Y(n902) );
  AND2X1_RVT U809 ( .A1(n1233), .A2(n1235), .Y(n1092) );
  OAI21X2_RVT U810 ( .A1(n1401), .A2(n1120), .A3(n1119), .Y(n1369) );
  INVX0_RVT U811 ( .A(n740), .Y(n730) );
  INVX0_RVT U812 ( .A(n1242), .Y(n1106) );
  INVX0_RVT U813 ( .A(n577), .Y(n543) );
  INVX0_RVT U814 ( .A(n1364), .Y(n1388) );
  XNOR2X1_RVT U815 ( .A1(n1037), .A2(n1039), .Y(n961) );
  INVX1_RVT U816 ( .A(n1384), .Y(n976) );
  INVX0_RVT U817 ( .A(n1383), .Y(n1014) );
  XNOR2X1_RVT U818 ( .A1(n949), .A2(n1040), .Y(n960) );
  XNOR2X1_RVT U819 ( .A1(n956), .A2(n1043), .Y(n959) );
  XNOR2X1_RVT U820 ( .A1(n827), .A2(n1503), .Y(n917) );
  OAI21X1_RVT U821 ( .A1(n1307), .A2(n1293), .A3(n1294), .Y(n1232) );
  OAI21X2_RVT U822 ( .A1(n1375), .A2(n1241), .A3(n1105), .Y(n1242) );
  NOR2X0_RVT U823 ( .A1(n526), .A2(n551), .Y(n846) );
  OAI21X1_RVT U824 ( .A1(n1272), .A2(n1128), .A3(n1127), .Y(n1129) );
  OAI21X1_RVT U825 ( .A1(n1346), .A2(n1245), .A3(n1244), .Y(n1327) );
  INVX0_RVT U826 ( .A(n1133), .Y(n1135) );
  INVX0_RVT U827 ( .A(n1117), .Y(n1141) );
  OAI21X1_RVT U828 ( .A1(n1402), .A2(n1240), .A3(n1239), .Y(n1374) );
  NOR2X0_RVT U829 ( .A1(n536), .A2(n820), .Y(n749) );
  INVX0_RVT U830 ( .A(n1271), .Y(n1324) );
  NOR3X0_RVT U831 ( .A1(exp_s2[7]), .A2(exp_s2[5]), .A3(n729), .Y(n736) );
  INVX0_RVT U832 ( .A(n454), .Y(n582) );
  INVX0_RVT U833 ( .A(n546), .Y(n747) );
  INVX0_RVT U834 ( .A(n796), .Y(n791) );
  OAI21X1_RVT U835 ( .A1(n1399), .A2(n1396), .A3(n1397), .Y(n1364) );
  OAI21X1_RVT U836 ( .A1(n1281), .A2(n1247), .A3(n1246), .Y(n1248) );
  INVX0_RVT U837 ( .A(n1334), .Y(n1355) );
  OAI21X1_RVT U838 ( .A1(n1386), .A2(n1365), .A3(n1366), .Y(n1086) );
  OAI21X1_RVT U839 ( .A1(n1354), .A2(n1336), .A3(n1337), .Y(n1317) );
  OAI21X2_RVT U840 ( .A1(n1340), .A2(n1126), .A3(n1125), .Y(n1323) );
  OAI21X1_RVT U841 ( .A1(n1320), .A2(n1266), .A3(n1267), .Y(n1088) );
  INVX0_RVT U842 ( .A(n1218), .Y(n1100) );
  INVX0_RVT U843 ( .A(n1219), .Y(n1071) );
  INVX0_RVT U844 ( .A(n1036), .Y(n1038) );
  INVX0_RVT U845 ( .A(n1037), .Y(n945) );
  INVX0_RVT U846 ( .A(n1027), .Y(n1033) );
  INVX1_RVT U847 ( .A(n1531), .Y(n522) );
  INVX0_RVT U848 ( .A(aligned_a_s1[0]), .Y(n1118) );
  INVX1_RVT U849 ( .A(sum_s2[6]), .Y(n714) );
  NBUFFX2_RVT U850 ( .A(sum_s2[9]), .Y(n536) );
  INVX1_RVT U851 ( .A(n1530), .Y(n553) );
  INVX0_RVT U852 ( .A(n451), .Y(n551) );
  NOR2X0_RVT U853 ( .A1(opb[9]), .A2(n935), .Y(n939) );
  NOR3X0_RVT U854 ( .A1(n933), .A2(n932), .A3(n931), .Y(n1218) );
  AND2X1_RVT U855 ( .A1(sum_s2[3]), .A2(n597), .Y(n596) );
  AND2X1_RVT U856 ( .A1(n885), .A2(n494), .Y(n581) );
  MUX21X2_RVT U857 ( .A1(sum_s2[7]), .A2(sum_s2[8]), .S0(n550), .Y(n815) );
  MUX21X2_RVT U858 ( .A1(n1497), .A2(n1501), .S0(n550), .Y(n816) );
  OAI22X1_RVT U859 ( .A1(n707), .A2(n708), .A3(n705), .A4(n704), .Y(n752) );
  INVX1_RVT U860 ( .A(sum_s2[11]), .Y(n710) );
  OR2X1_RVT U861 ( .A1(n539), .A2(n499), .Y(n889) );
  NAND2X0_RVT U862 ( .A1(n580), .A2(n471), .Y(n531) );
  OA21X1_RVT U863 ( .A1(n881), .A2(n475), .A3(n880), .Y(n485) );
  NOR2X0_RVT U864 ( .A1(n866), .A2(n870), .Y(n899) );
  INVX0_RVT U865 ( .A(n475), .Y(n484) );
  NAND3X0_RVT U866 ( .A1(n904), .A2(n909), .A3(n475), .Y(n480) );
  OR3X2_RVT U867 ( .A1(n909), .A2(n905), .A3(n475), .Y(n479) );
  OA21X1_RVT U868 ( .A1(n862), .A2(n475), .A3(n861), .Y(n529) );
  AND2X1_RVT U869 ( .A1(n552), .A2(n690), .Y(n475) );
  XNOR2X2_RVT U870 ( .A1(n523), .A2(n555), .Y(n1448) );
  OA21X1_RVT U871 ( .A1(n458), .A2(n477), .A3(n594), .Y(n1462) );
  XNOR2X2_RVT U872 ( .A1(n485), .A2(n884), .Y(n594) );
  NAND3X0_RVT U873 ( .A1(n910), .A2(n486), .A3(n478), .Y(n477) );
  AND2X1_RVT U874 ( .A1(n1448), .A2(n898), .Y(n478) );
  XNOR2X2_RVT U875 ( .A1(n484), .A2(n856), .Y(n910) );
  AO22X1_RVT U876 ( .A1(n483), .A2(n909), .A3(n482), .A4(n904), .Y(n481) );
  NAND2X0_RVT U877 ( .A1(n905), .A2(n909), .Y(n482) );
  INVX0_RVT U878 ( .A(n904), .Y(n483) );
  XNOR2X2_RVT U879 ( .A1(n896), .A2(n897), .Y(n1442) );
  OR2X1_RVT U880 ( .A1(n925), .A2(n1216), .Y(n487) );
  AO22X1_RVT U881 ( .A1(n699), .A2(n1215), .A3(n488), .A4(n489), .Y(n1216) );
  AND2X1_RVT U882 ( .A1(n460), .A2(n717), .Y(n489) );
  OR2X1_RVT U883 ( .A1(n1431), .A2(n491), .Y(n825) );
  XNOR2X1_RVT U884 ( .A1(n490), .A2(n1435), .Y(n649) );
  OA21X1_RVT U885 ( .A1(n493), .A2(n615), .A3(n492), .Y(n491) );
  INVX0_RVT U886 ( .A(n560), .Y(n492) );
  OAI22X1_RVT U887 ( .A1(n760), .A2(n819), .A3(n776), .A4(n513), .Y(n533) );
  OAI22X1_RVT U888 ( .A1(n774), .A2(n819), .A3(n777), .A4(n513), .Y(n534) );
  OA22X1_RVT U889 ( .A1(n817), .A2(n777), .A3(sum_s2[0]), .A4(n513), .Y(n505)
         );
  OA22X1_RVT U890 ( .A1(n774), .A2(n817), .A3(n775), .A4(n513), .Y(n573) );
  OAI22X1_RVT U891 ( .A1(n575), .A2(n813), .A3(n779), .A4(n513), .Y(n503) );
  OA22X1_RVT U892 ( .A1(n443), .A2(n816), .A3(n781), .A4(n513), .Y(n765) );
  OR2X2_RVT U893 ( .A1(n668), .A2(n494), .Y(n513) );
  AO22X1_RVT U894 ( .A1(n602), .A2(n754), .A3(n593), .A4(n601), .Y(n641) );
  OR3X2_RVT U895 ( .A1(n847), .A2(n775), .A3(n495), .Y(n507) );
  OR2X2_RVT U896 ( .A1(n668), .A2(n495), .Y(n813) );
  INVX1_RVT U897 ( .A(n641), .Y(n495) );
  AND2X1_RVT U898 ( .A1(n508), .A2(n547), .Y(n784) );
  XNOR2X2_RVT U899 ( .A1(n514), .A2(n496), .Y(n1441) );
  OA22X1_RVT U900 ( .A1(n549), .A2(n593), .A3(n584), .A4(n548), .Y(n547) );
  NAND2X0_RVT U901 ( .A1(n527), .A2(n845), .Y(n786) );
  XNOR2X2_RVT U902 ( .A1(n758), .A2(exp_s2[2]), .Y(n527) );
  NAND3X0_RVT U903 ( .A1(n890), .A2(n498), .A3(n895), .Y(n690) );
  OR2X2_RVT U904 ( .A1(n474), .A2(n848), .Y(n895) );
  OR2X2_RVT U905 ( .A1(n850), .A2(n849), .Y(n498) );
  AND2X1_RVT U906 ( .A1(n886), .A2(n885), .Y(n499) );
  INVX2_RVT U907 ( .A(n498), .Y(n891) );
  OA21X1_RVT U908 ( .A1(n891), .A2(n894), .A3(n892), .Y(n552) );
  NAND2X0_RVT U909 ( .A1(n848), .A2(n474), .Y(n894) );
  OR2X1_RVT U910 ( .A1(n831), .A2(n585), .Y(n1435) );
  NAND4X0_RVT U911 ( .A1(n588), .A2(n465), .A3(n587), .A4(n692), .Y(n585) );
  OA21X1_RVT U912 ( .A1(n471), .A2(n580), .A3(n494), .Y(n500) );
  AO22X1_RVT U913 ( .A1(n501), .A2(sum_s2[0]), .A3(n500), .A4(n457), .Y(n537)
         );
  OA21X1_RVT U914 ( .A1(n493), .A2(n697), .A3(n696), .Y(n502) );
  NOR3X0_RVT U915 ( .A1(n782), .A2(n504), .A3(n503), .Y(n696) );
  NOR2X0_RVT U916 ( .A1(n524), .A2(n817), .Y(n504) );
  NAND3X0_RVT U917 ( .A1(n507), .A2(n506), .A3(n505), .Y(n697) );
  AO21X1_RVT U918 ( .A1(n614), .A2(n613), .A3(n808), .Y(n684) );
  INVX0_RVT U919 ( .A(n845), .Y(n613) );
  OR3X1_RVT U920 ( .A1(n793), .A2(n684), .A3(n640), .Y(n623) );
  OA21X1_RVT U921 ( .A1(n570), .A2(n784), .A3(n466), .Y(n640) );
  AND2X1_RVT U922 ( .A1(n554), .A2(n545), .Y(n808) );
  OR2X2_RVT U923 ( .A1(n454), .A2(n758), .Y(n554) );
  NAND3X0_RVT U924 ( .A1(n511), .A2(n510), .A3(n878), .Y(n509) );
  OR2X1_RVT U925 ( .A1(n690), .A2(n870), .Y(n510) );
  OR2X1_RVT U926 ( .A1(n552), .A2(n870), .Y(n511) );
  OR2X1_RVT U927 ( .A1(n512), .A2(n1463), .Y(n1456) );
  OA21X1_RVT U928 ( .A1(n528), .A2(n512), .A3(n594), .Y(n659) );
  XNOR2X2_RVT U929 ( .A1(n529), .A2(n865), .Y(n512) );
  NOR2X0_RVT U930 ( .A1(n815), .A2(n513), .Y(n822) );
  OA22X1_RVT U931 ( .A1(n524), .A2(n513), .A3(n778), .A4(n443), .Y(n769) );
  AND2X1_RVT U932 ( .A1(n668), .A2(exp_s2[1]), .Y(n845) );
  NAND2X0_RVT U933 ( .A1(n683), .A2(n756), .Y(n606) );
  OA21X1_RVT U934 ( .A1(n808), .A2(n786), .A3(n809), .Y(n683) );
  OR2X1_RVT U935 ( .A1(n545), .A2(n554), .Y(n809) );
  AND3X1_RVT U936 ( .A1(n574), .A2(n573), .A3(n572), .Y(n515) );
  INVX0_RVT U937 ( .A(n1216), .Y(n1414) );
  NAND2X0_RVT U938 ( .A1(n613), .A2(n614), .Y(n517) );
  AND2X1_RVT U939 ( .A1(n519), .A2(n525), .Y(n518) );
  NAND2X0_RVT U940 ( .A1(n520), .A2(n735), .Y(n700) );
  OAI22X1_RVT U941 ( .A1(n716), .A2(n731), .A3(n470), .A4(n686), .Y(n520) );
  NAND4X0_RVT U942 ( .A1(n710), .A2(n522), .A3(n1497), .A4(n521), .Y(n707) );
  AND2X1_RVT U943 ( .A1(n1496), .A2(n1510), .Y(n521) );
  AO22X1_RVT U944 ( .A1(n1531), .A2(n1510), .A3(n597), .A4(n711), .Y(n781) );
  INVX2_RVT U945 ( .A(n1531), .Y(n597) );
  INVX1_RVT U946 ( .A(sum_s2[11]), .Y(n526) );
  OR3X2_RVT U947 ( .A1(n787), .A2(n446), .A3(n514), .Y(n667) );
  INVX1_RVT U948 ( .A(n684), .Y(n651) );
  INVX0_RVT U949 ( .A(n468), .Y(n673) );
  AND2X1_RVT U950 ( .A1(n1437), .A2(n922), .Y(n898) );
  XNOR2X2_RVT U951 ( .A1(n494), .A2(n451), .Y(n886) );
  XNOR2X2_RVT U952 ( .A1(n554), .A2(n852), .Y(n849) );
  OA22X1_RVT U953 ( .A1(n824), .A2(n762), .A3(n533), .A4(n530), .Y(n1420) );
  OR2X1_RVT U954 ( .A1(n828), .A2(n532), .Y(n530) );
  OAI22X1_RVT U955 ( .A1(n774), .A2(n813), .A3(n775), .A4(n817), .Y(n532) );
  OR3X1_RVT U956 ( .A1(n828), .A2(n534), .A3(n535), .Y(n658) );
  OA21X1_RVT U957 ( .A1(n516), .A2(n640), .A3(n806), .Y(n807) );
  AO21X1_RVT U958 ( .A1(n607), .A2(n651), .A3(n606), .Y(n610) );
  AND2X1_RVT U959 ( .A1(n639), .A2(n693), .Y(n587) );
  AO22X1_RVT U960 ( .A1(n537), .A2(n461), .A3(n462), .A4(n515), .Y(n639) );
  INVX2_RVT U961 ( .A(n538), .Y(n540) );
  INVX2_RVT U962 ( .A(n703), .Y(n538) );
  NAND2X0_RVT U963 ( .A1(n696), .A2(n493), .Y(n693) );
  AND2X1_RVT U964 ( .A1(n887), .A2(n547), .Y(n539) );
  XOR2X2_RVT U965 ( .A1(n889), .A2(n888), .Y(n1437) );
  NAND3X0_RVT U966 ( .A1(n1458), .A2(n1453), .A3(n558), .Y(n557) );
  XNOR2X2_RVT U967 ( .A1(n624), .A2(n795), .Y(n1453) );
  XNOR2X2_RVT U968 ( .A1(n625), .A2(n805), .Y(n1458) );
  INVX1_RVT U969 ( .A(n752), .Y(n732) );
  INVX1_RVT U970 ( .A(n715), .Y(n751) );
  AND2X1_RVT U971 ( .A1(n747), .A2(n582), .Y(n542) );
  NAND3X0_RVT U972 ( .A1(n656), .A2(n655), .A3(n654), .Y(n571) );
  NAND3X0_RVT U973 ( .A1(n1444), .A2(n1445), .A3(n1465), .Y(final_result_c[9])
         );
  OA21X1_RVT U974 ( .A1(n779), .A2(n629), .A3(n733), .Y(n748) );
  OR2X1_RVT U975 ( .A1(n1455), .A2(n1454), .Y(n1457) );
  OR2X2_RVT U976 ( .A1(n1459), .A2(n911), .Y(n1454) );
  AND2X1_RVT U977 ( .A1(n767), .A2(n762), .Y(n773) );
  NAND4X0_RVT U978 ( .A1(n1410), .A2(n1427), .A3(n589), .A4(n639), .Y(n783) );
  OR3X1_RVT U979 ( .A1(n545), .A2(n554), .A3(n544), .Y(n878) );
  AND2X1_RVT U980 ( .A1(n852), .A2(n851), .Y(n853) );
  NAND3X0_RVT U981 ( .A1(n546), .A2(n456), .A3(n454), .Y(n682) );
  NAND3X0_RVT U982 ( .A1(n546), .A2(n456), .A3(n454), .Y(n577) );
  AND2X1_RVT U983 ( .A1(n1531), .A2(n1530), .Y(n546) );
  INVX2_RVT U984 ( .A(n602), .Y(n593) );
  XNOR2X2_RVT U985 ( .A1(n605), .A2(exp_s2[1]), .Y(n548) );
  AND3X1_RVT U986 ( .A1(n700), .A2(n701), .A3(n736), .Y(n602) );
  INVX2_RVT U987 ( .A(n746), .Y(n605) );
  AO22X1_RVT U988 ( .A1(n713), .A2(n1531), .A3(n597), .A4(n714), .Y(n780) );
  MUX21X1_RVT U989 ( .A1(n536), .A2(sum_s2[10]), .S0(n550), .Y(n814) );
  XNOR2X2_RVT U990 ( .A1(sum_s2[11]), .A2(\DP_OP_138J1_122_6209/n226 ), .Y(
        n757) );
  AND2X1_RVT U991 ( .A1(n757), .A2(n753), .Y(n688) );
  XNOR2X2_RVT U992 ( .A1(exp_s2[1]), .A2(n553), .Y(n753) );
  AO22X1_RVT U993 ( .A1(n602), .A2(n737), .A3(n593), .A4(n686), .Y(n758) );
  OA21X1_RVT U994 ( .A1(n893), .A2(n897), .A3(n894), .Y(n556) );
  AND2X1_RVT U995 ( .A1(n1446), .A2(n843), .Y(n558) );
  OR2X1_RVT U996 ( .A1(n675), .A2(n825), .Y(n592) );
  NAND3X0_RVT U997 ( .A1(n770), .A2(n768), .A3(n769), .Y(n559) );
  NAND3X0_RVT U998 ( .A1(n766), .A2(n764), .A3(n765), .Y(n560) );
  OR2X1_RVT U999 ( .A1(n1502), .A2(n819), .Y(n767) );
  INVX2_RVT U1000 ( .A(n576), .Y(n819) );
  AND2X1_RVT U1001 ( .A1(n641), .A2(n668), .Y(n576) );
  OAI22X1_RVT U1002 ( .A1(n1522), .A2(n452), .A3(n649), .A4(n561), .Y(n648) );
  OR2X1_RVT U1003 ( .A1(n911), .A2(n562), .Y(n561) );
  AO21X1_RVT U1004 ( .A1(n1434), .A2(n1430), .A3(n563), .Y(final_result_c[4])
         );
  AO21X1_RVT U1005 ( .A1(n1434), .A2(n1423), .A3(n563), .Y(final_result_c[2])
         );
  AO21X1_RVT U1006 ( .A1(n1434), .A2(n1419), .A3(n563), .Y(final_result_c[1])
         );
  AO21X1_RVT U1007 ( .A1(n1434), .A2(n1425), .A3(n563), .Y(final_result_c[3])
         );
  AO21X1_RVT U1008 ( .A1(n1434), .A2(n1416), .A3(n563), .Y(final_result_c[0])
         );
  AO21X1_RVT U1009 ( .A1(n1434), .A2(n1433), .A3(n563), .Y(final_result_c[5])
         );
  OR2X1_RVT U1010 ( .A1(n923), .A2(n1449), .Y(n618) );
  OR2X1_RVT U1011 ( .A1(n1449), .A2(n562), .Y(n1463) );
  OR2X1_RVT U1012 ( .A1(n565), .A2(n564), .Y(n695) );
  OR2X1_RVT U1013 ( .A1(\mode_s2[1] ), .A2(n830), .Y(n564) );
  NAND3X0_RVT U1014 ( .A1(n567), .A2(n1465), .A3(n540), .Y(final_result_c[11])
         );
  OA22X1_RVT U1015 ( .A1(n569), .A2(n632), .A3(n842), .A4(n1454), .Y(n567) );
  NAND2X0_RVT U1016 ( .A1(n631), .A2(n1449), .Y(n1459) );
  OR3X1_RVT U1017 ( .A1(n562), .A2(n568), .A3(n911), .Y(n632) );
  INVX0_RVT U1018 ( .A(n571), .Y(n702) );
  NOR2X0_RVT U1019 ( .A1(n469), .A2(n571), .Y(n717) );
  OR3X1_RVT U1020 ( .A1(n756), .A2(n446), .A3(n514), .Y(n609) );
  NAND3X0_RVT U1021 ( .A1(n574), .A2(n573), .A3(n572), .Y(n812) );
  OR2X1_RVT U1022 ( .A1(n760), .A2(n443), .Y(n572) );
  NAND2X0_RVT U1023 ( .A1(n576), .A2(n781), .Y(n574) );
  INVX0_RVT U1024 ( .A(n741), .Y(n575) );
  NAND3X0_RVT U1025 ( .A1(n578), .A2(n1465), .A3(n540), .Y(final_result_c[12])
         );
  OA22X1_RVT U1026 ( .A1(n579), .A2(n632), .A3(n912), .A4(n1454), .Y(n578) );
  OA21X1_RVT U1027 ( .A1(n646), .A2(n580), .A3(n728), .Y(n785) );
  NAND2X0_RVT U1028 ( .A1(n470), .A2(n686), .Y(n634) );
  OA21X1_RVT U1029 ( .A1(n629), .A2(n583), .A3(n730), .Y(n686) );
  NAND2X0_RVT U1030 ( .A1(n738), .A2(n779), .Y(n583) );
  MUX21X2_RVT U1031 ( .A1(n1499), .A2(n1495), .S0(sum_s2[11]), .Y(n738) );
  NAND2X0_RVT U1032 ( .A1(n781), .A2(n780), .Y(n629) );
  NAND4X0_RVT U1033 ( .A1(n588), .A2(n587), .A3(n589), .A4(n692), .Y(n1426) );
  OR2X1_RVT U1034 ( .A1(n586), .A2(n585), .Y(n1461) );
  OR2X1_RVT U1035 ( .A1(n857), .A2(n831), .Y(n586) );
  AND2X1_RVT U1036 ( .A1(n915), .A2(n1215), .Y(n631) );
  OR3X1_RVT U1037 ( .A1(n598), .A2(n591), .A3(n590), .Y(n915) );
  AND3X1_RVT U1038 ( .A1(n719), .A2(exp_s2[7]), .A3(n840), .Y(n590) );
  NOR3X0_RVT U1039 ( .A1(exp_s2[7]), .A2(n841), .A3(n719), .Y(n591) );
  OAI21X2_RVT U1040 ( .A1(n866), .A2(n878), .A3(n871), .Y(n903) );
  AO21X1_RVT U1041 ( .A1(sum_s2[2]), .A2(n526), .A3(n596), .Y(n776) );
  AND2X1_RVT U1042 ( .A1(n738), .A2(n595), .Y(n715) );
  OR3X1_RVT U1043 ( .A1(sum_s2[2]), .A2(sum_s2[1]), .A3(n596), .Y(n595) );
  NAND3X0_RVT U1044 ( .A1(n610), .A2(n609), .A3(n608), .Y(n843) );
  OR2X4_RVT U1045 ( .A1(n756), .A2(n683), .Y(n608) );
  NAND2X0_RVT U1046 ( .A1(n716), .A2(n611), .Y(n735) );
  INVX1_RVT U1047 ( .A(n732), .Y(n611) );
  XNOR2X2_RVT U1048 ( .A1(n682), .A2(n455), .Y(n716) );
  AO21X1_RVT U1049 ( .A1(n619), .A2(n617), .A3(n616), .Y(final_result_c[7]) );
  AO22X1_RVT U1050 ( .A1(n1411), .A2(n1412), .A3(n1216), .A4(n1415), .Y(n616)
         );
  AOI22X1_RVT U1051 ( .A1(n720), .A2(n661), .A3(n618), .A4(n662), .Y(n617) );
  OA21X1_RVT U1052 ( .A1(n925), .A2(n631), .A3(n660), .Y(n619) );
  OR3X1_RVT U1053 ( .A1(n836), .A2(n684), .A3(n514), .Y(n621) );
  NOR3X0_RVT U1054 ( .A1(n1453), .A2(n1458), .A3(n464), .Y(n661) );
  AND2X1_RVT U1055 ( .A1(n665), .A2(n664), .Y(n912) );
  NOR2X0_RVT U1056 ( .A1(n627), .A2(n626), .Y(n1428) );
  AND2X1_RVT U1057 ( .A1(n694), .A2(n698), .Y(n692) );
  OR2X1_RVT U1058 ( .A1(n645), .A2(n643), .Y(n627) );
  OR2X1_RVT U1059 ( .A1(n1417), .A2(n831), .Y(n643) );
  XNOR2X2_RVT U1060 ( .A1(n807), .A2(n811), .Y(n1446) );
  AND2X1_RVT U1061 ( .A1(exp_s2[2]), .A2(exp_s2[1]), .Y(n628) );
  AND2X1_RVT U1062 ( .A1(n661), .A2(n630), .Y(n1411) );
  AND2X1_RVT U1063 ( .A1(n631), .A2(n463), .Y(n630) );
  NAND3X0_RVT U1064 ( .A1(n667), .A2(n788), .A3(n633), .Y(n664) );
  OA22X1_RVT U1065 ( .A1(n663), .A2(n514), .A3(n788), .A4(n633), .Y(n665) );
  OA21X1_RVT U1066 ( .A1(n787), .A2(n683), .A3(n789), .Y(n633) );
  INVX0_RVT U1067 ( .A(sum_s2[10]), .Y(n709) );
  NAND4X0_RVT U1068 ( .A1(n634), .A2(n637), .A3(n635), .A4(n735), .Y(n701) );
  OR3X1_RVT U1069 ( .A1(n636), .A2(n688), .A3(n748), .Y(n635) );
  AND2X1_RVT U1070 ( .A1(n638), .A2(n687), .Y(n637) );
  NAND3X0_RVT U1071 ( .A1(n751), .A2(n734), .A3(n752), .Y(n638) );
  OA21X1_RVT U1072 ( .A1(n643), .A2(n642), .A3(n502), .Y(n1429) );
  OR3X1_RVT U1073 ( .A1(n645), .A2(n626), .A3(n1424), .Y(n642) );
  OR2X1_RVT U1074 ( .A1(n831), .A2(n626), .Y(n1418) );
  INVX0_RVT U1075 ( .A(n1421), .Y(n645) );
  INVX0_RVT U1076 ( .A(n469), .Y(n650) );
  AND2X1_RVT U1077 ( .A1(n752), .A2(n738), .Y(n731) );
  INVX0_RVT U1078 ( .A(n654), .Y(n1436) );
  OR3X1_RVT U1079 ( .A1(n677), .A2(n653), .A3(n652), .Y(n654) );
  AND2X1_RVT U1080 ( .A1(n657), .A2(n658), .Y(n1417) );
  OR2X1_RVT U1081 ( .A1(n824), .A2(n767), .Y(n657) );
  OR3X1_RVT U1082 ( .A1(n1461), .A2(n659), .A3(n1462), .Y(n703) );
  NAND2X0_RVT U1083 ( .A1(n911), .A2(n473), .Y(n660) );
  OR2X1_RVT U1084 ( .A1(n666), .A2(n684), .Y(n663) );
  OR2X1_RVT U1085 ( .A1(n788), .A2(n787), .Y(n666) );
  INVX1_RVT U1086 ( .A(n890), .Y(n897) );
  NAND3X0_RVT U1087 ( .A1(n1441), .A2(n669), .A3(n675), .Y(n689) );
  OR2X1_RVT U1088 ( .A1(n671), .A2(n670), .Y(n675) );
  AND3X1_RVT U1089 ( .A1(n676), .A2(n678), .A3(n674), .Y(n669) );
  AO22X1_RVT U1090 ( .A1(n916), .A2(n673), .A3(n812), .A4(n461), .Y(n670) );
  AND2X1_RVT U1091 ( .A1(n672), .A2(n462), .Y(n671) );
  AND2X1_RVT U1092 ( .A1(n680), .A2(n467), .Y(n674) );
  AND3X1_RVT U1093 ( .A1(n679), .A2(n785), .A3(n466), .Y(n677) );
  OR3X1_RVT U1094 ( .A1(n823), .A2(n821), .A3(n822), .Y(n672) );
  OR2X1_RVT U1095 ( .A1(n757), .A2(n753), .Y(n687) );
  AND2X1_RVT U1096 ( .A1(n702), .A2(n464), .Y(n691) );
  OR2X1_RVT U1097 ( .A1(n537), .A2(n830), .Y(n694) );
  OA21X1_RVT U1098 ( .A1(\mode_s2[1] ), .A2(n537), .A3(n829), .Y(n698) );
  NAND4X0_RVT U1099 ( .A1(n1457), .A2(n1465), .A3(n1456), .A4(n703), .Y(
        final_result_c[13]) );
  NAND3X0_RVT U1100 ( .A1(n518), .A2(n706), .A3(n526), .Y(n740) );
  NAND3X0_RVT U1101 ( .A1(n518), .A2(n526), .A3(n712), .Y(n704) );
  NAND3X0_RVT U1102 ( .A1(n706), .A2(n713), .A3(n714), .Y(n705) );
  AND2X1_RVT U1103 ( .A1(n1501), .A2(n1497), .Y(n706) );
  NAND4X0_RVT U1104 ( .A1(n1501), .A2(n711), .A3(n525), .A4(n709), .Y(n708) );
  AND2X1_RVT U1105 ( .A1(n525), .A2(n1497), .Y(n733) );
  AND2X1_RVT U1106 ( .A1(n1531), .A2(n1495), .Y(n712) );
  INVX0_RVT U1107 ( .A(n781), .Y(n741) );
  INVX0_RVT U1108 ( .A(n780), .Y(n760) );
  OR2X1_RVT U1109 ( .A1(n1217), .A2(n1216), .Y(n1532) );
  NOR2X0_RVT U1110 ( .A1(n1413), .A2(n1412), .Y(underflow_c) );
  NAND3X0_RVT U1111 ( .A1(n1466), .A2(n1465), .A3(n1464), .Y(
        final_result_c[14]) );
  AND2X1_RVT U1112 ( .A1(n612), .A2(n731), .Y(n761) );
  OR2X1_RVT U1113 ( .A1(n1038), .A2(n945), .Y(n722) );
  OR2X1_RVT U1114 ( .A1(opb[12]), .A2(n950), .Y(n723) );
  AND2X1_RVT U1115 ( .A1(aligned_a_s1[8]), .A2(n1526), .Y(n725) );
  AND2X1_RVT U1116 ( .A1(aligned_a_s1[9]), .A2(n1525), .Y(n726) );
  OR2X1_RVT U1117 ( .A1(aligned_a_s1[9]), .A2(n1525), .Y(n727) );
  NOR2X0_RVT U1118 ( .A1(opb[11]), .A2(n967), .Y(n954) );
  OAI21X1_RVT U1119 ( .A1(n900), .A2(n906), .A3(n907), .Y(n874) );
  AOI21X1_RVT U1120 ( .A1(n803), .A2(n802), .A3(n801), .Y(n838) );
  AO21X1_RVT U1121 ( .A1(n745), .A2(n611), .A3(n744), .Y(n746) );
  NBUFFX2_RVT U1122 ( .A(n786), .Y(n806) );
  OAI21X1_RVT U1123 ( .A1(n1031), .A2(n1030), .A3(n1029), .Y(n1032) );
  INVX0_RVT U1124 ( .A(n1075), .Y(n1024) );
  INVX0_RVT U1125 ( .A(n1328), .Y(n1280) );
  OAI21X1_RVT U1126 ( .A1(n1370), .A2(n1122), .A3(n1121), .Y(n1123) );
  INVX0_RVT U1127 ( .A(n1396), .Y(n1398) );
  INVX0_RVT U1128 ( .A(n1234), .Y(n1093) );
  INVX0_RVT U1129 ( .A(n1345), .Y(n1348) );
  NOR2X0_RVT U1130 ( .A1(n1336), .A2(n1334), .Y(n1318) );
  INVX0_RVT U1131 ( .A(opb[2]), .Y(n1177) );
  INVX0_RVT U1132 ( .A(opa[4]), .Y(n1162) );
  INVX1_RVT U1133 ( .A(n1199), .Y(n1179) );
  INVX0_RVT U1134 ( .A(n1489), .Y(n1467) );
  XNOR2X1_RVT U1135 ( .A1(n1360), .A2(n1359), .Y(n1361) );
  OA21X1_RVT U1136 ( .A1(n920), .A2(n919), .A3(n918), .Y(n1415) );
  XOR2X1_RVT U1137 ( .A1(n1322), .A2(n1325), .Y(n1333) );
  INVX1_RVT U1138 ( .A(n1256), .Y(n1409) );
  XNOR2X1_RVT U1139 ( .A1(n926), .A2(opb[15]), .Y(n436) );
  OR2X1_RVT U1144 ( .A1(\DP_OP_138J1_122_6209/n5 ), .A2(exp_s2[6]), .Y(n729)
         );
  NAND2X0_RVT U1145 ( .A1(n739), .A2(n541), .Y(n745) );
  INVX1_RVT U1146 ( .A(n753), .Y(n754) );
  NOR2X0_RVT U1147 ( .A1(n453), .A2(n858), .Y(n787) );
  INVX1_RVT U1148 ( .A(n787), .Y(n797) );
  NAND2X0_RVT U1149 ( .A1(n453), .A2(n858), .Y(n789) );
  INVX0_RVT U1150 ( .A(n843), .Y(n842) );
  XNOR2X1_RVT U1151 ( .A1(n847), .A2(n472), .Y(n922) );
  NBUFFX2_RVT U1152 ( .A(n758), .Y(n759) );
  INVX1_RVT U1153 ( .A(n779), .Y(n774) );
  INVX0_RVT U1154 ( .A(n814), .Y(n763) );
  INVX0_RVT U1155 ( .A(n815), .Y(n778) );
  NOR2X0_RVT U1156 ( .A1(\DP_OP_138J1_122_6209/n5 ), .A2(n724), .Y(n796) );
  NAND2X0_RVT U1157 ( .A1(\DP_OP_138J1_122_6209/n5 ), .A2(n724), .Y(n800) );
  NAND2X0_RVT U1158 ( .A1(n791), .A2(n797), .Y(n793) );
  INVX0_RVT U1159 ( .A(n800), .Y(n790) );
  AOI21X1_RVT U1160 ( .A1(n803), .A2(n791), .A3(n790), .Y(n792) );
  NOR2X0_RVT U1161 ( .A1(exp_s2[5]), .A2(n721), .Y(n799) );
  INVX0_RVT U1162 ( .A(n799), .Y(n794) );
  NAND2X0_RVT U1163 ( .A1(exp_s2[5]), .A2(n721), .Y(n798) );
  NOR2X0_RVT U1164 ( .A1(n799), .A2(n796), .Y(n802) );
  NAND2X0_RVT U1165 ( .A1(n802), .A2(n797), .Y(n836) );
  NOR2X0_RVT U1166 ( .A1(exp_s2[6]), .A2(\DP_OP_138J1_122_6209/n229 ), .Y(n839) );
  INVX0_RVT U1167 ( .A(n839), .Y(n804) );
  NAND2X0_RVT U1168 ( .A1(exp_s2[6]), .A2(\DP_OP_138J1_122_6209/n229 ), .Y(
        n837) );
  INVX0_RVT U1169 ( .A(n816), .Y(n818) );
  AND2X1_RVT U1170 ( .A1(sign_s2), .A2(\mode_s2[1] ), .Y(n827) );
  AND2X1_RVT U1171 ( .A1(n1496), .A2(n1499), .Y(n834) );
  AND2X1_RVT U1172 ( .A1(n1510), .A2(n1498), .Y(n833) );
  AND2X1_RVT U1173 ( .A1(n1495), .A2(n1502), .Y(n832) );
  NAND4X0_RVT U1174 ( .A1(n834), .A2(n833), .A3(n832), .A4(n1518), .Y(n835) );
  OA21X1_RVT U1175 ( .A1(n835), .A2(n740), .A3(n1522), .Y(n1215) );
  OR2X1_RVT U1176 ( .A1(n839), .A2(n836), .Y(n841) );
  OA21X1_RVT U1177 ( .A1(n839), .A2(n838), .A3(n837), .Y(n840) );
  AND2X1_RVT U1178 ( .A1(\DP_OP_138J1_122_6209/n226 ), .A2(n641), .Y(n844) );
  HADDX1_RVT U1179 ( .A0(n845), .B0(n844), .C1(n850), .SO(n848) );
  NAND2X0_RVT U1180 ( .A1(n850), .A2(n849), .Y(n892) );
  NAND2X0_RVT U1181 ( .A1(n860), .A2(n859), .Y(n871) );
  HADDX1_RVT U1182 ( .A0(\DP_OP_138J1_122_6209/n5 ), .B0(n724), .C1(n864), 
        .SO(n860) );
  NOR2X0_RVT U1183 ( .A1(n864), .A2(n863), .Y(n868) );
  NAND2X0_RVT U1184 ( .A1(n864), .A2(n863), .Y(n900) );
  HADDX1_RVT U1185 ( .A0(exp_s2[5]), .B0(n721), .C1(n873), .SO(n863) );
  NOR2X0_RVT U1186 ( .A1(n873), .A2(n872), .Y(n906) );
  NOR2X0_RVT U1187 ( .A1(n906), .A2(n868), .Y(n875) );
  NAND2X0_RVT U1188 ( .A1(n875), .A2(n869), .Y(n879) );
  INVX0_RVT U1189 ( .A(n871), .Y(n876) );
  NAND2X0_RVT U1190 ( .A1(n873), .A2(n872), .Y(n907) );
  AOI21X1_RVT U1191 ( .A1(n876), .A2(n875), .A3(n874), .Y(n877) );
  HADDX1_RVT U1192 ( .A0(exp_s2[6]), .B0(\DP_OP_138J1_122_6209/n229 ), .C1(
        n882), .SO(n872) );
  INVX0_RVT U1193 ( .A(n882), .Y(n883) );
  NAND2X0_RVT U1194 ( .A1(n895), .A2(n894), .Y(n896) );
  NAND2X0_RVT U1195 ( .A1(n902), .A2(n899), .Y(n905) );
  INVX0_RVT U1196 ( .A(n900), .Y(n901) );
  INVX0_RVT U1197 ( .A(n906), .Y(n908) );
  AND2X1_RVT U1198 ( .A1(special_s2), .A2(special_result_s2[10]), .Y(n925) );
  NAND2X0_RVT U1199 ( .A1(n922), .A2(n1511), .Y(n920) );
  NAND2X0_RVT U1200 ( .A1(n916), .A2(n915), .Y(n919) );
  INVX0_RVT U1201 ( .A(n917), .Y(n918) );
  OR2X1_RVT U1202 ( .A1(n467), .A2(n925), .Y(n924) );
  NOR2X0_RVT U1203 ( .A1(n922), .A2(n925), .Y(n923) );
  MUX21X1_RVT U1204 ( .A1(sign_s2), .A2(special_result_s2[15]), .S0(special_s2), .Y(final_result_c[15]) );
  XNOR2X1_RVT U1205 ( .A1(n1118), .A2(aligned_b_s1[0]), .Y(\C1/DATA2_0 ) );
  INVX0_RVT U1206 ( .A(subtract), .Y(n926) );
  AND2X1_RVT U1207 ( .A1(opa[8]), .A2(n927), .Y(n977) );
  OR2X1_RVT U1208 ( .A1(opb[14]), .A2(opb[13]), .Y(n930) );
  OR2X1_RVT U1209 ( .A1(opb[11]), .A2(opb[9]), .Y(n929) );
  OR4X1_RVT U1210 ( .A1(opb[7]), .A2(opb[8]), .A3(opb[10]), .A4(opb[12]), .Y(
        n928) );
  OR2X1_RVT U1211 ( .A1(opb[7]), .A2(n1219), .Y(n1383) );
  OR2X1_RVT U1212 ( .A1(opa[14]), .A2(opa[13]), .Y(n933) );
  OR2X1_RVT U1213 ( .A1(opa[11]), .A2(opa[9]), .Y(n932) );
  OR4X1_RVT U1214 ( .A1(opa[8]), .A2(opa[7]), .A3(opa[10]), .A4(opa[12]), .Y(
        n931) );
  OR2X1_RVT U1215 ( .A1(opa[7]), .A2(n1218), .Y(n1384) );
  NAND2X0_RVT U1216 ( .A1(opb[8]), .A2(n934), .Y(n978) );
  INVX0_RVT U1217 ( .A(n939), .Y(n936) );
  NAND2X0_RVT U1218 ( .A1(opb[9]), .A2(n935), .Y(n938) );
  NAND2X0_RVT U1219 ( .A1(n936), .A2(n938), .Y(n1017) );
  NOR2X0_RVT U1220 ( .A1(n939), .A2(n977), .Y(n941) );
  AOI21X1_RVT U1221 ( .A1(n942), .A2(n941), .A3(n940), .Y(n952) );
  NOR2X0_RVT U1222 ( .A1(opb[10]), .A2(n943), .Y(n953) );
  INVX0_RVT U1223 ( .A(n953), .Y(n944) );
  NAND2X0_RVT U1224 ( .A1(opb[10]), .A2(n943), .Y(n951) );
  NAND2X0_RVT U1225 ( .A1(n944), .A2(n951), .Y(n1035) );
  OR2X1_RVT U1226 ( .A1(opb[13]), .A2(n1097), .Y(n1037) );
  OR2X1_RVT U1227 ( .A1(opb[14]), .A2(n946), .Y(n1096) );
  NAND2X0_RVT U1228 ( .A1(opb[14]), .A2(n946), .Y(n947) );
  NAND2X0_RVT U1229 ( .A1(n1096), .A2(n947), .Y(n1039) );
  NAND2X0_RVT U1230 ( .A1(opb[12]), .A2(n950), .Y(n1041) );
  NAND2X0_RVT U1231 ( .A1(n1041), .A2(n954), .Y(n949) );
  NAND2X0_RVT U1232 ( .A1(opb[13]), .A2(n1097), .Y(n948) );
  NAND2X0_RVT U1233 ( .A1(n1037), .A2(n948), .Y(n1040) );
  NAND2X0_RVT U1234 ( .A1(n723), .A2(n1041), .Y(n1043) );
  NAND2X0_RVT U1235 ( .A1(opb[11]), .A2(n967), .Y(n955) );
  NAND2X0_RVT U1236 ( .A1(n956), .A2(n955), .Y(n1049) );
  OR2X1_RVT U1237 ( .A1(n1151), .A2(n992), .Y(n1063) );
  OR2X1_RVT U1238 ( .A1(n1064), .A2(n1063), .Y(n975) );
  AND2X1_RVT U1239 ( .A1(opb[14]), .A2(n962), .Y(n971) );
  AO22X1_RVT U1240 ( .A1(n1097), .A2(opb[13]), .A3(opb[12]), .A4(n968), .Y(
        n1036) );
  OR2X1_RVT U1241 ( .A1(n971), .A2(n1036), .Y(n974) );
  AO22X1_RVT U1242 ( .A1(n967), .A2(opb[11]), .A3(opb[10]), .A4(n964), .Y(
        n1042) );
  AO22X1_RVT U1243 ( .A1(n934), .A2(opb[8]), .A3(opb[9]), .A4(n963), .Y(n1027)
         );
  NOR3X0_RVT U1244 ( .A1(n977), .A2(n1384), .A3(n1014), .Y(n966) );
  OA22X1_RVT U1245 ( .A1(n964), .A2(opb[10]), .A3(opb[9]), .A4(n963), .Y(n965)
         );
  OA21X1_RVT U1246 ( .A1(n1027), .A2(n966), .A3(n965), .Y(n970) );
  OA22X1_RVT U1247 ( .A1(n968), .A2(opb[12]), .A3(opb[11]), .A4(n967), .Y(n969) );
  OA21X1_RVT U1248 ( .A1(n1042), .A2(n970), .A3(n969), .Y(n973) );
  OA21X1_RVT U1249 ( .A1(n1037), .A2(n971), .A3(n1096), .Y(n972) );
  OA21X2_RVT U1250 ( .A1(n974), .A2(n973), .A3(n972), .Y(n1382) );
  INVX0_RVT U1251 ( .A(opa[2]), .Y(n1161) );
  INVX0_RVT U1252 ( .A(n977), .Y(n979) );
  NAND2X0_RVT U1253 ( .A1(n979), .A2(n978), .Y(n1019) );
  OR2X1_RVT U1254 ( .A1(n1161), .A2(n1199), .Y(n983) );
  INVX0_RVT U1255 ( .A(opa[1]), .Y(n1158) );
  OR2X1_RVT U1256 ( .A1(n1158), .A2(n1163), .Y(n982) );
  INVX0_RVT U1257 ( .A(opa[3]), .Y(n1164) );
  AND2X1_RVT U1258 ( .A1(n1002), .A2(n1021), .Y(n993) );
  OR2X1_RVT U1259 ( .A1(n1164), .A2(n1159), .Y(n996) );
  NAND3X0_RVT U1260 ( .A1(n983), .A2(n982), .A3(n996), .Y(n988) );
  INVX0_RVT U1261 ( .A(n1063), .Y(n984) );
  NAND3X0_RVT U1262 ( .A1(n1382), .A2(n984), .A3(n1064), .Y(n1171) );
  INVX0_RVT U1263 ( .A(opa[5]), .Y(n1160) );
  OAI22X1_RVT U1264 ( .A1(n1162), .A2(n1181), .A3(n1160), .A4(n1163), .Y(n985)
         );
  AO21X1_RVT U1265 ( .A1(opa[6]), .A2(n1179), .A3(n985), .Y(n986) );
  AO21X1_RVT U1266 ( .A1(n1100), .A2(n993), .A3(n986), .Y(n1147) );
  AO22X1_RVT U1267 ( .A1(n1229), .A2(n1147), .A3(opa[0]), .A4(n1231), .Y(n987)
         );
  AO21X1_RVT U1268 ( .A1(n1227), .A2(n988), .A3(n987), .Y(aligned_a_c[3]) );
  OR2X1_RVT U1269 ( .A1(opa[1]), .A2(opa[0]), .Y(n989) );
  OR2X1_RVT U1270 ( .A1(n989), .A2(opa[5]), .Y(n991) );
  OR2X1_RVT U1271 ( .A1(opa[3]), .A2(opa[2]), .Y(n990) );
  OR3X1_RVT U1272 ( .A1(opa[4]), .A2(n991), .A3(n990), .Y(n1001) );
  OR2X1_RVT U1273 ( .A1(opa[6]), .A2(n1001), .Y(n1470) );
  INVX0_RVT U1274 ( .A(n1470), .Y(n1221) );
  OR2X1_RVT U1275 ( .A1(n1064), .A2(n992), .Y(n1167) );
  AO22X1_RVT U1276 ( .A1(opa[0]), .A2(n993), .A3(n1063), .A4(n1167), .Y(n1000)
         );
  NOR2X0_RVT U1277 ( .A1(opa[1]), .A2(opa[0]), .Y(n995) );
  NAND2X0_RVT U1278 ( .A1(n1002), .A2(opa[2]), .Y(n994) );
  NAND3X0_RVT U1279 ( .A1(n996), .A2(n995), .A3(n994), .Y(n998) );
  OAI22X1_RVT U1280 ( .A1(n1162), .A2(n1159), .A3(n1161), .A4(n1163), .Y(n997)
         );
  AO21X1_RVT U1281 ( .A1(n1179), .A2(opa[3]), .A3(n997), .Y(n1085) );
  OA21X1_RVT U1282 ( .A1(n998), .A2(n1085), .A3(n1064), .Y(n999) );
  NOR2X0_RVT U1283 ( .A1(n1000), .A2(n999), .Y(n1006) );
  OR2X1_RVT U1284 ( .A1(n1002), .A2(n1001), .Y(n1004) );
  INVX0_RVT U1285 ( .A(opa[6]), .Y(n1148) );
  OA22X1_RVT U1286 ( .A1(n1160), .A2(n1181), .A3(n1148), .A4(n1163), .Y(n1003)
         );
  AO22X1_RVT U1287 ( .A1(n1218), .A2(n1221), .A3(n1006), .A4(n1005), .Y(n1007)
         );
  NOR2X0_RVT U1288 ( .A1(n1007), .A2(n1231), .Y(aligned_a_c[0]) );
  OAI22X1_RVT U1289 ( .A1(n1164), .A2(n1181), .A3(n1148), .A4(n1159), .Y(n1009) );
  OAI22X1_RVT U1290 ( .A1(n1162), .A2(n1163), .A3(n1160), .A4(n1199), .Y(n1008) );
  OR2X1_RVT U1291 ( .A1(n1009), .A2(n1008), .Y(n1149) );
  OR2X1_RVT U1292 ( .A1(n1181), .A2(n1218), .Y(n1150) );
  NOR2X0_RVT U1293 ( .A1(n1150), .A2(n1171), .Y(n1010) );
  AO21X1_RVT U1294 ( .A1(n1231), .A2(opa[3]), .A3(n1010), .Y(n1011) );
  AO21X1_RVT U1295 ( .A1(n1227), .A2(n1149), .A3(n1011), .Y(aligned_a_c[6]) );
  OR2X1_RVT U1296 ( .A1(opb[1]), .A2(opb[0]), .Y(n1020) );
  OR2X1_RVT U1297 ( .A1(n1020), .A2(opb[5]), .Y(n1013) );
  OR2X1_RVT U1298 ( .A1(opb[3]), .A2(opb[2]), .Y(n1012) );
  OR3X1_RVT U1299 ( .A1(opb[4]), .A2(n1013), .A3(n1012), .Y(n1058) );
  OR2X1_RVT U1300 ( .A1(opb[6]), .A2(n1058), .Y(n1469) );
  INVX0_RVT U1301 ( .A(n1469), .Y(n1222) );
  NOR2X0_RVT U1302 ( .A1(opa[8]), .A2(n1015), .Y(n1016) );
  NAND2X0_RVT U1303 ( .A1(opa[8]), .A2(n1015), .Y(n1031) );
  INVX0_RVT U1304 ( .A(n1073), .Y(n1067) );
  AO21X1_RVT U1305 ( .A1(n1059), .A2(opb[2]), .A3(n1020), .Y(n1025) );
  INVX0_RVT U1306 ( .A(opb[3]), .Y(n1196) );
  AND2X1_RVT U1307 ( .A1(n1059), .A2(n1021), .Y(n1070) );
  OR2X1_RVT U1308 ( .A1(n1196), .A2(n1201), .Y(n1075) );
  INVX0_RVT U1309 ( .A(opb[4]), .Y(n1184) );
  OAI22X1_RVT U1310 ( .A1(n1184), .A2(n1201), .A3(n1177), .A4(n1183), .Y(n1023) );
  AO21X1_RVT U1311 ( .A1(opb[3]), .A2(n1179), .A3(n1023), .Y(n1193) );
  NOR3X0_RVT U1312 ( .A1(n1025), .A2(n1024), .A3(n1193), .Y(n1057) );
  NOR2X0_RVT U1313 ( .A1(opa[9]), .A2(n1028), .Y(n1030) );
  NAND2X0_RVT U1314 ( .A1(opa[9]), .A2(n1028), .Y(n1029) );
  AOI21X1_RVT U1315 ( .A1(n1034), .A2(n1033), .A3(n1032), .Y(n1047) );
  XNOR2X1_RVT U1316 ( .A1(n722), .A2(n1039), .Y(n1054) );
  XNOR2X1_RVT U1317 ( .A1(n1041), .A2(n1040), .Y(n1053) );
  NAND2X0_RVT U1318 ( .A1(n967), .A2(n1042), .Y(n1044) );
  XNOR2X1_RVT U1319 ( .A1(n1044), .A2(n1043), .Y(n1052) );
  NOR2X0_RVT U1320 ( .A1(opa[10]), .A2(n1045), .Y(n1048) );
  NAND2X0_RVT U1321 ( .A1(opa[10]), .A2(n1045), .Y(n1046) );
  OR2X1_RVT U1322 ( .A1(n1204), .A2(n1055), .Y(n1072) );
  OR2X1_RVT U1323 ( .A1(n1073), .A2(n1055), .Y(n1203) );
  AOI22X1_RVT U1324 ( .A1(opb[0]), .A2(n1070), .A3(n1072), .A4(n1203), .Y(
        n1056) );
  OA21X1_RVT U1325 ( .A1(n1067), .A2(n1057), .A3(n1056), .Y(n1062) );
  OR2X1_RVT U1326 ( .A1(n1059), .A2(n1058), .Y(n1060) );
  INVX0_RVT U1327 ( .A(opb[6]), .Y(n1180) );
  INVX0_RVT U1328 ( .A(opb[5]), .Y(n1182) );
  OA222X1_RVT U1329 ( .A1(n1183), .A2(n1180), .A3(n1181), .A4(n1182), .A5(
        n1199), .A6(n1219), .Y(n1191) );
  AO22X1_RVT U1330 ( .A1(n1219), .A2(n1222), .A3(n1062), .A4(n1061), .Y(n1066)
         );
  NOR3X0_RVT U1331 ( .A1(n1064), .A2(n1181), .A3(n1063), .Y(n1065) );
  OR2X2_RVT U1332 ( .A1(n1065), .A2(n1382), .Y(n1211) );
  NOR2X0_RVT U1333 ( .A1(n1066), .A2(n1211), .Y(aligned_b_c[0]) );
  OAI22X1_RVT U1334 ( .A1(n1184), .A2(n1181), .A3(n1182), .A4(n1183), .Y(n1068) );
  AO21X1_RVT U1335 ( .A1(opb[6]), .A2(n1179), .A3(n1068), .Y(n1069) );
  AO21X1_RVT U1336 ( .A1(n1071), .A2(n1070), .A3(n1069), .Y(n1176) );
  OR2X1_RVT U1337 ( .A1(n1073), .A2(n1072), .Y(n1074) );
  OR2X1_RVT U1338 ( .A1(n1177), .A2(n1199), .Y(n1077) );
  INVX0_RVT U1339 ( .A(opb[1]), .Y(n1202) );
  OR2X1_RVT U1340 ( .A1(n1202), .A2(n1183), .Y(n1076) );
  NAND3X0_RVT U1341 ( .A1(n1077), .A2(n1076), .A3(n1075), .Y(n1078) );
  AO22X1_RVT U1342 ( .A1(opb[0]), .A2(n1211), .A3(n1214), .A4(n1078), .Y(n1079) );
  AO21X1_RVT U1343 ( .A1(n1083), .A2(n1176), .A3(n1079), .Y(aligned_b_c[3]) );
  OAI22X1_RVT U1344 ( .A1(n1180), .A2(n1181), .A3(n1183), .A4(n1219), .Y(n1206) );
  OAI22X1_RVT U1345 ( .A1(n1177), .A2(n1181), .A3(n1182), .A4(n1201), .Y(n1081) );
  OAI22X1_RVT U1346 ( .A1(n1196), .A2(n1183), .A3(n1184), .A4(n1199), .Y(n1080) );
  OR2X1_RVT U1347 ( .A1(n1081), .A2(n1080), .Y(n1207) );
  AO22X1_RVT U1348 ( .A1(opb[2]), .A2(n1211), .A3(n1214), .A4(n1207), .Y(n1082) );
  AO21X1_RVT U1349 ( .A1(n1083), .A2(n1206), .A3(n1082), .Y(aligned_b_c[5]) );
  AO22X1_RVT U1350 ( .A1(n1229), .A2(n1146), .A3(opa[1]), .A4(n1231), .Y(n1084) );
  AO21X1_RVT U1351 ( .A1(n1227), .A2(n1085), .A3(n1084), .Y(aligned_a_c[4]) );
  NOR2X0_RVT U1352 ( .A1(aligned_b_s1[5]), .A2(aligned_a_s1[5]), .Y(n1336) );
  NOR2X0_RVT U1353 ( .A1(aligned_b_s1[4]), .A2(aligned_a_s1[4]), .Y(n1334) );
  NOR2X0_RVT U1354 ( .A1(aligned_b_s1[7]), .A2(aligned_a_s1[7]), .Y(n1266) );
  NOR2X0_RVT U1355 ( .A1(aligned_b_s1[6]), .A2(aligned_a_s1[6]), .Y(n1319) );
  NOR2X0_RVT U1356 ( .A1(n1266), .A2(n1319), .Y(n1089) );
  NAND2X0_RVT U1357 ( .A1(n1318), .A2(n1089), .Y(n1091) );
  NAND2X0_RVT U1358 ( .A1(aligned_b_s1[0]), .A2(aligned_a_s1[0]), .Y(n1399) );
  NOR2X0_RVT U1359 ( .A1(aligned_b_s1[1]), .A2(aligned_a_s1[1]), .Y(n1396) );
  NAND2X0_RVT U1360 ( .A1(aligned_b_s1[1]), .A2(aligned_a_s1[1]), .Y(n1397) );
  NOR2X0_RVT U1361 ( .A1(aligned_b_s1[2]), .A2(aligned_a_s1[2]), .Y(n1385) );
  NOR2X0_RVT U1362 ( .A1(aligned_b_s1[3]), .A2(aligned_a_s1[3]), .Y(n1365) );
  NOR2X0_RVT U1363 ( .A1(n1385), .A2(n1365), .Y(n1087) );
  NAND2X0_RVT U1364 ( .A1(aligned_b_s1[2]), .A2(aligned_a_s1[2]), .Y(n1386) );
  NAND2X0_RVT U1365 ( .A1(aligned_b_s1[3]), .A2(aligned_a_s1[3]), .Y(n1366) );
  AOI21X1_RVT U1366 ( .A1(n1364), .A2(n1087), .A3(n1086), .Y(n1261) );
  NAND2X0_RVT U1367 ( .A1(aligned_b_s1[4]), .A2(aligned_a_s1[4]), .Y(n1354) );
  NAND2X0_RVT U1368 ( .A1(aligned_b_s1[5]), .A2(aligned_a_s1[5]), .Y(n1337) );
  NAND2X0_RVT U1369 ( .A1(aligned_b_s1[6]), .A2(aligned_a_s1[6]), .Y(n1320) );
  NAND2X0_RVT U1370 ( .A1(aligned_b_s1[7]), .A2(aligned_a_s1[7]), .Y(n1267) );
  AOI21X1_RVT U1371 ( .A1(n1317), .A2(n1089), .A3(n1088), .Y(n1090) );
  NOR2X0_RVT U1372 ( .A1(aligned_b_s1[8]), .A2(aligned_a_s1[8]), .Y(n1291) );
  NOR2X0_RVT U1373 ( .A1(aligned_b_s1[9]), .A2(aligned_a_s1[9]), .Y(n1293) );
  NOR2X0_RVT U1374 ( .A1(n1291), .A2(n1293), .Y(n1233) );
  OR2X1_RVT U1375 ( .A1(aligned_b_s1[10]), .A2(aligned_a_s1[10]), .Y(n1235) );
  NAND2X0_RVT U1376 ( .A1(aligned_b_s1[8]), .A2(aligned_a_s1[8]), .Y(n1307) );
  NAND2X0_RVT U1377 ( .A1(aligned_b_s1[9]), .A2(aligned_a_s1[9]), .Y(n1294) );
  NAND2X0_RVT U1378 ( .A1(aligned_b_s1[10]), .A2(aligned_a_s1[10]), .Y(n1234)
         );
  AO21X1_RVT U1379 ( .A1(n1232), .A2(n1235), .A3(n1093), .Y(n1094) );
  AOI21X1_RVT U1380 ( .A1(n1309), .A2(n1092), .A3(n1094), .Y(n1095) );
  XNOR2X1_RVT U1381 ( .A1(n1528), .A2(sign_a_s1), .Y(n1256) );
  NOR2X0_RVT U1382 ( .A1(n1095), .A2(n1256), .Y(sum_c[11]) );
  INVX0_RVT U1383 ( .A(n1096), .Y(n1099) );
  OAI22X1_RVT U1384 ( .A1(n1099), .A2(n1098), .A3(n1097), .A4(n1382), .Y(
        exp_c[6]) );
  AND2X1_RVT U1385 ( .A1(n1231), .A2(n1100), .Y(aligned_a_c[10]) );
  AND2X1_RVT U1386 ( .A1(n1527), .A2(aligned_a_s1[10]), .Y(n1138) );
  AND2X1_RVT U1387 ( .A1(n1525), .A2(aligned_a_s1[9]), .Y(n1133) );
  AND2X1_RVT U1388 ( .A1(n1516), .A2(aligned_a_s1[6]), .Y(n1274) );
  AND2X1_RVT U1389 ( .A1(n1514), .A2(aligned_b_s1[7]), .Y(n1247) );
  INVX0_RVT U1390 ( .A(n1247), .Y(n1102) );
  AO22X1_RVT U1391 ( .A1(n1526), .A2(aligned_a_s1[8]), .A3(aligned_a_s1[7]), 
        .A4(n1523), .Y(n1101) );
  AO21X1_RVT U1392 ( .A1(n1274), .A2(n1102), .A3(n1101), .Y(n1112) );
  AO22X1_RVT U1393 ( .A1(n1512), .A2(aligned_a_s1[4]), .A3(aligned_a_s1[5]), 
        .A4(n1517), .Y(n1271) );
  AND2X1_RVT U1394 ( .A1(n1508), .A2(aligned_b_s1[0]), .Y(n1402) );
  OR2X1_RVT U1395 ( .A1(aligned_b_s1[1]), .A2(n1504), .Y(n1239) );
  AND2X1_RVT U1396 ( .A1(n1505), .A2(aligned_b_s1[3]), .Y(n1241) );
  AO22X1_RVT U1397 ( .A1(n1504), .A2(aligned_b_s1[1]), .A3(aligned_b_s1[2]), 
        .A4(n1506), .Y(n1103) );
  OR2X1_RVT U1398 ( .A1(n1241), .A2(n1103), .Y(n1104) );
  AO21X1_RVT U1399 ( .A1(n1402), .A2(n1239), .A3(n1104), .Y(n1107) );
  OR2X1_RVT U1400 ( .A1(aligned_b_s1[2]), .A2(n1506), .Y(n1375) );
  NAND2X0_RVT U1401 ( .A1(aligned_a_s1[3]), .A2(n1507), .Y(n1105) );
  AND2X1_RVT U1402 ( .A1(n1520), .A2(aligned_b_s1[4]), .Y(n1345) );
  AOI21X1_RVT U1403 ( .A1(n1107), .A2(n1106), .A3(n1345), .Y(n1110) );
  AND2X1_RVT U1404 ( .A1(n1513), .A2(aligned_b_s1[5]), .Y(n1245) );
  AO21X1_RVT U1405 ( .A1(aligned_b_s1[6]), .A2(n1519), .A3(n1247), .Y(n1108)
         );
  NOR2X0_RVT U1406 ( .A1(n1245), .A2(n1108), .Y(n1109) );
  OA21X1_RVT U1407 ( .A1(n1271), .A2(n1110), .A3(n1109), .Y(n1111) );
  OA22X1_RVT U1408 ( .A1(aligned_a_s1[8]), .A2(n1526), .A3(aligned_a_s1[9]), 
        .A4(n1525), .Y(n1253) );
  OA21X1_RVT U1409 ( .A1(n1112), .A2(n1111), .A3(n1253), .Y(n1113) );
  OR2X1_RVT U1410 ( .A1(aligned_a_s1[10]), .A2(n1527), .Y(n1117) );
  OA21X1_RVT U1411 ( .A1(n1114), .A2(n1113), .A3(n1117), .Y(n1116) );
  OA21X1_RVT U1412 ( .A1(sign_a_s1), .A2(n1407), .A3(sign_b_s1), .Y(n1145) );
  AND2X1_RVT U1413 ( .A1(mode_s1[1]), .A2(mode_s1[0]), .Y(n1115) );
  NAND3X0_RVT U1414 ( .A1(n1116), .A2(n1256), .A3(n1115), .Y(n1142) );
  NOR2X0_RVT U1415 ( .A1(aligned_b_s1[7]), .A2(n1514), .Y(n1128) );
  NOR2X0_RVT U1416 ( .A1(n1128), .A2(n1274), .Y(n1130) );
  NAND2X0_RVT U1417 ( .A1(n1130), .A2(n1324), .Y(n1132) );
  NOR2X0_RVT U1418 ( .A1(aligned_b_s1[0]), .A2(n1118), .Y(n1401) );
  NOR2X0_RVT U1419 ( .A1(aligned_b_s1[1]), .A2(n1504), .Y(n1120) );
  NAND2X0_RVT U1420 ( .A1(aligned_b_s1[1]), .A2(n1504), .Y(n1119) );
  NOR2X0_RVT U1421 ( .A1(aligned_b_s1[2]), .A2(n1506), .Y(n1371) );
  NOR2X0_RVT U1422 ( .A1(aligned_b_s1[3]), .A2(n1505), .Y(n1122) );
  NOR2X0_RVT U1423 ( .A1(n1371), .A2(n1122), .Y(n1124) );
  NAND2X0_RVT U1424 ( .A1(aligned_b_s1[2]), .A2(n1506), .Y(n1370) );
  NAND2X0_RVT U1425 ( .A1(aligned_b_s1[3]), .A2(n1505), .Y(n1121) );
  AOI21X1_RVT U1426 ( .A1(n1369), .A2(n1124), .A3(n1123), .Y(n1270) );
  NAND2X0_RVT U1427 ( .A1(aligned_b_s1[4]), .A2(n1520), .Y(n1340) );
  NOR2X0_RVT U1428 ( .A1(aligned_b_s1[5]), .A2(n1513), .Y(n1126) );
  NAND2X0_RVT U1429 ( .A1(aligned_b_s1[5]), .A2(n1513), .Y(n1125) );
  NAND2X0_RVT U1430 ( .A1(aligned_b_s1[6]), .A2(n1519), .Y(n1272) );
  NAND2X0_RVT U1431 ( .A1(aligned_b_s1[7]), .A2(n1514), .Y(n1127) );
  AOI21X1_RVT U1432 ( .A1(n1323), .A2(n1130), .A3(n1129), .Y(n1131) );
  OR2X1_RVT U1433 ( .A1(aligned_b_s1[8]), .A2(n1521), .Y(n1298) );
  AND2X1_RVT U1434 ( .A1(n1135), .A2(n1298), .Y(n1137) );
  AND2X1_RVT U1435 ( .A1(aligned_b_s1[8]), .A2(n1521), .Y(n1297) );
  AND2X1_RVT U1436 ( .A1(aligned_b_s1[9]), .A2(n1524), .Y(n1134) );
  AO21X1_RVT U1437 ( .A1(n1135), .A2(n1297), .A3(n1134), .Y(n1136) );
  AOI21X1_RVT U1438 ( .A1(n1311), .A2(n1137), .A3(n1136), .Y(n1238) );
  INVX0_RVT U1439 ( .A(n1138), .Y(n1139) );
  MUX21X1_RVT U1440 ( .A1(n1142), .A2(n1529), .S0(n1257), .Y(n1143) );
  OR2X1_RVT U1441 ( .A1(n1145), .A2(n1144), .Y(sign_c) );
  AO22X1_RVT U1442 ( .A1(opa[5]), .A2(n1231), .A3(n1227), .A4(n1146), .Y(
        aligned_a_c[8]) );
  AO22X1_RVT U1443 ( .A1(opa[4]), .A2(n1231), .A3(n1227), .A4(n1147), .Y(
        aligned_a_c[7]) );
  OAI22X1_RVT U1444 ( .A1(n1181), .A2(n1148), .A3(n1163), .A4(n1218), .Y(n1230) );
  AO22X1_RVT U1445 ( .A1(opa[6]), .A2(n1231), .A3(n1227), .A4(n1230), .Y(
        aligned_a_c[9]) );
  INVX0_RVT U1446 ( .A(opa[0]), .Y(n1157) );
  INVX0_RVT U1447 ( .A(n1149), .Y(n1154) );
  OR2X1_RVT U1448 ( .A1(n1167), .A2(n1150), .Y(n1153) );
  OR2X1_RVT U1449 ( .A1(n1152), .A2(n1231), .Y(n1169) );
  OAI22X1_RVT U1450 ( .A1(n1154), .A2(n1171), .A3(n1153), .A4(n1169), .Y(n1155) );
  AO21X1_RVT U1451 ( .A1(n1227), .A2(n1156), .A3(n1155), .Y(aligned_a_c[2]) );
  OAI22X1_RVT U1452 ( .A1(n1158), .A2(n1159), .A3(n1157), .A4(n1199), .Y(n1174) );
  OAI22X1_RVT U1453 ( .A1(n1161), .A2(n1181), .A3(n1160), .A4(n1159), .Y(n1166) );
  OAI22X1_RVT U1454 ( .A1(n1164), .A2(n1163), .A3(n1162), .A4(n1199), .Y(n1165) );
  OR2X1_RVT U1455 ( .A1(n1166), .A2(n1165), .Y(n1228) );
  INVX0_RVT U1456 ( .A(n1228), .Y(n1172) );
  INVX0_RVT U1457 ( .A(n1167), .Y(n1168) );
  NAND2X0_RVT U1458 ( .A1(n1230), .A2(n1168), .Y(n1170) );
  OAI22X1_RVT U1459 ( .A1(n1172), .A2(n1171), .A3(n1170), .A4(n1169), .Y(n1173) );
  AO21X1_RVT U1460 ( .A1(n1227), .A2(n1174), .A3(n1173), .Y(aligned_a_c[1]) );
  INVX1_RVT U1461 ( .A(n1211), .Y(n1195) );
  NOR2X0_RVT U1462 ( .A1(n1219), .A2(n1195), .Y(aligned_b_c[10]) );
  AO22X1_RVT U1463 ( .A1(opb[6]), .A2(n1211), .A3(n1214), .A4(n1206), .Y(
        aligned_b_c[9]) );
  AO22X1_RVT U1464 ( .A1(opb[5]), .A2(n1211), .A3(n1214), .A4(n1175), .Y(
        aligned_b_c[8]) );
  AO22X1_RVT U1465 ( .A1(opb[4]), .A2(n1211), .A3(n1214), .A4(n1176), .Y(
        aligned_b_c[7]) );
  INVX0_RVT U1466 ( .A(opb[0]), .Y(n1200) );
  OAI22X1_RVT U1467 ( .A1(n1177), .A2(n1201), .A3(n1200), .A4(n1183), .Y(n1178) );
  AO21X1_RVT U1468 ( .A1(n1179), .A2(opb[1]), .A3(n1178), .Y(n1190) );
  OR2X1_RVT U1469 ( .A1(n1181), .A2(n1219), .Y(n1194) );
  OR2X1_RVT U1470 ( .A1(n1203), .A2(n1194), .Y(n1188) );
  OAI22X1_RVT U1471 ( .A1(n1196), .A2(n1181), .A3(n1180), .A4(n1201), .Y(n1186) );
  OAI22X1_RVT U1472 ( .A1(n1184), .A2(n1183), .A3(n1182), .A4(n1199), .Y(n1185) );
  OR2X1_RVT U1473 ( .A1(n1186), .A2(n1185), .Y(n1198) );
  OAI22X1_RVT U1474 ( .A1(n1211), .A2(n1188), .A3(n1187), .A4(n1208), .Y(n1189) );
  AO21X1_RVT U1475 ( .A1(n1214), .A2(n1190), .A3(n1189), .Y(aligned_b_c[2]) );
  OAI22X1_RVT U1476 ( .A1(n1202), .A2(n1195), .A3(n1191), .A4(n1208), .Y(n1192) );
  AO21X1_RVT U1477 ( .A1(n1214), .A2(n1193), .A3(n1192), .Y(aligned_b_c[4]) );
  OAI22X1_RVT U1478 ( .A1(n1196), .A2(n1195), .A3(n1194), .A4(n1208), .Y(n1197) );
  AO21X1_RVT U1479 ( .A1(n1214), .A2(n1198), .A3(n1197), .Y(aligned_b_c[6]) );
  OAI22X1_RVT U1480 ( .A1(n1202), .A2(n1201), .A3(n1200), .A4(n1199), .Y(n1213) );
  INVX0_RVT U1481 ( .A(n1203), .Y(n1205) );
  NAND3X0_RVT U1482 ( .A1(n1206), .A2(n1205), .A3(n1204), .Y(n1210) );
  OAI22X1_RVT U1483 ( .A1(n1211), .A2(n1210), .A3(n1209), .A4(n1208), .Y(n1212) );
  AO21X1_RVT U1484 ( .A1(n1214), .A2(n1213), .A3(n1212), .Y(aligned_b_c[1]) );
  NAND2X0_RVT U1485 ( .A1(n1414), .A2(n540), .Y(n1500) );
  AND2X1_RVT U1486 ( .A1(n1410), .A2(n1215), .Y(n1217) );
  AND2X1_RVT U1487 ( .A1(n1219), .A2(n1218), .Y(n1220) );
  NAND3X0_RVT U1488 ( .A1(n1222), .A2(n1221), .A3(n1220), .Y(n1483) );
  NAND4X0_RVT U1489 ( .A1(opa[9]), .A2(opa[8]), .A3(opa[10]), .A4(opa[11]), 
        .Y(n1224) );
  NAND4X0_RVT U1490 ( .A1(opa[14]), .A2(opa[12]), .A3(opa[7]), .A4(opa[13]), 
        .Y(n1223) );
  OR2X1_RVT U1491 ( .A1(n1224), .A2(n1223), .Y(n1489) );
  NAND4X0_RVT U1492 ( .A1(opb[9]), .A2(opb[8]), .A3(opb[10]), .A4(opb[11]), 
        .Y(n1226) );
  NAND4X0_RVT U1493 ( .A1(opb[14]), .A2(opb[12]), .A3(opb[7]), .A4(opb[13]), 
        .Y(n1225) );
  OR2X1_RVT U1494 ( .A1(n1226), .A2(n1225), .Y(n1490) );
  NAND3X0_RVT U1495 ( .A1(n1483), .A2(n1489), .A3(n1490), .Y(special_c) );
  AO222X1_RVT U1496 ( .A1(n1231), .A2(opa[2]), .A3(n1230), .A4(n1229), .A5(
        n1228), .A6(n1227), .Y(aligned_a_c[5]) );
  AOI21X1_RVT U1497 ( .A1(n1309), .A2(n1233), .A3(n1232), .Y(n1236) );
  NAND2X0_RVT U1498 ( .A1(n1235), .A2(n1234), .Y(n1237) );
  INVX0_RVT U1499 ( .A(n1237), .Y(n1254) );
  XOR2X1_RVT U1500 ( .A1(n1238), .A2(n1254), .Y(n1259) );
  NOR2X0_RVT U1501 ( .A1(aligned_a_s1[6]), .A2(n1516), .Y(n1283) );
  NOR2X0_RVT U1502 ( .A1(n1247), .A2(n1283), .Y(n1249) );
  NOR2X0_RVT U1503 ( .A1(n1345), .A2(n1245), .Y(n1328) );
  NAND2X0_RVT U1504 ( .A1(n1249), .A2(n1328), .Y(n1251) );
  NOR2X0_RVT U1505 ( .A1(aligned_a_s1[1]), .A2(n1509), .Y(n1240) );
  NOR2X0_RVT U1506 ( .A1(aligned_a_s1[2]), .A2(n1515), .Y(n1376) );
  NOR2X0_RVT U1507 ( .A1(n1376), .A2(n1241), .Y(n1243) );
  AOI21X1_RVT U1508 ( .A1(n1374), .A2(n1243), .A3(n1242), .Y(n1279) );
  NAND2X0_RVT U1509 ( .A1(aligned_a_s1[4]), .A2(n1512), .Y(n1346) );
  NAND2X0_RVT U1510 ( .A1(aligned_a_s1[5]), .A2(n1517), .Y(n1244) );
  NAND2X0_RVT U1511 ( .A1(aligned_a_s1[6]), .A2(n1516), .Y(n1281) );
  NAND2X0_RVT U1512 ( .A1(aligned_a_s1[7]), .A2(n1523), .Y(n1246) );
  AOI21X1_RVT U1513 ( .A1(n1327), .A2(n1249), .A3(n1248), .Y(n1250) );
  AO21X1_RVT U1514 ( .A1(n727), .A2(n725), .A3(n726), .Y(n1252) );
  AOI21X1_RVT U1515 ( .A1(n1313), .A2(n1253), .A3(n1252), .Y(n1255) );
  AND2X1_RVT U1516 ( .A1(n1257), .A2(n1256), .Y(n1404) );
  AO222X1_RVT U1517 ( .A1(n1409), .A2(n1260), .A3(n1407), .A4(n1259), .A5(
        n1258), .A6(n1404), .Y(sum_c[10]) );
  INVX0_RVT U1518 ( .A(n1318), .Y(n1262) );
  NOR2X0_RVT U1519 ( .A1(n1319), .A2(n1262), .Y(n1265) );
  AOI21X1_RVT U1520 ( .A1(n1356), .A2(n1265), .A3(n1264), .Y(n1269) );
  INVX0_RVT U1521 ( .A(n1266), .Y(n1268) );
  NAND2X0_RVT U1522 ( .A1(n1268), .A2(n1267), .Y(n1277) );
  NOR2X0_RVT U1523 ( .A1(n1274), .A2(n1271), .Y(n1276) );
  AOI21X1_RVT U1524 ( .A1(n1358), .A2(n1276), .A3(n1275), .Y(n1278) );
  NOR2X0_RVT U1525 ( .A1(n1283), .A2(n1280), .Y(n1285) );
  AOI21X1_RVT U1526 ( .A1(n1360), .A2(n1285), .A3(n1284), .Y(n1287) );
  AO222X1_RVT U1527 ( .A1(n1409), .A2(n1290), .A3(n1407), .A4(n1289), .A5(
        n1288), .A6(n1404), .Y(sum_c[7]) );
  INVX0_RVT U1528 ( .A(n1291), .Y(n1308) );
  INVX0_RVT U1529 ( .A(n1307), .Y(n1292) );
  AOI21X1_RVT U1530 ( .A1(n1309), .A2(n1308), .A3(n1292), .Y(n1296) );
  INVX0_RVT U1531 ( .A(n1293), .Y(n1295) );
  NAND2X0_RVT U1532 ( .A1(n1295), .A2(n1294), .Y(n1299) );
  AOI21X1_RVT U1533 ( .A1(n1311), .A2(n1298), .A3(n1297), .Y(n1300) );
  OR2X1_RVT U1534 ( .A1(aligned_a_s1[8]), .A2(n1526), .Y(n1301) );
  AOI21X1_RVT U1535 ( .A1(n1313), .A2(n1301), .A3(n725), .Y(n1303) );
  AO222X1_RVT U1536 ( .A1(n1409), .A2(n1306), .A3(n1407), .A4(n1305), .A5(
        n1304), .A6(n1404), .Y(sum_c[9]) );
  NAND2X0_RVT U1537 ( .A1(n1308), .A2(n1307), .Y(n1310) );
  XNOR2X1_RVT U1538 ( .A1(n1309), .A2(n1310), .Y(n1316) );
  XNOR2X1_RVT U1539 ( .A1(n1311), .A2(n1312), .Y(n1315) );
  AO222X1_RVT U1540 ( .A1(n1409), .A2(n1316), .A3(n1407), .A4(n1315), .A5(
        n1314), .A6(n1404), .Y(sum_c[8]) );
  AOI21X1_RVT U1541 ( .A1(n1356), .A2(n1318), .A3(n1317), .Y(n1322) );
  INVX0_RVT U1542 ( .A(n1319), .Y(n1321) );
  NAND2X0_RVT U1543 ( .A1(n1321), .A2(n1320), .Y(n1325) );
  AOI21X1_RVT U1544 ( .A1(n1358), .A2(n1324), .A3(n1323), .Y(n1326) );
  AOI21X1_RVT U1545 ( .A1(n1360), .A2(n1328), .A3(n1327), .Y(n1330) );
  AO222X1_RVT U1546 ( .A1(n1409), .A2(n1333), .A3(n1407), .A4(n1332), .A5(
        n1331), .A6(n1404), .Y(sum_c[6]) );
  INVX0_RVT U1547 ( .A(n1354), .Y(n1335) );
  AOI21X1_RVT U1548 ( .A1(n1356), .A2(n1355), .A3(n1335), .Y(n1339) );
  INVX0_RVT U1549 ( .A(n1336), .Y(n1338) );
  NAND2X0_RVT U1550 ( .A1(n1338), .A2(n1337), .Y(n1343) );
  OR2X1_RVT U1551 ( .A1(aligned_b_s1[4]), .A2(n1520), .Y(n1342) );
  INVX0_RVT U1552 ( .A(n1340), .Y(n1341) );
  AOI21X1_RVT U1553 ( .A1(n1358), .A2(n1342), .A3(n1341), .Y(n1344) );
  INVX0_RVT U1554 ( .A(n1346), .Y(n1347) );
  AOI21X1_RVT U1555 ( .A1(n1360), .A2(n1348), .A3(n1347), .Y(n1350) );
  AO222X1_RVT U1556 ( .A1(n1409), .A2(n1353), .A3(n1407), .A4(n1352), .A5(
        n1351), .A6(n1404), .Y(sum_c[5]) );
  NAND2X0_RVT U1557 ( .A1(n1355), .A2(n1354), .Y(n1357) );
  AO222X1_RVT U1558 ( .A1(n1409), .A2(n1363), .A3(n1407), .A4(n1362), .A5(
        n1361), .A6(n1404), .Y(sum_c[4]) );
  INVX0_RVT U1559 ( .A(n1365), .Y(n1367) );
  NAND2X0_RVT U1560 ( .A1(n1367), .A2(n1366), .Y(n1372) );
  AO222X1_RVT U1561 ( .A1(n1409), .A2(n1381), .A3(n1407), .A4(n1380), .A5(
        n1379), .A6(n1404), .Y(sum_c[3]) );
  OR2X1_RVT U1562 ( .A1(opb[14]), .A2(opa[14]), .Y(exp_c[7]) );
  MUX21X1_RVT U1563 ( .A1(opa[12]), .A2(opb[12]), .S0(n1382), .Y(exp_c[5]) );
  MUX21X1_RVT U1564 ( .A1(opa[11]), .A2(opb[11]), .S0(n1382), .Y(exp_c[4]) );
  MUX21X1_RVT U1565 ( .A1(opa[10]), .A2(opb[10]), .S0(n1382), .Y(exp_c[3]) );
  MUX21X1_RVT U1566 ( .A1(opa[9]), .A2(opb[9]), .S0(n1382), .Y(exp_c[2]) );
  MUX21X1_RVT U1567 ( .A1(opa[8]), .A2(opb[8]), .S0(n1382), .Y(exp_c[1]) );
  MUX21X1_RVT U1568 ( .A1(n1384), .A2(n1383), .S0(n1382), .Y(exp_c[0]) );
  INVX0_RVT U1569 ( .A(n1385), .Y(n1387) );
  NAND2X0_RVT U1570 ( .A1(n1387), .A2(n1386), .Y(n1389) );
  XOR2X1_RVT U1571 ( .A1(n1392), .A2(n1391), .Y(n1393) );
  AO222X1_RVT U1572 ( .A1(n1409), .A2(n1395), .A3(n1407), .A4(n1394), .A5(
        n1393), .A6(n1404), .Y(sum_c[2]) );
  NAND2X0_RVT U1573 ( .A1(n1398), .A2(n1397), .Y(n1400) );
  XOR2X1_RVT U1574 ( .A1(n1403), .A2(n1401), .Y(n1406) );
  AO222X1_RVT U1575 ( .A1(n1409), .A2(n1408), .A3(n1407), .A4(n1406), .A5(
        n1405), .A6(n1404), .Y(sum_c[1]) );
  NAND2X0_RVT U1576 ( .A1(n1411), .A2(n1410), .Y(n1413) );
  XNOR2X1_RVT U1577 ( .A1(n626), .A2(n589), .Y(n1416) );
  XNOR2X1_RVT U1578 ( .A1(n1428), .A2(n1424), .Y(n1425) );
  INVX0_RVT U1579 ( .A(n1437), .Y(n1438) );
  AND2X1_RVT U1580 ( .A1(n703), .A2(n1443), .Y(n1444) );
  NAND2X0_RVT U1581 ( .A1(n631), .A2(n1448), .Y(n1450) );
  INVX1_RVT U1582 ( .A(n1453), .Y(n1455) );
  INVX1_RVT U1583 ( .A(n1458), .Y(n1460) );
  AND2X1_RVT U1584 ( .A1(special_s2), .A2(special_invalid_s2), .Y(invalid_c)
         );
  NAND2X0_RVT U1585 ( .A1(n1467), .A2(n1470), .Y(n1474) );
  INVX0_RVT U1586 ( .A(n1490), .Y(n1468) );
  NAND2X0_RVT U1587 ( .A1(n1468), .A2(n1469), .Y(n1475) );
  OA22X1_RVT U1588 ( .A1(opa[6]), .A2(n1474), .A3(opb[6]), .A4(n1475), .Y(
        n1473) );
  NOR2X0_RVT U1589 ( .A1(n1469), .A2(n1490), .Y(n1477) );
  NOR2X0_RVT U1590 ( .A1(n1470), .A2(n1489), .Y(n1481) );
  INVX0_RVT U1591 ( .A(opa[15]), .Y(n1472) );
  INVX0_RVT U1592 ( .A(n436), .Y(n1471) );
  AO22X1_RVT U1593 ( .A1(opa[15]), .A2(n436), .A3(n1472), .A4(n1471), .Y(n1479) );
  INVX0_RVT U1594 ( .A(n1479), .Y(n1484) );
  NAND3X0_RVT U1595 ( .A1(n1477), .A2(n1481), .A3(n1484), .Y(n1476) );
  NAND2X0_RVT U1596 ( .A1(n1473), .A2(n1476), .Y(special_invalid_c) );
  NAND3X0_RVT U1597 ( .A1(n1476), .A2(n1475), .A3(n1474), .Y(
        special_result_c[6]) );
  NAND3X0_RVT U1598 ( .A1(n1477), .A2(n436), .A3(n1489), .Y(n1488) );
  NAND2X0_RVT U1599 ( .A1(n1477), .A2(n1481), .Y(n1478) );
  NAND2X0_RVT U1600 ( .A1(n1483), .A2(n1478), .Y(n1480) );
  AO22X1_RVT U1601 ( .A1(n1481), .A2(n1490), .A3(n1480), .A4(n1479), .Y(n1482)
         );
  NAND2X0_RVT U1602 ( .A1(n1482), .A2(opa[15]), .Y(n1487) );
  INVX0_RVT U1603 ( .A(n1483), .Y(n1485) );
  NAND4X0_RVT U1604 ( .A1(n1485), .A2(n1484), .A3(rmode[1]), .A4(rmode[0]), 
        .Y(n1486) );
  NAND3X0_RVT U1605 ( .A1(n1488), .A2(n1487), .A3(n1486), .Y(
        special_result_c[15]) );
  NAND2X0_RVT U1606 ( .A1(n1490), .A2(n1489), .Y(special_result_c[14]) );
endmodule

