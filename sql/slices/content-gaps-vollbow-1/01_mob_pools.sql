-- Additive content gaps for region=vollbow
-- Source: LandSandBoat ee1f794 YAML (+ pre-YAML SQL for pool/npc binary fields)
-- DSP schema conversion only; no existing Valhalla rates/levels/stats modified.

-- pool 6903 (Renfred) species=humes -> family=149 from LSB ee1f794/YAML + pre-YAML SQL
INSERT INTO `mob_pools` VALUES (6903,'Renfred','Renfred',149,0x0100010117100920153018401550926000700000,13,13,3,240,100,0,1,0,0,2,0,32,0,153,0,0,7,0,0,149);
-- pool 6904 (Gorattz) species=galks -> family=146 from LSB ee1f794/YAML + pre-YAML SQL
INSERT INTO `mob_pools` VALUES (6904,'Gorattz','Gorattz',146,0x0100010817100920043018400450376137710000,13,13,3,240,100,0,1,0,0,2,0,32,0,153,0,0,7,0,0,0);
-- pool 6905 (Bompupu) species=tarutaru -> family=153 from LSB ee1f794/YAML + pre-YAML SQL
INSERT INTO `mob_pools` VALUES (6905,'Bompupu','Bompupu',153,0x01000106171009200030184018503A613A710000,13,13,3,240,100,0,1,0,0,2,0,32,0,537,8,0,7,0,0,0);
-- pool 6906 (Wyvernhunter_Bambrox) species=goblin -> family=133 from LSB ee1f794/YAML + pre-YAML SQL
INSERT INTO `mob_pools` VALUES (6906,'Wyvernhunter_Bambrox','Wyvernhunter_Bambrox',133,0x0000F30100000000000000000000000000000000,11,11,2,240,100,0,1,0,1,2,0,32,0,157,0,0,0,0,0,133);
-- pool 7179 (Goblin_Mine_XLarge) species=unclassified -> family=236 from LSB ee1f794/YAML + pre-YAML SQL
INSERT INTO `mob_pools` VALUES (7179,'Goblin_Mine_XLarge','Goblin_Mine',236,0x0000FF0600000000000000000000000000000000,1,1,7,240,100,0,1,1,0,0,0,0,7,641,8,0,0,0,0,0);
-- pool 7303 (Goblin_Mine_Gustav) species=unclassified -> family=236 from LSB ee1f794/YAML + pre-YAML SQL
INSERT INTO `mob_pools` VALUES (7303,'Goblin_Mine_Gustav','Goblin_Mine',236,0x0000FF0600000000000000000000000000000000,1,1,7,240,100,0,1,1,0,0,0,0,7,641,8,0,0,0,0,0);
