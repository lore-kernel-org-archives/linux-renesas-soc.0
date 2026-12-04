Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375617;
	b=wAz1B1YWq99FSp/khFxHqAMIg7yYB6nxt/kqs8zRCjvCEk8gQ9Ro/ur7mps1K7B2OmL4
	 ic0Z9msIctb9i81AOuo5QZn9oa3fpqP3FKFMfaXe+TE2AxCBCqsDfJz37uZ8N2qL82pEx
	 fRioxYjXgMVtlo/DOGIMZMGdSfzfYixplJLIl/pHxRXRmIr8F0nKm1fwIcefZ5e+PX45n
	 fTLyrwdDKeovOJVksZXTDVTSuAuqX1Mv9Miyj2MFk0199MfJRk2TRYRjD/nfIvxthvPsD
	 ApAP/twXjSMwnkLIxk6FPjoUhvmmkxklGGOIlSNJ+6oKiXz9zT7X5+Zs08d/2U5GuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375617;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0R5Gggk7lXxG4F6MRnE7JOMeA/I/Tr4O+9WGrqtqFwY=;
	b=dhJNE8x1i0CsTgkFRQSQQ8bc9D8LuNWUakHXt0rHcKsXNBZcnL+V8kgsY4cp0x0dFhs7
	 ZHtvcfsB6Y/ig42/9S5alXSWDpazEhmAuRMAiPdBVfAI2S43gVXbnMt1MhMJV3AwL/kIm
	 flgqmVV/mBc3Tsnkt+L5bdEG4llZVZrodfIQb8tEJCF+aKc8m/yKQmlsUO2uKkut05l3P
	 vYw+CBigTpRaf/x0qazJPIBN1hcTc8pC9Ed/tluyrV6trH5ddP38lt/2y6e9mcnEIxCee
	 KVWdcMg4Crw+soTi7cezJZ5EDyu80zK7cvwZDP7CS5D1uk82wUJqrFtpPUjsr4mxLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="Eyjnj/XK";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EEQCsAwy;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C43606A32C
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 09:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Eyjnj/XK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EEQCsAwy
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 02DEB138021F
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 04:13:35 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 04:13:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796375613;
	 x=1796379213; bh=0R5Gggk7lXxG4F6MRnE7JOMeA/I/Tr4O+9WGrqtqFwY=; b=
	Eyjnj/XKMGgAF4Xfsmni7EUg9feH/QDSj9BMyU7rrclz6XYvNecSypjW/arRv8A+
	FsMOv7LN/XmbZQWRNlGLPUnlrUIMV1+qZe5uEOHY5SeaVLEXomI5b5ulTVbQMqsu
	NH5+xKAIzhxZaEYh3MYYFU7uysq/CwktCTj02K62w0zeHCuXdajEJhjcWNkkYK8t
	XSoxVvzfkhIWyTTEPbTUpLzwzi/BfdJk3F6LlZRkSC1ehEjlMPs4vSL696pbFEa+
	DTxbw9LbYvuUUpvVZxZMKMO4e+150TsbpfCdcBXuMnSb+a6HAQItLG2363PSVirJ
	nN9V3dKkADfXDmsVORkfUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796375613; x=
	1796379213; bh=0R5Gggk7lXxG4F6MRnE7JOMeA/I/Tr4O+9WGrqtqFwY=; b=E
	EQCsAwy8DMQagAoN6+octjhgQECNClSzpko1XG1G4IzI5X45d/gQjoq3P3CJWDDu
	IrQmsXu0Sy1hVdP63FWE8VaThtmJN9IZjv9YR1g0yht+eHNQGUfoIWZz3rbIodQq
	FmMRetcTadkJYH2rKQa6BHWkBymiKlw6bglrrefjpEooztFF3FDrwJefRI3sOUjo
	JCw68PTmQysA/ShYbvIbmbbQnugNKd5yx3/j+8fX2nWRsuUWVZoX1+AqPLcWjJBR
	Ka+VRz0jZsMUDBalzSq6GJg3BB7ZS/OymVWvNUR9RRdb6Az+6MsHMFhYjfJiAcQs
	9bws/hSgscqd8ChBkR2Tw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796375613; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:CEfHxaGInxyMvJu0eKwcpHIutIwDZBtX4lV57fLBTCjj2T9
	gynES1uFVClXcsntyTjwbS8dyQP5X/HMNNuhgalrCnaRra24Q9uO0rCEJfbIFqos
	KZqcx84bhfgqYixUhZTaMvAZ/epZ/YvvFrjBcSd4701iFzmXP9AAH8eklgqEFYVo
	VCxPqj9qdnmt0pQjyLQ1YGuapHZXzV8I5aR/G7/DRYsgN14XpSI+b2NvmCtp3GC7
	6wTiqpxf8qNkG5jESDSxewesvzTgUYWGjK9+ibwqScPDsQ9cuDUageFOTtDCj1c3
	qtP6W91oeTWI3kIqCgLcf1jsiUBViE5bVQz64ig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6Mb0iLxEL3WNHxbpmvCQu11i/Zh6QKXa5iT653y6ygU=:PNANZiqE6cEntRcKgie8K7dbFYnCIwz3EL5/tyd2jAw=;
