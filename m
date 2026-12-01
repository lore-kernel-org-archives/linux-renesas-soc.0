Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159580;
	b=PSs4ov1Srfk3OMUb5AAMgWPM3u4J3qeI2I+W4YiAX0/iMnPGxLtJHwvvoUDb1AP1Iv7W
	 psQFhJXtIw6Hh7F5aj9MI9YwHC/65PwFjfpJE6Vkkg3e5e3uvtzdbvwVTBFd8Q8W0CXU6
	 icjUvuyd0724FEZMo0XDEAtSvfZHs/eF7HNa1lskePQfPY2DnHHzQCfrGdlUNfEtyAT4P
	 a2pRik67gJxRMujhMVL931do/NBd8L/rBzLIYCYIxcGOt19KtMPfktIF+y5YI1yRZbeVy
	 2X7xJ0WBzb4X2gp42YoTOdWnALYNoP4v3HiHJdb8ZP2v1Ib9oihT/7HASzzOY0RrCRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159580;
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
	bh=0RqiA5TopZLQyD2d6e71S1ZmAE8hMJ0w2GXlHP4v6ww=;
	b=L4O6YXj+AyJ+jQpNKbQt7bfRoTyVrs2ltdfOV6wR34J9Px3jy1YBQw+63fTjlJdk7Bkl
	 cLxd7D2gtB0xA/cL42Bfob2pD7BtH4b0oJzNexd2zwjiN9HdzmRw61wOgYx7OtBdlxjaZ
	 DUZovMecYJP3canE4pp0muyGwtdgA20/Oom6ryVCdxHjIE+RHUoBf618JwAb2gunWrs/g
	 NLxTXhkkrM5I3Pbm7wH6vC7cAo8twVYc0BUR1SwzxyryAwV8BNeflWaVzTh07nLEemj8q
	 Gi016TWhDaea1OyG+H9CA7ZPOt8x8BKRC4N0rHLkl7Nk3nagM4RTyJhXhjJuODmw/1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZyT2ol6u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.9
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012009.outbound.protection.outlook.com [52.101.66.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4036606A31A;
	Tue,  1 Dec 2026 21:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4036606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZyT2ol6u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JplvNpb/LxgwO+zbFzsM8CgcHdGxa2IXENzb9N48ReH9xPW4gyTTyHLUcOOg6S8hobztAcwDfmqa7CeuDgPWbtIaI7YipGJPScFKIWfCqPSNSByQ2qbjzCWaMIRTic1QMrvF6/pKpeGwRWMoNdo5YHkNfeq/BshQbIDHoYuDSV/ILCvTjfdD3kKGHhj/+lzeQpyUhGT8cRtLURWO1EQdNhcKRY7AV5BX1uOzoHqMUgWx2BkgG25t/80fDmJSK/gHxhGL5ZDcC+/rRJtjzDzx+Oq0AGLI2ZN1x6e/r8jgOGqI6bgV+522YLYu59Rfuq4tBZOHWcnbBAglqv68/zx4ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0RqiA5TopZLQyD2d6e71S1ZmAE8hMJ0w2GXlHP4v6ww=;
 b=Qjq742szPTjJ5UfgGaPg/KDKLN1ls9YEirIzXSiDrZm4dM2ueoVA7iO4umnGB6O0pjq3HkC+FzBnAOhYVn7W6Sx8vuU1JNL6Qn9OfrkkVuvt2cwyX7ofg3ATUWghtqO7PXOcn/yz2NxMZ+qwkQCOP5rf4DQKU1eil/L7IB7s06trCSJE4beZaPAZlKkaRoE6MiTw2v2OZfOImzYBSz7HtL64HYFlyDqOAlElpvRormF+LYYTJMZ1jyeGDe26d4pjcZ/gT0pY6Pr2+OW3AKbZNWvujOccnWm92I2osf6wZFke7P+NKp5Ia3sK1kfdaWlkTSnws/Ijv49vvZX1py/0xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0RqiA5TopZLQyD2d6e71S1ZmAE8hMJ0w2GXlHP4v6ww=;
 b=ZyT2ol6utZkngSRxB29aDCDlIdohLizYsu9PTraQfKT37Fm5luSRRJbsk+rTJYndzgto0hoAIg6qZoCu2Z6mSX9oYHhiIAh4UnTu75YoSy1IyhTP6w4F6QbZXjX15gPg2iu7RKreRPAl19kmEN/h4iIEV7KungYj1PetugBmLpPfePAu6igFOWGmtux//WFIgNqGgAoQV/5pJytZWsrsR/FR0nB6nNwxzbeRfIG73M70QczGTuedkDIaRLGTl75U4eGfQ3LbF1CiHliqfOQ3Y97ld06iMMKxWDPn0QiAilVYn6z4fPP14cxGpqUFX3IMKvIaIyN6Sr0CRkNSYW5ASA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB11913.eurprd04.prod.outlook.com (2603:10a6:20b:6fb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:12:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:12:57 +0000
Date: Tue, 1 Dec 2026 16:12:49 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-i3c@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Message-ID: <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
X-ClientProxiedBy: PH8P223CA0022.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB11913:EE_
X-MS-Office365-Filtering-Correlation-Id: 5914e637-fdf8-4d97-1388-08df4fefdf56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	nKxV5CgMrk6Bx2WHAc9hSB/uHyH5iVJowo8hkGVIyfuzdnStTvRzKVin4faS9l0kgyyuwqqxofUSAji5P9IeJ2NH1l0wqKO5gvyuVWD8HoXHmMtm2XkFSsappbGNMuUYeGx+sjpwkwaE8elgIrYaRHMThW+d0GXSZ8UTo6xKhFxhInyqcIiEL6Rp+PQG/aUqJAGm8pAzQpQwhjlPa6eg5dQ7CzHqp6szJqPgP8cFVOMFsb6HFnZDdIXjLELk9+QXaUM3UJN7w6jsabpLcwvOKVm/IMRrTLRdBH4HHzhnUzqJZBlWlrnXXrAEM3twziDz7ytD2N3AP8Z33IRa93eUg5Ty2SkYNL3PL2lb4M8RqwrcdjNNUyTuSqule10EqWFCwPoNePOQtS7gTUQ6zKLVR64cZeWfTBZRUu78pIbSJdHOHntNqBtaUVGY3TzApmSm7DcbjKr3jJNcEHv/p7XLtR+JzMwKRbOj5tKlo1YKtcaC1h0WsHsxIyRK78SKK8s6giUyQia5mJFHopmoBj4KoVmk5UTNLsH/OOeY3I5DzgvMAdEm59oObXBJ5scKFryr+Xa3AhQ8nuaanAHPM8RPo6YxxdJitM1OFiL+jO+VO4bFkSpclKmi+zXsMY9CQQKHntppQLiCciOll8E2QamBSIFIMN7kKLB9k8TW/LaXeS8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JnZKEVCI0pFQmOZJWQ2DtLCgH89C1QxNPqwyVzCp2C4RNBj4miRZ7gOKf/ma?=
 =?us-ascii?Q?RZCN8G605Hhm4VyoSE4b55HDmAintX9JFFw5UWJGpV/K8hr1FFq/QIdpg9Wb?=
 =?us-ascii?Q?BBSiSg+VVfcHSFoQKwDLurRgchAmFZwLcEkqDdNhzF7b9Lrtey/5979c1rxa?=
 =?us-ascii?Q?cT7n3FDtMXeMTPziaFf8OYBzSLCOF910C59x4PrOVamC1f7cgQk9U6DdXhTc?=
 =?us-ascii?Q?hV+h5pEsPMTLfftwETL6I30MpKwW+1B7WLgShKuFh8iC8d0k++F4pGUDQPEK?=
 =?us-ascii?Q?srYVe2UQITv/uqOljLK2nRSC9ynSVN4lNQwtNwQBQrtMCE7EpuZbAaYP8dMi?=
 =?us-ascii?Q?XnJMVgxwVFhMfT/NCX4Ccu4nyqr7xDvuxcjOH+Ps4X4Hq1lge66A3bVy+wNn?=
 =?us-ascii?Q?QgZEYEiPtlnlV1gwwttdfCgVavv9ocz33NfTreKeG9Y79APBr7ytwZ+aN1lH?=
 =?us-ascii?Q?QjzvHZd5Kf6l/UECLvNpjJpM/9yUHUYkri01sQHSp3yLwg5XYWrt3TbmtlcM?=
 =?us-ascii?Q?k3frEJi2At1/TLqrRC8aeNrPl/98hSY2Ezfnmoqpr+05r6mUBrbvFlEV/ugt?=
 =?us-ascii?Q?99QIeeKF05oN/Fz+cCmTmdEVMZN4ULgqcm0v8J5ncMhH84SCNnpBU/3fTvLL?=
 =?us-ascii?Q?hLZG4JI8/6rW3DBtvdbEn9RHWf0/3bcghiba54qcF6tCtGn5BjwPS5RLgRr9?=
 =?us-ascii?Q?b/BLoQXh6TiV8NXou2ZLVMLFICxeJAwjLgFOZiS0zaar1EUwaNTHXe0IFzd0?=
 =?us-ascii?Q?njqKO2zKxfdGsuw9rDEU5OBjJvGvvgndlKwurdF1zsS/IWDVuzrFVkoehC5O?=
 =?us-ascii?Q?WgyBbqBJ6DVN8Wq2RO1slQdefvJK+UybCEFHyF19qbzgJvO/HQC+K40fRVBQ?=
 =?us-ascii?Q?7jNj4zr/pkgPv59XB6h8nlKmk7ikpgBqx5ki3VkkFkTy8o1KnlaTf7lQaZ5l?=
 =?us-ascii?Q?9zInkdjGjTvBeJUMs7g4UjUEYxI16v+hinm4jwZipL+NcTm67DZntmzLdiD7?=
 =?us-ascii?Q?4JAcg3dN6n6yS4g/R6pBIR81HwaOd5lM9m6xGrg2PxU8JzLBdWLV3LHJTbah?=
 =?us-ascii?Q?MmylxwQpnw2t/prO9kqFlUDSX3fDbLFjvcy8Xdj9MYbtUU2vRTySMKRyxkaK?=
 =?us-ascii?Q?0C1wB38CRUSIzg9VOCtYMbsvqAX9lV7zr9bf3H5llZPxQyWLYMGXh8kp24n+?=
 =?us-ascii?Q?gtd94bHKsO0fNr57hfyDDRHNtOysBM4eHGvhoP7KcnhkIDNH/QMBWsfxb7bT?=
 =?us-ascii?Q?cOfjfiwO9KEJs5yeu0NvAK/5Ptw48os2I4FYOYs3uS0u2b5qEGjl+p7dzfzQ?=
 =?us-ascii?Q?gO/reRQP375f4jyHpof8KcH41ay68hlqIeOcJpn3lrJ/FT0YuzZT7F18+4Ro?=
 =?us-ascii?Q?ulN6/lA2yMxAFo3/VV7HgKuUSHuTtapQBtoaIPdi8Cn2kXaRwqUiHdV2Y5eU?=
 =?us-ascii?Q?X+sznFj0eRJRft4AxNmwYiQglcBD6rSVPL0q+i8fSBOb2GSpTREmh/AkffW4?=
 =?us-ascii?Q?pHR7t4Fg92D7ueVzBs++r18q4zwk8yaK3WnhvH2Laf9d2HkBPSPGWOh46LVE?=
 =?us-ascii?Q?Zg3j1lROq6LJzaLpB1E8pZs660RC8Eyy21FI+xN1pD4MTR8th6/0U5WvnThB?=
 =?us-ascii?Q?/LX5Oeg3VHHMWO2eDINqMKhX27/uz812UOJhpogujsOQX8j0rtsP4UMuPGSH?=
 =?us-ascii?Q?c8xjj9xr10AHBC2yoCpiFRkQDsunRSg64AOKSd5FyVmgyLyFb10La/ZwHtcz?=
 =?us-ascii?Q?LwTMzIbg3xTwYH3kWR2PxIXKbvdmkQ9m+IMKX5q5JfLRaA2ZdvFK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5914e637-fdf8-4d97-1388-08df4fefdf56
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:12:57.3500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DudTuZ+kZFDthJNGhHMH4UG+47tACY3wKIitZMG9WRdoIm2EowS+HexeENbXU6A0KiNAwMzRoJs0AtHxyfrPUIbMX27ofwVzyPF84p3p9G2QNFYALPL02+6x8IeRBg6J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB11913

On Tue, Dec 01, 2026 at 10:52:58AM +0100, Wolfram Sang wrote:
> X5H is the first member of the R-Car Gen5 family. The biggest change is
> that only one interrupt is used instead of many. Also, only one reset is
> needed.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
>
> Passed 'dt_binding_check' and 'dtbs_check' for all users of this I3C
> controller here.
>
>  .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
>  1 file changed, 70 insertions(+), 38 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
> index a20d875086d4..ceff97a5ddf7 100644
> --- a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
> +++ b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
> @@ -22,51 +22,59 @@ properties:
>                - renesas,r9a09g056-i3c # RZ/V2N
>                - renesas,r9a09g057-i3c # RZ/V2H(P)
>            - const: renesas,r9a09g047-i3c
> +      - items:
> +          - enum:
> +              - renesas,r8a78000-i3c # R-Car X5H
> +          - const: renesas,rcar-gen5-i3c

not sure why need this fallback? if new soc coming, should fallback to
renesas,r8a78000-i3c

Frank
>
>    reg:
>      maxItems: 1
>
>    interrupts:
> -    items:
> -      - description: Non-recoverable internal error interrupt
> -      - description: Normal transfer error interrupt
> -      - description: Normal transfer abort interrupt
> -      - description: Normal response status buffer full interrupt
> -      - description: Normal command buffer empty interrupt
> -      - description: Normal IBI status buffer full interrupt
> -      - description: Normal Rx data buffer full interrupt
> -      - description: Normal Tx data buffer empty interrupt
> -      - description: Normal receive status buffer full interrupt
> -      - description: START condition detection interrupt
> -      - description: STOP condition detection interrupt
> -      - description: Transmit end interrupt
> -      - description: NACK detection interrupt
> -      - description: Arbitration lost interrupt
> -      - description: Timeout detection interrupt
> -      - description: Wake-up condition detection interrupt
> -      - description: HDR Exit Pattern detection interrupt
> -    minItems: 16
> +    oneOf:
> +      - items:
> +          - description: Non-recoverable internal error interrupt
> +          - description: Normal transfer error interrupt
> +          - description: Normal transfer abort interrupt
> +          - description: Normal response status buffer full interrupt
> +          - description: Normal command buffer empty interrupt
> +          - description: Normal IBI status buffer full interrupt
> +          - description: Normal Rx data buffer full interrupt
> +          - description: Normal Tx data buffer empty interrupt
> +          - description: Normal receive status buffer full interrupt
> +          - description: START condition detection interrupt
> +          - description: STOP condition detection interrupt
> +          - description: Transmit end interrupt
> +          - description: NACK detection interrupt
> +          - description: Arbitration lost interrupt
> +          - description: Timeout detection interrupt
> +          - description: Wake-up condition detection interrupt
> +          - description: HDR Exit Pattern detection interrupt
> +      - items:
> +          - description: Main interrupt
>
>    interrupt-names:
> -    items:
> -      - const: ierr
> -      - const: terr
> -      - const: abort
> -      - const: resp
> -      - const: cmd
> -      - const: ibi
> -      - const: rx
> -      - const: tx
> -      - const: rcv
> -      - const: st
> -      - const: sp
> -      - const: tend
> -      - const: nack
> -      - const: al
> -      - const: tmo
> -      - const: wu
> -      - const: exit
> -    minItems: 16
> +    oneOf:
> +      - items:
> +          - const: ierr
> +          - const: terr
> +          - const: abort
> +          - const: resp
> +          - const: cmd
> +          - const: ibi
> +          - const: rx
> +          - const: tx
> +          - const: rcv
> +          - const: st
> +          - const: sp
> +          - const: tend
> +          - const: nack
> +          - const: al
> +          - const: tmo
> +          - const: wu
> +          - const: exit
> +      - items:
> +          - const: main
>
>    clocks:
>      items:
> @@ -89,11 +97,13 @@ properties:
>      items:
>        - description: Reset signal
>        - description: APB interface reset signal/SCAN reset signal
> +    minItems: 1
>
>    reset-names:
>      items:
>        - const: presetn
>        - const: tresetn
> +    minItems: 1
>
>  required:
>    - compatible
> @@ -137,10 +147,32 @@ allOf:
>          clock-names:
>            minItems: 3
>          interrupts:
> +          minItems: 16
>            maxItems: 16
>          interrupt-names:
> +          minItems: 16
>            maxItems: 16
>
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,rcar-gen5-i3c
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 2
> +        clock-names:
> +          maxItems: 2
> +        resets:
> +          maxItems: 1
> +        reset-names:
> +          maxItems: 1
> +        interrupts:
> +          maxItems: 1
> +        interrupt-names:
> +          maxItems: 1
> +
>  unevaluatedProperties: false
>
>  examples:
> --
> 2.53.0
>
