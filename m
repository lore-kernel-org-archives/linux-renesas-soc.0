Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869987;
	b=wlmaStAwg5GcxL1wwXVOpowa/xDJ83036vfqE2VY74E8J8Pon88w+3FX79Cg2LX5ONEa
	 is6/LX92EkVNfN+yQus1FO4N80eFXMec4eDegNGm4eRMHjremsuy1Q7Wije+8+zUbOrd5
	 nsv0DzpaOhdExTOZnfyKz7cWFYESO/8S1wO92EG/i8uRkXsp1gK4V9eVoevxCFPO3fkEz
	 ayQYjYaAj+5V3kvoiU1txzztpiQIAxGpSfgNJLTeU3fMPxGBomrBtHKj+z0XWcgTtRXq2
	 YxQ2AwChwUvbPHDTeQJudaEr279l5ylukcAtV9MbtQzMKJIlcEof5cJRo3fAQJhcd9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869987;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lG4+gQAk7WPVT6ERZIkgjTd+cwdJFGB5qFhtYtLxyAg=;
	b=OoZ1uKLYhQ/2H7TsZ0ijYCyA8jNNb146dGu4+ROuc2JpXQXD4tYF/R/l2qzineUT358g
	 vYu87BQ+cEQXFuCDufSZphjnaYhrTCH+kFz6QB/GnTcRQ8Hn+TdmmJc7vZYicOANP38QO
	 +0EFxs6t0xTdUKYo0Or/N/0o2ViTTatb0gznfJGrlhD/+2XGhv3JHFbxJ/Xuo7xhEu4FM
	 sbrggLS5LwYRGZJIiOU1vbw1Qb9r5DEq+bn56mJ67MEm+Aoulu/3eE1ObWCdRaOut0AEo
	 dmZo035IedoAexrQibcqcYC3zWCjX4nDyl+MzBxbm4rQiZqC04qQ3cWYyFWU64mVJqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QcfaPbYe;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=P0pzbCW3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D83B606A31A
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 16:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D83B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QcfaPbYe;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=P0pzbCW3
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFOx6i3927723;
	Mon, 21 Dec 2026 11:19:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=lG4+gQAk7WPVT6ER
	ZIkgjTd+cwdJFGB5qFhtYtLxyAg=; b=QcfaPbYe8zf3UbKEYDMsuglaJAi4v5oW
	UFGgM+Jzc+Q+n2mVzD2wfPM/cVRWm9xlayZPgPZOdMLgBDKYIJcZP4s3ZjRiV7r3
	o4eEUK70ZeSs/5cQTDvIKE6esHTQN8UW2ZEIdc1EQeKBXd0cRYJ0s2HaS0RjaXPt
	PpQKEZM4r58h6x0ySarAgGYq0a8kmfYsSk/cpe2ZvwnaxnPQ5G8kzYBGpQraL6TO
	WbDjQzYIViZM5YtBuG+9LMki7EhqX9jARmU9Rh99hDwLoM+QQpbqp2iw9+H3Ze1Q
	JfX6wj7Iecf5u9oKMASjxlnXSiGuaXLHQJrEGZoSeAcLmng2R0IJIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=lG4+gQAk7WPVT6ERZIkgjTd+cwd
	JFGB5qFhtYtLxyAg=; b=P0pzbCW36RuvA4p+Mpzb22MY7+WJMFlsjJKkRSCgF/s
	OTv/ssol4q/7CidlJsRwPh72cpS7F4V8wT3J1jkAGmlpzknozQP9IWmnJi6hjXdX
	nd/7a53mBxD5cpQf9xti6U6UyQqG8AjBmllcSyDi1S9fEVvkBASpdnr1zqMAwlMZ
	W8UxrUiO1TRm0ixxRoaIZjmyw1vr7om2kjj1U6F1WT/QaTgdK08YiUg2SCA5PW0z
	6oUX4JC2XW4Q5SWXjopMhZ6qkpy/qqK91HaKs/YQUWejSsVeqmLskOJfmEMtbSiO
	ovTZLlKVQvl4d8/2LZHkKDSkC9fZ0E0Meb9PyNeGdIg==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010010.outbound.protection.outlook.com [52.101.61.10])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jnmjd911v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 11:19:35 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTt/CtRuO5EGnE+ObTSRjtP0wJJ3TPhTtMyHDVnsRHqm8Fcp7om2QiuLB8M0aoqi1PUbA9y3BuVc8qO5uJRt880/qix/myg3f7exL7MeKKJvId3v2zpdXSzBQ9i0RAAmv2hDCFxU7fQF3y0AsSnr8txMbeE8j+R4gk+la19gKIxNLGzHoz8UCr1jwJNoMDRZCfnY+Yvoobq+3nmQOJqRVUUKsrGrLBiHqMyvC7YPLkY322Z7hhoWbg52aBDO9Q7iFXcDTqfZQuVBsw0eAit0/WDzg9kb7xG+FDRlWME7ZrKwu8EbHCAfDao/yRpXecFeDzn64NfOzOz4Aa5hEvaqLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lG4+gQAk7WPVT6ERZIkgjTd+cwdJFGB5qFhtYtLxyAg=;
 b=yuBU6NYCX4leNUO4uwP3jFkCNW1lso5gHTX9gRjIPwmdvqXlPt2J74FdIKLYdZEh6kzbRbMVJVj9iTd9PPTUJkVPoTlaFoqhrK+63JBxBsZXjJm4MLj1ao0Kc+6FaGmZTKfGUvIdjuYqt1Z1GRshNiURhp585Zp60JViEPcUK4NSO3HASj5xcT01qlK4VqAIkuJC92wURkgRYfa5qZPH9CK/99pSFxNRqwaLtmQGT4uFq5PAj5drHgxZ5kRrsaVWQGRuJqRg8CAmsszwfUPQjls1SSG2HEhCddhtMX+H1acFz/JbHWiczXvkjCeO77hM0+uvyXumRTLuVBuAGmfAXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by PH8PR03MB7197.namprd03.prod.outlook.com (2603:10b6:510:25d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:19:31 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:19:31 +0000
From: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Date: Mon, 21 Dec 2026 17:19:21 +0100
Subject: [PATCH] reset: rzv2h-usb2phy: drop can_sleep from the regmap
 config
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-rzv2h-usb2phy-cantsleep-v1-1-7d6577cc7735@analog.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQDKjgVcRFJv01EYkh05Zq6
 d2NuvwW761kqAlGp26lijlZeuYGt+soRJ9v4DQ0k/RycCKO63uWyJOplPji4PNoD6Awhr1Hr0e
 nCmp1qbim5Xc+X/62Se8I43dH2/YBUCLINXsAAAA=
X-Change-ID: 20261221-rzv2h-usb2phy-cantsleep-ed5ae0b71bbe
To: Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: alvin@pqrs.dk, linux-renesas-soc@vger.kernel.org,
        =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: AM8P191CA0003.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:21a::8) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|PH8PR03MB7197:EE_
