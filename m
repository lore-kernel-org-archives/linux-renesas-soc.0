Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807016;
	b=qC4zq/meIw7VgfoTXfKUnpcyQeTySRlXi2iXnr9aZx8ZJOLs3xjrhLYwhm65KzjqCCcq
	 Nd2Iceb6dGcWJOs35vwJU3nnFiitE6Nt9hU0JsPs3OTVKqjeZZgEBGLxK1R4vp7yjTXNT
	 ls7CF7UU7IxnacVhUI4ncqaUePsN0UraOBT1TIkq7QjdAYvUOLzVBOSsstdbmkKo+cQpq
	 xdquKvPqRtINvjz5UKr/ojo88TB/Xqp4FFdICLGyTyGCTSexsB2JmR4lRlIQL06wv7HVU
	 bexFR3dls4cnSza7u0pw9ZpkxArauiRs2rDrcgfuaE+UfJYEEGw6RVa9yLfxjRrDXtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
	b=swynHlkT1dUqC9VWOhiJn5koO4/K1yhACG81dLlJgeX3gD2G9U2EaqYqzQrhWyhqG35o
	 YyTzdeMx6KtTR3DgJVtNCGgw57oQDBuEB1/j3kqysJt+g/+ulDlM9/3qi/xcPmO6elLkF
	 v3a89sl+GdsjhaYgejkt4GYi4LCrbh5DXp904OYhVU/UWOrco4BF+TYSCbPJP3S8T+MDV
	 /w7mMHDYzzjIolahc4RHH7dsXyb6d3ABMZ0ZsGrpUsAzo/ifydffN4H4RQgAquoFDa+U2
	 HpvWXhJ552uDUyZZ0VYT6A8AG1xfEt3GP0hxnr4qRswML5QwRLO0bSL3/ZDthD8SOEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOzjOlUj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2AD606A31D
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 09:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOzjOlUj
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so445845f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 01:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807015; cv=none;
        d=google.com; s=arc-20260327;
        b=sYyZ1n+EDqj23FYFtKknwieHj01ScpNSkoWK50PRk0xg4x6UFFIvwc5ZkgAbdDBYp4
         ovFXPo7S/y7Fqq8bGkyssFffT5KzjWewyZ8XwIItxxYG9GYRUovOd9YJZ6/T0cmUXt5v
         PEAEE/4KejSWghJtzXxbqCADecEEQT+xXEh/LcTGFatiWuamOpiuF31rApml6YIH4w0w
         paGNnS3qgd0gy6Oz5EuMn3jhHzKnX/KEHJ8Vya4ui6DQ9cUd1FUl6LtkKeU8+WtqooVL
         43wepGsIz7vfqNbLRc/KnK/nd+YFnKy8/G8ZCWjOqyZ4/u+X5uM459jinuXrIbYq5zfb
         bqZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
        fh=WlNOFFj+17lOlD81TALJeHkZq9QGr7MqPZ3i7pQCvpc=;
        b=k3mZJK85xYkfLw++X2BXk+J5f4htbhSruSR0b+hgJCSJrZ0/3EsBBA8/P82bqq6qwG
         jPYk4Xz8naQhHerzrHEMPZi5Knq2aSC/4PJu3X4sjU6j7lJP7xlqyUGZ3ErD39ezbnTz
         OOEl02bLBLeO9NlBKjGr4vwEEXU79a+Ctb5hEE1nz1BOOUQXiGwU+QUnBhBMLKl13UAc
         yicyBgPaw6gytN9rJi9PWje1Z4bRjQ/t9PLeEd2vdaaZMnuK5NBA5O1XtWemNsU9d91g
         g+CQUiPekOEcD5qE/8kwVblayYcuH5gJ4g6aECzwBqB8eV41oMjl7oMYLNYWR3BKgYhe
         TQ/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807015; x=1797411815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
        b=zOzjOlUjTKxTo8RING25AXx6+hvdrBbBHjQgo6GXOS5UVGDSnrV1HNdtRd0kILzIf6
         aghLD5H6LMAW7sHNZBoaodUlPffEbXbU1TAFOK+shFqTCdEReizeuFs26b+HN0HIXQbn
         RtCkPfSWodefZpOiwB3kEQlk9cnadtTQBFmxyqZP68PONgrWRQ9UXlsFIaNyblNRSKmS
         DRc6+tsF8MpqOft1sfse4x06dfTnJ6cLRYgIQA0DeopTpmsK0NGq9rb4fp6s3DlW1I/7
         rzENkvPMXR3qYdMOrhz1SzwHzW/steusp8pC7scsXaz8lDx0syo/FIfZ2e73fQlp7Ymj
         aLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807015; x=1797411815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNPnP4Fl/Vr8A+b7fxLitNHfg9xImfXD33Pzc01aTRQ=;
        b=SfDo4v22/2GoIUccltgwhltKfPT+0oRphAMb8cmfeJoqG0l7qebSgqkhK6mZoPbL42
         9jMVYymUCMbL2qk6RLPnJPnhXdJILXPPJ8wU3o4UpDwruWKDIStY4atKCtVeyQBSEwfO
         sgchP5tNALasSmbbEBrhW3cm7JsfD8265SDclGnnguUAk+STV6zxcWj53fRSKqhRcz2Y
         fEdFHmCKjHzZ/6561KARHnG+6Wxy1zm63pvkb/22uwynSO6p+gKUzOu6etvEq/YcXM5v
         ncduSJxCkHh7rs/jqTq3W1nq6EqbRbwTQcBMWpinl01DK4lvvfb70zcSeea0f8MArQUF
         emWA==
