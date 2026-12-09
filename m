Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820049;
	b=pbEwQ9GawvJ7/HrXmAR4BS7C9r3LZ963AC4rs+ZDoA406ZaS0tzQQmb9+k9GdwJke+Ve
	 GHHfT0XN/gg1Z8Gtpp7xpmlgxydfjBytt5qrwFL2cn2lal6xo7T0D77VLQu5wL5FyY5fu
	 Maf7DDcQQafbYablwpGAlFEB+5ABnnhh7J8nFJ43GRThUxcv5dthMIswDbWgA0De8wRYD
	 Kz86cAfFQfjy8wGhbQHK1DhUty6kCmsNWlHEJnf39LVUyjCyVwYdaRtjKTgON44H6c7gS
	 9tsF+p+MOS/qCjEO/kMNqjy06m8aymT2InnAk8anysAoVv/mY+RS5YjnQOgpLG9mEOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
	b=lfi2G/CqT1PAR1pgN14dEJLwpzW+n/Yla3X4smfZbRhcP5krl9HsVKwIacEyjUeORTCz
	 camFCnCS/+wFMdZV+rIwEw0rNo3lo8BIKEBCWxhp19xHBy26rMhUzUPnwjfJuhrnjwI6I
	 f8fP+rebfVAhm7/oDu78KhvM8z83LAOFT0pEqHdN5j0kbT2rDyYv8Tf4gZRR8x+ptYSKx
	 hbRG4npSgWcZx2k9PzDvaZqCdqQY9zQkCnPvKhVWEfpAEwv74JQhnbJP7xtaSfWqpt37C
	 Vfjc2Ajs/h27M3w3cuKRQql9tr4YGwcBj/0+MXp2vYp0hv4w6nV6hc1cbd/4hmR100g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uu3sqRz7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686AE606A32F
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 12:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uu3sqRz7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so493557f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 04:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820048; cv=none;
        d=google.com; s=arc-20260327;
        b=KuMzYSZ1oyLyuenVM7uE6bfClH2X3H80VNBLMfkZ/uD4bC4Jlfmo6JeLDRS78nYOXe
         ezYimg1+oBwiUtA8AyLm6P17zatSKP5ngd4gUHzB5U7c+rzK6SFyabKBEAfqh2Wm3l5P
         gb46Pt34NqbwAsKEhQ2ewH62EzBI9FN5IkPHRrmUr8iaXyf9AhdWXl+Juq3r1WiWg6K3
         gyD6uv9I07hNGKuluS8OHAoDUmDnl0HkzjY4Qxfzh+H7wtCDcC6mg6qQtFLzPakB1yiu
         bJvSrHUkwfk9lajSaGJGIdBFcempI9zcTznPBKD9PRdUlyYkWliW/jodQTpkWzMIdEma
         qrgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
        fh=bYvouuqyv02Y04ER1+bMfMUxN4pHxt3zIGjZ3FrqVR4=;
        b=dY5UplHCjFLNXdQ65Q7dAHLRfdJkFhY/f879mQ0pinVDuFlHcte6tm/M5TZrFuzPjn
         DQ9qSKH/zVTVMTnS2vC/TNFDT+jMj5JVDchmIS/4lP9wDKekCbhRLXrflzGX/w650PyJ
         /9DqR2M0ruVFwDFEcOXp/vzUSIoTF2lscD64OpzECFZ7gfVagmYQdkzFpCayURCcfqHi
         I6w54GzrpDar4o7JcDofWJtVaLz9ikfvAAA5qbYoydyGwMPTU/Y/dTjC2QwwPMGfAy5L
         EAvsrn6BQrwKroGK41sUBiLSvFQonba4zcpmu3ra9h1nz0JiEUU2gua0PjK1u7HObMh5
         4irA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820048; x=1797424848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
        b=uu3sqRz7JseniYSgvIKxogSoXWCLNTiCdC4i0k43t7LWmjUQi3JUmzKqaX7TeAGrhg
         LEJMFMQKwafGOG9q8OpmNje2MekPisfymkql9yTnblBkjEXUYggg+lOQZfXqfdSPXFxG
         vEEzYCdU7fF+cj86x4jshrdfyGxDImtBIT+EO/xo7O5cit2jbdvf1G/0R7dqpO4yDX68
         32d8F0upjnmXKZkOeYa4FTHe26OOthZ2q3HuqpTuWhs7I2zmZXMjPqfHQz8SnTvnVCiD
         Pfy2wi//teTEEwGpz4e+e3F+ny9M7a5jnUAw2pL8hX4CaP8/tHnyq8t4YGAZFycAYyDN
         IL8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820048; x=1797424848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7EXML59sYAWftMSlxG6DuBN5900ynvHio6Gh7fNtD7k=;
        b=15/avyIJS9a0GoFQqyA6R83m3MgTNgc/E0WTfhBTTvNw9eJ6FE/4DlyXYpZV5YKO0Y
         d10BFTfMI0Lv/e2zMqYDEfqinx6Y9v57HhAkIHmtnEiF9lorb+po71TJ5zvcanf1cLWM
         Jb3Syis9pFbDrtluEFvvLggDV0I6BRCZTI/oVhJRD60GT/mzN4pkFiZf395qTsH/0Was
         Egz2U2fBHlxHTXSM/CxuD0mKBMaTOVl8AWkdeS5tXqbOjJol1SuzynayOSpjOas/CYom
         1EmX9pG1LMqpT8YLYkBSvPGP8N27ZDWw4weib0YtVFCD1hC//ywpkHtuCseTW784/Z/M
         ha0A==
