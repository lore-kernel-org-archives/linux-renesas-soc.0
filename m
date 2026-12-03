Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291204;
	b=qaZl26DjkxNb29bymsbDyoXwiqDroM5VE8X8T3l0SuGUPkDKAguuHLQ9ZSx1q7yLCtZ5
	 Ih7RcMyOMrBidZZr6bmCpsq/Z4BHFxawwHpVuHYMyqV/1ApJW1l5uBfx+6WO5VjI/Nj/H
	 1x9v5y4c+uVSRvoXHb5WU48t7mt9BAXJkeOrOObnmKXrj+V7etdSmEXqGDgQ4FRE3biAh
	 IxYuUGdl3HC2xSElxFEGMGvBs5VEsfk6fLVWpGDBKDPlXoSdVTTQKR8nSOemaaEzw2l2R
	 9z8dsBCkD05R9VxUF53IzFKYxc3xYBfrDHV16mtmL2RBRZTSijgb+C1Ua/PLdrwYx1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291204;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=R2MFS61qSxivJSQ9ZlTMQ2gnqU+YRqtM76TvqmZaX38=;
	b=DsDwZNeafEJtBQmVD0bTd73wyHT3i1sdj600uD9YHxX5zOCEnw3WFPtmhG5cc7g2EQ+3
	 5p8Wn8TNbPHNSr1nWWCtuNlKB9z+E3La/SZWcpkbyOo8WmXeJkN4dM/hSsgHikJr4L+CR
	 Sa2QynciqP3gfubcH7yhgdDMfNcG0PgmZ5+OHxQyuyp6A3r8N7EOb4LHjUU4t4YMGf8jn
	 vEWH1LOw9B1qWqjnv3kd5OryNQIZkHmfCxFbdaShiJf7BRjUjR6jnW08/yuxecG93jzza
	 ubvwNQ1QfV+9mbeAtOSK/64y49LzUVL9OYuMP6F/ojEW3FGMxCIRqtAopx16v4VQV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=f0HVsIf5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NFZp7NgC;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207B9606A68E
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207B9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=f0HVsIf5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NFZp7NgC
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 30F31138037A
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 04:46:43 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 04:46:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796291198;
	 x=1796294798; bh=R2MFS61qSxivJSQ9ZlTMQ2gnqU+YRqtM76TvqmZaX38=; b=
	f0HVsIf5cTG3GN3Xd56W8phuUnQTXlFm/uBZo54hnH/xDzTE4twY5/lBE790DlEs
	fwJeZoWF3wfXaJzgJvq3kpmC2dZgp6t93ISKCpbfcB9TiVu+325I+Yj4VCRn28TN
	QPKW655CrsW/90ucqcgmhLpSjWnoZjB49L/2Nrv5h+buVI+7S+fU+vNhSlis1KdU
	VhxHLYwgOZjwLlLrk+iKOj2W11DEoLK7XpVOMKo6bXfnxLhvv80W8cyrINnBfzDx
	5ZmlgC5KGJ2jBNfvexdMYSShU1d1fFlHyEswZofMTpqmdMOdg9KVW0stSl8QeJXi
	opK5Jc1fBEkCNJzLhB8YEQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796291198; x=
	1796294798; bh=R2MFS61qSxivJSQ9ZlTMQ2gnqU+YRqtM76TvqmZaX38=; b=N
	FZp7NgCidFSjC3bkR0tQQHnEHqBNhHeDxD4oU8R1Q5ZQGHmE6YHi4eTHW/Ls4bfd
	XTLqZfqlmSeILOw0lIPjsraZzOkkUGlo63hdbB8wLEwkIUqfCNKI11CDvCnhL6ax
	pVumFuxn4e9G+53uDe+Vc7r5gX3X6BSlVR0TI9n1C/Weo4ZOr1DTynxBohCxtKmu
	i60VC7g7Mp3uA9/sG31f1XgRc7GBWMxJCnvyxB1SkbhxPaC0p9L4P5NtvBjv8gGP
	CezCP8f9ZxzU8j6dpUSL5TzxrfQCWFkB9DLlIXWMfLQ4Ow5XARIBkL7u46xvDkqY
	eT23G+dpiETyoWl3qXNxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796291198; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:HDwyxdhVPmSJECkdJ8B7kLe4wjjJmgaztXJxZOFFc353Cte
	WOL6DcX6H+MN7mvqEu4me5UaXHkRKwEFZ3pcTh9Hr1h6n8lvU8wvDs0j95jXqDUt
	xNNqPS86LVYz2STmfmcKMgAaqsUSs79GivoK8MW2vvXYMsV6sGgQebjgC4MG3CTR
	yQvNxw40RttDuJT6+3gh37ASf6+tC7qrOms2FCQ3gq3289vQShbSX9IgFneRsXz9
	FFHz3P1DJHcwB3Jh50IvDZGusI6/v+sNcEzGX65PbYzCNx06ENEy40NlBJ2juLI7
	mNlVazCv08jBXbJkPJt8NAH0VFleb2MctwwLdWg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nlcIZDL6TJsrobcf/HiDW42XDKfeHJtDywy0e7iEHds=:+cLKFut3JF+M6UY6R2sdW4Bo5T72MnGX2RLT/gFb9MI=;
