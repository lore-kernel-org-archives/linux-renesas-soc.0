Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797872463;
	b=i12C1PIzbJ2iQbRbuMUPZJOy8SkQnl3uFf2V8mUhUJvWBuD069WpwKztS4nem+IxXm6N
	 1/zz1Cw7N9k4jAg0Gg1uAfBCWzdCDmYIrZCwOrRF33nsDbLKkygeHh4LxaN5nICvAo+Tl
	 Hz4vScc6JIh62D/tX+tya+c8pLu1ghy62qpO8bireS+Dl1S0+Xm/q6/1KTvpCa8vNLmK9
	 +WtoN05Arg6bwafL73jzeafu80pYxmkJU+uw/lizioQaQIrnm9Qu6QXov//kgs8fXdaXk
	 gvIjh2I0Zi1wgUyaqo9WUcDVj0bWNQ5mJOrPWNoX8TroUuQUEDNGDHuN98zPF7hL8Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872463;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=GurOzHP5KdK34R8nLLBsuydKTmNTjlIqTo5z7YzVH+4=;
	b=I72gZLSNuNreeXRsclXdexF607cDT0hcGMlXkTkvfxw1gkowIrdoOhOUIrPsU8BF7D9i
	 LklFQ+G5+TG/Xbb6WOMiIu4PSaynl0g5SJsIL78yboXQre1opauTwMgsyThfnvqhXIS5f
	 wy+qayR63H1G3VSIMGlNE0nvJxWf3rP2hMurx93tUIO5i92xLkmbzwu11WLTQu9iH3nz5
	 DaV/7sQMiHp+b5c4XfDNpzPrV8++zrEFo/a9ruSPzVenhF5+KSkh6GmdGu7bbxPnKITQB
	 fauxe0kAZFRRvz5EU1fBtLAmn4mnMzYNrIlTGZPNX9kzhnZrgkeDM5MG5r7iExwg4eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ONeLSdgp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010039.outbound.protection.outlook.com [52.101.228.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD97606A339
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 17:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD97606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ONeLSdgp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pPLoEJNvkEAd3yaEB9Fun6RRKSWFSW1gDxVigiTk0OaBYwvfkv+W2pe/UT3gDiQK2KndVWadPVnjwVHwif6ewn6Pq2Z8ZuILV70xjBpBjwFQSNWQWBUDVVwKW5KpxpMxsjBfKUzKlmqiduIwArQokp9uT3f/LIdtPK1QnP/Hg54OuyZd3EuFPvb3psq44cbd2MQH0Y+nzl/zQuczDE5kM1Xz6Vl74Ko8K1a7bg36Bt05JPqrgpW5XIBXkPodSHhyGql7tH1jJ9jpWtMxFu2qsoQxC/D3OPmtxExfUYeI77S/fvC5C+WaDkaVI1nmrgqZR5PGRuJ6aKoKeH9LNK82vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GurOzHP5KdK34R8nLLBsuydKTmNTjlIqTo5z7YzVH+4=;
 b=bAwfolXztEdYaBAkGy9KkjIS7eqjw9tNkrIqXUhGBFmSWv6CJOctJo97xAtgZ5N6I7uZRKWCzcwHBkZOaz4I6+gCNTALGN4lTT4n1XEBAuTRKNkLDTjIau7TCRBrYvnHSAcXmeBjXJfrn0ZPuz733KAHk5wsSHbtVEBeXUZJ1M1/5tQNg4/UzB31gwdkNzrpvNRvAZWZiefmUhPoh6bbQR2u71CX0YpxvBpBfi+WFMzXQfaYuKTvxA4OdbEExc3NhnvKEqYY6Nng884wR3MTJfIYuNwdnvrLVSisLLHMkiidJEnqXwPN/c8Xbh6zRiU2Sl/CZqDYgNu9mVtuzxAsYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GurOzHP5KdK34R8nLLBsuydKTmNTjlIqTo5z7YzVH+4=;
 b=ONeLSdgpuBpbQC95Bty4Hryqi1oOK57LS3A3OLKxOYoqHKP9J20padWSz5wMkoUXvOhGIG/Np7eshpBuz8hQ31M6VhhXIdo1npQKIns3YhqF9K2b594EwIemiIE7LVpfUsjSzPhbF/UXyk1M8htYinDD2RK/MKZK993+Gxk+KWQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYWPR01MB9789.jpnprd01.prod.outlook.com
 (2603:1096:400:233::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 17:00:59 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:00:59 +0000
Date: Mon, 21 Dec 2026 18:00:44 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, alvin@pqrs.dk,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] reset: rzv2h-usb2phy: drop can_sleep from the regmap
 config
Message-ID: <aylbPCn31oJCYD1x@tom-desktop>
References: <20261221-rzv2h-usb2phy-cantsleep-v1-1-7d6577cc7735@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-rzv2h-usb2phy-cantsleep-v1-1-7d6577cc7735@analog.com>
X-ClientProxiedBy: LO4P123CA0241.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::12) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYWPR01MB9789:EE_
X-MS-Office365-Filtering-Correlation-Id: 953e9924-7200-4307-97d2-08df5f83fc59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261028144727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gy7UGKMl785EELIxaDZItMwtGlkhfQtGXEYy/u8Ha8Ba8fsqFO2cEXDIJspC7bU5yzK8qeIv8zlVwgksFk3IguJqZWnFl4GJHb096JndZatMOW2qBJLCT+rjZpnTJO941aep1Xk8bQBhyMuZx/U50j4YEHNo8YldYRbVjqGZvKw8ERi3ABUTkqbDW7rnL7nVHqCTNVEeznu/laJoSyNPtbgkdEPIGoLYt86WAkQTX125369geDEcC3GaZZ+4gtt7Mqvy9w/qs/vBSmsAPWMXiCn2hp7GRM8fOnXL1WsYdd/wK25sbyrN1WBoCbjb7sUab1YYAGeTLlHz1sn8rYbuxYSTYpGDf1ViH5lt+4YCbi6GMIKkQRvHvT4B/Ej/KFNZxCXunfZMRMmfn7Bt2XjJT40paDbF6wxJDatw6i6oWa82Ho0IE9m3Qovqo16/k5fW2yUVZsvYCjHc4Z6vRvvoFQnVvGzlLkn1nTmYBvIsmOp2QFIUuXqdBcYMeRXxrcEJVTiMvCLK27M2iHOxmhgto1KpoAE7Rz0zqj0p5sSnaRVsXnlDvm+jGXClL4iCdntsllCuUf3WPVNzYAkleb1hUbAZ/JJc/ubEmkuSj3xf7JASE0+AwJfOjuGpouFpqQq7wbjYj3bRk6LPSL4gZxb6O34ZJtU3GDQhEKp5rQpNpHwa5Bdbh0YH3o5zhKLTZDH+lqt3b55Q5fQBGgBmLvEaft/CJbjze2TTwkKwPB9A/C4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QjdDRWN6UnlMVVdKaTNGOGZCSjMyUXBRZU9aaXdxb0lxeWV2OG9OdWFvczZr?=
 =?utf-8?B?WGF3WGRGZFBGeTRlREN0bGJ6cUEwWFhBN1ErYkh4QnNKajlyU1hhaGdtNkt0?=
 =?utf-8?B?eldjQ3F0WERsTFN6ZGdvMk9xT2xnV1VkRS9sRUx0bnVnckJWWXhPc1BlYldR?=
 =?utf-8?B?aExxQXZ0alRWVHhoSTRBaE9kdTN6ckFXdFZrbU1jNEFsZzIyWlJreXlwY3Jh?=
 =?utf-8?B?aDgvMlFHRkhpUTRpOEpNNEJvV0tDMmdmcTJRZ3E0eVpvc3RXaWNHSjdxUTI0?=
 =?utf-8?B?VytzSzdxdDFtUEhYNTUzeDZEOVU5SWFKSmJvYVB0am5HZTduczJRalVFbDNU?=
 =?utf-8?B?UmlQSXNEWGpnNUhRd2JZS2dyWDQ4dUdZd0lGTjY2YWpEa2YxR0RQdUZ6eXA1?=
 =?utf-8?B?cHVSSERJSGhiS0pxcE0wKzN0R29oRjY2dVkrUlZyYU0xWlE1VW5EeitheUI0?=
 =?utf-8?B?U3kxbHBtSEtVaEtVRkpCc1FHNitFUlAwd3JpYyt2TXVqZ0JGRlFxc0NhWGFx?=
 =?utf-8?B?UU52VmZ5SUh4UjhGcWFEVHBBN1dTeWpEanU1cHZleEI2K2dOVnc3czBlVUQ1?=
 =?utf-8?B?b1FzZDBjeEdpQUIxK3I4VWdWMXdpS3BpWkJzUGJXdkVqYjcwK3ZLSkE5c1k0?=
 =?utf-8?B?QXdScW5xTjlldTBCSHozZW4yNHpDdnlhQ0REV2tzUStJSjYvR09Ya3FISHpi?=
 =?utf-8?B?eWtkcVhsQU9uUlh2SStVYUQrcGtlQ2hnZlhYdk4vWlp0V3E1YVZEZ0VwZk1C?=
 =?utf-8?B?Y25Db0RwQVVhd2lpbXBDWmxpbCtoZklpUVZKeXRDWjJPQmxSSXpVWHJkb1RB?=
 =?utf-8?B?WEFNUTgrOVNDT2p1bEV5dkRDclJRM3RVaFNaWUl6MzZhQjJEUWY3YkdTczRB?=
 =?utf-8?B?NWtTc0ZEZ2thVUYzSjNibWNFWit0TjA2aDNidDJlR0Nxazh6SzRhZHFTRjdP?=
 =?utf-8?B?cElGUDU5ZVgxLzR0VGhoZDROazZrOGZaSFQ2SzB0WXNOejAwVDdwY0NmRVg4?=
 =?utf-8?B?bUNuTjRiVjl4VXQvdC9rWDZ6ZGZOSFYwd3FXOVFDT0VYN1g1SHYwWVZ1M045?=
 =?utf-8?B?azhnS3JNOTV3dDFKUUs1YUM2TEw0eEJHNUwyTE5LZ0twKzJuQWpyTWt3VzJu?=
 =?utf-8?B?SHVhb3lLTGVwM2pNbnhwcXY0QzBLOU1xQVJGSFd2bUNSMVlYRFFTN0RuZlQz?=
 =?utf-8?B?WmhuaS9tSUV4SmRKVXFLTWY1RXNaaW4zL3BCRkd2Q29QZFR5OEQ4SFhkS0Zh?=
 =?utf-8?B?bGJ3b3hrdS9IaElydU9KaXFjWkFwTW5XSXZMZGZsOXkzRGVJL2MyT1B3emxO?=
 =?utf-8?B?czBjNjJxSERRdXdOT2NMV3NiUDU2K1ZCdkY2bVk0S25zc2JmcEk1QVA4U2dO?=
 =?utf-8?B?NEVKUTh5VFJlREM1bFNZcTMxTS9PWkdqZ0o3UGJreFZ2S3NhWmZPWXdOT3lo?=
 =?utf-8?B?RmJidHJsUjB4cEZTSlhsRUZMYUpieWVieWhkSGNHNGEzNkVLM1FqR0xCNHIr?=
 =?utf-8?B?VTMzdEw0cDBGWmJnbXg2STgvamtqNm8vOXFFMjlwMU9SWkhtT1NEcnN3a2Ey?=
 =?utf-8?B?T3FISFp5QVgxRUxiMitZZzl4clBTcWI1aVY4ZE1Vd05lSEJYdzllR0F4aG1D?=
 =?utf-8?B?bjJGcDN5a0NXeTYrRXBQaDBpQjUrV2VWVytjU3pybUpxd2piYVFLbHhhRXU0?=
 =?utf-8?B?WVcyTm1QdXh3SSticGQramVYRlZqNVA0YzAyeVV6c0lDZ0QvMkJHbFR3WUVm?=
 =?utf-8?B?NGJUQm9jcXF5bTlMcitQY0E3dUVJRksyMVNOV0JRRWR3TjRkK1J5SUhzWEc3?=
 =?utf-8?B?UTJTOWw3UnlqRVg5ZEtlZHh3dXM4N1FFK2lzL3haR1BzUThObzVHbTZzS2Yr?=
 =?utf-8?B?NjQzYkM4ZjRjTjljRDM2ZVRaaU8xb1hFOHJ5TkZndGpneCtncmh1L0ZjSE41?=
 =?utf-8?B?ZFlDL3NidFRhRXFUeTdWSU13Ykl0TEs1eWRENTc3bjBDREJwTUM4blp3ZE5J?=
 =?utf-8?B?dlFiVzJTQm8ySTVGalhKVG44MDBHKzVsMTNrSzRqaGpEdzE1c0MyRGh2ZFVT?=
 =?utf-8?B?aVV4MHJsbWh4a2I0V3IvcFpxQWFiaXB3aTRMUmtaRHN0YXlUc3F1K0JTdWpt?=
 =?utf-8?B?WTBXTmpsTk1KZDQyMUtUdGFJSDR5aHFqZnFWNkFhODA0aitaZzg0eWVBZ21i?=
 =?utf-8?B?OGtpUFBOY1hZTi9ldW5nQ0U4S29PRTRINER0UmJYU0dyOFgzU3JhYmd5ajRp?=
 =?utf-8?B?dWNFeGVvY08zZHc1ZHl2TlJGZGYxd1VLUnBtWGdXeUp6K01TR3JuamM3UDJk?=
 =?utf-8?B?TURXOFJOSWFGNjgyQmhnMDA0allaZWl5aHh3aDVmMjAvdDZsMElPNkd4OUhq?=
 =?utf-8?Q?v0sgqZgQQRGGhTf/Kp0O7NTMzPiFkqi5MXuhH?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 953e9924-7200-4307-97d2-08df5f83fc59
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 17:00:59.2069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QV1vvLI+ylIC5VSsiOwZ5h3gZdHk4z338Y1vjOjkxM/79OhNIAm2WBZsnbS2z55M05o+lmVfDAmY4cBZU1TKbcMp53wSa+YrUOLlwa8ziG7d2Y1hnUHYl5Zmsz1i/gg+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9789

