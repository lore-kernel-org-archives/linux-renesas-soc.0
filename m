Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278499;
	b=ZKi/0e5Cy+BnWXw2abIaBwpCf+7HLyeIVjufoonYHyf2qFfga8x73F0zO3AjAtxf0yAy
	 sov921UJCf3+CchuZv3DYSK9JTGOoIsjE4ZeIFySA/TqoK3x6hHNhd7/qUfq0bKqZ07/Y
	 OwNU6n6g9WDNoEEu2ZX2+lltV6e2DnJGPbhQhOqF/ADTrrODhK6ZD9R4lutGuR7d/lQGd
	 oKl+QkbtPuZRMbN76xqXzNS3NAw/PXJuG56WGX5jxYQ2Z1nD2h7+PV/W0NS5+6gF6COa6
	 Ys3lAvsjAjwTHJtREg6fujN+MXnqR6I9jZEarkf7Mil8k+xHNeU3IjZ2u2rVN06lTpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278499;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FaM6MPJjwihutxccGfpzd1p2xCWVH83biJq9V9xbJTg=;
	b=Bcmtd94IZcVdXm4J/Si06oM7EYWwlciJQKZSoL3qZAoOCNoj+u36FshWCSJKTszq1AQS
	 ZGOAtWc6S4wIBiWDKyRQAkyDV2yZmo2CHcxYGykNGJ2GjZSqDu2l1wNrNLYuVlV9WzQC1
	 1/Lh0V7wsFTjYeSO3Eyp8ZZ1sHXe+yShCMfd0kZv6EsBg55HyGa/VeXMuCYr922JRPQID
	 E2YeJJZaQ1s7l3KFfLYoHdT6tAs4xEuvgQLKTqrQ2iLJ4a+wCGFN/C4py7LA2zCGh7OO7
	 pZCA0QLM3HVjBWsOvsZZIWen2kJObb89TKzcr4qzMLIgHDGWhK8dKiDZd/Y5WK3YsCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="BuebtJ2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.1
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013001.outbound.protection.outlook.com [52.101.83.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8944606A31D
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 20:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8944606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BuebtJ2/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FB68nI4Jf0UiwYcb2/9eaWr4hpjVIPePLJs9mRL+0OvC8QssQiCfEAje83tI72pMN5AJrM0FzVuYytggOZ7+eguy6ICQsoctUkrRBGfCgyW8/ORggRiDgL+uXDxRK9pO2gfNx6CM2tGNFq032J9ezKiA1b4tqmJclF0YAZiAfeHo2eBfZlHV6fyNKx//UIabwpS9DKICExUoZcU1+Sh6+H+fwa8rZDErt9T0eH0g4ZryvTL7dpcVsAJAOhnKcuiUm7nPlHG1TMNO4Qi8iOhZvTqi8aKOIJT7Z8c5JSHpj+kRRgZy9OspMA3t5i6D1vjTuyZ2z2evRByDXHwY3M6eZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FaM6MPJjwihutxccGfpzd1p2xCWVH83biJq9V9xbJTg=;
 b=y4L/h9K6HuQ2Df6AgDMXJh2PPoJtK7kQkrzrdZx3LLVj3un0rAWbtfIXM01vyCwNwbqjVgbzDjd9jafNAA30a2PFls2tZmXN83r9xgotBZxUYrLEWvp4US2GPoCQHn3W0f0cZarNYGXH/r66UROp825yU6ry5ubkml41NKGA/qUCfFhlXg3LbTcLabxNfHkJh48qEern+S/7C9YO4eWT/SfXZsE1PuSS/iJfPFQBzM7bF+52NBC4NVdz09lnJWuoQEBCWSiNfgYkVLvrzaY3kbX4X7hY3ZZocW7foBBRzBlb159vTqIULaiaUFEE4V/zNl5HzNVDBF6KDNwC0lHauA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FaM6MPJjwihutxccGfpzd1p2xCWVH83biJq9V9xbJTg=;
 b=BuebtJ2/nIMqcx4zkHzpEfZPrF1LNzt4gFdikJ4KJuG8Eikz825OBZ+x6OGThdmgZiRz4my0bHsFBYPHjp8EldXCxeue7HvF8i8Bw37NA7atd4b4P2rOWTNRPQoUtAKU/ybqeCt/MLZKtA1KHFsKSgQC3P/1MWhlwqFqt0qdDG/cA7+sr+E8AeDEykif4TIKy5aQnBmUQm49sLzPEOQ99u+/GVhK7Ts34yESxrb827AEtjCVg1Ye2M/rOzdiPBUUZHCcRSyud9RAA6EzwNLQ9gbFsQ0qsfisreejVGFVdZJ5Z7GKdOwo6268IZpN0GCjKOV28L8Brk15ntcv38OSIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12032.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:01:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:01:33 +0000
Date: Mon, 14 Dec 2026 15:01:26 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] i3c: Make bus rate constants unsigned long
Message-ID: <ayBLFlqzk9tvExWN@lizhi-Precision-Tower-5810>
References: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-ClientProxiedBy: PH8PR02CA0017.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12032:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2bc37801-7a2a-4358-9d8f-cd49ea73ade3
request-id: 09b8e9fb-411f-4411-daa3-08df5a1d0d46
X-MS-Office365-Filtering-Correlation-Id: 09b8e9fb-411f-4411-daa3-08df5a1d0d46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|19092799006|366016|18002099003|22082099003|10067099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	tMKCJJiYB0NMr7km/IcKDGrCfB+NZxJ/T+WIceLb14S1d+oQZ9T7vMmyDiArHlvq9RHQqA+GGr+HRVcMJcObSk5azsB3hYsBYQ3lmnmKB5AxoNorgi/y2QUyzIh2nLQkh1Ncrrpr3CQugeRrsCo1nTpy6OHeSIovtRMK1kbO4gRl8t1xEH8DxZmB2QLEGzmlCc2m+Who32XI/+JJoLFcpi6l6KtjILlt2IY5KXW/SskxcYBGuGjqUaqF+rkFEdNDbz9e4OSQoxqDyZmGOW6YsgVugQ/JaXnB9lqHdCJ4Txq/gRbrtW43nw+F7W1Txe4WNTF2ZGctvvmhXpBNCc1ErQR/R4BkDwTo0umb1AO1NxkZZ21s/TImK5OI+4wh40lA9viRIBvbfVXziNNoyA6eUmu6SiLKQVEQ93fJsErhD20iuDatNAyaljIoTnkdgMA1WlRZLPlnhLjj0rpX4TPmF5TR6pVltrmlL4HDiPvkOyS6ssV96CBMPBgexothdSEM5jPf+h6lG4QF+6q5HRnsEADkr7OPVXA/Wkh/v2i/o1T1e5QkJRsdlNPZBxlVrD9SFETkqOlv8YLYi5X56gVcViiaQQhE69RpBfNvwX3wQk5CIo1GHMb6P12pWOKidWR5GpE6S9Drn5bUI32lihDiimMvs+dq16QM2dI/E5uFskQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(19092799006)(366016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?takVqIcqI0JZ9STxkwm0sUJSouBX2ODozWn6pBDXTvymvTMiNRTy418Mhtp3?=
 =?us-ascii?Q?A6eORyafIp9eQB0Z5SSVdY9dAIINGFgBORPZfN6hs4TDrtzT8S0tii12+hTb?=
 =?us-ascii?Q?cHfvB/kmn+xTYypFxKkzxB37nJPJB01toxWP32OaBnQWV0kBqTGTj/jy+TJS?=
 =?us-ascii?Q?OT22aIXQ1vq2A70hk/0JFBmnL5IXaFJr1J7M/BWy67j0OuT0bnFVR6U6xoW4?=
 =?us-ascii?Q?eGSbqM/tJn3eTDkrms31ImwgC728N/CQoJcLNxQgrPvKo0QPBHEB1OwQUSOk?=
 =?us-ascii?Q?Fq50S0VTVuAehwJmnqjKdwwL4OWNTnDxqOjvVu8shSgOIfGyRaQbVUexPm9j?=
 =?us-ascii?Q?fZcqqj5glwL+jlRMAhRLnBv6+psgVTEkIKqmTRDLjfx6JUpCSnPoe84bnVE2?=
 =?us-ascii?Q?mBVN5rEv1J74hydLyAtg/jEF0Hd3SqvcCPhoThcibBjJYnZouONTEkv9zd6j?=
 =?us-ascii?Q?y86haqwqDmP+FqrlCHCTseDes0e875MZZu3D7wp3jwFi4MRYwZK+nf6HMTI6?=
 =?us-ascii?Q?a1HqTWd0L8v6EWsB4y9MM63YGd3HtynoSB7KrHITDJzk70qLkCRFrhP4QE36?=
 =?us-ascii?Q?fxY2PvuRJx7dbRVk7IY7p3ixAP8zkayeTrjYIZsZHfpI+yFpnk3tHaTS67my?=
 =?us-ascii?Q?NJvYtHtEhSJ3irYajlEIvd3ljwo2d9Xupa9LnUVg8rO4kSySSyLOHJLVBgWY?=
 =?us-ascii?Q?k/GYC/jtTLfKGLbG647xNa1vGEIkIOdtjnd10mQnrSY7KelOxOMYfIxQKXJQ?=
 =?us-ascii?Q?7j5C2n6tvYjJWoG8fVjhkPbabgIvQ7f56A7byWESmfwf7aEvbEd7sKKITv8L?=
 =?us-ascii?Q?dJwGK1IxFIUlPowRyKoSZdbvGDcGNgT0fVqcdcFWT+qvalLUKX8Q0cZoHO1T?=
 =?us-ascii?Q?PicW4vc6HeaVxNyx8ux9IL7Cwq3AwL4My/nxgxeBBdNYhk6ikuJLandVwlzy?=
 =?us-ascii?Q?mO5LpfTXzBOGpn6rADoQr35PNnCsRCpVinU+Ecc5A1vi0BN+Zioi8EknvHVQ?=
 =?us-ascii?Q?jF0UmfVtkDn7VNLA95seUw1xCbPQ2mf2VuPNgfumpjxgCoPuQ5D1cJ0ZMOzO?=
 =?us-ascii?Q?WbKN2wZb/AIPRey1UGSwXqwmT8Du+yQwUD5GKAYA8TIO0cRLQZrO6P0Wifzh?=
 =?us-ascii?Q?Svwm6xmrZFfSUec4JiDT52OMe/RH/9BM58Cfu/BxDoRxEwAcqZFvvTxR2GX9?=
 =?us-ascii?Q?rVNvFr2/12R0fIpbRnKEU5H2i7m2tq6Jyj6Z820ebvdcMGTYSnYK9GYhSvsV?=
 =?us-ascii?Q?FBnW17mfxMkXhe8mr7Wagkeed+U0AwfMxzRSnGj9zhUIP+9h+9Tj0HwPHX7g?=
 =?us-ascii?Q?0mvpgmqJArD9xuaZisgXTtGcfR1b7uohVptluI6COSL6DQesxJANUQAaSLfo?=
 =?us-ascii?Q?CTl6BRIhq9mcAyYgvxm0nUk4pZG6U1FrWSLCSDhXSMsTjB/CjOMjHz0b8jjJ?=
 =?us-ascii?Q?kSpekfRtWlYhTnoy1yHXuf8k3i9uMgUnJ23vrct9aP9PgE0sweDJ5zgZJrk6?=
 =?us-ascii?Q?QaTosX5ni6S+KIod4suMyzvLjwgjXaL5Y8xJYiR6CrfcE1apEqscqGBJFrUr?=
 =?us-ascii?Q?MqPpCVNfQ0URS8IoMmRfcxG+/GuArYG+4FZ5dxgH0a7/HadXi9p+cM0bnHo4?=
 =?us-ascii?Q?sGf8VoR+uj3YDHX6OKMTziJyzZxdluInxlsrEy5KZKagYuvOYUlC/P/2M0w9?=
 =?us-ascii?Q?+IZ0S46JjrRASH99O57RBTCedSblLcjE4vXEGBkl+ukS5uUNf7ptvzhV/ETT?=
 =?us-ascii?Q?LqI1myYXqjF53TPi+oKbMkcC6QmZlvCsw/YPGouL3qQY7yLJD/lr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09b8e9fb-411f-4411-daa3-08df5a1d0d46
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:01:33.5830
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YZYDmpB6FA9lxcMJMp3PCrZFDsx2sDotF7GAssCLcrksMYilA16nMGcGX3WHpajjAi+ddlomJPtVCovvIzLZxb2UHm+PFUJFaXNLEN55WsJNflBQPWy4PZEUmSFwllEI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12032

On Mon, Dec 14, 2026 at 03:30:13PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
> have type "unsigned long".  Hence add "UL"-suffixes to all definitions
> denoting I3C bus rate constants, to make them "unsigned long", too.

Any error report without UL?

according to

commit 80fcac55385ccb710d33a20dc1caaef29bd5a921
Author: David Laight <David.Laight@ACULAB.COM>
Date:   Mon Sep 18 08:16:30 2023 +0000

    minmax: add umin(a, b) and umax(a, b)

Patch 5 (rewritted for v4) allows comparisons of unsigned values against
    non-negative constant integer expressions.  This makes
    min(unsigned_int_var, 4) be ok.

Frank
>
> Replace the related unneeded use of min_t(unsigned long, ...) by min().
>
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> ---
>  drivers/i3c/master/renesas-i3c.c | 4 ++--
>  include/linux/i3c/master.h       | 8 ++++----
>  2 files changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
> index c473cc99d270a842..793d295859a24228 100644
> --- a/drivers/i3c/master/renesas-i3c.c
> +++ b/drivers/i3c/master/renesas-i3c.c
> @@ -603,8 +603,8 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
>  	 */
>  	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>  				       bus->scl_rate.i2c ?:
> -				       min_t(unsigned long, bus->scl_rate.i3c,
> -					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
> +				       min(bus->scl_rate.i3c,
> +					   I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
>  	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
>
>  	i2c_parse_fw_timings(&m->dev, &t, true);
> diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
> index d58070a72a49600f..19533472a51ecf43 100644
> --- a/include/linux/i3c/master.h
> +++ b/include/linux/i3c/master.h
> @@ -263,10 +263,10 @@ struct i3c_device {
>  #define I3C_BUS_MAX_DEVS		11
>
>  /* Taken from the I3C Spec V1.1.1, chapter 6.2. "Timing specification" */
> -#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000
> -#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000
> -#define I3C_BUS_I3C_SCL_MAX_RATE	12900000
> -#define I3C_BUS_I3C_SCL_TYP_RATE	12500000
> +#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000UL
> +#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000UL
> +#define I3C_BUS_I3C_SCL_MAX_RATE	12900000UL
> +#define I3C_BUS_I3C_SCL_TYP_RATE	12500000UL
>  #define I3C_BUS_TAVAL_MIN_NS		1000
>  #define I3C_BUS_TBUF_MIXED_FM_MIN_NS	1300
>  #define I3C_BUS_THIGH_MIXED_MAX_NS	41
> --
> 2.43.0
>
