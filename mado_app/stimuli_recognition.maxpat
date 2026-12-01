{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 8,
			"minor" : 5,
			"revision" : 6,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 1546.0, 87.0, 1330.0, 728.0 ],
		"bglocked" : 0,
		"openinpresentation" : 1,
		"default_fontsize" : 12.0,
		"default_fontface" : 0,
		"default_fontname" : "Arial",
		"gridonopen" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"gridsnaponopen" : 1,
		"objectsnaponopen" : 1,
		"statusbarvisible" : 2,
		"toolbarvisible" : 1,
		"lefttoolbarpinned" : 0,
		"toptoolbarpinned" : 0,
		"righttoolbarpinned" : 0,
		"bottomtoolbarpinned" : 0,
		"toolbars_unpinned_last_save" : 0,
		"tallnewobj" : 0,
		"boxanimatetime" : 200,
		"enablehscroll" : 1,
		"enablevscroll" : 1,
		"devicewidth" : 0.0,
		"description" : "",
		"digest" : "",
		"tags" : "",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [ 			{
				"box" : 				{
					"autofit" : 1,
					"forceaspect" : 1,
					"id" : "obj-2",
					"maxclass" : "fpic",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "jit_matrix" ],
					"patching_rect" : [ 963.5, 165.808022922636098, 330.0, 109.705093833780154 ],
					"pic" : "/Users/tommasocolafiglio/Desktop/mado_app/Screenshot 2024-05-12 alle 18.05.19.png",
					"presentation" : 1,
					"presentation_rect" : [ 960.5, 152.0, 338.0, 112.364611260053621 ]
				}

			}
, 			{
				"box" : 				{
					"autofit" : 1,
					"forceaspect" : 1,
					"id" : "obj-164",
					"maxclass" : "fpic",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "jit_matrix" ],
					"patching_rect" : [ 957.0, 286.0, 376.0, 386.368650217706829 ],
					"pic" : "/Users/tommasocolafiglio/Desktop/mado_app/emotive_headset_18.png",
					"presentation" : 1,
					"presentation_rect" : [ 960.5, 266.343839541547254, 338.0, 347.320754716981128 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-161",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 78.0, 103.0, 29.5, 22.0 ],
					"text" : "set"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-159",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 11.0, 104.0, 29.5, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 16.0,
					"id" : "obj-157",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 963.5, 718.0, 231.0, 26.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 964.5, 641.191977077363845, 334.0, 26.0 ],
					"text" : "Fear",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"fontsize" : 18.0,
					"id" : "obj-155",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 668.5, 718.0, 227.0, 46.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 960.5, 611.191977077363845, 338.0, 46.0 ],
					"text" : "Ground Truth",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-131",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 886.0, 650.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 885.5, 641.191977077363845, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-133",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 886.0, 609.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 885.5, 600.191977077363845, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-127",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 723.0, 650.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 722.5, 641.191977077363845, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-129",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 723.0, 609.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 722.5, 600.191977077363845, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-123",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 559.0, 650.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 558.5, 641.191977077363845, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-125",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 559.0, 609.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 558.5, 600.191977077363845, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-119",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 397.0, 650.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 396.5, 641.191977077363845, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-121",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 397.0, 609.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 396.5, 600.191977077363845, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-115",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 231.0, 650.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 230.5, 641.191977077363845, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-117",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 231.0, 609.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 230.5, 600.191977077363845, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-111",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 74.5, 646.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 70.5, 634.0, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-113",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 74.5, 605.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 70.5, 593.0, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-107",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 888.0, 444.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 887.5, 435.191977077363902, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-109",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 888.0, 403.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 887.5, 394.191977077363902, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-103",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 723.0, 444.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 722.5, 435.191977077363902, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-105",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 723.0, 403.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 722.5, 394.191977077363902, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-95",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 559.0, 444.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 558.5, 435.191977077363902, 67.0, 22.0 ],
					"text" : "0.9307"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-97",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 559.0, 403.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 558.5, 394.191977077363902, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-91",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 397.0, 444.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 396.5, 435.191977077363902, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-93",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 397.0, 403.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 396.5, 394.191977077363902, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-87",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 231.0, 444.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 230.5, 435.191977077363902, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-89",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 231.0, 403.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 230.5, 394.191977077363902, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-86",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 74.5, 440.0, 67.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 70.5, 428.0, 67.0, 22.0 ],
					"text" : "0"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-83",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 74.5, 399.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 70.5, 387.0, 67.0, 39.0 ],
					"text" : "Probability",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-76",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 817.0, 533.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 816.5, 524.191977077363845, 67.0, 139.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-77",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 654.0, 533.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 653.5, 524.191977077363845, 67.0, 139.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-78",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 490.0, 533.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 489.5, 524.191977077363845, 67.0, 139.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-79",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 328.0, 533.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 327.5, 524.191977077363845, 67.0, 139.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-80",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 5.5, 529.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1.5, 524.0, 67.0, 132.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-81",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 162.0, 533.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 161.5, 524.0, 67.0, 132.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-75",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 817.0, 327.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 816.5, 311.191977077363902, 67.0, 146.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-74",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 654.0, 327.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 653.5, 311.191977077363902, 67.0, 146.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-73",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 490.0, 327.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 489.5, 311.191977077363902, 67.0, 146.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-72",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 328.0, 327.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 327.5, 311.191977077363902, 67.0, 146.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-71",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 5.5, 323.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1.5, 311.0, 67.0, 139.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "obj-70",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 162.0, 327.0, 67.0, 139.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 161.5, 311.0, 67.0, 139.0 ],
					"size" : 1.0
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-33",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 162.0, 286.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 161.5, 270.0, 67.0, 39.0 ],
					"text" : "Pain",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-34",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 5.5, 486.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1.5, 483.0, 67.0, 39.0 ],
					"text" : "Movement",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-35",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 817.0, 492.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 816.5, 483.191977077363902, 67.0, 39.0 ],
					"text" : "Sadness",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-36",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 817.0, 286.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 816.5, 270.0, 67.0, 39.0 ],
					"text" : "Joy",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-29",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 654.0, 492.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 653.5, 483.191977077363902, 67.0, 39.0 ],
					"text" : "Sleep",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-30",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 654.0, 286.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 653.5, 270.0, 67.0, 39.0 ],
					"text" : "Cold",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-31",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 490.0, 492.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 489.5, 483.191977077363902, 67.0, 39.0 ],
					"text" : "Drought",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-32",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 490.0, 286.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 489.5, 270.0, 67.0, 39.0 ],
					"text" : "Happiness",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-27",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 328.0, 492.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 327.5, 483.191977077363902, 67.0, 39.0 ],
					"text" : "Fear",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-28",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 328.0, 286.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 327.5, 270.0, 67.0, 39.0 ],
					"text" : "Hunger",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-26",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 162.0, 492.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 161.5, 483.0, 67.0, 39.0 ],
					"text" : "Music",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubbleside" : 2,
					"id" : "obj-25",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 5.5, 282.0, 67.0, 39.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1.5, 270.0, 67.0, 39.0 ],
					"text" : "Heat",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 13,
					"outlettype" : [ "", "", "", "", "", "", "", "", "", "", "", "", "" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 5,
							"revision" : 6,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 1952.0, 114.0, 1172.0, 801.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-250",
									"maxclass" : "button",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 1141.0, 387.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-248",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1092.583333333332803, 246.0, 50.0, 22.0 ],
									"text" : "pau"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-246",
									"index" : 10,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 875.583333333332803, 485.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-233",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1428.083333333332803, 415.0, 56.999999999999773, 22.0 ],
									"text" : "Sadness"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-234",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1380.58333333333303, 415.0, 39.0, 22.0 ],
									"text" : "Sleep"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-235",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1322.083333333332575, 415.0, 51.0, 22.0 ],
									"text" : "Drought"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-236",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1280.583333333332803, 415.0, 33.0, 22.0 ],
									"text" : "Fear"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-237",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1234.083333333332803, 415.0, 40.0, 22.0 ],
									"text" : "Music"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-238",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1161.58333333333303, 415.0, 65.0, 22.0 ],
									"text" : "Movement"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-239",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1121.083333333332575, 415.0, 29.5, 22.0 ],
									"text" : "Joy"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-240",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1079.583333333332803, 415.0, 33.0, 22.0 ],
									"text" : "Cold"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-241",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 1012.083333333332803, 415.0, 59.0, 22.0 ],
									"text" : "Happines"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-242",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 957.58333333333303, 415.0, 48.0, 22.0 ],
									"text" : "Hunger"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-243",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 917.083333333332575, 415.0, 33.0, 22.0 ],
									"text" : "Pain"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-244",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 875.583333333332803, 415.0, 34.0, 22.0 ],
									"text" : "Heat"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-245",
									"maxclass" : "newobj",
									"numinlets" : 13,
									"numoutlets" : 13,
									"outlettype" : [ "", "", "", "", "", "", "", "", "", "", "", "", "" ],
									"patching_rect" : [ 1058.55128205128176, 335.0, 281.0, 22.0 ],
									"text" : "route cal dol fam fel fre gio mov mus pau set son tri"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-228",
									"index" : 13,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 1027.006944444444343, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-229",
									"index" : 12,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 970.58333333333303, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-230",
									"index" : 11,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 915.006944444444116, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-231",
									"index" : 9,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 859.58333333333303, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-224",
									"index" : 8,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 804.00694444444423, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-225",
									"index" : 7,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 748.583333333333144, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-226",
									"index" : 6,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 693.00694444444423, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-227",
									"index" : 5,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 636.583333333333144, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-222",
									"index" : 4,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 581.749999999999659, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-223",
									"index" : 3,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 526.326388888888573, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-221",
									"index" : 2,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 470.749999999999659, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-220",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 415.326388888888573, 242.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-136",
									"maxclass" : "newobj",
									"numinlets" : 14,
									"numoutlets" : 14,
									"outlettype" : [ "", "", "", "", "", "", "", "", "", "", "", "", "", "" ],
									"patching_rect" : [ 415.166666666666288, 199.0, 716.0, 22.0 ],
									"text" : "route /cal_prob /fre_prob /gio_prob /tri_prob /fam_prob /set_prob /fel_prob /dol_prob /mov_prob /pau_prob /mus_prob /son_prob /true"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-133",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 415.166666666666288, 85.5, 97.0, 22.0 ],
									"text" : "udpreceive 7489"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"maxclass" : "button",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 120.0, 51.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 199.0, 125.0, 55.0, 22.0 ],
									"text" : "get body"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-9",
									"maxclass" : "dict.view",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 120.0, 198.0, 273.0, 261.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 4,
									"outlettype" : [ "dictionary", "", "", "" ],
									"patching_rect" : [ 120.0, 168.0, 79.0, 22.0 ],
									"saved_object_attributes" : 									{
										"embed" : 0,
										"parameter_enable" : 0,
										"parameter_mappable" : 0
									}
