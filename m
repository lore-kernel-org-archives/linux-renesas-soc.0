Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228641;
	b=nN7Fkx0tNyatebgoq0HBJF3nF6a1OwD7Pvi6wh/vDZq4Temqm6ohCKFfj9ZLuq4WJPxU
	 lqfIqEgmfEFBZHujSybsI8MYETxE1jYG/Xwwdf5wSEUspKywlfALjwPU3EIKir6rGp8QS
	 bkQ1VPCIpUIuhqehkCuE6SXg9kJkaIKXVIRG8kTCKmPbdAjhIjbTvF4vohVY+KQE40mKF
	 08hIPB+V9kbJh9m9YfRBbQqG3miNzsgGu22PRx4XYkafVlPtG2WIHaeKAd4Tg49Od3zqj
	 ksJhDFBnma+gU3OzeAgkc7BgD2OK1WPDk40IQK71e+keXRpmevEcWGNEKI/okJvH3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228641;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7gIWfH8hvPP7Iu5Rolb4KTUZQCi9VaJurtasPD8NyPM=;
	b=Asb52+bMjSgE16XOM9JGjPwA0DX/CniNioUM4po/oe658bBsV7DtOB2aJzFuYIqc5jI5
	 w53VY79lb+aarHULWJG3FqqtE5aX3DUeFyKxYuGo7w+VH0FAnl+qQc5LKD2LOFn0un8I9
	 weRX11ihmvRplMw4zxcdohJPo+/3qGinxGeXb+5uIR42Df58MNGXj9t3dhz7yMF1s9DeJ
	 Mzbu1d2vcNUMYOQbJxp1/ux0TudrFoKnKeBPWRbKZGb8R51sypY2CW/JhZPgrLSybYRHG
	 HwUMQSwZw7B+ActXcHISGbMgBz9kUnFFz5TvK5jGdo0H1x+ZwxPT/z+klzOkfQARfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E009B606A323
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E009B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d88baba78dso4011904137.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:24:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228640; x=1796833440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7gIWfH8hvPP7Iu5Rolb4KTUZQCi9VaJurtasPD8NyPM=;
        b=WaG6BQNHQtxie8Wg/dgZFKoVpKcF7oh0LHUvR3RMY8shco4u+PKMZZOBbWrrnQhTCX
         ElC9+ti17sxVHmijxYAGM9NpZtAETAb3GXBVLJm5SNE42X5FxsQgnoiKvONB1p+Lzv1k
         ITLsnom+gK4ilwclxCEYi5nY2Ds/KStB4jm6SL8RL6NU0wWfi42Cr7a3nFpDBUItBRCw
         DZCnHUFaQ4+Rt++wWCKqXTTL/g+v1YbbfAZI2bPJEzQBW1JfgrEu0EIMS67J8DlvQ7C8
         xt2j+B99g1G+1TJ2rcHZTMtkO/b1p48uV6Lii6WshxhffR9ZAe4MT4duP2uS+J2+tiQ7
         OW0g==
X-Forwarded-Encrypted: i=1; AL+hErFEGay8mhpTAWiakd2/xzTueqSs/GskrsVkgeKWexk3iIg2XWdUASsbeiQG52hGZCvia9XN9aPmaL5bPCBIKSsp7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0lgUskAKvzZX9xQ8xy4rnJ+m2s+5Q6pSb/pDcMyZ0gpwDw5il
	oRqna2ntnsokCsFrWkGZh9i1E5AmPeQWoM6u51UWD6/LZuB2jtQtuah5mV4Xw/L0
X-Gm-Gg: AZFdTZfsjgKZ+jCC7tZu9VtNixLn+SmxE4SwMfXHWIjkrsZB50H9bbTRQ/gqWAxEYIU
	iyokFk4aMbrledbVIxuC+A3nWBBT5AleXFTQx9N/aVT3jCywLOB3og7YF7XTThdbTB1l/QGEbZs
	8SsMXdlEF/NyjRhQ8Izn9Cxw5GXaAA4gZ9FOrjatya5xU8y5MBEKwvjqfyGKyJTJAR0yyTRsyLn
	RgkTt5IXKhd5okqJf/Vi00JzvEAaamrNTPBrKuwdWvYjtI9TaK6H8847dxjK4PrbPVXmnLjfwqa
	qJqrZ0fOOHJ3YijKj7oWlx/N/Bj1wHXlobDArI2VElnkxSUuu90I1Zxe+a0IFIG9ALiZXWtO1jW
	bT4LuGwmkrwKWv5r7bY/S09xO9P6e+TumR9KS/GvfB3XPZbEs4Oiv7v9gdrwy7iOtsGFz5/QJny
	XD0yR+o7gxk+M7t5wpqWEJltoBQml0Isrv6QzwYre4XVia/xmz5vYLBYOoLGOEmCWnDjt/SBhuG
	4wUREJHOD0+tqty95z75x85MB3f/H4E6bLEuakkqGO7c+4PoWMC9ZVqXMPgD5yqQ7LsyIwH9LCV
	FhoJHIwfB1KggJTnw8A2t2xu5cZ9Ik1fOdgr+gnOn4/ycNOAXNIksk5cq5R9NKg2Xw==
X-Received: by 2002:a05:6102:3911:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7d7396948a0mr25541974137.32.1796228639833;
        Wed, 02 Dec 2026 08:23:59 -0800 (PST)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com. [209.85.222.43])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7f3d819sm42855387137.3.2026.12.02.08.23.59
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:59 -0800 (PST)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso4146222241.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:23:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaUmSrEPvCFbrQyz4XOpZ4sQYCm29wUYF7B5GdWPfu8zM5E2R8mTJC2JXodSsTDgRimz80hQzMfPTX3/IUZn88eA==@vger.kernel.org
X-Received: by 2002:a05:6122:546:b0:5ea:e196:272b with SMTP id
 71dfb90a1353d-5ee8af58aacmr27461533e0c.19.1796228639056; Wed, 02 Dec 2026
 08:23:59 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:23:48 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
X-Gm-Features: Aa3M54pghTErl44MDbl5_4PcQka_GjKHxrf99C-3QPYwU0jt60U2X6sHTuCNehw
Message-ID: <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

Hi Prabhakar,

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Add the three ADC device nodes to the RZ/V2N SoC DTSI.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Thanks for your patch!

> --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
>                         status = "disabled";
>                 };
>
> +               adc0: adc@11c00000 {

Please preserve sort order.

> +               adc1: adc@11c02800 {
> +                       compatible = "renesas,r9a09g056-adc", "renesas,r9a09g057-adc";

> +                       dmas = <&dmac0 0x25b5>, <&dmac1 0x25b5>, <&dmac2 0x25b5>,
> +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;


> +               adc2: adc@11c02c00 {

> +                       dmas = <&dmac0 0x25ba>, <&dmac1 0x25ba>, <&dmac2 0x25ba>,
> +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;

I can't find the MID/RID values for the second and third instance.
Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer
Request Detection Operation Setting Table") is 0x1b4?

The rest LGTM to me.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