X-MS-Office365-Filtering-Correlation-Id: 2449350a-fe3b-4f3f-fc2d-08df5f7e317c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gnqL+47xPCI00QY+7Yci3He85ZcwH8H8rnLqdxuCfx+gh5+VQk0I5ajb0RDlmi3w4EsNXerZ7/R5ulx1VMsBmXdeyirpwRiU1jCUJHeWdmVDWeY9ctkOp9+qwKHf9KYwscqPlJSdnDlfh4MFvfejPdzDi18K8Kg6bJVVSUBqaPZT0/b3pKxOnx0thywcjUaqiepQ7vq79ikLvy+TIBRsuW/Lnx7RdqYAJvVOIo7dJ0q165H5n5LlmcEasXzqxz6cO/xVdDyG4jD5/pI/P8MM8ndbUPKMVqMQs63Bwg2Y5jaI340MGy3EqxpInaHuyfokv2dXSP8UAz7YDfORUUrcu2oc6V4Z+6HL86AcPvHlKEveBuYspvXJWytQG7+skZPHcRZZUeK7bYssD1EXA3R3DTc5HqLP5n05dcWt4XmFhyYd+te3UTu5my45FA/f0WfD8FPnp1o5dtcY8y9RyttdOXpr2iZXZdNwjUH1u94s2maqveC4OxUNU9RTeN6JCBLSw5eAz19orcxX8boeq3qfGyvK7LUuDmBrtQX2UT1Rwi8oJh0PideWC94TyVfxr10j6xL7DXeAKm6icBJ6fRcX9y0b55dxuERMcs9duX6zgpFmDluYZ3wMBSWoZkpk5rmAFjIBlM4NIQEq8PUgXPqqgLmGXUWH08pXM2dXGLuMiwc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a09SRDBpYUdLY05OZ1RrV2xqL1QxS2VVaU16VnNZanpGZE00RWw3a1E5V1RO?=
 =?utf-8?B?ZGtiS3F3S2lmSEZxcERVek0xMGZ4SEl6TEpqWXY3UlVleWgzZnhWTG5Ld3lh?=
 =?utf-8?B?dVhRMnNsdDBzeG1XRkZmLzFNcXkvZUU1MnczQVN4RXJpSmpCNHZlQzJ4czFF?=
 =?utf-8?B?WUh1elVqOHEwM3h5em96dzRkMnFRdWxSaERRbVRDejlDRmxONUZ3UDFMd3pj?=
 =?utf-8?B?L0laa2hlakhhM2dvM1hOWG5xTjFRckY4V3NXTkIvNSs2c1FPNEhVV2dyei82?=
 =?utf-8?B?UHhjY25ubjRYbGt0c1NlS0orR2tzaFAxQnIwaXRQTFRVN3JkWUVIN3k3cEtT?=
 =?utf-8?B?R1J5ZFZTRGpqU1BqYU13WFJORjNqc3BDc0lRZUJKWVJXU1BvWXliTmtRSHls?=
 =?utf-8?B?UVBxSEFabGdGbmlaUFlkM1hvazhjbytyMkxNMi94bTRjVHI1RTI0L0lPTWx6?=
 =?utf-8?B?QjV2YUF2eTBzWTdqcHRPRTlqSU5pdEtwUldlTzlPQWVGdFZXTHRsUVBVR3ZY?=
 =?utf-8?B?UnRCLzVCRUhDSG5DM2xBMUx1RVFjazlGdkk2QlpvRG53SkdkY2ZXK2FFMndS?=
 =?utf-8?B?YmsrREVWRERNQUxKZVk4c2JIN21FaTcycGtmR2hUNWI4WTAyRzFxUW9KTEJR?=
 =?utf-8?B?cW1ZSEt2Rit4eUpXckMwZ2h2ZUtLWUlyQTczVnVMT1lucEhHS0tYTlRIMkNt?=
 =?utf-8?B?WVZkMVpvOE9OcmRQdkJLc3JzUDFDQ0ZEOUdHVTdDMXZqL29KVEFjcHM1bjBi?=
 =?utf-8?B?emYrbkdVUUowcDYrM0NuYUdVTmxxK3JRcUJVRHNGWkFFTVJDcFBVeHNucmc5?=
 =?utf-8?B?WlhMYlg1cU1sVXg1ODRMQkQ5S1dpdFBtVUY0MXBHTjh4ZkxqaDEreE9kaUJz?=
 =?utf-8?B?UnprU2lWc0gwTTNSMWsxQnFTeGpsdGI1TkZ3VGh0REI4aXFwZXV3bXBRNGRW?=
 =?utf-8?B?b2ZZamlheEpSUnIzZGdVSGtjU3VZbHpYcnlNMWpsTVJXUzQwZldIcGtZdFAw?=
 =?utf-8?B?V0VTM0RmTGxGNzJUUnViMXhEUWpmckFyUnRsc3daYW12MVNNdkl2UHRxUkU2?=
 =?utf-8?B?Zi9KaU9GWkYzUStGVXo4YWluQnNjMVF2bHJwUE5mQU1TZDNPQVpSQ0N5Yytm?=
 =?utf-8?B?R0g5RkNacTRMSFdRbFQwSGdwVGNtZGtSb0RLOGtIM3lNTWtGZnVjTXFnQ1U0?=
 =?utf-8?B?WG9ubTdUbmhJL2FYS3lrZUZLeGZhVU8rQ2pOdU90cjJEaElmdWRjS0VxTDRn?=
 =?utf-8?B?cSszQ21uS1praTVmaGc5a3NxeEU1WVJ3aHd3VTNjZ1ZZZzNhRFVhN1RxVENi?=
 =?utf-8?B?cU4wcXVlbVVoTWRXS0JaTzY4QkJOdCsvQjlmWStnQUU0OVFzSEVXSzdhMndm?=
 =?utf-8?B?MmNZdjlpMVJRVEZSQmo3NkdYWVBnYnA5MUI2MG5qLzRZdkJMKzc1QUxESFVU?=
 =?utf-8?B?MnhaVU9QL0EwTHBNSm8rOVYrZnE4VzZNOUswMDFSZDBLbU5hSmZqZ3luNm5Y?=
 =?utf-8?B?cUQzSTgyYmpWN3lmQ0xFeHB4aWZHMWlLMlNUdkw5QWpRY2Z2VFFWdWJPdzhQ?=
 =?utf-8?B?dC96bW1Jby9iYVB1bGV4UVpCS3ZHcjg3eDhXTzVvUjZSQWRCSEJFa0tuNkkw?=
 =?utf-8?B?Rmc3R1JYOHVUWWd6dmt5b1pNcjF5aW15bWJNaUNPZklhdW5uMVYxaktuc0lK?=
 =?utf-8?B?N1BIQWZITEdvZlg1OVZmV2NlVUFKTFNlWGN0QTRkbVI2d1NBZnlhQjRlQmw5?=
 =?utf-8?B?NG9oeFRxSnJMTjZqQjY2VVdjQm52MklkeUM4ekV5Um5YNzlSOEJqbGZLbTdR?=
 =?utf-8?B?MHExeUs3U0FNa2t2TElFNG83NlFlajA0V1hZTHhZQWlpa0RxM3ZTZlhQbUZE?=
 =?utf-8?B?dUZPWWhxdE9iR1h3RVJtRzNBa1lNdG1XbVV2MldFSkVrSWZRL3piMWFRZlFG?=
 =?utf-8?B?cDlhcnQxUVFQQ0hKa2JGemxZY1Nienk4b3VxNUMvNHVsSUlMd2RzK0pGTWpv?=
 =?utf-8?B?R3dBQ2ZtUjh4d0RzSHZoa3FUV3BKNUZkNDcxL1JSNm5GRWZCeU9xTWtjTk9X?=
 =?utf-8?B?aVByVDlGeGdCbTZSZVpVeGF6UitvZ1BPOFZRbGlaMGwrTHFMRlIzNDZabjhR?=
 =?utf-8?B?WDJncEd0OWIrSTZBa3JxdXIzcDlXckRzSXh5M295aXZ5SzZoNGhGZVRPb3Zq?=
 =?utf-8?B?bzkwN0hjM2Y1dGVMY2pjUGUvRFVLcGpuWGNZUkNURWJuUVBmVnQ4WTFXcHJj?=
 =?utf-8?B?YnplMUpjY3JUWVYrUG9wVGRNaEgzZVY2YXdkMGQxOTg4R3NaU0l5bGRXVzNU?=
 =?utf-8?B?Q2V3V25GeitDaUxlYi9iQjBiYjVQeVdiaGdmem14NytmU05HZVp6dz09?=
