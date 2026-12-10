Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894676;
	b=MT0fQ6Cu2IeL0TI/rMQGE57CvWIQ6K/Z+/rpz2N3/V6lbrX8masYrpXYkggJ2xaA8CtD
	 WxfmuaWCm2H+tHGxGHSchobaZd0bY/1I9AvLlhefZ7PmI5YActqfTgRJPhPmQDXrzqFTo
	 C0isJvQKt21y5cxC8ins+RTQdYEtTBgDpSb5W9qFShpxMuH7t0yP5Rp7pkJg/Aw78V8+b
	 fVa7ibfU10hS7vpbF9OI2nUu/nOVRCNTIok6E+DdvYDwjqYXYOcG1HAD6V+eXxnOjKnXD
	 xVFVFZjWulk3sZ3zT5FS+P8Xu3J+V9DAG8FlMYccwvj00T62L7lnuj0RYHQJ6ULiXDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894676;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Y77InWxpHxGXg9Bd/U9jXOB+Zy+E/LEPF9W/h5Ehxp0=;
	b=1zVmdpenpN13BBxzpfRxAWHN41Sru5oRr3xrEoqWMy68aBVlxne17eqa9OUyzwlMMNrc
	 Tfw3htUd7FSJKsvfA1UgNHN14HMp4/eD76gIhoAEr+VBtOUuHJl0j5txqMoT8EKa2zX7J
	 Q6Bvo874kipS44I0jntnKtRumMsszF4yz+4RW6kRusVSKeK2g+CE7xIxIb98FSOdS08oU
	 FHffVZbgQmoid+9c3lEgKhWl+lKchiR4ZBitcOcQGW2qbC1rHwUGId3suQrYV5KmLEhfU
	 29b/PMjKJjUhEN4Fbz7u++zjRYeLxOhFEnMt6nQ13hvdXn9dp+lG6ZSBHZ0EYrD3SgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=M6yTd3Kd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.22
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010022.outbound.protection.outlook.com [52.101.228.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E806A606A31A;
	Thu, 10 Dec 2026 09:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E806A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=M6yTd3Kd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OehJ2TLPUCeYGiIKH5mctlOO6R6RM/HfYjJpur8Pfqtmpmlld9vAkdquNY3SKQ4ZxKxmfEYdXUXtKN1dKgDoNnu58SVt7j+49sJQn4dlZr84yaQ1Xecpu/Mah1oqUWA9CgIlvbuCvp75ygA5AZVYTcio0fsNbRrHGUB5bZ+CWpxqIgmrhDBLxLbBywy6PWDzhFpCXaJxrMSveWz4UGw/ZMZi4am7AvxObFCNE9iEodKopkqDOoO8um7FVZN5z7NwdllUNiV8Y3GxKtGYw/TAW8a0ytO5xICv+2l55m13CtYNMWNUwghArWTNVYJh+5oqqeToMKSddgQ38NJTOUKYSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y77InWxpHxGXg9Bd/U9jXOB+Zy+E/LEPF9W/h5Ehxp0=;
 b=sD0CCfSpVe4GbT5rhJJZj+BtRq9lXKY1uAkjvdbOV62eI1cao6Lyjzioaar+Ek/smA7ZV0QRy/nRHFJPNgzWpdoQ90WPymzwLNcWEAUyO7L0Bxliu5PIw61jt24ZRUCISWzhpI91ANjiWa7mr2LlsEo3PCSgKe0ST4MaNccMb2HG4F9EYE3/ggsNA8OsEBWYrPh+NrCAmOP49K7pi0U+n1SSPmZ8x7VwxHHajVHh4n8sCuZTWRj7dghjs2qIyrJfPojHlTeKHS3+ebo0rFacsdHpU/NPu+oNsnunVOPrGxf77s/0NmKAc9PE15Ci8Mfc/3AEKQuiHOz68WBNTyp95g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y77InWxpHxGXg9Bd/U9jXOB+Zy+E/LEPF9W/h5Ehxp0=;
 b=M6yTd3KdqR0Rm8ATBJs/Xc1EyQlic1jgLxFXT8hFNdWtiipm2ezhUQgPAZeE/KC7KfyomMBxwr+nt2KL4Uvn24W1gpUXORHXDcXnt78spQLOsKogA64VugRm+VTLJEEqrrSx2R20qu2AvGRbpyDtDda4DTbqnq0MOujIUuDSlAM=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS3PR01MB9962.jpnprd01.prod.outlook.com (2603:1096:604:1e1::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:24:32 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 09:24:31 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Clement Leger <clement.leger@linux.dev>, "khendry@reliablecontrols.com"
	<khendry@reliablecontrols.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>,
	"magnus.damm" <magnus.damm@gmail.com>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: RE: [PATCH net-next v2 2/3] net: pcs: rzn1-miic: Add resets to rzn1
 info structure
Thread-Topic: [PATCH net-next v2 2/3] net: pcs: rzn1-miic: Add resets to rzn1
 info structure
Thread-Index: AQHdiIZzkeJOIOnXz0yMBpdvX3dwxrdV/uqQ
Date: Thu, 10 Dec 2026 09:24:30 +0000
Message-ID:
 <TYYPR01MB660304A5500E48BB3B232A3586542@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References:
 <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
 <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
 <2fcb37af-732f-4480-9409-5c1a2c9990bc@linux.dev>
In-Reply-To: <2fcb37af-732f-4480-9409-5c1a2c9990bc@linux.dev>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS3PR01MB9962:EE_
x-ms-office365-filtering-correlation-id: 71327749-d203-4d76-c37c-08df569f6560
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|6133799003|261021123027099003|261021121427099003|261009223027099003|22082099003|18002099003|921020|56012099006|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 8gcZ+KENPjr4Dk8XH1qHw0moqZEwvCRLZpV6CE+HDXFgpkfZ0wnmEpmA1/BX4dF55aYu6/EFA4GE4tlHj2V+s8DDnp4LRZLfTacgO6r3VkcSXMu+UrOpbSc8COj7zWUSe+st3854vM4V8ZutaDKV171EjPsro0gGcvSpuaGcAOTdP0NstLrBSIuTZVbdXWlNeZLdx9xuyEMvL3/Xj3OZtSh1NbqDWJX11g5JURrVg0005WdUL3rS2YFc3Jm+zOfdTldT4/j73wVWaiHL9ic6LcC+bDsDzxaHOhIbNnzJLlh6bsRlW3u6njL3toqoWHjjWb8X8mKIlO09axBUZCbHjyaVHjcE2bmIBtxqk2VShT8F6/gRkFiBo7d6lTx49GB5odpcrwE+knujmZCYpcsvOsAMXObycjn8RaxmkZ8gh/0VgVqRwUQoerfUp0DFi58uQzuD1emta2EBTOrmBcNbu+7r4PgcZcUwsAP8ssusaSjIPDUAhOFFQE/+c64rqOB1hs+6/y6CWJxuV3lUmZ8C/7wcL/NaZl1qmasIvZXO68NYu6aENjJQg0I3JRm6oIKbUND6SGHySuy7jQHrUOL1tTVsj5UzZBpkcqfrPw1uR04eN/+LrQ43s8EWNBHJopNImX36qxhAMiyvnFxXptvH+cqOJSzclbaA3xL1a9uzYG45QImDUp70RRGcjDYdSd0WqvOvquOyApv/szgGG05fP5ID6Yl7EykOYdxeItsGPK2Z8myNvyM+TzTB4OEX98s+
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(261021123027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(921020)(56012099006)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eU9MNUpsZzNDeUFhWFd4TzRBRmdCVGxCVnc3TU1SZFJIcHA0Qis0VEJLajBo?=
 =?utf-8?B?ZHRuSHk5RzFDcmh5b0pWZ0MvblZTd2hLT0h2VlkyME14SXVuNzQ1TnVLVStL?=
 =?utf-8?B?S1pUU0RNUllYRUtZNFNtVCt4Q2FINVpoVDVtblVZWWZBZUFPeE1UUGozcmc1?=
 =?utf-8?B?cjhua0tBSDlET04rQUdRYXdRVGFGZUx4WkJ3YU9ZdTI3V3VVNHI2a3FHeWwy?=
 =?utf-8?B?aDFwbDhmb2Z0U2dURjRvNkZQT0lGWE56ZlpDbUVSdTc3M0N5VVJvc0s3NHlE?=
 =?utf-8?B?ZU9WQlptU3gvcGNIODdReUx4b3FHbFJjOUkzM2hIRzhrc3o3MmRPeVAvRTRq?=
 =?utf-8?B?cGV5SDFNVFNxa1VmQWtoL3VBZnJpS3BjL244azZEeVVBWmlObTdabnB3R2Ro?=
 =?utf-8?B?Y3NXcld1cTVrUTZKVWltQlNva3hHTlFwYm9lYnhKbDhoSjVkL0RVT0tCRWFw?=
 =?utf-8?B?MGloSFBHZTdycGpkYkxMejZOMEtNU2poMDJPdVhxSkZRRHFEbmIzanhVb3RG?=
 =?utf-8?B?RHBpMzgzRVVJeFRZOE5yUCtvZ21DMG9LenA3MDJMb2I2ekxqMTFFY0xzMTJj?=
 =?utf-8?B?K1hyc1JDdFZIRXoxd3JGeGNmZElTTG9qUTRyL1pReGJEc0JaVGRNblEybm4x?=
 =?utf-8?B?eGsyOTB2TW1LVW5sZlgrcm80V2tYMWFsYkdVb2NacE1CL3AyYVd2bTBwZ2lN?=
 =?utf-8?B?V2JONFI2YUd6OE9nRlRicHdJOHBTZjFBTUk0cGhRNmRYWml5TllUbmVxblpR?=
 =?utf-8?B?SlBYOG01QTF4R0pDd2pEcjQzVGxIQitGNEZtcHd0a0NvQm1ubjA3eVpSajlQ?=
 =?utf-8?B?U3QrYXhnOEtJNVc0SnRyYXBxVWd4U2szNVN1blc4dCt2VXQxbTdtR21kSHNr?=
 =?utf-8?B?UFlicEJCb0VYTVFVcU5aR1JRdjdlMWltcjNVRWFTZFpONzdTSjZOZDlDdm5p?=
 =?utf-8?B?Y3lVOXlXNmNaWXp2Y2tTVWpzVnVGcVdGeC9CZWV4NCtZOTFoTkxnUng2TVgz?=
 =?utf-8?B?dm51M3JwN3lwMkFoWG1EUFBDWTBDYWxCNGpHY0ZtUTZrYTFjbjlib2VrNS9G?=
 =?utf-8?B?WEJvemlrZGRSby9tOTBTdlF0cVJNQkJ5anVvMFk0VHNXblV5RFNqbmxTeWJN?=
 =?utf-8?B?VXc5Zm0rc1U0QWRJQzREazM0bTJjV3ovdnNqRUF5WUtvVmdsakE2Zk5hYVdj?=
 =?utf-8?B?RmdlN2ZSVytTSjdOeUpqVnJMeVlTZUh3U0RhdGdlcXo1cmdWTmV1dU5xNFBB?=
 =?utf-8?B?cy8wMmJKcHU0bENDODM0dXlYV2ZhN3VvajRIR1FPcGU5cHlLY0J3R1R1dVYy?=
 =?utf-8?B?NUtCeGx0M1dKTXo2TXhmOHhUWFBlQUZNNkxxaDh6R2s2OFI5N3VQNTQ4d0FM?=
 =?utf-8?B?RndheXBuN3pGQnBGVm9pV2lxZGNwbEt0YXN4YlFHSnBRYllMRUdENEplRWNZ?=
 =?utf-8?B?Y2RTUGYwYythbEhQY0JIOCtqKzczTmo5V2lKSEpZZEpya0ZYeFRJWEZxSHBj?=
 =?utf-8?B?VWt1ZXBhNUpNS0VmenU3NUU1Tk5ZSE1tYzk5TVMwbldPK1V1QjE1c2tZNERZ?=
 =?utf-8?B?dWZ6bzBFU2lHbXNOb2xqS3lQcitvRlZ5TVNxeE9tKzdhTWdScllwemFBdGd2?=
 =?utf-8?B?V1hhNDE1WDh2UE82ek9YNTQrZlZSeDZHMkxYam9JNVVqNzdiOHcvMEExZ0hO?=
 =?utf-8?B?TzNnVlEvaEVES0ttM2ZvOFJjNjFBU1ZRRTJaWk9hRlZBZE9ndWJiT0pTOTNr?=
 =?utf-8?B?MVRtalQ4Y1Z6aUtCTytNdjcxa1Q2TUJQeXQvQ1hEK2lmYXRzWVFZeEFKY2cv?=
 =?utf-8?B?czB4YlhDUGlyWU8rU1pXRDJVekNVNjE5Y3VZNHI3eG5QcFJvNjdBb2JBV0J0?=
 =?utf-8?B?MlNpZkJqM3pVV3MxOGdWMXR4amFzcWlMY1hoNGRMVUw2c1VYZUpvZzdWUkF2?=
 =?utf-8?B?WFJrUHpqaXBpL2dBOWhNNURVTVRBRmRsR0NtbXRGOG5oN0JxMmJwemUzcUc5?=
 =?utf-8?B?aUpMYU50TnhLWEcxNm9pZURyaGVObzdVbGJYUm5WazUyUDdHODFIcGRjRDBi?=
 =?utf-8?B?WGtWVzAxcEtnbEN0eER6eW1TN3ZpblFwNGtSZ1J5VWVWQ2RYZkROOXkxZmJ3?=
 =?utf-8?B?RkY1bHRaTUNxRW52U2NoTHMzR2o0NGE2SjZXNS9OaDNPUWRieTJZZ2Qza2da?=
 =?utf-8?B?V0NCSmpldDI0UGd6alRZVmt1OENtNWZXQ0lMcXFEUmFvcHovdXNpUjNJb1JD?=
 =?utf-8?B?QWhrYmMzWHN3TExZL3lrUTJmWFpjUFloaTVXM2s1cnJ6RUVUTkNvcXBpWWR6?=
 =?utf-8?B?QXhIQUY4TkN6aFJKSG5LSGVnb2c2NmxReHc5eUJHN0JOWjNUazVFZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71327749-d203-4d76-c37c-08df569f6560
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:24:30.9376
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rSkkV16V3Q3Yyl5cMhUaJXcQkMNTDTpUvmCROvcusWVJL3ZbUfGqwSoXFqbMI+14mtcP+Uxsz7sIQuChb0iEVrzDDzYJpleQRIDrDp8U4wg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9962

SGkgYWxsLA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IENsZW1lbnQg
TGVnZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2Pg0KPiBTZW50OiAxMCBEZWNlbWJlciAyMDI2
IDA5OjExDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggbmV0LW5leHQgdjIgMi8zXSBuZXQ6IHBjczog
cnpuMS1taWljOiBBZGQgcmVzZXRzIHRvIHJ6bjEgaW5mbyBzdHJ1Y3R1cmUNCj4gDQo+IA0KPiAN
Cj4gT24gMTIvOS8yNiAxODo1MCwgS3lsZSBIZW5kcnkgdmlhIEI0IFJlbGF5IHdyb3RlOg0KPiA+
IEZyb206IEt5bGUgSGVuZHJ5IDxraGVuZHJ5QHJlbGlhYmxlY29udHJvbHMuY29tPg0KPiA+DQo+
ID4gVXBkYXRlIHRoZSByem4xIGluZm8gc3RydWN0dXJlIHRvIGluY2x1ZGUgdGhlIHJlc2V0cyB0
aGUgZHJpdmVyIG5lZWRzDQo+ID4gdG8gZGVhc3NlcnQuIEFsbG93IG1paWNfcmVzZXRfY29udHJv
bF9pbml0KCkgdG8gc3VjY2VlZCBvbiByei9uMSBpZg0KPiA+IHRoZXJlIGFyZSBubyByZXNldHMg
aW4gdGhlIGR0Yi4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEt5bGUgSGVuZHJ5IDxraGVuZHJ5
QHJlbGlhYmxlY29udHJvbHMuY29tPg0KPiA+IC0tLQ0KPiA+ICAgZHJpdmVycy9uZXQvcGNzL3Bj
cy1yem4xLW1paWMuYyB8IDIwICsrKysrKysrKysrKysrKysrLS0tDQo+ID4gICAxIGZpbGUgY2hh
bmdlZCwgMTcgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gPg0KPiA+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL25ldC9wY3MvcGNzLXJ6bjEtbWlpYy5jDQo+ID4gYi9kcml2ZXJzL25ldC9w
Y3MvcGNzLXJ6bjEtbWlpYy5jIGluZGV4IDY4MmE3M2NmNWE4Ny4uYWY5YzZmMmE0OGQ4DQo+ID4g
MTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9uZXQvcGNzL3Bjcy1yem4xLW1paWMuYw0KPiA+ICsr
KyBiL2RyaXZlcnMvbmV0L3Bjcy9wY3MtcnpuMS1taWljLmMNCj4gPiBAQCAtMTI4LDYgKzEyOCwx
MSBAQCBzdGF0aWMgY29uc3QgY2hhciAqIGNvbnN0IGluZGV4X3RvX3N0cmluZ1tdID0gew0KPiA+
ICAgCSJDT05WNSIsDQo+ID4gICB9Ow0KPiA+DQo+ID4gK3N0YXRpYyBjb25zdCBjaGFyICogY29u
c3QgcnpuMV9yZXNldF9pZHNbXSA9IHsNCj4gPiArCSJ0c3JzdCIsDQo+ID4gKwkiY3JzdCIsDQo+
ID4gK307DQo+ID4gKw0KDQpJZiBpdCBpcyBvbmx5IDIgcmVzZXRzIGNhbid0IHdlIHVzZSBleGlz
dGluZyByZXNldGlkJ3Mgcnp0MmhfcmVzZXRfaWRzDQp0byBtaW5pbWlzZSBiaW5kaW5nIGNoYW5n
ZSBhbmQgZHJpdmVyIG1lbW9yeT8NCg0KQ2hlZXJzLA0KQmlqdQ0KDQoNCg0K
