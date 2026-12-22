Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932074;
	b=3CLt3dIZYGG8gOizcJdrfDE54L+SKhMWyToKJCQ3tk+9CSF5hed5pkUK9KGXj+8OX+Fx
	 ntl8o7+xK66elTVmoWPw4P2uNJPEUW3r2CrJT2nwa0SdAFe8H+WjSHrpLt71RfJdZCFN4
	 hWlPMzI2wXUDriiQROqY2L9Sa9ldi0+oTsjJRDiSlE72Fa6o4xxfX89F6khNZ+/0Lvf0i
	 SgmtQgI5ldzwsFbQLiTuRSTfDSOF5KMHUM7gck/ieTNtNQ4XbbMsGRVWEwM/5nONzEqyp
	 8MWlsnKrjPUcMYM5iSE4M2nQ8urhH7Tnu0p8nIFYMtVGGRg8FKboC4uPXz7zU6uf1MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K6yc9LtFFAlKSuZH0mw0p76+ycRF7w3drPYZPlpSkVo=;
	b=MgFOK/VF6AYjNux6a6QtK5LgpZllrpXZ4ElZmNqM35SebPPI6QqRX9EQyO5ztDKu5iz3
	 Uu9UWOOcK2HBFeBDZ9knoB2MqAY68/4cpFm3WICa9yW7om2Brq3RTlw+rmXcG2qIodg/j
	 mfytlIPnX1kt7BTJVHPmCb6uFNO/WPFokrsW5wIB1wVI6kZdC1liJ9Xr39JuM45VujM8C
	 ro3fpcXxSC/y0T5lyabUuCvjkvkfnVspwnCbwqYFhRJa9zbIleUNZVyZB3t5Ll9yEebpj
	 KuRzzibDxRYgYWB1BFZ6uDrXtcBl5+A5nOTUwIAu5k26WTiZYb9daJEiJ7MG6rna7iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb7SLabq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246FD606A31A
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 09:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb7SLabq
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso554565f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 01:34:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797932072; cv=none;
        d=google.com; s=arc-20260327;
        b=nHvRP7OjzQPODCCBR0d3qN22CBVWxTF6SvNLBcg4Vh3oOxdG0kyfsFk/HtilwAP79x
         jy47cywsQJL0VCWMNonudNimvxCE6rjn8GdtPQrm1dQLUPFIBeZvvvnIv8JBmkrR9Mu8
         5/v6q2rqLkU4dN9pXw32fzVqQ+E7y64103qMDDo3vPREKsBEggzr8qhCIx12eWLkWVI5
         ldu/m7KUpuVrYnGEGRDIHGE1J7oDi62B7AzRUksT7Xt4s7ZRxIKcPjwKD6w6nxl4tQkg
         eqmwPAU7nseeDmjS/DE+Mlr+QM4nymuwDkoYzsC0i+x/ZvY8w4WCtdC8PEEuYm3lYRTp
         ZBxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K6yc9LtFFAlKSuZH0mw0p76+ycRF7w3drPYZPlpSkVo=;
        fh=O6agYEl4qUjNSwsMbQ3iBIaU8yXccagLDuPI2MbmjjY=;
        b=CbaedVIBeBsK6jJfp3aBMuu47+ajwcZWDnsMBM/3xuPEsOfaax3lfE9oXYTZXXoAEx
         ZLlHf4y0ZYXv+KihBaW6dnze0Su+4poKfkb9opK3ADROYWj1K9VgQVRQ/aFGJOiaGScG
         mWXUYQaWHSmMISh2Kv/qevOgfsCYn6qOCvLPIwGMNvEo36pz557j+XTX4js1RlyOHfTw
         T2ZvE9ZHyyN2HgV8F5ZZ3Yqer5FgdzrG1fEqF8lK0VhsD7xux7tqJtbnbGRDcSJiN0KB
         L/LR6WP95l44jqdam3V1o4TQuRDaEudp7xFDcGeyTlbDmkwTbU+YyylphWUXomTUww6Q
         LvQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932072; x=1798536872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K6yc9LtFFAlKSuZH0mw0p76+ycRF7w3drPYZPlpSkVo=;
        b=Mb7SLabq3a/HfO1uD1DrzcObdII9KHYK6/A387wYCSCv2xqDJm7FRf0MtWwbCOa/SJ
         jLYigusws26h2OVyCMEEHGxJ7hFVEIFGxQFfB6HyvEAq0505Gr0qRcNUNrlW/KqSO8/r
         4+bRwjKApO02DJymkSPRVpRiigotmWGzr0YqzAyoj45qU2G/3slX4ODqWLBSLMT5bZFM
         OHwUpDI9FBoDRhItWBs61LwZQ4yL2QAzbCB0ZVB/dQBHtMbdCTja04Grglfr2dl2svm1
         6VosunqnRRwQvE9JJnybkhsBzT13l4w8RYqnCqVaMMmJOzE4RnJo9bb5rfisp3rM25o2
         o/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932072; x=1798536872;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6yc9LtFFAlKSuZH0mw0p76+ycRF7w3drPYZPlpSkVo=;
        b=lWHo7JZJNkfjzIrZi2rna7s5Ig7POts1t67aKQ5XcE+lcp/k/ug9sdgbde/Zs3ba/E
         Psbcfj6R2zu8mAz2imedGroTNsXKO4x6fYSAsraIJNnoPe6pRP3AIEkNEyVltRHHd2Pf
         PeHJzAQAGzQS2Y7wj0KvuSQ4nh5raEO62gBxlpWi6aLFR/GfspVXaX1LldbC+Dt3a7tG
         tjT8nPfxH3+t7vDxNpmVf9ECDd50f0enCRvTsr2KLoqcr88fJBcKQbEuqgq+FkFLhqG7
         1KDTAuVvRYOly9k8BanSrf6uOYVqu8PaCSZZsf8DPYtMfH/vJ+unUGW+7VdtxzRKWPQ4
         0P8w==