X-ME-Sender: <xms:OoQSa9wtLrm1cGjlODKgraHhPYSh4Ro3ONkrzcOTBfDuIz9kZBkzcg>
    <xme:OoQSa4ECPEBSLvkE-KRfp6E5aRLgMGPHPbIGc0g6jee1Zb1Vfu6dDmGSpy1aoeR8Z
    hK3LbPv8kAxf-YbQrXuGQjuCtzZBHSpBeFFJXqMfULb04CVlY4XgAax0g>
X-ME-Proxy-Cause: dmFkZTEI+GvgqjlvDNHrcVmqw+bANnM5uYyRP0vfsrl8peJf5FymGP1tDo7AldWXLeUMZS
    0UVpY3WZR8O9dNspkaUVo+Mcy/lVIWT+OhKNCGU+XeTXTTIKgTl3wojp5x6iw+xXjh6WsF
    qzm4uj35zf++fpKUbau3CblS7Yyd11uiZqroBIijeVXLLB2QTbXc011+MIKLkzT5DHgCCP
    4Rd9Lm9xAIzrW/n3BEEP/xzofcVCionNKYM/F/vLxaid51GBC2A1deinnkfA7EoVc88q+Y
    Cz+ijnDQtxT/Hb2YwdNLC0ZuUzwbPY/6uANbQB7VcK0Y/xwOSE12A8CVpY/cXRyxc2WtJM
    AK/6EymRVoaT5l09Th++nLNSCDrx0qliyQpS42iNfOpJCgHgAssJZUA8n3SiLm1ufC7/F9
    KnDaXdya47m1KVJ6wdzumUHlyIShPPGz7VeUU74b5geC1kjlajT1EpCTQAj2oKCRxFccPm
    j8OElKs17MW/rL/Cyf6ad6ORQd/SR+ylYAMOvKh1ZUj/+99jKcMevmscwg2/PClQz+jcdl
    3NHSeDHtnCkXLPs5QtDb9/N42kOtRsSWJcE0v4oeK9qEiPOfPMulOYXmdevYJbbDREdIWA
    XJ2wjjuIACLLmXD3amEhjPQDqo0XasVR/6CZH0Mp5wAgkNpYWKXLvmBOU+6w
X-ME-Proxy: <xmx:PIQSaxywUlz0lWaaA0fx-O901Y68g5oGT4or9koH3UFFFx4Cuno1UQ>
    <xmx:PIQSa8NCbspn1RazkGq8yWltVlpyhYoYZ5VUN5RmRV9xOkB0-Oyhlw>
    <xmx:PIQSa6UVuvSlvD6TYy3y_08UncO9StDZhDWmslpRIeY-BwuMg-bMBw>
    <xmx:PIQSa415l2s5_ZgIS4Bi8ryRhw8QsGJ8UmAwUbXD-jeprQN5SMHVVA>
    <xmx:PYQSa_R4juJpq_c3OTMGz_TZTiXNl91msv9qscjpb5yhs535QmZJ5pNR>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A68F5F8009C; Fri,  4 Dec 2026 04:13:30 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AV_zQXqS0y0-
Date: Fri, 04 Dec 2026 10:13:10 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org
Message-Id: <c1348583-2092-498f-9b30-58a05523c9b2@app.fastmail.com>
In-Reply-To: <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 2/2] watchdog: renesas: add support for R-Car Gen5 SoCs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 09:19, Wolfram Sang wrote:
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
