Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582631;
	b=zH4zCpcodm6ykQl2JSWjoYkOi2iy1wrEZfv61cAfUmXujxGdCzHPtKxNK2j+8tlmTvF/
	 Q7jWJaqLGH76ITUnklFh3rL8C8j+9nPOx66Yk/+2/hArg8g+ykiQuTnIC5Fts7P2eD+2P
	 +KZlJJ8w1qFsjnj7i5UUr3TlkAyXuinsbk5aod3hNUmQZPIXcN+2yuADJKPI6agVwHb6B
	 oRGIcrUHB8znQYnOBBDHcVfnHvxp3wOwj4hkmABdm/oQ/dYonwMEB7FPEoidYIaQYoAli
	 DS3CM10cK1NMWfRsJgEA3VCR90Ck63hMo9TKWQTV4WjU1FrL7Z7WV1qlFDEfZ2kXK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582631;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LIYV+HtKg4MMx0i9f49yq24Vyk5Yu23whs4GQ4K6IvM=;
	b=Ayb0u2GsPRrAs7lA3PWOxumyv1a0EVcDvfqjgwEmAy/xPRO/OApqNH/bT5LA5YkEFNdr
	 tgRQmbprs0FHGlLiZEWItx7RFAWEsz3NIzPY5mmQVYS2jtNSPZF0f0fW2FFnm/uwewb8m
	 NKUUvnhapaYL9kUtzprEsX7TwdYe057UJ1ROLay43hDU6VVPq4L+lXWnIqpf3Lz2VgPTs
	 NQZyRQ5ixWaDuQq2UfVUJLKH4atu2+6w3hak/ATbod9BLFdWVvy4iZSJO7MSrIuafN9dQ
	 cOLiIwH23fRGz92M+S65NnqqRlPrx76LYmZKQ/DZJftoRkZQFypLg08zLx3nFYywVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Jkpv1DNA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G5BOjJjq;
	arc=none smtp.remote-ip=202.12.124.142