Hi Alvin,
Thanks for your patch.

On Mon, Dec 21, 2026 at 05:19:21PM +0100, Alvin Šipraga wrote:
> The regmap_config for this driver spuriously declares that it can
> sleep. Actually it can't, since it's just plain MMIO through the
> regmap_mmio regmap_bus config. And regmap itself ignores the flag when
> regmap_bus::fast_io = true and there's no custom locks in the
> regmap_config, as is the case here.
> 
> Drop the .can_sleep = true. No functional change.
>

Tested on RZ/G3E:

Tested-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Kind regards,
Tommaso

> Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
> ---
> Flagged by an LLM while I was some reset controller driver auditing.
> This has no effect so I didn't put a Fixes: tag.
> ---
>  drivers/reset/reset-rzv2h-usb2phy.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/reset/reset-rzv2h-usb2phy.c b/drivers/reset/reset-rzv2h-usb2phy.c
> index 8fd989111ea4..a83d374328ec 100644
> --- a/drivers/reset/reset-rzv2h-usb2phy.c
> +++ b/drivers/reset/reset-rzv2h-usb2phy.c
> @@ -119,7 +119,6 @@ static const struct regmap_config rzv2h_usb2phy_reset_regconf = {
>  	.reg_bits = 32,
>  	.val_bits = 32,
>  	.reg_stride = 4,
> -	.can_sleep = true,
>  };
>  
>  static void rzv2h_usb2phy_reset_pm_runtime_put(void *data)
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261221-rzv2h-usb2phy-cantsleep-ed5ae0b71bbe
> 
> Best regards,
> --  
> Alvin Šipraga <alvin.sipraga@analog.com>
> 
> 