X-Forwarded-Encrypted: i=1; AL+hErHHT+KX2xztwjrv+KeOq1uEFsVycim/zQknuu+YfkrMrFGj05rtEj3tL/sLPd2QreKUbd4XpmoPwW8a+W9cFgjFdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGidhpqKrkUlbX7mNsANjFetRVpkrTn/CjT5mPSYfKRMNKP8Be4
	Nba93H3BcgRqE0Z+V3+LgKgB/bUSgMNMGOZa66ZCffVTxj3DLcxncWQOZA9qbI4cHbzVnLHKvjF
	eV94O5AvnJINbfRl7Ytc6VSHuQO4ROR4=
X-Gm-Gg: AZFdTZfd2W0GwO8sgqxEIN5NqGXfIdW7s9KhpkhpdxzOj8Biyr6nCZQr6Togm0S0gHD
	yL4Ve6HYvlgYp+xxFMKOlV36zTkw3m1sCMWrkNgmufCRX4W7WrN7K4+8zQly07vMPCb4KZOa3fF
	9HNtyaFVAz0Qc24LjCppeDze9rZyPYWLP7CO5uh1e8IWih4I3sO+0woa+wzdw8eLKU7TJczMN9H
	21EVFTYj/4XXNoPk2lRsXIAfShxqnLsmFM5Efyu2byk+hmJZwmLxdiFlmcp4P7WLn0zv7ZDXEu0
	JfCNVSql63xEkGcquziOnVvbVpfObM6FFXTYT7Hykv1kqLcURZoekdbI9evgcVx56IUM7mKaX1Q
	AZX34dvtuWr2DJqijAeAqJBzPiT9lIawRnw6NUdmw2JxJyF5XbMmbLf0nbzL/v38/kbMoDeA/g6
	OgAFMB3Jz/DSaScacLm7Ovtf/sSbvPjG1rMfWPnalNjkCSOi5sGYyq6PGwNOQt
X-Received: by 2002:a05:6000:200f:b0:4ab:f0ca:853e with SMTP id
 ffacd0b85a97d-4e04b4a369bmr3399729f8f.10.1796807014351; Wed, 09 Dec 2026
 01:03:34 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 09:03:07 +0000
X-Gm-Features: Aa3M54o9wwq-rQAsGDLscTm_vStWwwkIltz17f5PxS1RpkRTAItiqjGXvjYKsSU
Message-ID: <CA+V-a8sFYFGdRo-huRRH6UzCvNo0MwYAPOMtyKchT6wSRYDoew@mail.gmail.com>
Subject: Re: [PATCH] clk: renesas: rzv2h: Select generic PM domains
To: Linus Walleij <linusw@kernel.org>
Cc: linux-clk@vger.kernel.org, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> The RZ/V2H CPG probe unconditionally registers a generic power domain.
>
> With a board configuration that selects CLK_RZV2H but leaves
> PM_GENERIC_DOMAINS disabled, pm_genpd_init() returns -ENOSYS.
> On the RZ/V2H EVK this prevents the clock and reset providers from
> coming up, leaving the serial console and SD root device unavailable.
>
> Select PM and PM_GENERIC_DOMAINS with CLK_RZV2H so the driver can
> register its power domain independently of the other SoCs selected.
>
> Fixes: dd22e5621749 ("clk: renesas: Add family-specific clock driver for =
RZ/V2H(P)")
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> Helped by LLM.
> ---
>  drivers/clk/renesas/Kconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

But I wonder if the changes should go in drivers/soc/renesas/Kconfig
for consistency. Geert's call.

Cheers,
Prabhakar

> diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
> index a02ca6b096c0..1257beca7aad 100644
> --- a/drivers/clk/renesas/Kconfig
> +++ b/drivers/clk/renesas/Kconfig
> @@ -274,6 +274,8 @@ config CLK_RZG2L
>  config CLK_RZV2H
>         bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
>         select CLK_RZV2H_CPG_LIB
> +       select PM
> +       select PM_GENERIC_DOMAINS
>         select RESET_CONTROLLER
>
>  config CLK_RZV2H_CPG_LIB
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-b4-mali-c55-renesas-clk-deps-dff1b0ae6f8c
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>
>
>
