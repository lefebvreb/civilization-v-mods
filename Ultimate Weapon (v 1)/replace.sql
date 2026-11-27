UPDATE ArtDefine_UnitMemberInfos
SET Model = 'metalgear.fxsxml'
WHERE Type = 'ART_DEF_UNIT_MEMBER_MECH';


INSERT INTO IconTextureAtlases 
			(Atlas, 					IconSize, 	Filename, 					IconsPerRow, 	IconsPerColumn)
VALUES		('CIV_COLOR_ATLAS_VV_CIA', 	256, 		'VVCIAAtlas256.dds',		4, 				1),
			('CIV_COLOR_ATLAS_VV_CIA', 	128, 		'VVCIAAtlas128.dds',		4, 				1),
			('CIV_COLOR_ATLAS_VV_CIA', 	80, 		'VVCIAAtlas80.dds',			4, 				1),
			('CIV_COLOR_ATLAS_VV_CIA', 	64, 		'VVCIAAtlas64.dds',			4, 				1),
			('CIV_COLOR_ATLAS_VV_CIA', 	45, 		'VVCIAAtlas45.dds',			4, 				1),
			('CIV_COLOR_ATLAS_VV_CIA', 	32, 		'VVCIAAtlas32.dds',			4, 				1),
			('CIV_ALPHA_ATLAS_VV_CIA', 	128, 		'VVCIAAlpha128.dds',		1, 				1),
			('CIV_ALPHA_ATLAS_VV_CIA', 	64, 		'VVCIAAlpha64.dds',			1, 				1),
			('CIV_ALPHA_ATLAS_VV_CIA', 	48, 		'VVCIAAlpha48.dds',			1, 				1),
			('CIV_ALPHA_ATLAS_VV_CIA', 	32, 		'VVCIAAlpha32.dds',			1, 				1),
			('CIV_ALPHA_ATLAS_VV_CIA', 	24, 		'VVCIAAlpha24.dds',			1, 				1),
			('CIV_ALPHA_ATLAS_VV_CIA', 	16, 		'VVCIAAlpha16.dds',			1, 				1);


INSERT INTO IconTextureAtlases 
			(Atlas, 							IconSize, 	Filename, 					IconsPerRow, 	IconsPerColumn)
VALUES		('CIV_COLOR_ATLAS_VV_MGREPLACE', 	256, 		'MSFIconAtlas256.dds',		8, 				8),
			('CIV_COLOR_ATLAS_VV_MGREPLACE', 	128, 		'MSFIconAtlas128.dds',		8, 				8),
			('CIV_COLOR_ATLAS_VV_MGREPLACE', 	80, 		'MSFIconAtlas80.dds',		8, 				8),
			('CIV_COLOR_ATLAS_VV_MGREPLACE', 	64, 		'MSFIconAtlas64.dds',		8, 				8),
			('CIV_COLOR_ATLAS_VV_MGREPLACE', 	45, 		'MSFIconAtlas45.dds',		8, 				8),
			('CIV_COLOR_ATLAS_VV_MGREPLACE', 	32, 		'MSFIconAtlas32.dds',		8, 				8),
			('CIV_ALPHA_ATLAS_VV_MGREPLACE', 	32, 		'MSFFlagMetalGear.dds',		1, 				1);


UPDATE Units
SET Combat = 300,
	Cost = 1250,
	FaithCost = 2500,
	SpecialCargo = 'SPECIALUNIT_GDR_MISSILE',
	DomainCargo = 'DOMAIN_AIR',
	ProjectPrereq = 'PROJECT_MANHATTAN_PROJECT',
	IconAtlas = 'CIV_COLOR_ATLAS_VV_MGREPLACE', 
	PortraitIndex = 2
WHERE Type = 'UNIT_MECH';


UPDATE Unit_ResourceQuantityRequirements
SET Cost = 3
WHERE UnitType = 'UNIT_MECH';


INSERT INTO Unit_FreePromotions
			(UnitType, 				PromotionType)
VALUES		('UNIT_MECH', 			'PROMOTION_CARGO_III'),
			('UNIT_MECH', 			'PROMOTION_MARCH');