X-Exchange-RoutingPolicyChecked:
	CtimE3rx3nnocRC/v2HPsyFaUd4KL176NzyXcmsqpc21q3X9pX3Suf+hWX79dU5M/Zy3guLW1Nx/Xi8x/fUy/2VqTS8VuhEa31OP5D8iyTPkftNfQVuDr2MuDKLnJHyYpetEiGVIaD/HG5wlBKnACWmE3rIx3A3kPXpQckglTzqX5jRyf2faxekyFJRbVSMpjRYz0v/5hyqEaUnr6WnCsc3iiicOxD8MxvGqbV36A16M4lelxNBGLIXYlKOMRtHBR9aFrKKcFT8q2K/2GmE9g7a8+gApPLXt/6d+RIp6+0s0NfpLPhskztbBVF/d7TUHNCRvoHCfINVz7tPeUIf//g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2449350a-fe3b-4f3f-fc2d-08df5f7e317c
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:19:31.1893
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JouVRyJ5Mvi/LrCtozMG/XtbXyk+4S3AZiP0K6lcQvHhMCRR7fncRl41WB/rRE+Sn5eHWBrgs5VKdpSYvYGhAlg5UfDp2yO1nFUmMETEgRw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR03MB7197
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX8+IiUN1Wh44Z
 hvLd+A5/0mW4wrH15Y7MY9NQx2h+5tEmf5swZ/MWkOIZQ6v5POTovz6WcK1miVHsnXGBF5biu5S
 weC/B3IRFIat8IUP81abnA7FoZ3ecZibYGTQCyBPIzk0YEoZJh6j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfXw9eOWlJ2ycJ5
 Cbfjkl6zlAmt1E8tgk61IP9bHILw3z2JIJhPfT1vVc96L81gwQxiSKTfdG+t6V78RZek28RuSjg
 X0radVAFJvitST8bljLexiz1M+nqIXLrcEI3nK9Iw7xmcM303gEYiVHqUXNOyXda+kFtDmm1dnS
 WJ3m0SOvVgKQUyywNfDShcXasI9v6AxLQlVFZx508GHfMcJNQb+OTvx6RIDMA87dVXyJYNWIpIu
 PM0DMPzlHdRVzi8oOPc8KLWJgWapYpEisHEYala2BDUlA+wz5xVyo77+XI6ZlRby2DVwiJfo1VC
 cgCwO4ZFT2LDA47mcJG6NosEPg7kvToSxaTumM/1Aj2dqHfEaOh0/oUF6AvlPreHnVXFwUSehDE
 I+AYhtg2nReO5wBilxKT8Zy2N6g5fF3SKclkTeywSk8mF9V3g2j2BCSWOkaY0A3xaikELRIVlnU
 a9DqIdCnvQ0mznt5prA==