X-ME-Sender: <xms:ejoRa3e_VELo4VmvzR1D9um-5hK_6V5BKXgMYaKo4RmyFgziucS4fg>
    <xme:ejoRa4BDXfGmnbfhCVUSLAwRpH94QqtdtrF2lRH8_gSvbXZiuztQoqSctTMZcll2L
    ggxSHX5ryT9_6ISl0_F2awRgejFqydNA24gpTwoAr-HcxwvTlc6Zcw>
X-ME-Proxy-Cause: dmFkZTFHlNW8FhhrPdhImTtuReNk0Pu5QRHjvlmdaHUHe5j6GQn/Py14dGzDoEwuvs8sUi
    WTJCNZV7ONpoIwHDTVIXARUkJdce09LGAqReyXYow2Vs6SNGhOgM537eOllFun/glR5iuq
    3NbaWDeHVOz2/S9zeljWmHtIXCJNHny/vQr+xaR5Oj6rYGcb4gNduHlpKRuV+JY4oDbaiQ
    Po3nzZWiuOfuWA65lUBF9F40NSCXSKWvxr/xLuQ+sJNT3nEdTkgb9hgAlhee97ubSE+Fjg
    pVvflVYgqEuo62Exke+XU1CuPyWWt1jCgfv1Ml1tgD3v5jn9qrC64h8Sm+hOKnDUYKt1RU
    xlEQ8/bIEw3hkLMEzdta4KIMzpyYmX1biBe5zx/k/satQEQHM4cJWDNcKpK9lQOZJXIAU+
    LFi3fbl4pFYPaHYPJ6/FxQdQimluX6VDSm6UoJVv1FsR46zLYjhMYSkclGNro8xjhTHnV5
    Dul/ltVZ9JjiGuFB2TQmBs4RJg3MFax1VrI3zji71rllXhMp6xG0O9JzMZI0VRv/enYwLL
    dnJ/Qb5qb4tS8lz+yYE/soqyKwobe5DKXL4jFv1Mhy59u5FmTSkt3IUUM9d4Fa9uaqL3Yq
    08r4srH0fJQasXY0Ad3lS1q9g9rMDFHZBYYmWUDBjS2InzmiprE0gULiPbLw
X-ME-Proxy: <xmx:fDoRaxLBRa7o-K6IJVVMnzOHCHwQl43s9_sEp7kcr7r0GyleQPn2Ow>
    <xmx:fDoRa7bmOdrHA1O7qRgNXVYeouXgjPTfSETseGGEBbLFr7v6SBoZcA>
    <xmx:fDoRazADBWtvLnm_aQNDQ4rqa_loIqwTuVJqLBna4A-sroDCz8wFgg>
    <xmx:fDoRa1ZOJJmsOiRujJpeVXAtliOYY4N381YoURCNbfYMQtgrkZR0HQ>
    <xmx:fjoRa_zGKmg7-1Ml1I7NPnHo4rYzKilvVzoUxihrCs2dgOu_NI-YyA5E>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CE6BAF8009C; Thu,  3 Dec 2026 04:46:34 -0500 (EST)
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
X-ThreadId: APlbY2K1SXY7
Date: Thu, 03 Dec 2026 10:46:14 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <50bdbd4a-53c9-4cb0-82a7-e80315271569@app.fastmail.com>
In-Reply-To: <20261124-sdhi_rzg3l-v3-1-67cdc83b7e48@bp.renesas.com>
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
 <20261124-sdhi_rzg3l-v3-1-67cdc83b7e48@bp.renesas.com>
Subject: Re: [PATCH v3 1/3] arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L
 SoC and SDHI1 pincontrol on SMARC EVK
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Tue, Nov 24, 2026, at 17:57, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add device tree nodes for the three SDHI controllers (SDHI{0,1,2})
> on the RZ/G3L SoC (r9a08g046) and enable SDHI1 on the RZ/G3L SMARC
> EVK platform with pincontrol and GPIO-based voltage switching
> regulator support.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v3
> - Fixed syntax error in sdhi1 #else branch.

Thanks for the update!

> @@ -312,6 +389,21 @@ &scif0 {
>  	pinctrl-names = "default";
>  };
> 
> +#if RZ_BOOT_MODE3
> +&sdhi1 {
> +	pinctrl-0 = <&sdhi1_pins>;
> +	pinctrl-1 = <&sdhi1_uhs_pins>;
> +	pinctrl-names = "default", "state_uhs";
> +
> +	vmmc-supply = <&reg_3p3v>;
> +	vqmmc-supply = <&vqmmc_sd1_pvdd>;
> +};
> +#else
> +&sdhi1 {
> +	status = "disabled";
> +};
> +#endif

I'll move the #if/#else/#endif inside the node while applying to
reduce duplication.

> +
>  #if !SW_SD2_EN
>  &ssi0 {
>  	clocks = <&cpg CPG_MOD R9A08G046_SSI0_PCLK2>,

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