Received: from flow-b7-smtp.messagingengine.com (flow-b7-smtp.messagingengine.com [202.12.124.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8B9606A32F
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 08:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Jkpv1DNA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G5BOjJjq
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 9F71113008A2
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 03:30:29 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 03:30:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582626;
	 x=1797586226; bh=LIYV+HtKg4MMx0i9f49yq24Vyk5Yu23whs4GQ4K6IvM=; b=
	Jkpv1DNA5kbOSPo6RjjorORTSbnnwtLbAR/H0uP5NGEtnwanN3DbCi8GTeVZQ4R/
	C+Y1oTNjdf3f8hzJxIogyEk8e+KhGyFdq/50pQ8fCHSVWWVpD7Ig1l5Hnc1FOqs0
	ipHIc9BWwUN3y91gCORopjZxjtSKjmUlZPivjGq+N8TY9g1dirJqaqN/5KFt/9kE
	KCG+kjcVm4tDrlaKfIq2aSYWYvgbq8V0snmh37LfyxOO4WLNDVwsXhvFPGMMd/6f
	FzK+uGUHOyEpNwE4NWJKxqPNbQG5nUPEfZ3v8G+I+rDuwlKIjOhqgn47fiwWJGsw
	egheuBXQ2hVoZvGluCsvAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582626; x=
	1797586226; bh=LIYV+HtKg4MMx0i9f49yq24Vyk5Yu23whs4GQ4K6IvM=; b=G
	5BOjJjql51wRIh2I/veEGU325iY8q6Wk8jPQcNdMvZfuYvSmp5/tuOI8PPnqTEE2
	U/gzEDaxbjUHd+B2X0u25psoaa6I+AVPfH09ol3KOrgPSLJDG9KzThySyhkOU03l
	NYrD5QFjhTEWrQorBjisckD2Z0bwZgyF7kjpjLKIZoPsMg+pEPkD42WkC3/NEgJw
	qiEfIEpoZE6EfBxkDvR5uyZbDL5m7wYnNufe8kapXaw9b/HS2y6shcoc0DEKQAo5
	3CRGg8fpINJP2XhHYcmK37TTe/AIozF0Wh69cC7cNAnc5ItvbwTNsSkwiGCsQW8a
	qTnneyI/1Af2C6PYqC+tA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582626; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:XRNE6TZeAJ2iYqt6PV8Z/gcVcWg3g7AGw6kR/u0J8v/uf3z
	/tJe1uEpSRa/1t+7KCgj2kchOleYmLFOxqHR2TFiktYEH+WGu499lrb7YyELXXZ2
	6xWwxdASbMyHlUWSVkzNui7GzYk5ORXawVdsgPk0d1ERGmkts9AhyLRazay0cnAD
	nEQ34NJ4ed0K+3w5clnuxsRgCoOPtmorddemzNk/GgEQE8NUUdw5bnjAQFVm6lOF
	iPZSqIwxycdsba20V1zTvC1ib/TKZT+3m4t++k6JaJVWlxg+zZYd7QLJtIIAIx5z
	vXt0FgrRf5OUbXjq1xMGkjbinBy9a/MVmOmOHtg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mfR5kk66Ex7wjRattcnKw9bUrTnv5A8cs2pkROGk9A0=:3YgPtJxjUXPFTtEBZOWQRQXxTpQsEGO67z/Z7HPN6M0=;
X-ME-Sender: <xms:H-8kay369w_FbyWjyaYLtFcBtvotlkR-FSoCyODs-3fz5AFnw9Xrfw>
    <xme:H-8ka_7GZBoHD9U1AqSrfjBpd-izv5q0uAFAPVX23hW7DHKmyX15Akv9AM-FNJvQo
    aTJCvSDQOiFp0AuAKl_KnhlY0pbNylyQF9YamA1nL1hB2RnMEtDNJCs>
X-ME-Proxy-Cause: dmFkZTGjNSb0ZNUun38kW3s1opvGMgi7mqxV4YUeiaiykD4EbgTjKaL2j+D0E29M3s58qw
    nakacQce1pQYMFk9+/rPO09r8tJhUdAkuf/wYaSFp0Uy/I//ydGMFmseQ4CSyOw920WXEH
    pbvKivMeRjeAIO7Z12661rlJu/CiXtFiJaMqbm0WehKg2ur5ZaXGSs8BJdVCWjoIZsa9vx
    SUg3ZURauHwxu0L5SR+/1fL2wnMLuy7lTyFte+ZkXKEuGfJYh0A04VwP3EwdvHn5nAzLgC
    G/3jEXEtvC7L1kjrAd5u8irUH9PHBZNYaeO7c27HlrXqV7LoV6HiTkppSzkZyBvg6/vhL6
    x3MtDqZMVmM42EuPA8XAqYsL99h2cB1jpwjrgvOnm4QMe0Pfyd58undGXMonMLDQMpxmMu
    cghz4aO/mZlna7KrX5h5y9LqW5SlTU7wSA7eKR5c4LBFWE4ieoGMLgOiNJnAEWPGKqd9ZY
    SBnCeQoTP76AMheQbCD2wlqBJqaIWeTloCYLXb+C3PqwXQ3pkGMoL/J4Dw+8hZI3Toehlz
    WEYkBklN5wgoRagwYd1D+2PfnbFS4w4py8DuDSYnNM2vTzBJA/HyFmLgI4rKa3b1kD8xz6
    lz5Pe20d1u2Eg2sya0ar6AItG2AzTIPjAdMjtqp+ORPWX1OC+mJkt3SQXPLw
X-ME-Proxy: <xmx:IO8ka_WVLZHuxDIMk0y-zb9jBw0Qqj-IvIsma3oolGncVsJOTW6FcA>
    <xmx:IO8kaygWLwhMSpf34vF5G2IuuPq-IRBMKosBDNVO2au6Lx3Hqbo7OQ>
    <xmx:IO8ka6bV3PT-q_DV-gFZ1KreMWhdxF3hKPg18Zl4z5hU2gNSazD3gQ>
    <xmx:IO8ka_of0JFTIkiFD6EDcf3rWP15S9wEYAp8JB1fIE46udcfGMbWaw>
    <xmx:Iu8ka0W3D8PsULtr5Na2lxqDCDfzbuANcJTy_go6tV1vkUI5ww-iOaJa>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5D48FF800A1; Fri, 18 Dec 2026 03:30:23 -0500 (EST)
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
X-ThreadId: AoC4JuJq4L6w
Date: Fri, 18 Dec 2026 09:30:03 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Message-Id: <3811fc86-a7b1-45e9-9dc8-067757cd5318@app.fastmail.com>
In-Reply-To: <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Wolfram,

On Thu, Dec 17, 2026, at 12:43, Wolfram Sang wrote:
> These SoC utilize only one interrupt. Adapt the driver for that.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Thanks for the update!

> Changes since v1:
> * handled get_match_data() returning NULL

Seems you lost mentioning:
* use match_data to distinguish not of_irq_count()

> --- a/drivers/watchdog/renesas_wwdt.c
> +++ b/drivers/watchdog/renesas_wwdt.c
> @@ -30,11 +30,23 @@
>  #define WDTA0ERM	BIT(2)
>  #define WDTA0WS(x)	FIELD_GET(GENMASK(1, 0), x)
> 
> +struct wwdt_of_data {
> +	bool has_real_err_irq;
> +};
> +
>  struct wwdt_priv {
>  	void __iomem *base;
>  	struct watchdog_device wdev;
>  };
> 
> +static const struct wwdt_of_data wwdt_with_err_irq = {

wwdt_with_err_irq?

> +	.has_real_err_irq = true,
> +};
> +
> +static const struct wwdt_of_data wwdt_wo_err_irq = {

wwdt_with_err_ecm?

> +	.has_real_err_irq = false,
> +};
> +
>  static int wwdt_start(struct watchdog_device *wdev)
>  {
>  	struct wwdt_priv *priv = container_of(wdev, struct wwdt_priv, wdev);

> @@ -97,6 +110,11 @@ static int wwdt_probe(struct platform_device *pdev)
>  		return -EINVAL;
> 
>  	wdev = &priv->wdev;
> +	of_data = of_device_get_match_data(dev);
> +	if (!of_data) {
> +		dev_warn(dev, "Unknown device. Trying minimalistic feature set\n");
> +		of_data = &wwdt_wo_err_irq;

Do you have a use case for this?
Nowadays this case is mostly triggered by fuzzers using driver_override
and manual binding from sysfs.  Continuing here instead of returning
-ENODEV probably means the fuzzers can report a later crash ;-)

> +	}
> 
>  	val = readb(priv->base + WDTA0WDTE);
>  	if (val & WDTA0RUN)

> @@ -143,8 +161,10 @@ static int wwdt_probe(struct platform_device *pdev)
>  }
> 
>  static const struct of_device_id renesas_wwdt_ids[] = {
> -	{ .compatible = "renesas,rcar-gen3-wwdt", },
> -	{ .compatible = "renesas,rcar-gen4-wwdt", },
> +	{ .compatible = "renesas,rcar-gen3-wwdt", .data = &wwdt_with_err_irq },
> +	{ .compatible = "renesas,rcar-gen4-wwdt", .data = &wwdt_with_err_irq },
> +	/* error_irq is routed to the ECM module instead */
> +	{ .compatible = "renesas,rcar-gen5-wwdt", .data = &wwdt_wo_err_irq },

I am a big fan of code that doesn't need comments, so I think using
"&wwdt_with_err_ecm" may help here.

>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, renesas_wwdt_ids);

Regardless:
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