,
									"text" : "dict @embed"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-3",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 120.0, 13.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-2",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 120.0, 85.5, 178.0, 23.0 ],
									"text" : "get http://127.0.0.1:8001/start"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "dictionary", "" ],
									"patching_rect" : [ 120.0, 125.0, 45.0, 22.0 ],
									"text" : "maxurl"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-136", 0 ],
									"source" : [ "obj-133", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-220", 0 ],
									"source" : [ "obj-136", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-221", 0 ],
									"source" : [ "obj-136", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-222", 0 ],
									"source" : [ "obj-136", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-223", 0 ],
									"source" : [ "obj-136", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-224", 0 ],
									"source" : [ "obj-136", 7 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-225", 0 ],
									"source" : [ "obj-136", 6 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-226", 0 ],
									"source" : [ "obj-136", 5 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-227", 0 ],
									"source" : [ "obj-136", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-228", 0 ],
									"source" : [ "obj-136", 11 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-229", 0 ],
									"source" : [ "obj-136", 10 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-230", 0 ],
									"source" : [ "obj-136", 9 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-231", 0 ],
									"source" : [ "obj-136", 8 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-245", 0 ],
									"order" : 1,
									"source" : [ "obj-136", 12 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-248", 1 ],
									"order" : 0,
									"source" : [ "obj-136", 12 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-1", 0 ],
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 0 ],
									"source" : [ "obj-23", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-233", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-234", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-235", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-236", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-237", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-238", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-239", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-240", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-241", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-242", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-243", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-246", 0 ],
									"source" : [ "obj-244", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-233", 0 ],
									"source" : [ "obj-245", 11 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-234", 0 ],
									"source" : [ "obj-245", 10 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-235", 0 ],
									"source" : [ "obj-245", 9 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-236", 0 ],
									"source" : [ "obj-245", 8 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-237", 0 ],
									"source" : [ "obj-245", 7 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-238", 0 ],
									"source" : [ "obj-245", 6 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-239", 0 ],
									"order" : 1,
									"source" : [ "obj-245", 5 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-240", 0 ],
									"source" : [ "obj-245", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-241", 0 ],
									"source" : [ "obj-245", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-242", 0 ],
									"source" : [ "obj-245", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-243", 0 ],
									"source" : [ "obj-245", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-244", 0 ],
									"source" : [ "obj-245", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-250", 0 ],
									"order" : 0,
									"source" : [ "obj-245", 5 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 0 ],
									"source" : [ "obj-4", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"source" : [ "obj-6", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 302.5, 96.0, 551.0, 22.0 ],
					"saved_object_attributes" : 					{
						"description" : "",
						"digest" : "",
						"globalpatchername" : "",
						"tags" : ""
					}
,
					"text" : "p call python"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-5",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 2.0, 165.808022922636098, 959.5, 111.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1.5, 152.0, 959.5, 111.0 ],
					"text" : "EEG scanning",
					"texton" : "Scanning"
				}

			}
, 			{
				"box" : 				{
					"autofit" : 1,
					"background" : 1,
					"data" : [ 20807, "png", "IBkSG0fBZn....PCIgDQRA..ELB...f8HX....PK8I4g....DLmPIQEBHf.B7g.YHB..f.PRDEDU3wI6cWGcTb09G.+ab2EBj.jfEbO3Rv8h6EJTbZoPKzBu0fVZKTjBkhWbJEs3t6t6VPSHg3tmM+9C9wa4kLyjUlcxtY+94b5omStydmKYlb249L268wrbyM2bAQDQDQDQDQDQDQ5YlWP2.HhHhHhHhHhHhHSCLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDLXjDQDQDQDQDQDQjhfAijHhHhHhHhHhHhTDVVP2.HhHhHhzdYlU1HxXRDgGUBHhnS.QDUBH1DRA1ZiUvEGsCN6jcvUmsGkO.ePw71sB5lqrHzHhEuJp3QbIjBhKwTQbIjJRL4zfc1XM7vM6g6N6Hb2MGQQ7vY3uudVP2b0IoldlvbyLC1ZiUEzMExHCu2gLFw6aMtvqWj1pPSvHG12tR7nmEgfkUgR6KV3TF.LyLyzqsgjSMczkQOOjc14jmxpcUB.yZh8Qud9I52V4AvNOxUKnaF..XH8roX.ctAEzMCRCcnydG7yKbmBV1u8e5KpYk7WYaPjAIo9NW8OyvpmwPQIKV9GfIik1olJpXSBaY+WBG872GuN53QLwkhZ+YcyE6QkJqun90nLniMq5vS2bT1ae5CojVF3bW+w3LW9Q3zW8Q3UQDuZ+Y8xCGQCqYYQipU4P8qYYfqNYudrkJOxNmbvp25YvZ2wYQTwjD..70GWwv6SvnGsInB3VGIm9reZc3l2+E44mGPw8FqbZCQiqOCk6cxu9em+2O.T4x4mh0ddqbyMW7we8JvSeYjBVtUVYI1whFKr2VqU3VloMCk6aI0CudQxgBMAi7kgGMhJljErrnh4AX0a6LXPcqQ501P5YjMB+0IHXYg8Z0+glIRa8pHiSz+NPoEYLIVP2DHsPLwmrn2CEahpe.OnB2j56bUBImRFp0wYrzNUG4lat372HDrgceAbzycOnRUtZU8DWBohSe4GgSe4GgYu78gFTyxhd19fPKqekjs1pbJyrxFqammCKd8GSq+8YTwjL19gtF19gtFrzRyQu6PcvH6ayg6t3fL2ZkO+wZOBV1FOw+yOKrHhGSdtaGYjYVn+churuBKBM7XEreJKsvBsp9LTt2I+5+8Gl+NwFm6Hg4lqr6ZX+yAuLt30ehjGSlYkMCFoByP49VR8vqWjbvjYOi72W0AwiewqKnaFDQDQDo1ToREVy1OCZ2PmEF5+Yk3vm4tZcfHyacCb5K+HL1e7uw.9xkh6Fxqjk5UtbzKbOzwgOGLqkseYKvtYmsJrtcbdzlAOKrn0eLjdFYIK0qbJqryAqYqmRzxW5FNgnkQl1Llt24tOJLro8eIE8blXxog4rhCnnmSJ+YLceKwqWj7wjIXjYlUN3qlwlQVBrDpIhHhHxPSxolAF8OrV7qKYu3kuR+tBKt5seN50XV.9kEuajSNpzqmK0w+bvKiwLk+BgoAKGaMQpokIl+ZNLF7jVNRN0z0KmCsUnQDKxLKwuFDcrIijRwvpMSFFL1t2Ytq7fH1DTtUcw7VygP7Illhc9H0iw18sl530KRtXxDLR.fGDR3Xg+8QKnaFDQDQDIoPiHVz2OeQ3TW7gJ14L2bAV2NNGF0TVCRIM4aIlqo12ItIlxuuME4bcy6+RL3IsBjPRFNAnvQ6sUxxsvByfMVWnYmVhjQFa26jTxoiYuh8qHmqG7zvwF2yETjyEoYL1tu0TGudQxESt6RV1FONBtNAhpU9RTP2THR1ouSRSDQjg.ikt5z114Eu0Sv39o+FInAyfGqswBTLubAEqHtCeKhavCWcDImZ5HpXSBQGWx39g7JjRpYpV00Yt7iP+G+Rvp90gp3I6k6+jvwDm4lfJ0XxYZmsVgRUBugOd4B7wSmgGt5DRLkzvqdcbHzHhGuL7XPRIm+yNi69nvvfmzxve+aiTixFnomYVXK6+RHmbx6xludUuTHv.JpZWWuKub2I3uetimEZrBVdMpj+vZqL4dDdRMXLduy1O3UQOZasQMpPI0qmmeZg6Rs5WgTdx88s5q9lo2vXreFxvjI2cIpTALoYsYr04OFXG2XhoBYF+G2VzmNTWM9y86q9P3J25YBVVSqafXH8rIZbcFfedoweFhHieCuuAiVV+Jp2peyLCnBktX5b8Xn1NOzYtMF+z1ffCh584nC1f9zw5g9zg5fh5kqRdrYlU13rW6wX+m7V3Hm8NH0zjduR7QO80XhybyXw+v.UzWz0R23wy2+sWDubFCnyM.8rcAI4LzHmbTg8epagku4ShG7Doyp5O3IQf0u6yiA28Fq1s0vdcbXZKZOBV1P6cS0oA79yiumXje2pySvT8xCGwO7YcQqqWpvOiw6cl572I1779DXgE5mEs2tO90wUu8y0K0MIOjy6a0m8MSugwX+LjgGStfQB.7hvhEyb46Ce+mz4B5lBQxJe7zE3imtnweth6iahFLR+8ySTqJ4ut0vHhLYTtRVDTox5aAcyHeYH1NiI9jw2+6aKeCFmGt4.FXWZH5SGqa9tbodKqsxRDbcJOBtNkGQEaawur3cgCdp6H4m4zW5g3O2zIvv6cvp6+DzIgFQr3Pm91RdLireMCipeMSsxzvVXg4nCAWMzgfqFNyUeDlxerc7JI1CJW1lNA5cGpqAQVzs5kuDXuK6KvNOx0PzwkDxNGUn3E0MzkVVK3fc1TP27HCXFi267fmDAV+dNO9vOP9y.uojVFXVKaexd8RxKiw6aMkwqWjbvjLXj..ab2WDsn9UDMrlksftoPDQDQD9oEtSjXRRurhaV8KOl0j5Cr0Z0e4D+97xcmvb959gSboGfu5W2njYp5+XMGBMu9UDkoDdq0mO00eu6yK4xnrKspFXLCnkZUc2vZVV7m+zfQ+9hEK5xeO9DSCqc6mEinOAqUmC4l6t3.FT2ZTAcyfLBYLduy7V8gPaabUgmt4nrVuK7uOJhJljk05jzOLFuu0TFudQ5JSpDXy66a9s+AIlrgyFVNQDQDYZ5Pm4146LUrUMpRXteS+zo.Q9tZZPAhk9SCB1am30mJU.q7eNkrb9xOO5YuVzxJeYJFlxm0Ucp982WOwBlx.f01H9rpbum3F5z4fHR6jRpYhYrLgWZsZqmDZT3u19Yk05jHhjSYlU13XW393G9isig8sqDcdT+NpWO+Q7iKXGEzMM8NS5fQFULIYRbQlHhHhLbEeRohotfcJ4wztfqBl8j5iZs7j0DUq7k.K7G9HXgEhuuPt2iccDcb5+YVTXQH7lgO.Pv0IPXkk59+1qQEJI5SGpmnk+RIZCDQ5W64n2DW91OU1pueYQ6FYmMyZMDQFdRK8LwOtfcfF0meFe5TVK1zduDN6UdLd7yhDIkbFH5XSpftIp2YRDLR6rU723+9N9sv9O4MUvVCQDQDQ+q4rxCfXhKEQKuVUweLiurW5sj6PPUI.zmNJdxOKyrTgMuuKpWN2uUt4lKBOxDDs7pDnex14pFUnDhVVFomMhLlDksyEQTdEb8JunkM0ErSjcN4nymiCc16fyc0GKXYAUsRoy0OQDosdQ3wf974KFab2WDojZlEzMmBLE5CFo0VYNl3H5fjGyOL+cfnLAh7LQDQDYXIirxF683R+RQmzvaOL2b86irM592B3jihuoye06peyDswkXpHyrDO.DA3mmx14ppku3RV9yeULx14hHJu97A2F3jiBm7sd7yhD+0NNmNU+omQV3WWpvK4aKrvL7siti5T8SDQZqXhOYzmwsH7XI1ZZLUXRj.a5YaCBG4b2Em5hOTvxSLozw2Nm+AKYpCRQaW5pa8vWh6FR3H7WGOdUTwgviLQ75niGpTkKb0EGfaNaOb2UGP0JeIPCqYYPIKl77f7O9EQJ3rFvd6rFUu7hOaCTWwkXp3dg7JAKqlUrjvVaTu8JqDSNMb6GEVd94latYndUqzB9YhH5DvMu+KwqhLd7pHiCQDUB.lYFly+ouZ8LRIl3SFG7L2FgFQbH7HiGQDchH7HiCIjbZvYGrCE0KWgOd4L7wKWPw71Mz75UA3aQbSqNWFCLDttjSNpvsdTn3bWKD7rvhBwmXZH9DSEwmXxHqrUA2c0Q3kaNAub+M+m2d5Lpck8Gkt35+D3vakRZYficg6gWDVrHhnS.QDcB30Qm.RL4zfyNZGbyEGgGt5.7xcmPcpVoP8pVoMHx.rhI1DRA2+IgKZ4kp3doUYBdfBt9BAJXteNxXRDOMrngSNXKJcI7F1XkIwWkWn0Yu5iQpoI9aEucAWETwxn+y52t5j8nqst1XMa8LBV9cE39b4j81Ic+WwmXpnjESdNW93oKno0MP7jWJ7.Ar68dNibyMWbga9DnR0+aVN+ogFonmiG8rHvYulvyJq2RpmoQr9V.dyL6zN0r+dopm5T0.DcY+emGEFtaHuBuJx3QDQEOBOpDQFYlEbwI6faNaOJQw7DMpVkAUpL9pwAJ+ogFEt0CCEg853Q3QFOdUjwiTRMC3ji1BWc1NTLucG0uFkF0rhkTmWZ9FKOypbRtt2QexcWb.icPsB+z72kfkuf+5vn8MspvaObVqp+ks4Shvesvyz5924FfR4mWZU8psJnGKf11OvKBOFbs69bDQTIhHh5Ms63SLUXqsVA2b1d3k6NgZWY+Q8qQYfi1Kbvkki1nX22VPz2r5vP85sb9roEzeGkRduY9IpXSBuH7XPjQmHhL1jPTwlHTkatvSWcBd4gSvaObF9VDWgeEwc..LskraQSjdlZLYFAyTGa2PmG0uK5E9Se4GgMtuKhd2t5nvsLMSVYmC1+otIVy1NmjCL3cWpS69HuYyXunEwE7QcsQnWsuN5zfW+t4tUby68x77yM2byvs1yOo006assCdYL6ke.AKa9SY.nY0U7k1w6Zum7lXp+Qd2CtrzRywM10T+e9Y2KjWgkukShCbxammuPC.HaUpz3fdcwa8DrgceAbjydWQ2uZhJ8jPTwjDt48+2e1utj8fFTqxhd09fPv0o7x99CVAsBxqK29gghkrgiiye8Pjbv+uNpDw8D3mW7h4J5QapC9vN2.81.Lt5cdF1xAtLNvIuEROirE7XhL5j.v+9fVqcamEVak4nlUN.zy1Vaz1lTU8RaSaEaBofA9kKAO8khOail7m0YzKMn+WCg9BAT16muvMeB9g4sM77v928zNyM2LzuOndXbeTqMHFfIo4N3ouknkYsUliOePsQwZKMnlkQzfQFehogWEYbnXdqedYY1ZsUvMWrGwkPpBV9YtxiQ0jgfG8VKbJCTsO1vhLNLjIsBMp9OwEd.NwEdfjGyu+88Csr9URvxDquk76yoI0yIW++Ad35+l4hyHqrw9NwMw5144UqfOO+0bX3o6Nhw7QsBcqk0TxfRpRkJbrKdertcddbgqER9V2+4FNNbvdqwv5cvXfcsgZce0FKOypbRtt2Qeq2sqNXK6+J39ONuAyM0zxBSeo6A+1+ouZb8F5qiEKeKmPvx7vMGvmz+Vnw0o1xPYr.ZR+.4jiJbrKdOr9ccAbd03uU+qseNXt4lgt15ZgOafsRqyF5Zy8sED8MKEC8q2x4ylVP7cTET2aJjjSMcr+Searqibcbka8Tjad+UWdDXo7At6piht8Q7t7vMGfu9T3cxI8VlLAizK2cBSdLcFewOuAQOlYtz8h5W8RiRTTOTvVl5ai66hXAq8vRtuRIkvecBX5KdOXEa4jX7CosniAWcYtEZbH6rUAUpTAyM2bjU14foLusgsenqIa0+CeVDXBSeiHjmK9akSJ4lKvYt7ivYt7ifWd3H9gw1MzzfBT1ZeFpzmWWdY3wf4rpChCbxaqa0yqhGyYkGD+0NOK9tOsynE0qhxR6C3MyTjwOsMfG7jHzpOelYoBm+ZgfyesPvZ2w4v+YDc.Utbx2drl1JwjSCC8qWgjAhb38MXMJPjFC8EJ22Oe1q8XLrudk44mqRUt3u194vSCMZrzoNHsuASEHxJ6bvwNuPu5i2nCMu5J5Lku1Uxe3WQcE4Hv.R.dS6Uepnd6lnAibUa8TnOcrtvcWbPu1FLkjVF+6Kk6TW4g3al8Vz39UiN1jwjmy1vNNzUwh+wOBNXWdWp+m+FgfuetaEgEQ7ZTcmRpYh4txChscvKiU8qCSqmkbjgIyM2b78eRmP+97kHX4G3j2Fmucgf5UcgmIWh4WWxdQlYHbeUSXnsCNZuMPkJ8aRswXZr.ua+.W+9u.e0utQM9uUUoJW7O6+xXem3FX9SYfntU0zZO4zX45s9dLvxMC06M+qcdV7aq7.HizEdRiHFwFim81YM5ampGZRPkC93oKvaObFVahrpmJzumQ9tZSipBZeyDeFCkV5YgIMqsn2+BJMUt4lKl0x2G9w4sCsdv2uqHiNILwecyXVKeeHW0IL9EBkdlYijSMCLhue0xZmvG472E86yWrV+kQuunhIY7ISdMXoa73xR8YnSebc4VO7knaex704.Q9thJljw3l55vFkoD5vgN6cPu9rEp0Ah78c869Bz6wtHrhsbRYo9zVojVFX3e6pj7eWCraMDicfsRspOis9Bkq6myM2bw2Nm+Qxi4LW9Q3fmV9tGmTFm+FgfjRNCQKuI0VYeQT1Yq03.q3KwgW0WI3+ImawABo3EU7.ulRpYhA9kKAgGklMPDRbomQVH6bxAyZ46Ci7aWsN0u5Uu8ywH9tU++Dv5LyJaLiksWLjIsBMd.juqmGVr3il3eh3RT3.USFupV4KA5Zaponk+SKbGZzKA4TW4g3nmS3WvS0qXIvGz7ZnwsQMkw1XAROirfJUpvR1vww.F+R0o+VM0zxBiZxqFW4NOS9ZfF3L5tdqmFCr9fg18lQGWxXDe2pvzVzdz3.QJFu8zIbz0NQ7ECtMn1UN.3mOtaxDHR.SrfQB.7ci9CfWd3jnkei69Br7sbJErEIsryIGLoYuYrxsbZYutW4VNMF+z2fIY.ISI0LvP+5UnVKUH00R1vwwm8CqCokdVxVcB7l2V1uupCguXZqGokdg6rskbec4AOMbLruYURtjr0VpTA7iyaG3vm6N5T8LmUcPLto925k13rW9AvZ2wYk85UcjdFYgQ98qA25AgJ5wz6NVGLwg0d0p9LF6KTtte9kQDKdcT4e188x29o5z4gTdG9Lh2+g4lCMdFAYrqqstVRV9SeYLnWe1BvF16Ez6yRSSAIkR53SlxZks9Uu1cdN10wtN.dyf156WrDr5+Q3k8ul5EgEKV0Vk+9+oBdewfaqnIylm9xXT6q6YlU1XZKR38fRyLC3aGcmz51n5xXbr.ImZFX7SeCXdq9PBtLc0TYjd13WVrvIOnBaLFudqOFCr9hgz8lImZ5X.e4Rvou7iz41w6J9jREYlk7DXSiQlNgc8+myNZG9kw2CAWtau07W6gQSBpbHv.JpB1xD1j+8s8e2myDi4lC3qOthRWBeP.94IxE.O4EQgG+hWivec7RtGFbfSdaTwReRLzd0T4sgafaVqXeRFjDM0l2+kv7V8gx2iyA6sF9UTOfe93F7vEGPbIlJB60wiPiHFjXRoK4m8.m71vbyMCyZh8QtZ1FbjyqKoldlXXeyJQRIK8uWs2NqPCqU4PIJlGnDEycXmMViviLd7xHhEm6ZONeeKb+zB1IpW0JsVs4Hu0CcErrMJ79Zz6qHd4LJhmt.6r0ZDYzwivhHdIy7ru0zW7dfatXuhtsLjYVYiO8G+Kb0a+LQOltz5ZhuazefZWmFi8EJW2O+rvTuL66yeUr4+AQFTdZnQKZYUpr9AmczNEr0TvqQ0rrHfh6gjaqCwFepXp+wNwJ17Iw.6ZCQ6aZ03R2VK84+7einhIYYsNWwlOApSUC.C8qWNd4qj2Yw5F184wv5USgi1KdVemL9jeIylE+2GEcrYUCE0KWkrdV61O6+ydp76pmsKHTgRKSY.KQXrNVfILsM7+r+ZKGt+ieEN4keHZRsKmrVuFRLVudK2iAVexP4dybyMWLwYtY7BQ5eA.vZar.sn9UDksj9fRUbOgEVZAddnQimDZT3vm4NhdsNyLxAie5aDq3WFrFmL3JLvjKXj..MnFkA8sS0EqeWWPvxyNaU3qlwlwlm2nKPmlrW6tOOem9z8oS0Ee9fZinOXV7IkJl9R1C10Qttn0wuu5CgZW0.jkrJnwh7KnFd4ginj95E72WOPw8wcXsDYywWGcBXl+4dkr9JlOthQz2lgtzhZH3lRbt4lKNx4uKVx5OgjaZ76632BsowUAspAFFa93xM475xVO3kkbImYucVi9+A0GCp6MBt5j8BdLYmSNXWG65Xw+8QQngK7fphJljwp15Yvm9gZ1FhdXuNNLsEsaIOFGcvFLnt2XzlFW47j4GyM2bQnQDKV4VOM17dujjuwvYu78iV2vJqH8mkcN4fO+WVujaNysK3pfoN1tByLyL0pNMV6KTtte1K0bC21SWY.YL1DSbhOiWqeMKiB1RLLXlYlgQz2lgIMisjuGaXQDOl1h1C90krWzvZWVzgfqFZbsKmn8mqK70a2vxm1GireuswmmEZTXZKR3YYQSpSfn+ct9RVu0phkT1ZiZCwBDY4JkOnWsOHTph6M7qHtgh3oyHtDREOKrnwesiyhCel6JZc9zWFCZyflsnkWzh3B5WGqOBrT9.eKhanXd6JRM8LQXQDG15gtB159uDxLKg2tjRNkLvF2yEvP5YSzr+gRF7jJY1jdFYiosj8f48s8WzOejwjHVzeeTAKyYmrEicPsV1ZqBwXdr.hErG2c0dzq1WWT4x4GJl2tBeKhavRKLGgEYb3bW6wXYa5DR9xLVx5OldOXjET8MaLe8VNGqk9lgx8lqY6mAG+72WzxaV8KOlzH5v+MaY+eU227+F+G2VLmUd.7O6+xBNwHtzMdBV0VOM93dX58caljAiD.XBCoc3rW8Qh9Fzd7ydM980bH7kCocJbK6MToREl5BDNyRA.3uetioNttiZVI+krdb0I6wzmPOQ6ZZUwj+8sJ3eXpRUtX5KdOXCycT5Zy1nVPUqT3S+vliJVFeg8ZPVocx+w1QJoJ9Tnev8nQXbCp0RlYzLyLyPKqekPKqekvdN9Mvjl4lEM3R+3ercT6JG.byY4e.WFhzlqKpToBqYahuzv7zcGwV9iOEd4t3aYC..VZgEnqsrVnE0qhnyi52++yh040AO8s0nfQlat4h+yr2hjKM6lV2.wON1tIZleyLyLCEundfu+S5L9vN2.78yca3Z244BdrQFcRX6G9pZTRhQanRkJ7UyXSR9E1srgUD+5D5kZ+1+Jr0Wn1b+boKg2vFasLe2eZpXY0uy5CR9EUrh+vxUrzE7qNiBBcpY0.O94Qo1yZbUpxEm5hODm5hODlYFPUBr3nw0tbnIAUNTox5qZ+ROjhYlYlfKY9h5kKh9YJW.9fFUyxpymakTUBzOL5OrEBNHMub2I3k6NgfpR.3Hm+tXbSccPS1h0Cn3dfOo+sDstQUNOYlUqsxR3pS1iJUVeQuaecv.lvRQxoH7do5p21ow.5RCLo1SsLEjeIylibl6hScEmpg2p...H.jDQAQkGhFWKgCfvLV1dEcoxN1A0Z8xKo3cUXZr.9UTWwv5SyPmZV0ELK1W5h6MJcw8F8nMAgg70q.W+tuPv54528E3x29on1UN.YuM9VET8MWX55Mf1OFXkVAw8l4jiJI2pHlzH6.FPmafj0gqNYO9gOqqndUqzXBSeiBdL+0NOGFT2ZjI2rizj8axs0Fqvz+xdg9+EKQz+ve0+yoQyqWEPsxmA4pOrg8dQQS5Ct4h83u+sQCWbR8W9VMMn.wZl4vQmGwbE7MNeqGDJt98egI0ri7sJi+diwOj1oUu8t8exahScwGJZ48r8AgIngAztCAWMXF.9pYrIAe6IwFep3mWzNKTubsAzsqKm85gH5xq1BKLCy8a6W9FHx2kyNZGl1D5IFxjVgfkGxyiDO+UQq1I2gcbjqgqbqmIZ4MoNAh48c8WxGh4cUJ+7ByexeH51m7Ght2B9ma5D50fQlat4huctaUxDETiqS4vrlTexy.QkRgk9B0k6ms1JKw39nViecIh+V3Koutit2lfzklnrYAq6vX2GW527t13M64We.7wSwGjglnftcldlYI4fYb2U0aFwVXzmOnVi3SLErk8cYM5ykat.279uD279uDK3uNB7vMGPypWEPyqeEQ8pdoEbvKza7gco93qFZ6Uq9maQ8pH9zAzJ0ZIJB7lYC+OMttCaswp78XKm+9fYLwdiQ+8qQvxiItTvyBKZTN+8QsN2jwi2lLa11Atpfk+yKbGXGK9yyyeGeoa8TruieKA+LAV5hhd0V862MVXZr.spQUB+7Wzc3fc4+Vgfs1XEVvTF.53vlChKAgStTW7F52fQVPnvz0ac4YSUZET2adhK+.QmLJ0ulkIeCD46pcMspXum3lBljsdcTIhyc8PPCMxdIl5JS5mJqpAVbLrdGLVx5Olfkmat.SZVaFaegelZciub5u2o3IchINhNnQC99sJQQ8.CraMVzYavp25oQ0+59ow0qwrtzpZfoNtto0uEhMsewGnTsph+36+D0eOw6c09fqFdUjwi4rxCJX4G7T2FIL5zzp6CLFnqWWdVnQIZYip+s.0nBZ9RiqdUqznMMoxhFrsa9fWp1AibmGU7kJrmt6Hly2zW0NPjukqNYO9sutuXfSXoHmbx6Sx7pHhGwlPJ5s8VsotvchcHwRott0nz32+19Cqzvk6Qgg9B006mA.FPma.hKwTwx2zIxy02.KkOXlSp2vVqy+A5qDd5KiQx87OcwP5YSjsfQVP2NiNNge312xMS78AwoLltfJWN+vrW99jLiiKkXh6MAzbK66xvNasBMnVkEctk0.AGT40nWJRgYlaNvO94cCcskRm7fde8+CpOV1lNNRMMoSbCSXnsECt6MVip6lFTfnL9WD73m8ZAKO7nRfAirPpuXvsEG9L2Uv866W9p3wJ17Iwn5Wy+u+rbxQE9oEJ7dMI.v2M5No2moQEVFKv3GRawG2CM6uUc0I6QOZWcvetgiKX4gEYbxPKyvRgkq2xwylpTJHu2bmGV3w1XmsVge5y6lF0l..9tO4Cvou5CQlYj288+8d7aXxELRC+69zyFc+aFJeYDeos8pHhGSeoJaFAKzHhUzAHU2ZTZzolo8IhhQzmfEMahexK9.jcNlNYmxV0nJoScBmPRogKcimHZ4it+MWm5f+C6RCfGtI7fQyImb04r3rgJc85B.PXuV7MM+FTCsO6zJ0letT6OkuqXSHEIuuo+eP805fJU8xWBTmpI9+9dpDAoUWLiksWrwceQQKulU1erfu+C03YkTgg9Bki6mAdyx4YrCrUXmKYb3GFWWv3GRawXFXKw7mx.vF+8QiRWbukk1KobhNNoSbHl5IkEyLyLzy1FD1ye9EncAWEct9RK8rvQNycwm8CqCsZvyDKd8GCwDu7l7VLF8seZm03.QB.3n81fFJxRl8sF+PZiFGHx2psMQ7q4upPX.Nn23sIyFwrzMcbD5q+2sXq0umyKZPq6PyqJpgddeYsvxXAlvP07f87VcH3pJZYgGk7l7QJnUX45sb8roJgB56MEKQCVwx5qV8xw81CmQoKQQDrLSwDQoI8LiD3M6Ib+5W1SzyOc9hlYZ259uBZQ8qHBtNkWQZSm3RhueqMFMLIY79r2VqwG9A0Wv25R5YjMd3Si.UrL9pSmCiAMnVkAybh8Vm5D9nW3thtD+qbf9g5IQPgTG1ZsUXPcqwX1Ke+BV9AN0sQ2acs0oyggF435B.PDQIbvHMyLfxpCylhRVLODsrXSP8BF4gN6cD89FaswRz61WWsps8V0px9KZxi4ogEsrusSL++5HX0+i36OmUIP+vh+wAB6zh8fFi89Bkq6meW96qmveeUuYfKYXKpXEelQZt4.tniYR6byMWL++5HHsLDeofqM5bKpIBL.kaVo4gqNhYMw9fQ12liMtmKfcdjqI59In550QkH9i0bXrn+9nneeP8wXGXqTqkPbgMCraM.8VG19N70G2Dsr.JtG5zlwue9HdlSVtytpjgEoRlMYlQN3WVztwBmx.QrIjB9i0bXAqC6syZ7kCo856lZghwBz+NWes9kF..3WQDuefvKj8hCJLb8Ve7ro5KFB2aJ1wU5h6kf+b0g+95At2ixa+ahM90ByL4CFI.PYJg2XbCt0XFKcehdLe+b2J1whGmhjzPNgH6CEVZo4nhkU2CTXYkXPDW4NO2jHXj8tC0QiWtnuuCcZwe6TcqMZ9rLPH8rcAgeaE6Wv8OjyesGiDRpv0R0VNtt..jiHOnfu93pNswL6uehGDn3ST38jj229Ngv6qQ..co00RmudV6J6unkkRJ4cYOoKV9lOIVz5DN6UB.T9xTL7m+7f05s4Bi89Bkq6moBmTIY1+vLcNwqjY14fE+2BuMznKJdQcWQCF4aUlR3M9lQ0I7ECtMXOm7lXmG9Z3Z244hNvP0Q1YqBqYqmAG4r2A+335lNOPRiM0RhuuPcHURhnsMoZ5Tc6imhGLRNyHKbK+RlMm3BO.G6B2GG4b2QzWLwn5Wy0n8FbsUggwBTmpoa6oi1Yq0vEmsCIjXZ4orHJj8hCJLb81X5YSKnu2L4TSWz816.zgfQJ115UjwjHxM2bkkDumwBFLx+eCrKMDG872GW9lOUvxiItTvO7GaGy8azu6oh4lat3R2R3o+c4BnnxxludoKg3+wy8eR35b8ap3R2T7ooeMpf7j7KbxAaQoKov6aR4jSt3R29Ink0uRxx4pvje+a5mfCPUW6auHdH9.uxQMWVu24guTzx5aG0sYEIvaBF4E252KXYx4dJ3510YwushCHZ4kweuwx94ACmbvVsp9YegTgcdHQBpQkpbQRojtV+2OElYmsVidz5Zidz5ZiDRJMbxK+.bryeOblq7HsdFSFVDwigLoUfINh1iA1kFJys3Bu7QhfQle6Ip4mh5sT0s5sRDHiW4Wxr4SmxZE8yFPw8.CnKpeRkPWvwB7F93kqBFvmLyJmBUSbBd813i95dSc4EgpRnHMahhAi7+mYlYFl136N57HmGRMMgi.9gN8cvtN10PmZVMzasiDRNMA2PSA.pRfxyLVzWucCVaiEBddRLo79GqTdkZ5YJ5l1tC1aMJSIju8usZUoRJ59gSjwnaOregUlYlYvBKj+2pjtFLyzj39FyLS72TllvLyLSumvs9mCdY7KKT78RW+8ycrhoMDcZljy9BMd0s1VKzH8zFvsT6aqZpB51Y9MqchMgjYvHyGt3jcnSMq5nSMq5H6bxAW4NOGm7RO.m5RODg77H035aFKcunXEwUNPO0Tw7V7k.WNRNyeyeR8x+jdVESEVHUxrQJe8n9.EYlewwB7uJl2tfGDhvuDWcsu.CE75swIc4dSGs2V3nC1H3K5LjWp4Oiwa8jWH7m0aOc1jZVQBvfQ9+nXd6F95Q2Q7sydqhdL+zB1EBpJkR1xlmuOo1L023tunnYzIMkXCxOgj4.vUGwHwa7u7ktXx59vQkCzOrw8HbxAI5X4luutJ9jREQDUB3UQEOBOx3P3Ql.hKgTPZYjERK8rPZYjERO8LQZYjERMccaeJSp+91cWcvnXYSrmieCL44tMQK2WebEqb5CSxY8k5f8EZ7pAUuLnMMV2S3H5aEzsSOcK+BFYJxxKnvTgkVXApaUKEpaUKE9xgzNDQzIfid96gcd3qga8fPUq5H2bA9pYrIr9eajHv.JpdtEa7yN839roUVZAr1JKDc+bmJ76sIyleZ9hmsreesnAU.MnFkQO1p9Wbr.+KsYeA2XCudabRWu2rXEwM7vmDQd94OVKdgmuUHuP3.MWTuD+E7UXECF46oqsrV3Hm8t3XmS3DmPxojA95e6evx+4AqWhbcrwK8ROIszE9MxHWRfyFH0RzRDnDObUdy.pRETGccYPYpImbTga8nPw4t5iwYuVH3tOJTjdFYqXmeotuwGuDe+wxPwQN6cwtO5MDberA.nHd4LV4zGJ71Cm04yE6KjJryA6rA1Zikh1GjgZld1XY1Z5imtf90w5g90w5gmDZTXqG3xX86574ae9Yjd13O2zIvrlXeTnVJQjX5c6pC9mCbEAS1CuOqswBLwg2AEnU8Fbr.lV30aSSk0euELXj2+wuBOMznP.9oY6cj2KjWgmGVLBVlTaeTEVwfQJfebrcCevcmKhKAgSHEW3Zgf0sqygO7Cj+8ijXKfG7Q5Ynay7KSEQGm3WmbVGy.puOWkXurfegj54VO7kXoa3D3B2HDQ2HhUBRk8bkZu2xPwNO70kr7UN8g.ekHy0oIXegjo.Oc2QDZ3Bm8De7yhTmVtvVaoE3SGXKQFYn4AteEa4jHmbD9sN3k659KaPoUJ+7BSXHsCeTWaDl2ZOD11AthnuTE.fibl6h3SJU3pS5+jVHQj3L2byw2MZwSlMuqg1ylJaOCh5fiEvzBudaZpGsMHrmidy77yyLqbvW9+uRJT2U1VFYkMl3L2LDa0g24Vn+1J.MTwfQJ.2cwALkw1EL1e7uE8X9sUd.zfZVVTJMLZ34m3RR8xHu5KFCKSTCAwlf3yZK4dVi3jDeAW9M6wL0EUrIgeak6OeChlRQp6aJhLLaBKnssCdULtA0ZYotXegjo.OcyYQCF4Yt5iwH6ayz551LyLCiRK+7G6B2Wz8qJuUfLTq9hWt6Dl5XeSVydRybyhtAzmYV4fcb3qgOpqLY1PTAs7KY1..Tzh3BFROahB1p3XAL0vq2llpSUJEBn3dfm9x7NaFu2idEl4x1Glzvae9tL8yIGU3WW5dDc+rNfh6ApQEKorzlMlHeatAExzx5WIz4VIdzoyH8rwjl4lQ1pYFzUcYoEErWRbxANK.TGlKwRzWtyPVRkstLybSqM4VMwNNxUQ6Fxr05.Q5nC1.+8ycTk.8C0tpAfFV6xhfpV.5TaRp6arzHH3WsoIUVxj3yetwSfUs0SKKmK1WHYJvuhJ9r34F264HkzJXlgtuNZgCPJfw4Li780gfqFl5m2MIOla8vWpPsFhn7yWL31BmbT7.9Lwg2AXq05u8vTgvwBXZgWuMc8I8ukhV151w4PO9rEhqc2mK5wb9aDB51m9GXi6V38AT.fg1qf0klnQKNyHkvWOxNhKbiPPDQlnfkemGFFV5FNAFc+atrcN8vUwmwAip+MGcq00T1NWBwVaJ7uADKG7vMw2KORTlS7EIIQ84kDsCSY2MjWgo76aCYlU9mA+70GWQspr+Hv.JJJW.9fRVLOfmt6Drwp718XjwjHZ1G9qZc6RpDVQhEvyDP0Q6CtpHnpFfjal7y7O2Gb1I6P2ZUszoyE6KjLEz75UAr6ibCAKKmbxEW7lOEMqtkWQaSoldlHojENHn1YqUvQ6sQQaO5KctE0.q7eNEd7yDdVJvLVJQFNb2EGv3FbqwT+iclmxpeMKCZUCz9szBsEGKfoEd81zU6ZZUwkuyyvF10EDr7GDR33CG+RQ0pXIPf9WD3hS1C6r0Z77WEMdzyhD28QgIY82oVTczkVpeGWigJFLRI3n81hoMgdhA+UKWziYwq+nno0IPTox5qrbN8zMw2.bsxRKPw71zKKKYHRpuHHwjSWVOWwKQhzH+xFqlhRIsLv3m15kLPj1amUn+ctgn8MsJnb96ih01j5uuMVxdy8sC0CIjXZ3OVygE8Xl7b2JbxAa0oAGv9BISAMo1ABar0RjQ5BmTUN0kefhGLxqbmmIZYd5t7tI8+V2KjWgccLgmE6knXdf9z95J6mSyLyLzy1EDl1h1ifkGYLhO6PIhTd8psAgDRLMjdl+u6CtcokEL6yZbr.lV30aSaSZ3c.2Ojvw0u6KD8XtwceAtgDkKjxFPQvTFSWz0lmQKFLx7QcpRov.5ZCvZ21YEr7bxIWLwYtQrk4OFY47IU1yJl34ao2PgTeQPjQK7LoUaEgjKWN9ERuueakG.uHrXEs71zjJiucze.b2E8yfpkhT22DiQzd.yH6ayP7Ikpn8KpREvWM8MfEM0Ag5UsRqUmC1WHYJvNasFMtVkCG9L2Uvx24guFFUeath1W+dNlvyTS.fZVIcaqpPLm8pOFq9eNifkEPw0OAiD.RlELiJFCyrYNQlpL2bywH5SvEzMi+KNV.SK75soMqrzB7Kiu6n8CYNxVc1tfqBlxX5Jr0FkcKlvPB2yHUCiaPsFATbODs7m9xXvushCHKmKOjnita+nWIKmC8EUpxEYjkvytiBajJPIO3IuBYJi+dPp8fBO4WHkGW35OVzx5bqpAl8j5SARfHAj99l6+3WYT82OSbXsGePKqtnkmYVpvX9g0ha+vP0p52XtuPhzDsoQUVzxRK8rv7V6gTr1R5YlENxYENvn.uYoJoO3aQbUzxdUTInWNm.RmzAxJa4cOAmLrXJ8Lqj9AGKfoEd81z1p15oQmF9bkk5xEmsC+xD5Nl0D6Sgls9FsEmYjpAas1JLiup2nOiaQHmbDdCkcc63bnZku3574xFqrD9UTWEL6Zdq6+RjbpYHK2zFYLIhLduk4..fC1aa9FnFKjHaQ8pWGmjyzfBKr1JKgGt4.hIt7Na1xLKU3NONLTiJHOYDqqdGw+BIeKBWppuqLxJa77vxa1NC3Mc7+MipSvLox.K5YVakkvYmrEIlTdWNGYlUN3526EntUsT5z4H2byEsanyBolVd+66FW6xge9K5gNU+ukYlYF9ow0cjTJoiict6K3wjZZYgg+cqBqcVCGkt3dqQ0uwPegDIGZZcKOr1FKPlYHbvu19AuBFXWZHJaIKhdusbnybajZZYJXYt3rcn9UW6loy4Ge8Q7uKKizyFwlPJ5k+dL7nDe1mTTucQmpaUpx+8rXR+yX9YVk6jhAIu3XALNos8Myq2ltF+z2.1+ItkNUGVakEH35UdzoVTCz3ZUNXkQPhKUIvfQplpXY7EipeMGyesGQzi4a+s+QVNWMsNU.qaGmKO+bUpxEW3lgfVTuJpymi99EKRvDySY7uHXGK5yj7y5sGh+FYBKx3MnevN4TiCJPr8CdUAK6h23oxxWHEZDwhvesvyJDGcvFT6J6uNeNJLIjWDID6YL5bKqAbvtB929TPUI.bjydOAK6bWKDcNXjuH7XvKekvCvNEQBxf1xBKLGy9+zWLhuaU3R23oBdLIjXZXne8Jv5l8Hz384QC89BIRN3fc1flU2JfCbxaKX4pTA7qKcuXY+7f0qsiXhOY7qKYuhVdqZXkfkVned3YeKh6RV9gN6cPuaWcj8y6SeYzhVVwKpm46mWprqZxoHu6gXj1wX3YVMSj.lx6gL7wwBXXRe02Luda5YKG3RBFHx.JtGXxioqHnpD.ROyrvqiNA75XRDuN5DQ14jCRMsLfGt3H7xCmgWt6D71CmgsVa5tbrECWl1Zfg26fQkCzOQKOyrjmkzSyqeEDsr0syyqy0erIjhnYHb2TiYdPw7V7kSUnQH9d0m5H1DRAa8fWVmpCkRqkXo0s9cedYYIdshsbJQKq40uBvZAx3ylxdzyhPzxJQwDeqVPccUIRrCpq1KwxbbaG7xHsz0s.FdmGJdFaqj9l+CtVSYiUVh4+8C.UnrESziIxnSBC8qWAhMAMaewzPuuPhjKe0vZOr2Nwyf6m6pOFS4O1NxUONSo9t4tUDWBoJZ45qknMvaxTt1Zi3ee1x1zIPN4HuyzvLyJark8eIQKuDEU5.jB.3jC1IZYwmj3+tjTNFCOypXyx+TRMSjcNb6BvPFGKfgI8Uey75somE82GMO+rhVDWvZm0HQPU4M6i11ZsUnjEySTmpTJzolUcz0VVKz+N0.z1lTUTqJ4OJQQ8fAhTDLXjZ.KrvbL8IzCXis52NApck8GN5fvOXxEtVH3bRrm3oNtkD6gakxu7OXE9IwCn+nm8ZspMA.jbpYfg+cqBO8kBuLaMzzfZTFQuNEULIgcbDgeyYpqWGcBXaR7PtssI5uAFZrRpWHfPKMZMwkt0Sw+YVaQmpC.ffqaEfc1J7WHEcrIiUuMgShCpqyeimHZY96mtGPVg3n81fkN0AI4dq6yCKVLzuYkH4TU+qCF58EVPHl3SFG+h2GqZqmFa4fWF25guTuFfJRY3imtfILr1I4wr48dILoYuYYOnb.uIXem3BOPzxCrzEE0oJ5mjWya0nZWNQK6UQDO17ADOvgZi0u6KfviT78iR04EX4jihumSFUrLA3XHvX3YVcVh8tznhkIrMCYbr.FlzW8Myq2lVDaRK3mOd.2b19BfVTgOLXjZn.7yKL9OtM50ygkVXAZV8DeFAMy+beH8Lx6dbl5PkJUXMRDri.Jd9ubU7yGwevtcd3qgjzho+9SCMJLfubo3dFQIlBqrzBzz5Fnnkuv0cTs9gHyIGU3mWztPlYI7fNcxQaQCpQYzp5tvLe7R783qGJwrlL+byG7RL5IuFYY1OaqMVgfqW4Es7ku4Sp0yViSe0Gg+Y+h+PLkoDZ191nlvcWb.K6WFBJhWNK5w7fPBGiZxqEoKvdznPLz6KTos5scZz5AMS7ISdsXl+49vjmy1PeF6hwflzxQnuV2lgOTAud01fPPUS5sogcejafwO8MHaaT9oldlX7SeCXNq7fhdLVak4XFeUOg4Rr26IGxurj6OufchccrqIKmqCd5ai4tx8KZ4VakERNK1eKarxRXsMBuz0u0CdydaKUvxX3YVcVh.mblqoauzMR+hiEvvj9puYd81zhXSfhKcimf0umyyYttLfAiTKzuNVeT2Zne1D2eqOafsTzYf4CdRDXjSdMZ0fvWxFOAN+0BQvxL2byPyjHHIukuRrjWRMsLwOtfcn1aNv4latXaG9JnmiYA3gOQ6CVTAkgzilBKsT3+L50QkHF52rBjPRooQ0oJUpvWOmsH59JHva1x.3FeadI0xw5nm8tHjWFoFUe4latXUa8zX.SXohlTGzF8nsAIZYolVl3CmvRwyBS78xLgDUrIgIMiMIZ4AVJePUJmtmjsjhOd5BV9u7wvUmEe4wb0a+L7E+x5U6u.2PtuPkzl12EwLV59P5Yj2fPc4a9T7IS4uX1+0H2aRJTcUxkqL.vgN8cPa93YgUs0SiTRS6C100u+KPu9r4muaJ6iYfsFkoD5+jmSEKiun90T7AZoREv+YlaAKciGWqeIDYlU1XEa4TX7Sa8hNfO.fd19ff2dH9KV4cUlR3if+7ryVEN7YuiV0NI4iwvyrVFIRNU6632jy9cCbbr.FlzW8Myq2lNJl2tJZPs+o4uKzfd8SXzSYM3W+y8hg9MqDC4qWAFyO9WXem3lXem3l3.m5V3XW393bW+w3Z2643gOKBMZEhYJfa5.ZAyLyLLsun63CF4uijSQ+7VuKl2tgQ1mlgeeUGRvxuzMdBF4jWC94OuapUV0JqryAabuW.K7uNrnGSaZRkge4ylHO.PIKlGnTkvK7jWDkfku2icSjd5YgwNnVK5LwJgjRCa6PWAabuW.uHLi2YzSfA3CFdeBFK7ux69IA.vieVjXvSZY3aFcmPspj+4a88jPiByYEG.G8bh+kQUuhk.CpaMTaaxEp4aQbC1ZikBFvlLyJGLoYtEr5YLTXushu2r8VOMznvzVxdvYt7ij81Y8pVoQOaePXy6U3kcXTwjDF3WtT78ioynE0qhRlAvUoRE14QuNl2ZNjj62aCu2MUma2pi.7yK7m+7fwG8UKSz.3dhK7.7My4evzGeOy2ratgbegJkryIGLy+T7DKB.vie1qw1NzUPuzCI4CMULIjLhNN82RT0Ly.7vUG045wPrc5mOtiINhNfeXd6PxiKxnSBy7O2GV75OJ5cGpG5SGpCJpWhGzk2JhnS.67HWC67HWUsVdo0rxkTQ+9lQzmfw4tp3yDrbyE32W0gvZ29Yvf6diQGBtZnHdl+Y85XSHEbvybarzMbb75nDdeh8sr1FKvv5UvpcatFUr33tOR38p2eXdaGN5fMnk0uRpc8QxKigmYs5UrDhV14uVH3KmwFwzFeOYfHLPwwBXXRe02Luda5vRKr.csk0BabOWTvxSI0L++2ha9e2laj5ZI.fSNZCJVQbGUob9h5V0Rg5V8RKKOWqwHFLRsTQ7zE7sexGfIMiMq2NGCt6MF63vWAOKTgevmKcimf1MjYiN17piOtGMFkxOuxyxnJgjRCG+h2Cy+uNBdUDBmgceK08guM2bywn6WywDl9FE8XN54tGN54tGpZ4KNJgutC2cwQjd5YhviNADQTIfmGZzxVB+of1v6cv3Pm4N3QOU38dnG7jHv.mvehZW0.P+5Tcg+95E7sHtAGs2FjZ5YhWEYb3kgGG19gtBNxYuKj5EfaqMVhoMgdn2WtbFqr0ZqPmaUMwF2sveowceTXn8Cc1XbCpM3CZd0yyuGyLqrwIt38weu6KfKdcw26EkCSbXsGW7FgfmKx.ahItTvX+w+F96m63C6RCQkJiuv2h3Fb2EGPjwjHdd3wfm7xnv5204wielzy3yR3q6RtoaK2pXY7EK3GF.Fw2rJQ+67ceja.Wbzd70iri4a8Yn1WnR4IuLJjZZ4+LA61OLLzKo21AUDSaQyL72vE...g4IQTPT4ASaQ6QudN15B+TDX.EUmpCC01YuZWcfi1YC9l49OHyLj96ISJ4Lvx13Ivx13IfM1ZIJpmNih5s6nXd6J7zMmPJokNhJ1j9++uDPngGujeGy6xC2b.Sa7J622DTUB.CuuAikt9iK4wEa7ohYu7CfYu7C.e71YTiJVRT7h5Ab0I6fSNZGxJ6bPbwmBhL1DwUuyyE86mExX9vVBubW7Lv76q1UN.rtcHbB0JyrxAi8G+a3i2NiRWhh.+80CXw6jQx6dapsdc6yfLNdl0JVFegM1ZIxHcg29E12wuENx4tKBvOuQoJtmvYGsCssIUA0oJRusNPJGNV.CO5y9l40aSGe1G0Jb9q+XQGul1Hojy.OH4vwCBIbrk8cYXt4.srgUBCsmMEUpr9JamGiALXj5fN0rpiib16hCcZ8yxvwJKs.SaB8BC6aVony.ybxIWriCcMriCcMXoklCe7xY3sGtfTRMCD1qiSsm4liavsFAFfvSmcgz1lTErn0eLDxykNHH279uD279uTsqWqswBz9lTUr8CIO6KTJAqrzB7KiuGX.ieIBNi7dqKeymhKeympSmqIMxNhRTT8SRHovhOpqMDaZOWTzuXOpXRFeyr+G7Cya6vWebEVYkUvdasFg853PzwljjOPP6BtJ3zW9QHoj08oXuc1ZMlwW0azuuXwHmbD+j9rPiE+z72kVedbxQavb+l9q3ODScpRovr+l9hw9iqCpTI7+9V2NNGb0I6wn6eykrtLj6KTIDdThmjMdWuNZ063JLH6rk+j3h9f11NaevUCkzWOwm7CqAQEi5M6MyH8rwyBMVQCZulnZUrD32+l9oQAkStL1A1JnRUtXYa7Dp0wGQjIh8EozK0b003FbqwG2ilnQelVT+JB+8ycI+8dDQlHhHxDyyLsuzkzaFLREfg9yrZiUVhO7CZ.V9lNonGSlYjCdPHuYvq..t4rCLXjFP3XAL7nO6alWuMc3pS1ik8KeLF+z2Ht48T+uePSnREvAO0cvAO0cvf5QivWLn1.KrvzH3ylF+qTOZxioKvC2bPuU+UMvhi+Z1i.d6Y9OffryVEBM73wUu8ywCdRDp8fu6emqOFVuzrkvoYlYF9j7I.BZJGcvFrfIOPDrDIrBCUUrzEC+8bFIJp24+xESaXmsVg47M8E8Th8ZP5MJYw7De5.ZY9dbYlUN3ouLF7vmDAt9ceAhJFoCDYu6PcvL+pdKYF5SSU4x4GVvOLP3rSxWc9tr0FKwh9wOp.K3ZMutU.+zWzMIOlE7WGAqaWmMeqKC09BUBEWhrA66xWex+koNY7nRk0Wr448onRkSYeK48ti0Aq9WGZARfHeqOePsFCpGMRQOme4vZmV82+VXg4XbCR+lXCIciwvyrNzd1D3jiBmkdIiCbr.FVz28Myq2lNJl2tgk8yCFNXe9uMeoqV0VNMF+z2fd+7XnfAiTG4ly1io94cWudNJaIKB1vbFEJi+x6aO2byMCCoWMA+mQzAs5y25FUYz81VaYosT8JVBrsENFzfZTFXqMVIK0oRKv.JJ1z79DTqp3urVu9UTWw5m6nTzkYqwtQ12lgdzN44dSmcxV7Siua36+zNCyLyLXusx6fEZbsJG15BFCpRf9Iq0aw7wUr3oNHTiJTRYsd0TctE0DSbDsWxi4WV3dvtO90y25xPsuP8M+KlGp0K8Rc1ahHiKd4tSXMybX3i5dC06ApvVarD+736N99OoyFD6Mce4PZGV3ONPTF+0uIOmxUJevh+oOBCpaZevOaUCqLlvPaKxms.Wp.jg9yr5ri1gk9SCFt6p8xR8QEL3XALrnu6alWuMMb7Kdez4Q86HkTkujYpTNzouC96cK7VLPgMbYZKCZZPAht21Zi+Y+WVucNJhmtf0M6Qf0t8yhMrmKfniU21z8qQkJIl7X5LJqDYvu7iYlYF9ww1U3tqNhUr4SH4RMULt3rc3i5ZivP6YS9uSGYar1381R2cwAr7e4iwp15owF2yEP3Qp8KaRWb1Nz4VVCLp91b3rihmchIgM4OsynzkvaLuUeHjV5ZWlWscAWE70irSvcW92.AYucx+aEqnd4JV6rFN9i0dXro8dAjTxZehwxFasDCqmMECtGMF1ZsgQf8GXWZHhOwzvRV+wD8X95YsE3jC1glFTfRVWFh8EpuYt4lioL1thwLk+Rzio1UM.z9lVUErUQJEas1J7UCs83yFXqv9N4MwF28EwsdPnxV8Wwx5K5VapI5XvUGN4f9YVZqsZZPAhFWqx9eSRW4WxmQSTLebEe1.aE5XvUKeSjVpiA28FC+Jp6XVKauHzvkdeokTdFCOyZUCr3X8ycT36l61z66a0j9CGKfgE8cey75cgaqdamAyXoBmDIM2bfFV6xgN27Z.OeuUSRtHWjdFYizSOSjVFYh3SLM7jWFIB4EQg683vjb48C.rf0dXzq1EDrzhB9WNr9jwaTedO1YqvO.sM1n+mNs..Sb3sGm65OVzDifcpQ16M+3n81hQ0ulig1qlhCb5ag+Z6mSiFPhWd3HZVcq.ZQCqDZXMJir7v2..i6iZE5dqqIVz5OFN14uGRLo7e+zqxA5G5aGqKZWSqJrwp+2aCkJ.JZRffjJiIK2yts2kUVZAFVuZJFROZLN0UdD1zduHN4EuOTolacXAUs.PuZaPnkMrRvZqTl+D0d6D+2GNHQYZ04RgttXt4liA1kFhV0vJgkrgiiCel6HY1l9s70GWQGZV0QmZd0Qo7yKAZiB29k52gpCqrzB7ECtM3S9vVfid16h+4fWAm+ZOVsR1DVZo4nVUI.DbcBDsswUAd6gyZc6Pec84yFXKQBImJ1vttffkmSN4hIMyMgSs9uNe+hWCo9BUp6madcq.l621WL0ErSDSbo7+TVGZdUw2NpOP15SWcH124pTrQMmMRFKsS0gsVaE5ZKqE5ZKqEtWHuBaXOW.G+B2GwDWxpcRo4sbwY6PGaV0Q2aSsM31iTeelat4nKsrlnCAWMbs68bb1q7Xb1q8XbuGGlZ+8p.uI6lGXoKFZXMKCZPMKCpUk7W1mAnspAUBspAUBW6dOG69X2.O4kQgXiOYDSbIi3SL07bcxAIdFU4puE8YeT1ZiUvLyff2+I04UsqeasRvDGit7RAMTel02xuh3NV4zFBBOp3wNOx0w0t2yQLwkBhI9jPbwmx+82GNHQcWP87uuOw5+0RKM2fX1WKVRCxRKMWmC.fg1XAz22SH1XE9+Zu6uPqyy5.33+RSZaLI8j+mzt9eI1U5ZW2PFdyTQDzINQvqrpWo3zwXnhfhchdgBJBZYNDlW3v4fQQX2ZQpSFSJ3FNm1k001sz00t4IMMK8bx+aSNIdwFnnmr0td5ulzymOWddN797lyIb3b9x66ySSMspXMq9x60xqkmi0xOatZp2d+tVNGKm+eym+XuV7y+MGppiMv15Kdvu+WL11F64J9bZpYtXbn+xKDO7i+mihmq5wqKM9LwQ96ux65EowJcMr3hWoeEVVNYzKLYT77WHJNR4n34KGEOeoXwEWLlbpYit5nsnmNaK5pi1h2+l5M10.2z07er5hKtX7RmpXbxWc3nz3SGklXlnPqMGM1XCw56s8XC81Qrgd6355ZQ00Cu0NmVoX3QKGEGoTTbjxQSMtpXtJUhMza6Q+8zdrg290mkaWYJ2nnRkEh+1Kd53DmpXb9wlHJMwzwZWcSwpWcSQ+cWH5u6BwV2X2wtFX4ytX1XkmJNSw2LFdjRwviNdT77kh0r5lh4luRzSGsEc2UaQucUHtsctknsVpuWqoVt8YgWqbw4lOF5LiDiOwLwkluRrysu9qp3yrx2byWIN2a9V65uCOZ4X3QJGEGsbz3pZHtzbUh96tPzWOEh96o8nutVWze2sGsutU9WwEkmXlXvW90iwJOYLVooiKTdp3BiOUr10zTL8rWJ5rPqQWs2ZzY6sFc0Qawd1wlhNK3Vfk+CemUxjeKP8Eueux1jSOab22yAp5lH3styMGOxO4KeUewlUZhoiu5C7aii8xuQUG+q+E9Xw8eYrOHrRlXj.....Pcum5YOdbe+vG6+6warwFhm3Wc+0rk2oidhyF66a9vUcrO2c8Aiez23cdi.ckNafM.....Pcum+XmopO9ssqsVSWm4u0adyw6q4pubeTdhYpYyyxUhQB.....08N5INaUe795t1trcLwTyFydwpuQq9euApdiJwHA....f5dqZIVa4G7jUOR46UOyQGZI2DB2PucTSmqkiDiD.....p6s8MU8cI6y9uJEO0yd7ZxbbgwmNdne2eZIG+1uksTSlmkyDiD.....p68A195Wxw9V+3GO9q+igtpN9iO4LwWY+OR7JmdjpN9FWeGwcr6seUMGqDHFI.....T26S+Q2aTXcMW0wtzbUh68G7nwCbfmHF7ju9UzwcxomMN3e3YhO689fwIFp3R97tuuzGOZXItUwuQRCKt3RcWpC.....T+3WevmJ9kO5geWed6bfaJ16Muon6NaK5ty1htJzZToxBQKsr1X1YuTL7nkiyVbr33mZ33e9RmIVXg247aexOxtiew2ae0p+LVVSLR.....fHh4luR7s+oGLdxibrzly67N1Qbf8uunklWSZy40ShQB.....71luRk367y98we7oG7Z9b84+LenX+es6NZrw5mURQwHA.....9eb3iLX7PO1SFC8ZUeCm4pwseKaM9t2ymJ1yN1bM+XubmXj......UwBKrPbnm9EhCejWLdtAe0XrRS+d9Xs99JDeh6b2wc8g2Sr2ctkZ3Y4JKhQB.....bYXnyNR7bCd53MNWoXhImIFepYhIlb1X7ImMVWaMGSM8EiVaYsQKMulnsVWar8M1aLv15OFXK8Ear+Nude5urfXj......jh5mUGS......ttRLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HEhQB.....PJDiD.....fTHFI......oPLR......RgXj......jBwHA.....HE+a.IycsHsA0njF.....IUjSD4pPfIH" ],
					"embed" : 1,
					"forceaspect" : 1,
					"id" : "obj-138",
					"maxclass" : "fpic",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "jit_matrix" ],
					"patching_rect" : [ -8.0, -69.0, 1296.5, 242.539163498098873 ],
					"pic" : "/Users/tommasocolafiglio/Desktop/Screenshot 2024-05-07 alle 19.06.02.png",
					"presentation" : 1,
					"presentation_rect" : [ -19.0, -63.0, 1317.5, 246.467680608365015 ]
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-103", 1 ],
					"order" : 5,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-107", 1 ],
					"order" : 0,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-111", 1 ],
					"order" : 20,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-115", 1 ],
					"order" : 16,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-119", 1 ],
					"order" : 12,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-123", 1 ],
					"order" : 8,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-127", 1 ],
					"order" : 4,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-131", 1 ],
					"order" : 1,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-70", 0 ],
					"order" : 19,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-71", 0 ],
					"order" : 23,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-72", 0 ],
					"order" : 15,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-73", 0 ],
					"order" : 11,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-74", 0 ],
					"order" : 7,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-75", 0 ],
					"order" : 3,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-76", 0 ],
					"order" : 2,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-77", 0 ],
					"order" : 6,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-78", 0 ],
					"order" : 10,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-79", 0 ],
					"order" : 14,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-80", 0 ],
					"order" : 22,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-81", 0 ],
					"order" : 18,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-86", 1 ],
					"order" : 21,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-87", 1 ],
					"order" : 17,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-91", 1 ],
					"order" : 13,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 1 ],
					"order" : 9,
					"source" : [ "obj-159", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-157", 0 ],
					"source" : [ "obj-161", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-159", 0 ],
					"order" : 2,
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-161", 0 ],
					"order" : 1,
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-6", 0 ],
					"order" : 0,
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-103", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-107", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-111", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 8 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-115", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 11 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-119", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 10 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-123", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 5 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-127", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 12 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-131", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-157", 1 ],
					"source" : [ "obj-6", 9 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-70", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 7 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-71", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-72", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-73", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 6 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-74", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-75", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-76", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-77", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 12 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-78", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 5 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-79", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 10 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-80", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 8 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-81", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 11 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-86", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-87", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 7 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-91", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 6 ]
				}

			}
 ],
		"dependency_cache" : [ 			{
				"name" : "Screenshot 2024-05-12 alle 18.05.19.png",
				"bootpath" : "~/Desktop/mado_app",
				"patcherrelativepath" : ".",
				"type" : "PNG",
				"implicit" : 1
			}
, 			{
				"name" : "emotive_headset_18.png",
				"bootpath" : "~/Desktop/mado_app",
				"patcherrelativepath" : ".",
				"type" : "PNG",
				"implicit" : 1
			}
 ],
		"autosave" : 0,
		"textcolor_inverse" : [ 0.968627450980392, 0.968627450980392, 0.968627450980392, 1.0 ],
		"clearcolor" : [ 0.592156862745098, 0.215686274509804, 0.215686274509804, 0.48 ],
		"bgcolor" : [ 1.0, 1.0, 1.0, 0.56 ],
		"stripecolor" : [ 0.592156862745098, 0.12156862745098, 0.12156862745098, 0.0 ]
	}

}
