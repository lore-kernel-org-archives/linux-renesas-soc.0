Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431026;
	b=3PgxR8ZEsAKvGsEwU0yLcPXk0+O/Rx8gDKhlUql7DUO4fagWj+kLYsFqU966ZOptXqTE
	 eL26BX7nJGbME7WU8xJfFYpSVkNYLmE3+GL2Oba0SRhXSqX6SXnarCLiPrJVVPWJrjpTD
	 rMDeRoiP3wgvzzhyCOnU3G2gGfmUhonLoGa451QfDGPDn2ZuZ0qugOfPJkqB+0Pcq+/0D
	 tsfaazuGwaotXeLr6KvbJ041p8h2ycbdqaSPu1A5GinwEhDXF2uJDsQbMEBTuu4g2ZijL
	 KI0VGn6mCVoqRYJ6hNrFu5ztVRYzEp3qMZe4Rz6+osGf7gAOdYZ20Q1tmqAVfzbKR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431026;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dd/S7FnoTGIUxC28EZHH3Hf/xF0tbZduHYY+EV5EUyU=;
	b=qbFYQAgZN1RdHudO7LC1aij1/k0YpcjByc6gBN2W+M+jpdVXfsFMbboifQjMiurQ4yAw
	 y699gB2Saf7UiRZuc3ZZn0QR1OfxyksEg96fdIKQ5oUv/H5IA35xZ510mSgYQ77NY8CQ8
	 oxpQm42giDj9JPBBdfVKKoplqgbX+MX0cONJEjxojD/yA2ClZX6X4YHqrkIWDKqY418IB
	 0xp/nebXF2x2ilmURMdhnKJk0o3DL9S9xaw9i1hAvAgJQ6vIAU0Op8ySt1P9o1a5eGqUL
	 OI9yG10E//43unXQPnC60AJjydU7zCExMija7njR75IUSfJbG/2KuXPFxEpDNBdZcwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dyUZHFeh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3xHJqsyY;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB58606A327
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 14:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB58606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dyUZHFeh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3xHJqsyY
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 652FF13800EA
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 09:23:45 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:23:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797431017;
	 x=1797434617; bh=dd/S7FnoTGIUxC28EZHH3Hf/xF0tbZduHYY+EV5EUyU=; b=
	dyUZHFehAbZhj/bOaK311UQDTDhRqUgfwJ3f8B1oMeOgq8zKn6KZ9KRpthWsvBXm
	5EFG6Y2evSjZ01AoqAbmZMiXiYaUCshOH8e6wXr50z4oCZ88W950Lhelr2Z+VlmS
	9Y/2qqChyElXX+ds3Bc/AYXV0WaU4k+eb73U6LpGfzBGtmF36vBe85dwgtYyN61m
	pGs95uG9pBJIcxZto35xfXCYHo52Unc8S8BF0QkfkZs5zMSBhb77niw4R6DgA6/u
	VhErQEbhBif0559Wp8fUYj1Z7KiFsI+riJ5nnPJd4qe2VAE+ZGXQvwZXRNUm6ujZ
	kBr1k/IxC2h6JHt0m2DeiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797431017; x=
	1797434617; bh=dd/S7FnoTGIUxC28EZHH3Hf/xF0tbZduHYY+EV5EUyU=; b=3
	xHJqsyY49hOg8G+M3Xhvl19Pm8LSF56gdyScrsDOXvAR+nYkPKRj3jgJexliUQOb
	lSW8NZt8TUvpRFPTZRaopx3eiL8d3elA8/dyATM1O9yzlPn/Oj7bTF+5twHrz3Xu
	mTB60GjiJHnYvu91Zcm8nq67Bv1sTEM+M1z1DO3nPTnyHd7tPyMlVV1gD91BfFur
	/DgAg56hoeOZqalN1KczWmNdsZ9HPcptT59KSujCO6j+bU2YR7+HN+9dsHm0SVxX
	TUgPxNA1Qvo+/1IezG0ysjvq3K7bb3wAdRv1VG4kBLEDg1topnGCA1p2hjilRTVO
	Wh3MXpjWA5jDjXo4WCJhQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797431017; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:G8Hj1O7kL8jVUcwxc2XPgv8CNjpC2msCaDmRWNcXlxsBG8Z
	BGS+7tEo9TIHzW9CyHvwkebrBe5/c6w2GuV7qXFBkGQNLfsdsAbtm19CYJqq376w
	3c3w/hNdtjkJKEswJTLjutbnYygARMOV62VVC6bLGcJWLfrddFyD8fbi6XN0BLj/
	xMblcMIuUt4DSXFf7yHdujrhcEoJEYghncaqrOrJBW+cmC7rlwOCLsYsQRkdURjH
	/d2nowtsyc8SKR4TTp8iSRlWJSLwRwDmt5kBXdsDfenjNaLmcs7bEzYiEnrTaIFm
	3ZX9ePKAGNBQ40Abj/tBgCNUxxJlAUFtfLb4g4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:31bmVcjTaypOyjHfIJpfe5PPStNrlY51z2/sAT3/j0w=:OHaN8fOGH7MSM9mmlrgX6Rd70kCqNy6AVL17GSlkcpg=;
