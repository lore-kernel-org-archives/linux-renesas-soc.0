Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294371;
	b=kUEOcuGG/VBZBTmW2jxQ8aTaYQl7JQiHSxa+pnYmme26nhEuvdvBPnrzsuUiU+T99pf7
	 3ZAIPDE8M3ZS6BmluDnd+gsQUCsHWh4Vs4mBIeQDKrtKbIhqmD9XDf5XzlXNiCEbs2a77
	 IEk/KDrJ4epBKOkUb4i0KdbkvMKeHjyg2wjSUKd83m8vvWKKEnxc37Llxvxg5/YXdHkx/
	 ktINPBGLa8vA0wgH9of/ftZSOhx1t2Cs03P5rKpYwibtN9fYgSTGJmyWbkD6u/PkS4Zp6
	 ElKMAnNPOhCvpq00Z9KkgYTco/VhbqsmLSp0pL8DY5sxh+3TuTDioxixpbh4Gk9pNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294371;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=VMY+LLqyQ6PPXjxpkEyeG0vWXFfasZK7ljNeMqRq1t8=;
	b=IrTbHtiMA7Kpfa8+zfP9tZcxYUWWs6UCI5daqcqa+uytSKX8ncNGZCjnx1835ZHfVSEb
	 x6C+HuUepQPBaDuNaeraIvZjfPcEdD/Zb6UnRTBWZwOdVAen+9psTVuF9LuYgt57gvMTc
	 7E4Gb7skPfsRrppM9lw+dDI9YxdGIpqCPmGvphxpjorNd+YyAouGzNeyXbLpij2zF+BCg
	 0wT8X8pmaUJBZG7J4gkZBjXBqDOWI/TauCZ8dSRYB18dWProyJD61cjvZFH1HXkQz5iTW
	 8bNjsCCZd0SJxcY0oyl40qSSmjULKnJwot40YRcvC1vdkUJ8IHPzQhvE9lw4LPjZBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068AA606A335
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 10:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068AA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-98301b325c4so4278641241.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:39:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294370; x=1796899170;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VMY+LLqyQ6PPXjxpkEyeG0vWXFfasZK7ljNeMqRq1t8=;
        b=VEpCdIo5NCVNTcbeNEmhArQv0blXDf4MKV4FFAsM9WlVmX99D0s9kymg9PRu9Jow8e
         nbWMN7lyI+OFkFYyuh6pvhiqodJkYrPTbqZHLh28Ihk9PNq0R7+GS24WYQmbQj7VGVA2
         ypF5sOr6z4KWfGfLoNUMUf7Z2fAINdGeYt8T3MzkxMT4PSAC7ZnzC4cZf6YxX2UYqY+6
         eL/h4oX5d/xtgHbDkiqpnYWqOckhH2fpqHFDc4hJB1PiA1nTiPSf97VerayydofqWfT9
         26nIRX5M8srkyDzNuuzvAbjdNbnrW9EW4TJg7GFa13LIMNPACuZ8rfFfG9n0ggJy6aNV
         XTcg==
X-Forwarded-Encrypted: i=1; AL+hErGV0hLbO3pQGfAHbLzVN8sJB+u5H7YZjPFIOKkUivrEJL0qXNkman4kxSbpqavLBUIwnxtlUQZYuu7A003FBlcRMA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/mL1q0oPyz4O4i4fWV9BpQhA8hG1SBR48ByiceqrrUou61pW5P
	/bjmT1R7+L4qAZCQfNZEkvz+wIeHj9339ZDHL1COOuCBtac+fgdEaPcWPnoAHCqs