X-Forwarded-Encrypted: i=1; AL+hErGjfhGcb3m7KOq7KrSBhdoLy9YL26GufQrVWZhMbyveJn/Dpt+AD231Ux6g9qpayGoPAjs8/EcOMrVhbTS+LChl8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFGUmS7gyFXbGM6jmg9jxM1U7N34B010U5R0f9Uyer5RiAdfhc
	fXJQtBjCk4yDdIsWQm55Zpe25Tl8mDnFmsO0ULO+OIiC1aNziNVhgHsjJZC5IcBeZ3h6KouZm1B
	dYBaTQfZ4tQGcGskxGrCNP3P3aspah/c=
X-Gm-Gg: AZFdTZc1jaCWUu4b4ZmmvM7fPAFIdTNX5B8otb5ic7VT0IXnSAXTnmwEUU18aq0L0aQ
	mkSUgaNb1ZzZLp6/rI4b3v0VjiJDJ3LLu3md6hzIIWO9zLJz5LuoscLZc5GYqXqo2IjwGQkJSJv
	lysPHW/S5RQyJ67ELTm69Ix9VXtqy/wsf8K1s9h0fkh5mzyYWny5tcdQnBu8jSTPP6bMeTWV38Z
	T/Tx8o6ew80sYklTSh4fD+PD6jtOgsdL+V+MH9ypDVG4aH3My900OYpZDBwMIfKA+YRJIGYvreA
	Ps8l+da0NJrGThqEB/ZIE3+nNv9DjnLtTX588gKuM0EzWSqi3MaGiQjtRKPWHzEgGr8vnfzaIVh
	rwNW/iyH4p/ztXhjkSRRjwKVsWPC/SI1vEAh4CC+iprzjz0GyY2oAo3rx6ATerr7ZpaRYxzLKwP
	QFkpNpf7xhbwuU1cEz6qNK1MM1gDWxpxhFCUPwv0uW+IYm9WJAb2zv45m3zHGCMLsKk0q+kY/vk
	ma+dMTkgA==
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id
 5b1f17b1804b1-4bdcf895ad1mr25709835e9.8.1797932072235; Tue, 22 Dec 2026
 01:34:32 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-rzv2h-usb2phy-cantsleep-v1-1-7d6577cc7735@analog.com>
In-Reply-To: <20261221-rzv2h-usb2phy-cantsleep-v1-1-7d6577cc7735@analog.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 09:34:05 +0000
X-Gm-Features: Aa3M54pxIU5-em9Mg21ditPZY2Qrd9VtF3bcvrxrKv6BRQFFi52fUI7ohVPjU2E
Message-ID: <CA+V-a8vb8=AN5YpVxJgf8x9SV_R67_hjp=vJO5q86S2w0Nqt8A@mail.gmail.com>
Subject: Re: [PATCH] reset: rzv2h-usb2phy: drop can_sleep from the regmap config
To: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, alvin@pqrs.dk, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 4:19=E2=80=AFPM Alvin =C5=A0ipraga <alvin.sipraga@a=
nalog.com> wrote:
>
> The regmap_config for this driver spuriously declares that it can
> sleep. Actually it can't, since it's just plain MMIO through the
> regmap_mmio regmap_bus config. And regmap itself ignores the flag when
> regmap_bus::fast_io =3D true and there's no custom locks in the
> regmap_config, as is the case here.
>
> Drop the .can_sleep =3D true. No functional change.
>
> Signed-off-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>
> ---
> Flagged by an LLM while I was some reset controller driver auditing.
> This has no effect so I didn't put a Fixes: tag.
> ---
>  drivers/reset/reset-rzv2h-usb2phy.c | 1 -
>  1 file changed, 1 deletion(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/reset/reset-rzv2h-usb2phy.c b/drivers/reset/reset-rz=
v2h-usb2phy.c
> index 8fd989111ea4..a83d374328ec 100644
> --- a/drivers/reset/reset-rzv2h-usb2phy.c
> +++ b/drivers/reset/reset-rzv2h-usb2phy.c
> @@ -119,7 +119,6 @@ static const struct regmap_config rzv2h_usb2phy_reset=
_regconf =3D {
>         .reg_bits =3D 32,
>         .val_bits =3D 32,
>         .reg_stride =3D 4,
> -       .can_sleep =3D true,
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
> Alvin =C5=A0ipraga <alvin.sipraga@analog.com>
>
>
