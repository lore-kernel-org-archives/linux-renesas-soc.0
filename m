Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162113;
	b=DCJjBA7sjUz4kDFeE/lzGigvxiJ2DBU93x+d34uE45Jm4UDUQ4d0tjr5P6CZx5wgSbye
	 hKvthAQlxFZzE6UEt5Rt74+cHLMsdHESXZr+gr5pX4RiUqYoukGEvOEoy57AU5W7cl6kg
	 pSVK0+4RxU+njYZX7H6gpyuE7CqMejzsIgIEZCr2HCqV34rI6W34125oBvW5TWAlfzKr/
	 QL9LxPiis4Pi7JB9mHTmaGrlwMZY4fSp3Zd9XxCWKunEY9i0tMpt1ma2UXsOC7LOpnTqR
	 EGjk4+KN1hGuorOifLRvDMJeroBLxqir07ZUYqVz9vw30mwBL/9IVfdou0gK0zxpihg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162113;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=awFfinr7rORrBc2sXVK6SCERy05BDKbDe/HkPyvXuL8=;
	b=eBYtlYNDCPB7OTZ7WUUwwOIFQEU+azf5W6wbHi4uhRY1gMD8tT0mjxoOPLas+EeC5ocz
	 N0zbJuO5UXxquWdifJjoG0i3vqJhtVYg+Gfc9sZ6xIhbXrf7scYBZskWitvQEDhJtrYSo
	 ePwNu5NkNGo8Wwiq62k1sKsSXCU2P6jWxiky1YgYWY06U8HiqI+3HVxTZkaI5Hi+kuWQP
	 tRP//2wXYGvvKmUDEUD2xfl/KwcuQD/EE+CdDlyvme6Vl63MKjSIe+cVJdm5/PwtHu+Ol
	 a1qFMio6a+7r0rc8PtNrXGOvtuynHXX8AuvreQV/h7aL2j8oHW1l8zcmBz8am2kSRKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="odlI/kYw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.46
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013046.outbound.protection.outlook.com [52.101.83.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FA3606A322
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 21:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FA3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=odlI/kYw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ua3z14nWAHU5Z/Fzsp65EwgB8SZqKNbSAaGz0V0MZbjBCqgskxF4PxcoPITgi0/Dkf38Sgp6tntGEb7kUJ82niaw93FZJjFo2BdS3Mv9LPRbdDiG4WGR4/banxWU2s6JVprls3Nesl9iy+9wj7ouaBnzI2c8gVSnhbJ4hzTHqw2q887GmRQRoZpIaUVnqauQY7w2UqVwSntr/Fequ2BGt6VuVO9lq5mTAE//DiJ4wY0AvfNLBrj2msrfqF1EZLSUMzViYanhbG0BjFhdQWJQ8eT0qnCLfpO3ukP6lmIkmcrcxDoNGo9FywWp2KVzwbxTCPW7arVK90tMdCmGJFUzqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=awFfinr7rORrBc2sXVK6SCERy05BDKbDe/HkPyvXuL8=;
 b=yZd5VOqezikJsnb8HMM0xynqv1Ymp8R9Q2Y4x2kwvoQArXykNWvn2nRY7NEKfhSsq6Blk69GtlBhR3tZ0BIwVJfQK0cogjKFET9vmjCDpnIZ5cWWeF443/7tgOLLejHjqF1KpjG6n2rlU2OyIWIwfLIiO/opap6AnlBCtdIod3PD//ruW/uwFUQXFCk1kgAhBA4gvsw9wFUz4W2n24HaIAWWh6nYhO+gWAZ2yqOrhLdb/lMo+/cDJDLtBe6WF1rO7SMc2AhG7VPCalB0+cYuaWZiJs2FdT7MnttxRe9YPDK8MVwYuujqtoaNRClMVnGvoC6f9vi7TDww2yxYXjCsog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=awFfinr7rORrBc2sXVK6SCERy05BDKbDe/HkPyvXuL8=;
 b=odlI/kYwPx3C2TcrBAkedT59s5QdyPRjmGsKuuyR54kvcmB0uaVLr7ZVrHupAytMUR7NHmLdLGdDZEYC6wkQ2RT94rDuL1zUBc9njrYh5B3JMAQzkEE+qQK4Ic1+yYdqtx3DbVBzAlsB2o6m7B518PvJgkDVNspZ8j493CZmSxMVSnKIYMJZofl882ZEBwDfCG4um8bTIWZ9LqpBhFiTs0GOXuTBUCmzyzc4c3meYXyKcJsLb1paXpP4/kb0ofOoqcprLFvzKJwdx1xxWy2rZaoEaA0adzScJC6NpFrCy1/zxIm2VszgZxP8q9Dgpx+6d5idu3mXsYVyAr5r5go+VA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BESPR04MB811016.eurprd04.prod.outlook.com (2603:10a6:b10:12c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 21:55:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:55:09 +0000
Date: Tue, 1 Dec 2026 16:55:04 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-i3c@lists.infradead.org
Subject: Re: [PATCH 2/2] i3c: renesas: add R-Car Gen5 support
Message-ID: <aw9COGa1SEWW6Jvv@lizhi-Precision-Tower-5810>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-6-wsa+renesas@sang-engineering.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201095257.4446-6-wsa+renesas@sang-engineering.com>
X-ClientProxiedBy: CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BESPR04MB811016:EE_
X-MS-Office365-Filtering-Correlation-Id: fb5cb073-b38a-4f30-2403-08df4ff5c49a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Qbm9XcPqkn4UAISS5YHTUYz8BvnY/2COHegXxELml0GpThh434G4YPvzJT3YC8GTEdkRRpmrMSMs5EmxhMHB2sCKQBrQCISSMVZWhyIHzUwjDZg0vlsVw1Mlz6qroMzIA4vVLImzq1fVBgzyBej+Xws18iAhOLmxve97yKRIg79ZqKGloY0ijPYX0g0so9Q1sBW4YKKcIDfL9y65iMmjgR9uMy83P88g1S0ajHgY7CtaCMbEiAryPMoSYYlZV4pGhkDIAgiyrIbnafpG5jlkyedpH+wYvAMPXoRnYR6zNZstgSK0Rs/Hc4RJVmfB0Hjv13ChjguatvK/xz+HMCnIGGSiN5PWz2C9xrxkXdKmr3MeQFDKFf5XjSjxuTwDf4wUFVvqlb/wXVMtb+Bgp0xTTRqNE/x4vKwP5dALx12kSfHddaciOsWll6mHdzD3Iw8WwGU6fYMmM8mfwHHWXJGyD5VBcY3YCBtec9jbnJg/GfCYZRxQOrChAYYKVlTq7709HIUGb8QG5LW016tAbnUrEirsULLpMgyzg3eKw2C7b9MskaJEkfLve2DWppSoL60VZI3Pkk4uhDFmmx7MV7FPE60/pzQ/JUyH68rHV9v6Dnc0duYsyxJnY3cvSpda7Yrh/DRSPnRkBqWv0xvwctBRMTTvFXhUll65ULdm4MHaplQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QJdwmLPpcgQlyh/UIhq4VXM4wpo855fyXLOieFl+YSGJui4Fe07mxrns6skC?=
 =?us-ascii?Q?l+eqDdWPxa4gED/7b1CGwtxZ851kjm4AdEGTwIAOMTe3tIvzem58C9/a/oU6?=
 =?us-ascii?Q?Z0cT+MHQNGo+ZGN/qkHNT4HLhlY1b8aBnJVuEStUko1wPSP9iB0CA8WU7I4u?=
 =?us-ascii?Q?yc+sxf2KS5Xc8vfwM5s8la847a4j7MMXluq/xhYdOTaaM0k4XgLO+I9Qa+ss?=
 =?us-ascii?Q?uZ021rw8gIE8GI1sShJsi6FY+/AfC0sJA4zwgI9ni0jVW9FHr3IYuCDjQD7a?=
 =?us-ascii?Q?fJ1YPu8Xk0enqXYTINZPxAYX5hbm6nNzrBisA4GsRDgGhJI7XQWSYFOkoltB?=
 =?us-ascii?Q?FcBV8bK7RmFK93gOxFD7mOnJ7ael5i1VjM9zqrvP5ylrS1KlkzYwCh8PHMwy?=
 =?us-ascii?Q?DHmWMRSUvc5pYoB04bHh8KmoGHM3EvqbSU/HyrsCNJgcLfhmNMTxk8RlaAc1?=
 =?us-ascii?Q?km+2p/F1tcTiomzhfdVNfCm75DbYBpWpYC8KTFlneG/Uo82taZcanTzt0Byo?=
 =?us-ascii?Q?hEPJJIMrEULar1B/Nz00F+GdCyM6znvbUwQ00PdzOf0OEyys0XZB1ynjJABg?=
 =?us-ascii?Q?wh2eAGZh4ZTgzLiJK5W0BQxVU/30GP9gOlT56S1RWFeEOO3gYV0QKFX4AQYR?=
 =?us-ascii?Q?+vW/lNp6kb0mnkE/uoFIB1UvL94Zbm41XkkICvTCvq7ZAk+vuzajhg/pwWqX?=
 =?us-ascii?Q?TnYaHYrH5Z8aFE7m+iuUjTL0fZl/3ncEfOn8V5bZYJ0Ii18PBAwdR+P35aJ3?=
 =?us-ascii?Q?6ZOyXZtPQe1fefnHZuKEqXaNMcJ7KkbP/5EL6F2X/GBvEqkG6ffYkIE7jSHf?=
 =?us-ascii?Q?tvSrEslx6+s1u3juG6Yg8ai3OcNkg/7aqyYBSGggwczCGQ9aSya4pwN0r2Ji?=
 =?us-ascii?Q?snFdFyb2hp4pVPhLE2b/pvDPT8D8mIha0tgMw+ogmExNBqJR7BYoTaqaIGxk?=
 =?us-ascii?Q?v2QPSIqlcDK46J3ed6TPYrM/ABlKxs8zBWOe8Vxh2VIaGALN08odXfrsoBYk?=
 =?us-ascii?Q?P3+Nq9NG6nXJ4oRvC/jFV1OuqsbnwmN5nRpgagGpEHoUD3u76DA15ohSgCah?=
 =?us-ascii?Q?c9e1jmpjnwwv0csuqcUm9lSh7MrV3lnDz6ICohyGzUOIMZkSkSjh5R1SkihP?=
 =?us-ascii?Q?P1LjpQsXEaGiBgmHtVAerIvKS7OmPYITkj+W8dAKJcrLagpaxwx7A/0SY9n8?=
 =?us-ascii?Q?UTVh1rzv4j45uwtfTLYlLU1CaHT8TuaiOyNyoVEUv3exZOdBj/Wk9PtkyFTi?=
 =?us-ascii?Q?T9CMgd06KSf4PHbscJjF0kIKLdbkztSS4/h7y98HAexwIeuYlaBOEMD5D2ac?=
 =?us-ascii?Q?w1eOAERC0xl81WdgC30/tLh8wlFaNQOPPkBqU8bJjtPvvdk+EnoztQ5LasoP?=
 =?us-ascii?Q?Ar2u5+rzKWqFn/1u92uhqgQ7E4r9JKUdVWEJDy33AeT9Eg8upAW7Z8jxVFe+?=
 =?us-ascii?Q?t9Z44TQA6IXNDLxvbmGwmnThZdZ14iGSi+dVV8KGZ6zhug2DOCo7Ldqw2k9X?=
 =?us-ascii?Q?YqTuqE+N9qE0Yhon7hdx1ANoZKJQNeU3usF9LniN6RLHBXBYaKhgDGs/TsbT?=
 =?us-ascii?Q?mBWLZdyV2CTSr/zyNWhliuCJA5Czy1iQQQpi9kYyNQtab9o1WdRC78lQgLrU?=
 =?us-ascii?Q?xm/ZdypgtTn+LbL+3wgb6CQL6p+6e3sZzdLGErrL+EK9aL0Bqr+hKcGKXB0C?=
 =?us-ascii?Q?Tx9wsG2JVthL6pZgZZdB+BFVXIhyfrFwoWzh12A7yU/3I9HjpZe3JY9iVEJ0?=
 =?us-ascii?Q?hRgRLRwW1oWoGJM7rQutQLCZ9uk/kr2YoZxzfhmjyC058h4AHir7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb5cb073-b38a-4f30-2403-08df4ff5c49a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:55:09.4924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Y+o7Mp142zc6Sl4G4e/4jlbxm3HZonF4aPfJsXMtoiXOCJjkD2gUsB85ALPs/u7Pnh5tSE8AMLu7gNcpAFnK7RbX2TP8EzmnocxQNjMA0JL0dw16ghZ9qkXwthBsFaR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB811016

On Tue, Dec 01, 2026 at 10:52:59AM +0100, Wolfram Sang wrote:
> R-Car Gen5 uses only a single interrupt. So, add a central interrupt
> handler which calls into the existing ones depending on interrupt status
> registers (one is new). In probe(), the proper handling is based on the
> number of interrupts provided. It may look inconsistent that 'ntst' is
> using a set of if-blocks, whereas 'bst' uses if/else-blocks. But this
> actually matches the state machine of the driver to the best of our
> knowledge.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
>
> Tested with an Ironhide board (R-Car X5H) and the attached temp sensor
> on bus I3C0. Also no regressions seen with a RZ/G3S based board.
>
>  drivers/i3c/master/renesas-i3c.c | 84 +++++++++++++++++++++++++++++---
>  1 file changed, 77 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
> index 5719b78f0503..e11107454004 100644
> --- a/drivers/i3c/master/renesas-i3c.c
> +++ b/drivers/i3c/master/renesas-i3c.c
> @@ -21,6 +21,7 @@
>  #include <linux/list.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> +#include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/reset.h>
> @@ -197,6 +198,19 @@
>  #define NDBSTLV0		0x398
>  #define  NDBSTLV0_RDBLV(x)	FIELD_GET(GENMASK(15, 8), x)
>
> +#define INTCLR			0x400
> +#define INTCLR_INTRESP		BIT(0)
> +#define INTCLR_INTCMD		BIT(1)
> +#define INTCLR_INTIBI		BIT(2)
> +#define INTCLR_INTRX0		BIT(3)
> +#define INTCLR_INTTX0		BIT(4)
> +#define INTCLR_INTRCV		BIT(5)
> +#define INTCLR_INTHRESP		BIT(6)
> +#define INTCLR_INTHCMD		BIT(7)
> +#define INTCLR_INTHRX		BIT(8)
> +#define INTCLR_INTHTX		BIT(9)
> +#define INTCLR_ALL		GENMASK(9, 0)
> +
>  #define RENESAS_I3C_MAX_DEVS	8
>  #define I2C_INIT_MSG		-1
>
> @@ -1427,6 +1441,52 @@ static irqreturn_t renesas_i3c_start_isr(int irq, void *data)
>  	return IRQ_HANDLED;
>  }
>
> +static irqreturn_t renesas_i3c_main_isr(int irq, void *data)
> +{
> +	struct renesas_i3c *i3c = data;
> +
> +	u32 ntst, bst, ntst_filterd, bst_filterd;
> +	irqreturn_t ret = IRQ_NONE;
> +
> +	ntst = renesas_readl(i3c->regs, NTST);
> +	ntst_filterd = ntst & renesas_readl(i3c->regs, NTIE);
> +	bst = renesas_readl(i3c->regs, BST);
> +	bst_filterd = bst & renesas_readl(i3c->regs, BIE);

Need clean irqs before call renesas_i3c_tx*(); irq handle mang generate
new irq, so irq missed.

> +
> +	if (ntst_filterd & NTST_TDBEF0) {
> +		ret |= renesas_i3c_tx_isr(irq, data);
> +		renesas_set_bit(i3c->regs, INTCLR, INTCLR_INTTX0);
> +	}
> +
> +	if (ntst_filterd & NTST_RDBFF0) {
> +		ret |= renesas_i3c_rx_isr(irq, data);
> +		renesas_set_bit(i3c->regs, INTCLR, INTCLR_INTRX0);
> +	}
> +
> +	if (ntst_filterd & NTST_RSPQFF) {
> +		ret |= renesas_i3c_resp_isr(irq, data);
> +		renesas_set_bit(i3c->regs, INTCLR, INTCLR_INTRESP);
> +	}
> +
> +	if (ntst_filterd & ~(NTST_RSPQFF | NTST_RDBFF0 | NTST_TDBEF0)) {
> +		renesas_writel(i3c->regs, INTCLR, INTCLR_ALL);
> +		ret |= IRQ_HANDLED;
> +	}
> +
> +	if (bst_filterd & BST_STCNDDF) {
> +		ret |= renesas_i3c_start_isr(irq, data);
> +	} else if (bst_filterd & BST_SPCNDDF) {
> +		ret |= renesas_i3c_stop_isr(irq, data);
> +	} else if (bst_filterd & BST_TENDF || bst_filterd & BST_NACKDF) {
> +		ret |= renesas_i3c_tend_isr(irq, data);
> +	} else {
> +		renesas_clear_bit(i3c->regs, BST, bst);

Most irq status is w1c. are sure clear bit?  some hardware may use read
clean for irq status.

Frank

> +		ret |= IRQ_HANDLED;
> +	}
> +
> +	return ret;
> +}
> +
>  static const struct i3c_master_controller_ops renesas_i3c_ops = {
>  	.bus_init = renesas_i3c_bus_init,
>  	.bus_cleanup = renesas_i3c_bus_cleanup,
> @@ -1442,7 +1502,7 @@ static const struct i3c_master_controller_ops renesas_i3c_ops = {
>  	.i2c_xfers = renesas_i3c_i2c_xfers,
>  };
>
> -static const struct renesas_i3c_irq_desc renesas_i3c_irqs[] = {
> +static const struct renesas_i3c_irq_desc renesas_i3c_multiple_irqs[] = {
>  	{ .name = "resp", .isr = renesas_i3c_resp_isr, .desc = "i3c-resp" },
>  	{ .name = "rx", .isr = renesas_i3c_rx_isr, .desc = "i3c-rx" },
>  	{ .name = "tx", .isr = renesas_i3c_tx_isr, .desc = "i3c-tx" },
> @@ -1450,12 +1510,19 @@ static const struct renesas_i3c_irq_desc renesas_i3c_irqs[] = {
>  	{ .name = "sp", .isr = renesas_i3c_stop_isr, .desc = "i3c-stop" },
>  	{ .name = "tend", .isr = renesas_i3c_tend_isr, .desc = "i3c-tend" },
>  	{ .name = "nack", .isr = renesas_i3c_tend_isr, .desc = "i3c-nack" },
> +	{ /* sentinel */ }
> +};
> +
> +static const struct renesas_i3c_irq_desc renesas_i3c_single_irq[] = {
> +	{ .name = "main", .isr = renesas_i3c_main_isr, .desc = "i3c-main" },
> +	{ /* sentinel */ }
>  };
>
>  static int renesas_i3c_probe(struct platform_device *pdev)
>  {
> +	const struct renesas_i3c_irq_desc *irq_desc;
>  	struct renesas_i3c *i3c;
> -	int ret, i;
> +	int ret, i, num_irqs;
>
>  	i3c = devm_kzalloc_obj(&pdev->dev, *i3c);
>  	if (!i3c)
> @@ -1493,20 +1560,22 @@ static int renesas_i3c_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>
> -	for (i = 0; i < ARRAY_SIZE(renesas_i3c_irqs); i++) {
> +	num_irqs = of_irq_count(pdev->dev.of_node);
> +	irq_desc = num_irqs == 1 ? renesas_i3c_single_irq : renesas_i3c_multiple_irqs;
> +
> +	for (i = 0; irq_desc[i].name; i++) {
>  		const char *irqname;
>
> -		ret = platform_get_irq_byname(pdev, renesas_i3c_irqs[i].name);
> +		ret = platform_get_irq_byname(pdev, irq_desc[i].name);
>  		if (ret < 0)
>  			return ret;
>
>  		irqname = devm_kasprintf(&pdev->dev, GFP_KERNEL, "%s:%s", dev_name(&pdev->dev),
> -					 renesas_i3c_irqs[i].desc);
> +					 irq_desc[i].desc);
>  		if (!irqname)
>  			return -ENOMEM;
>
> -		ret = devm_request_irq(&pdev->dev, ret, renesas_i3c_irqs[i].isr,
> -				       0, irqname, i3c);
> +		ret = devm_request_irq(&pdev->dev, ret, irq_desc[i].isr, 0, irqname, i3c);
>  		if (ret)
>  			return ret;
>  	}
> @@ -1615,6 +1684,7 @@ static const struct dev_pm_ops renesas_i3c_pm_ops = {
>  static const struct of_device_id renesas_i3c_of_ids[] = {
>  	{ .compatible = "renesas,r9a08g045-i3c" },
>  	{ .compatible = "renesas,r9a09g047-i3c" },
> +	{ .compatible = "renesas,rcar-gen5-i3c" },
>  	{ /* sentinel */ },
>  };
>  MODULE_DEVICE_TABLE(of, renesas_i3c_of_ids);
> --
> 2.53.0
>
