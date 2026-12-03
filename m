Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315265;
	b=31h8GwYOL76VEP+3CBuiiw/Mx7Ab7RxRsHvJIlLdS+7BjyfuORHcdPjx/A8lc8GPyu3i
	 nBRNk24I2OsVbn3hxM8C2nbtqnzIlHpjg1W96NXi78gNqsOzOKt6ACr9cPve9jttwUtgg
	 M1RhrPKXw+N9OTBAwOLIdS6GF5MwI40mT+jMPUNq0vMw0cwGFGX4LjjpFGzzByOLm8Bwk
	 0J3A4VOApdBiWFjcXX8yXNgfPt++sxtgxyeNwEjpUxVwb7hBH41JzVyAcGoNPdtBnQcMe
	 AbLUWDZeRG0nQFNVIo5HfK97zZiEvlLZCSm80Zk6jr7hKIeWh+bn8IsuOtpzw8h/FiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315265;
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
	bh=keBBjUAFgBQEQZNwOMSuwHGMkZ02WHCsZtqZE/nInRo=;
	b=Fca6BEdkgiJ+pTo6k1cj0saiHH4NZmvmkOJ8l0hWReAnvMyQQ6XafiYyE0g+1EuRZCJT
	 wSez1Df5L0hmhIgzTu+42oZ65DUBHDe5kB5DVwU8PAhdBcuGc0mSJt/TD35I7QL20iifn
	 trFUFt9NQOF1UvWM1FgJaGCkshHytEn8OPw0vptIM84NWzEy+xThJn1a3fQIO6Gzd/6uP
	 OQQjzqyQj8g/tXS5WdTy48zq1lqGvwmvXmP0RCBTl0P7o23J5pZ/DiCjwnu9vmgrKLFVm
	 E5vxAKaBIvX9azBQ05kivtRv2vKT3Dje0/a8YvmmplLbvwxd51wcuj5yAHbo4/Ipchw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hb30hrhh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013026.outbound.protection.outlook.com [40.107.162.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637B6606A322;
	Thu,  3 Dec 2026 16:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hb30hrhh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N9E6b5QsyIJS4Yn98CHNVTSqjWvZLBaOiHmBJQo8cvcDC0xyecfyLP9M5k/5BeZbM0TYBX1j/kuNaMyQnNnPdhCUL7nfsXpTat6XiwwW/9+4j815X1YIK0UWWmjnQhjY38nyJFZuM1VmnBRvVHdeMPBdorxI01Ko3/2mZCya98HkwNMTx5F9i0ybZai6urYe+nhgzCiAkmKx4V16Rw/xpgxvKOyKaq30INGFoOboQ95Gwg8ScrKdFQBAIlegooXhs46Ym8uSxsldXEBHVFiWZPzvc2uQPqhYvM5aesB0DKGcFDkYbCZ9xyEn2CBJkUjHgT9sdLotY+iUjeupwb02DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=keBBjUAFgBQEQZNwOMSuwHGMkZ02WHCsZtqZE/nInRo=;
 b=ddEookjCGcFtNd575wAw0Vvlyh44+gUPZHzmf5r4wcD5C7PVfO9aBDLtonriFJms/8oif03QOoyUcfy5IGj4SEmeZuhUoWb13tyxzXUIP7VsL6HP2KuulafSfZGnzd7ZbDqp5SSgmDSBGwan8csiSRFcyw2ymbw259Vj3mk3+E6FCvyh1+BoiJ/4rwYgjJY1dZcBpgEtDOVCAnxo+tHFIJ1Z8cwOKZu6jrbkjMp9EREjS3xSjvu8iNUdDkPVAQdyri8vULa7t/3WmzZ6KkWlco8ccdS4UVR3elu0Bh/TQjKZjah1aE6g5mMHVnFl1XcoWj30JsnalcZ7c4sQY10IVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=keBBjUAFgBQEQZNwOMSuwHGMkZ02WHCsZtqZE/nInRo=;
 b=Hb30hrhhipc3FGK6TOGTMvLVmlafxCwcw9jf2O9LzXdXjSixO4WuvQEkl+ijnnofL73VilAIhYWq9FI8RrVtbyWJq3xDGN3r/cPSndvsbvQouvLYwC3RyPQqyYyzg9LRiHnImyMfMOBD+YeYfjr6OVhO8ppou2oia+NWVKWpohhLEeg+isNpD3gr+KwmXIOmg+wLj13EDsCN/b+SDufYmJGcY2IGpmvC1lXX4n39+v4eCAaePD46XMPSJS9p75CVt7F2G95o9/Rmi04w7eybqyicMzt4j+0bEW4wtyrG5FKK+iemH3MFYu72lq4Pjt6CnJhjzIz0z+xZpUHl6hIXgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MRWPR04MB11495.eurprd04.prod.outlook.com (2603:10a6:501:78::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 16:27:42 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:27:42 +0000
Date: Thu, 3 Dec 2026 10:27:33 -0600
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
Message-ID: <axGYdSzW5KrH_OUF@SMW015318>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
 <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>
 <axFc6yjgw9IR9ehe@shikoro>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axFc6yjgw9IR9ehe@shikoro>
X-ClientProxiedBy: CPBP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MRWPR04MB11495:EE_
X-MS-Office365-Filtering-Correlation-Id: dd0701ca-06ce-42ba-2f59-08df515a5a85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|366016|23010399003|4143699003|22082099003|18002099003|10067099003|11063799006|56012099006|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	vyzQbB8tfdsOhCA4HBciL0ql5LDlVGDpzsf64bjXN38b+1I9VVvEAuHRCj5Pkk3VKxzCPEV+VBNzlEk4oXUeE6oR1pYdgAH1dixB6aJO6Z2ln6jmzjWRW1OB7e7Me17UFXKJUBbtJnbeeV9WY5u35c85iroN9w2l5XGAny1eVw7q0smFu4tRpBkJfHhvdloThZzaRUj7T/Jn4lbnbtUBp1RbInUufc/9RIH0Y16WsDJRrh3bn2gFk8cnRzc5gYsiy5iGWCiwAEy38LXECvscXM30S17/rHb/QK9muowJrIBjkBgLH/Vq39orSXi9FPajLJNUbcD3gcXCWq+NBbqCV4UXcQXtSBIlXGuoWkWzCBMjAw5mcmbSjzCHYWWBS59j+AOfXXpVfmAVvedssVdjeQtKXYAqogNDdJ7sUkP2NRO9iRbcI8De5a0tcUo36t3E95qjKdvkahHkMMq4a3enfNk98ehtIIXULT27b4qlOonBPqf+uXNMdgmG8NyD5Ks2ayD5H6YnG/kQAo1MCgr5oR6KXuWDHVPChIsvrUOGLY7xQpF0W/66vBLPwLaZnPWEc3+zQNOCJIGb/sDxeSdplyYTWUGpNM/0EZLtG2tt3OdsIFblcBQRpgRif8bb4qa8lzdg7izH4S+/qf72wuB2Krddj33I9wLSPaZewwUnnbs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(366016)(23010399003)(4143699003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mwzwDCiyPmZsTaqXAORALEm9dwXIldAPpH4zUkPMt8sKYAXjCwgmIaBUhw5A?=
 =?us-ascii?Q?rilLACoTxWoII7lL20c40MRGJwKlEfQkIFUPMrz8xSSCfqyQXS/eHDEJsm/I?=
 =?us-ascii?Q?Xjs1ijvljq/uQZRwKuurkk0LjZffx7I498x1kEKYUWN3zL9zcH8khTH8vPqY?=
 =?us-ascii?Q?ro/GtksX9f/msTnLHLSXzUV3i47NomtpdzjCIzLfpPbiA/ChHoPaRRy+t62n?=
 =?us-ascii?Q?FSz53sIuoI9lBfEzBb0WbFLN2lcikOfMpHxz4lqs3QORUXfrHtTRNnCJQKbL?=
 =?us-ascii?Q?94cPkv4u6QTzNa1OqiknmsXt++WI+vav2OeUvv1+GtokQWL6Z/sHkuLUVz6/?=
 =?us-ascii?Q?MHtU5BwoWiJ4cqdA11+3XoY4NFolkk4qE+N2Y71kwdK0ykj1PcioAVSIQq2N?=
 =?us-ascii?Q?J1tacEwOU9jw3x8OEv2BSymZkVMhhUl12nckYGUY3hImtRVATwhvDh/R29kc?=
 =?us-ascii?Q?OB2OxflGsRL7fK6RsmI1L9UKKmWmdU8sZ841Q9liNDgk5uGwCCNQK85qFDLO?=
 =?us-ascii?Q?m5wodjsSH5L2iM+5hS9Ukn3QFMEohX5ntQnXwiyODzai6Ru3SwmToPu1/aMi?=
 =?us-ascii?Q?dOrh8+3CUtEVl/TXXJVL6+sCfoYxkdiJQ7Z2Ich0lngkoulwOWv5Pjzau3Zj?=
 =?us-ascii?Q?ESvbhJiKoX8jiVBpUPa6UrGcOnDJXY4ZtPQlPOOjIjziZ9yUBpNkyo7/d9hO?=
 =?us-ascii?Q?3haOdASA0xkEAaCjfDZFhGK8WvT31ZlBIEVIfDUuzlzknsXlb1OuVRfsyU0g?=
 =?us-ascii?Q?fgbAX5KR1CemDoijhbmofoBdJLg4Ne0EcDt9S2p0x7XaYKwIONLXSA5+w/BA?=
 =?us-ascii?Q?UqMaqcggr87Ww096mmeF0ljciofY0qn0Grj2JbBU2gprwVdn15SiySnZba8+?=
 =?us-ascii?Q?Go4DPFysSP9g4eIdT0vQy+ujvtKyzJ9MCSMsPfHFKmPF8+3qIVR4A8r4Fb4v?=
 =?us-ascii?Q?eup7ZE+ZpZt8cpDdDJpNw86OHJAt0dLx8mE14GQ8OTyBZId+SFoZXhqqAG+6?=
 =?us-ascii?Q?yjCvYzaKAR5AtnLc/N19Uu/hHA48GAUSBfxxRqcaKYjdKbQVIO2oCT8bFvLF?=
 =?us-ascii?Q?IDANkB/ZZVrm8/uX7FUEfWd82TtfY162TkbOShG/Occ+nL5eQF7VqGTqmcaZ?=
 =?us-ascii?Q?0XFmjRDIC+UzMgjB3rm4GhUyPqhHTV2icnyUnPl69TukKNZGg7idFSH2SGxU?=
 =?us-ascii?Q?5T2cDejZDhG0axBxkGAyjsF01g970gC8Tg+e/gG6DZbdP4eak8K2PpbBKFUb?=
 =?us-ascii?Q?rTFtjqPmp9IzcAPdwenmr9tpa3uP90b96wB41J7OE0KlSIbXbjfY5cufumsb?=
 =?us-ascii?Q?0rVWMWYLk1TLKqIvkuIxcG8qLLdpTPjLZDylSgBotiZymD8CiVCgJ9GqI1Gc?=
 =?us-ascii?Q?3fF8xP//UGn6c/OkXsW6Ti3JdmzABHdiiFt8REVDLjEC1gQK/ZjwWtQ/mghj?=
 =?us-ascii?Q?ZnoRS9KMoRXwYLC+yO7KY+z4YTPE1FSUuB7xeCrJT/dMobN4XJLOShLCrAWX?=
 =?us-ascii?Q?/UrJKZK69dfjySRwo8HAJQh9cpWzPSdMqM7k3d8KxRQqWNVDAdyzhCLobspO?=
 =?us-ascii?Q?IKNWM4zsQiSx9mtnZoAfGrnhVOuDcI97kciX/p/DuzIjZXKTWrsEd03KNoxt?=
 =?us-ascii?Q?O2+1keaNabo/dLmyeHBiRim1wgZXOoPdun0uzbS7BMfxEPuPhj61G8RXwnjl?=
 =?us-ascii?Q?68Wfe5WmeEOLbsNFPnsk1KLqLJyBqDw0alqvIP75nNS+fbF1sYY1W94dTK2I?=
 =?us-ascii?Q?tjU5IEskrrAoezXP7s+zxrUyzHCz7OxhKOmAs58PfsnK//ZfEFNB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd0701ca-06ce-42ba-2f59-08df515a5a85
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:27:41.9783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wHm5UYIcKLn2VbXZRl/QpbPRVkOhZgSnkAQgK+2jlT+nP70g2aN9ZYSJV3Jm2NGI+v5Pm4sr7I5nK0xSAw0NE0+gZgkYzhMONa5ycBbui5sp56lqBh1wvl0C2SHbxQp3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB11495

On Thu, Dec 03, 2026 at 01:13:31PM +0100, Wolfram Sang wrote:
>
> > > +      - items:
> > > +          - enum:
> > > +              - renesas,r8a78000-i3c # R-Car X5H
> > > +          - const: renesas,rcar-gen5-i3c
> >
> > not sure why need this fallback? if new soc coming, should fallback to
> > renesas,r8a78000-i3c
>
> We tried this ages ago and concluded that family-compatibles match our
> chips best. See, e.g.:
>
> Documentation/devicetree/bindings/i2c/renesas,rcar-i2c.yaml
> Documentation/devicetree/bindings/mmc/renesas,sdhi.yaml
> Documentation/devicetree/bindings/spi/renesas,sh-msiof.yaml

Okay, most likely dt team doesn't like such generic name even though it
exist in tree. We were already rejected many times.

Anyway, I am fine if device tree maintainers think it is okay.

Frank

>
> I could list many more...
>