X-Forwarded-Encrypted: i=1; AL+hErHA4QuvubvmZ1je8OJ22MhPhrysWVdsgwhtAFJe+SsfOsptC6LeIJWmNM9lvRmykXPkQmPP5aczysQvBk8ymB1Odw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8LKgTGU4wIN4s7zKNzg3NM7CRy1jUcAJOJfktvO+kcDzZI6xx
	+NBeXaBtrQMNuyHMQ1D/mftJHRdB79nng2YboD7D26r7gMw+t9+fLGNka+Dorthu2vYnHtPCPir
	vmD7I187rIs1a5sDYYl0H0hIxdsHiidM=
X-Gm-Gg: AZFdTZdCmb/vOBVzmqxmxE9+8ijvcyoB3XlvbHjrht0ui2uMk9RaLA9NXp+Bz5oOlOP
	VjiAXj0xTNzsYbozhzRwF5Buhey9HDfQvPxL7F8277DNoL1v2m4tROdJbw70fzfCsTMJXuYimjb
	/Vvxjh/0I9O3mHobGDr/En2pqEX92CwrQwQjEMSkrYLli7Jl0hE3Sl5FNTKs4wPLEHTBxha8vYM
	0PTkvK/p9BrDR1qh2Y8bsy2w5Ci0EeslETmyt01DXwszSLlAZPjcw2cOYTBW4ZwbQWCyQLUfjTF
	iW0nMKur8ubqlfaZk0gu/NXKHYFNRs9dGmxmjgR4UcyOHe30AsEhoxIff3rZWrYBgmgvMjrPNIU
	ET4u+YjokrEEtwduKIpB2usnVMAs+DO1RJuGzmSl6z32+y3hmm+Ai6P7wkX/YClMUMLCj/iQ/iI
	88W2jpawfPmZZH/r3/hrPI4czAHWUGvUSG7KC+2Te/SojmI2+aGs2lH0WsLl0lJM8OGYHsRhS1g
	bIehd1K/gBskZkNfJSS
X-Received: by 2002:a05:6000:268a:b0:495:5c83:51b9 with SMTP id
 ffacd0b85a97d-4e047fecfa9mr4797332f8f.50.1796820047604; Wed, 09 Dec 2026
 04:40:47 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 12:40:21 +0000
X-Gm-Features: Aa3M54rpk6isI0A9h6rlw4OS47nTWqfm4I1MFiHJQkYTY4vu98hC1ThFcysFo_Y
Message-ID: <CA+V-a8s1rSH4SUgrP-v+apFN-v72pWhom6Q5J0nVwwc+pTrZ8Q@mail.gmail.com>
Subject: Re: [PATCH] media: rzg2l-cru: csi-2: Update RZ/G2L CSI-2 D-PHY timings
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:08=E2=80=AFPM Diogo Ivo <diogo.ivo.sx@renesas.com=
> wrote:
>
> The latest version of the hardware manual for RZ/G2L (Rev 1.50),
> RZ/V2L (Rev 1.50) and RZ/G2UL (Rev 1.40) all specify the same updated
> values in Table 35.7 of Section 35.1.6.10 for the D-PHY Timing values.
> Update the code accordingly.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 69 +++++++++++++++-=
------
>  1 file changed, 48 insertions(+), 21 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
#On SMARC RZ/G2L

Cheers,
Prabhakar

> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/driv=
ers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 64650dafb22a..ffa2f138cbac 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -172,49 +172,76 @@ static const struct rzv2h_csi2_s_hssettlectl rzv2h_=
s_hssettlectl[] =3D {
>
>  static const struct rzg2l_csi2_timings rzg2l_csi2_global_timings[] =3D {
>         {
> -               .max_hsfreq =3D 80,
> +               .max_hsfreq =3D 100,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
> -               .tclk_settle =3D 23,
> -               .ths_settle =3D 31,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 19,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 19,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 18,
>         },
>         {
> -               .max_hsfreq =3D 125,
> +               .max_hsfreq =3D 130,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
> -               .tclk_settle =3D 23,
> -               .ths_settle =3D 28,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 19,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 17,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 16,
>         },
>         {
> -               .max_hsfreq =3D 250,
> +               .max_hsfreq =3D 200,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
> -               .tclk_settle =3D 23,
> -               .ths_settle =3D 22,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 16,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 16,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 14,
>         },
>         {
> -               .max_hsfreq =3D 360,
> +               .max_hsfreq =3D 300,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
>                 .tclk_settle =3D 18,
> -               .ths_settle =3D 19,
> -               .tclk_prepare =3D 10,
> +               .ths_settle =3D 15,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 12,
> +       },
> +       {
> +               .max_hsfreq =3D 400,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 11,
> +       },
> +       {
> +               .max_hsfreq =3D 700,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 14,
> +               .tclk_prepare =3D 14,
>                 .ths_prepare =3D 10,
>         },
> +       {
> +               .max_hsfreq =3D 1100,
> +               .t_init =3D 79801,
> +               .tclk_miss =3D 4,
> +               .tclk_settle =3D 18,
> +               .ths_settle =3D 13,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
> +       },
>         {
>                 .max_hsfreq =3D 1500,
>                 .t_init =3D 79801,
>                 .tclk_miss =3D 4,
>                 .tclk_settle =3D 18,
> -               .ths_settle =3D 18,
> -               .tclk_prepare =3D 10,
> -               .ths_prepare =3D 10,
> +               .ths_settle =3D 12,
> +               .tclk_prepare =3D 14,
> +               .ths_prepare =3D 9,
>         },
>  };
>
>
> ---
> base-commit: aad93774f39bea4ee00b68b379249152f24c3f85
> change-id: 20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-160df8815887
>
> Best regards,
> --
> Diogo Ivo <diogo.ivo.sx@renesas.com>
>
>