X-ME-Sender: <xms:5Z4ia1L0bksuUAclcOu0Ex4LQWhJQsDmvwU_pIM4RNXUclJZ43ltBA>
    <xme:5Z4ia7-G5gDIdv8qWzvfOQfJkEnU8Tg-gokgd_WX4P50qw3dKXL__6W6-Q1PJLt70
    0tXmWzLPLEMk1WONm3KA_08EwSzK_YzSZOmxq74RC70znnrl5C8tHgP>
X-ME-Proxy-Cause: dmFkZTFyFE8/ygsdyLKz3zT+aWdAovNFFJ7aLoBObQvnYSggX7EgN2AiQgWdZhftxG47L+
    iRlW8/dQrU+dvlYQReT/3882r5Gx2TN6aj5eCEGSnuOb18eC7T1S0byAXdNm9BzV8qEjmN
    xqmTGsylHac8rjIx3QJfsN2pGCGyVJUfjOQsNfVVzJL6ly+YFl2EeayNyIwitadh9ICxX2
    6NU8rgcrEN9YaK8jsLRcKsLFXxKZxXnUPBGwHUvkMRqcWU8wBBgiXEnfUmPm0RuhuwGY7Q
    pl+MGticJ52T5YPX2lGa/mSHgxzLMWnvKmm4sUdR3maRc+6hemkb3JZyomvdrDAxj13rm2
    5DhVgVldqcM5G3YfcpZE9gDG1bFQe/OWmUObFgaY+DttnghLs5zdVi/yVNvdyR9Z43Iq31
    L9aVIQHlUvO+oC4aInjYfjkSeH/Dh+ahXHy8aIijo4M3qy2oPnxEIJ/wmzQoq39qtkUyrE
    rrA3OgFA77laTnEQHz8WsgMPtM3ouhEVrLbZF7geKTpGr65V1IH0tmr38Uv4kYcDIT3D5b
    YmZ5rgUCV6A3Pa5/z95sD7a3EHMxY+yVwCyc+qX3xLLp4IbaKlnBPLNGofjeHURw6+aIRA
    i4j3shrv1Hluc2r8S33rK7aCTOtcOLIK7vtojoifBiO7yOMqbaOvXrcBoRhQ
X-ME-Proxy: <xmx:554ia2MRsmfzMpnuaaj4yDEf3Ze5zOgtWOitb49GmMdDFcBq0IkaTg>
    <xmx:554ia6i4Z7fZxhmuuQEWs4y13aXRUqcYj_ZxBbnbCYYHIC6Rv3niKQ>
    <xmx:554ia20XQka0qJRH8nbLVVhixpd_U3KWnJBKn-6ByzY55NK7FFWg4Q>
    <xmx:554ia3klMknn4kN8Cvny1q0-JCVCCrclRhRdSG3BbZi0zACH9nPH4g>
    <xmx:6Z4ia05O49S-Bk1slCH0DwPAO9KthQxiLRiOt1CnJkXnc6j1Ix6Fla7J>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7A440F8009C; Wed, 16 Dec 2026 09:23:33 -0500 (EST)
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
X-ThreadId: AhZYsIXfSURB
Date: Wed, 16 Dec 2026 15:23:11 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Mauro Carvalho Chehab" <mchehab@kernel.org>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Jacopo Mondi" <jacopo.mondi@ideasonboard.com>
Message-Id: <e39391ad-3861-47e1-be23-6be557c3385a@app.fastmail.com>
In-Reply-To: 
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-1-c86c73762e16@renesas.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-1-c86c73762e16@renesas.com>
Subject: Re: [PATCH 1/7] clk: renesas: r9a08g046: Add CRU and CSI-2 clocks and resets
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 12:42, Diogo Ivo wrote:
> Add the CRU and CSI-2 modules clocks (cru_sysclk, cru_vclk, cru_pclk,
> cru_aclk), with parent clocks P9, P10 and M6, and module resets
> (CRU_CMN_RSTB, CRU_PRESETN, CRU_ARESETN) for the RZ/G3L SoC.
>
> Exclude CRU_SYSCLK and CRU_VCLK from automatic PM clock control so the
> CSI-2 driver can sequence them during PHY and link initialization.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-clk for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