X-Gm-Gg: AZFdTZfMVoxg0lOY6Nv43tON2BHcr4Jaxap2etIITURltF7BL0vTqKBzMNAgAd6NO5E
	qWZuKXC5yeOYO6fR2qC6PfcwMrtUeyjdAr3ImmCxJCqt3zZ2wrZGyYXdbEssfyx5cs8hlxBQwTR
	WZDKR29q/dfArvIwkn4QOt1vyMF2y9WvjweEWWAz+GGyqsvuKHbqLIo+Rc1OF9BlIMZctkuz3yR
	XBLcA4jS0DXNZszS2TbaDmMPXX/cOwj8CrpYZzXI8eZ2rd1CEHqqz1a+cyjp1BzTItRz5D1u01a
	UkQWu2LjHCHZHV6HQKvswEQtRnZxlhcqNe0Q4CrC56vZaYKYX1kuhS2kqWIoq3g76RXHFq0DznQ
	NwzqItPj+USztGuwrCqib7lgOB8xbBXGpcY4VMcD22vxKnMVoVSrbcdjnyaPmoSn5nSdx+V6SXx
	rVZviHfoAg7tMZBsQqJOd4miXGBdK+Q0rCMHebW1Q/o3ydK/zQFT8zSnvHw/bo3+BM8sNJQjcGa
	gOSPhCK50kH6cCfKqNJUjQlAerX5/n8LD9nP1ODE+yedDQf073u/pEDV1BRylWB8IVY0056U+Nd
	5gk1WLN+WnE57rxrKW6+6i1O/mDVWVx44tvoYbR189SGe1eYL4WqQtMpeEmB9HEFhQ==
X-Received: by 2002:a05:6102:cd3:b0:7cc:56a:58da with SMTP id ada2fe7eead31-7d7395d630fmr24999477137.23.1796294369792;
        Thu, 03 Dec 2026 02:39:29 -0800 (PST)
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com. [209.85.217.41])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm42643887241.11.2026.12.03.02.39.29
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:29 -0800 (PST)
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7cc603a168fso5407470137.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:39:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFM8Ka2uH2GbmzjHdcHUjEDwh1aNwlOc+CqibP32868EnimgsJIuiBkdB38q7kI6O3SVtiNxTqPHa5ISOJyYSr0iQ==@vger.kernel.org
X-Received: by 2002:a05:6102:3f13:b0:7c3:9b8d:5124 with SMTP id
 ada2fe7eead31-7d73957a19amr26778665137.18.1796294369130; Thu, 03 Dec 2026
 02:39:29 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001094041.135697-1-biju.das.jz@bp.renesas.com> <20261001094041.135697-9-biju.das.jz@bp.renesas.com>
In-Reply-To: <20261001094041.135697-9-biju.das.jz@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:39:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXbUasAYj7PBNNsnuKU81_XfhJQ=fnDE5VNdqODt3CBiw@mail.gmail.com>
X-Gm-Features: Aa3M54px8narUjQimABh0s25og4Nhl4c0Qa3U7WcJ8Snomu3AI-zkC8VSc_MjNM
Message-ID: <CAMuHMdXbUasAYj7PBNNsnuKU81_XfhJQ=fnDE5VNdqODt3CBiw@mail.gmail.com>
Subject: Re: [PATCH v5 8/9] arm64: dts: renesas: Add DSI overlay for RZ/G3L
 SMARC EVK with ADV7535
To: Biju <biju.das.au@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

Hi Biju,

On Thu, 1 Oct 2026 at 11:40, Biju <biju.das.au@gmail.com> wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a Device Tree overlay (r9a08g046l48-smarc-dsi-adv7535.dtso) for the
> RZ/G3L (R9A08G046) SMARC EVK board to support DSI-to-HDMI output via the
> Analog Devices ADV7535 HDMI transmitter.
>
> The overlay enables the DSI controller with a 4-lane data path, the
> display unit (DU/LCDC), HDMI audio and configures the ADV7535 on I2C2.
>
> Update the Makefile to build the overlay as both a standalone .dtbo and
> a composite .dtb (base DTB + overlay).
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v4->v5:
>  * No change.
> v3->v4:
>  * Updated commit description.
>  * Updated license header.
>  * Added HDMI audio support.

Thanks for the update!

> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtso
> @@ -0,0 +1,138 @@

> +&ssi2 {
> +       clocks = <&cpg CPG_MOD R9A08G046_SSI2_PCLK2>,
> +                <&cpg CPG_MOD R9A08G046_SSI2_PCLK_SFR>,
> +                <&versa3 2>, <&versa3 3>;
> +       pinctrl-0 = <&ssi2_pins>;

I think this also needs <&audio_clk_pins>?
However, with the default configuration (SW_SD2_EN == 0) these pins
are already configured by ssi0, so adding it here too would lead to
a conflict.  So I guess it's fine for now.

> +       pinctrl-names = "default";
> +
> +       status = "okay";

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