X-Proofpoint-GUID: NUD4qIEEnj_Ruwa4WnikPIlr55e4lA65
X-Proofpoint-ORIG-GUID: NUD4qIEEnj_Ruwa4WnikPIlr55e4lA65
X-Authority-Analysis: v=2.4 cv=TI/Q2Fla c=1 sm=1 tr=0 ts=6b295197 cx=c_pps
 a=QZCRoNrmhm2x71JB/dW4Lw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=1BO3HNHj75hrJSVReV4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 bulkscore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210039

The regmap_config for this driver spuriously declares that it can
sleep. Actually it can't, since it's just plain MMIO through the
regmap_mmio regmap_bus config. And regmap itself ignores the flag when
regmap_bus::fast_io = true and there's no custom locks in the
regmap_config, as is the case here.

Drop the .can_sleep = true. No functional change.

Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
---
Flagged by an LLM while I was some reset controller driver auditing.
This has no effect so I didn't put a Fixes: tag.
---
 drivers/reset/reset-rzv2h-usb2phy.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/reset/reset-rzv2h-usb2phy.c b/drivers/reset/reset-rzv2h-usb2phy.c
index 8fd989111ea4..a83d374328ec 100644
--- a/drivers/reset/reset-rzv2h-usb2phy.c
+++ b/drivers/reset/reset-rzv2h-usb2phy.c
@@ -119,7 +119,6 @@ static const struct regmap_config rzv2h_usb2phy_reset_regconf = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
-	.can_sleep = true,
 };
 
 static void rzv2h_usb2phy_reset_pm_runtime_put(void *data)

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261221-rzv2h-usb2phy-cantsleep-ed5ae0b71bbe

Best regards,
--  
Alvin Šipraga <alvin.sipraga@analog.com>

