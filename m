Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715117;
	b=pez9ki0LUa2wNQDzgiGxyas9pKs5Dn1yLeyF3EiM694jndBNc0yIEbUdZ3Hf91ZPFZgz
	 Wz+ZFp1W+eLzqsNAhds6RGqtAh3Am1E7OGMkWwCFeU+Dm1glz07ySjlbwwMJtDZ2Qb0Qu
	 cZrM8ohvsWxm3YQWyF+98i6K5oCI7eDL06sjgXv/J0x7uS4f0MuTQ745uzk6hV3aQVSol
	 mpQAw2WCLnuemtAqXO/5iH5Nmv6rHUaDbhSTho8w5LGwOKvr2JecC2+0Z+7SYnxyys0nO
	 aeJmB/yxeqf0mz9LdtTB34zTCLVeIqsWZAYNtPH3xyibufKW3ciBT8mXZWesiMluoqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
	b=XXc0V+dEAkJJPeZ0R8uuWnC4xY2miMXcCPP/IWQ3gkz5EmfiTY+JkL3WshGvYcvZDRVG
	 Z/tOD7O1E8vHzFKzWX8cQ+mAxpfIoGS2mHiMoXkfp5Q0Tu2bYO49VCxCAC6SeNtPI30tm
	 o/vZlEPhzuq1P+kc5UOiC5RncK0akUFYsWBC4Su2XIErf+MvgNKC7/k/7xHQZGniGcufJ
	 MjjrGBybS3vkNee1tBvBJZakq+AfXPV2U3Nlzn0vd9OLBYEQ2zFIrnKikit3iCNI2Kjzi
	 Dgo99nVllwZemF+DXid2RIIHhcRn5Q+8rCWHUOb7gr9UF+j5omEvO56Qid40fXrb4XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC08606A330
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 07:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw1mq3PK
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c5b6584ceso32946231cf.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 23:31:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715115; cv=none;
        d=google.com; s=arc-20260327;
        b=cn34PwaYf8DJAzbWOCqBn5QWCzhyJGOp8gU+/8ivYbtqRy8hamKroM0cV2U0/E3Qwl
         3HlS/ssNBWznFHIdBJaseO37aZTo85A2nBI68p78vSYVVK9ugYCkx8kGH/NaRqF8ZkHp
         YSeKoW57heQqu2kxKaNK7OFs5NJEwOBL/17k/lTKAnIiS9g4SAHgHxJ9K3dvubSZ7S1H
         e51RfWZnRI61QaNXUxQR0GTWSuzgIJxzqOAT/71cPusdt84d3LeLLePtxhVG1Nh+J6VN
         FfqCxLicX5ijZvChkazM04UCHUomU8RvXmfFBKSNMsIGqYI7LhYis4RyNDfRGhQRTk/j
         qdtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        fh=VYfodvhCss+QAYq4BX6awTNmZMtASzbvcvvxXXuIaHk=;
        b=LxO0uv3VaDod13pyI8QwtaPJI0VAQgYxpjaHuZFfaIf4Tn+9tshc7Cc4tzhv3+8WA5
         1boqFyT04K11tcdbPMhZRP+L/d7ephT75u4c+Z3W/qY+TmUYbBy+0il8jnZgcZgOwMAC
         wgNoWBdKyZMIJksRkfINEz+d3CHzAjrXDg3rHU2cXDwfXEdRGL7KEhzsFsRcf0FfcViy
         gFvxRbJllAhRN2wrJmnoNBj7R0DD3pjJIusZrd31abBRONem+eqSjSApaFGgmrXNuAtV
         zYWUkUJQvCdrRfCFy8suwg9yszseQ4my5WtBqFl2m48LLkCkMnpagOIoYGmcY0Vv926H
         JQ3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715115; x=1797319915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=Nw1mq3PKT5hpg49C28+5t40ok8OV7yagf5lrL1oayBtLOn3U58+OnUb5ROgM5T/GoU
         WHo2Lt4rd8Z89BoLkJZ9PjFxASshpUWFklY3nguhvtos3LoqZ5zTOhBWT+Y1QZoRzPIf
         xe6i3u4Do0uH6GZSmsxfEYuhOaB1ecBPFiEQUwfdQNnGzx3Gk89obtxzwMLZ/iAE8SXG
         ckRBEFLvsYQfwV/tXCX58IuWxULB95tqISiRTSDdytEZjO9Rm0inIbntnYzE+Z3jkoil
         LdxRrrr8FQ2HgBR9C+2KKVvBAyasjxsuaNDUOPkshT2/kBunxZmcyuRA1cA+SUOQucL8
         8wew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715115; x=1797319915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWOPnqxLwd7K/8WR7jslSh/goYnadfkjdPwzimkA+Ns=;
        b=oTxUXw0qCpOJaUhdE5wH3/4oM3uTxpdr5qbzYjIGHAAD7fgW2dXeZhmxFma4WeUy+1
         LLVZkGtNwhPjSLITw+4uq5vm4CZjqzsf7W73qaZVz4SyFw3vSyv+SHUx8xS19KInoqYG
         DNVoIMKLf2HGETQNiYSMocmbSfzXjPSA0JMu+f1zb7tAacpsG74aInB78TJHKQWXMuPq
         elwC0V14ubYgE5wNO8T6gsP4H90kQ1dVAE4e6e6OBw7whKkQ2aqzEOPPvsf0lHuFNWxU
         FQRYW7Li5VSzDAMVeSMSXoBX/WHe5+BM7LVafdrs1svgJp3WTz7wdrBTdWd57U/jgN9W
         eD/Q==
X-Forwarded-Encrypted: i=1; AL+hErGwVOQEI9jnuRBjmFT1VvyQq+4ledkMSGbyqd9z+o/Wg1zCpqV12hwGBPqQma0IOqGdxxTX4h50PJmmDF1cQUX22A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9WVMlMjMvXXOlF6pOOsoalaA1+gLaUbS/gRcCn4hRXV93glyZx
	6z74IZxr922RFeYCm8/PndFZZwIQdmoQFZXKmaaGDi2XIqWe3M1ndacZwBosbS/stiy3HQBm7nk
	Qkrh5wcJejy498jr1WqKmMlWyO+nEjEs=
X-Gm-Gg: AZFdTZd2EnYnY5AQq4ekD2fu1DrsWCEJjrGmSruUol+qX89ItQcmP9xrjFVPe+s4Wmc
	QaarnbdQ51WFfY8lynAHBe6kzCIaCqMSMk7chKoTUtyLGe5EkVQLFdR62RKtLnzVdjA3zQEqfYf
	HnXXOxZ7AYT8sWcl75oY5CB/Hkgj5mAduteY3PYCsZz5tGK94N+WTc4BVgZmANNBUR3VUG3ZsYH
	/K8uD8MPNqvQxOs0h45WqrE3Bzs0u4iNIRYVza7m9owS3BLb7H6TR6XypUxu2apHXyBB3m1oCLw
	I98QAPN/ObN4FKdTgNlsukI6nS6AhX1xpRTIqXsjaUeIdBjXz0N+L4rwDPKQo9C6PpoqVhfNGpB
	5qhlXK2Kz8eWPKAHpbpQYQhy0SJM4ez9e0fJu/Sns8vXnE1Ah8itW9SkJW+X6ftRTubX+3T8=
X-Received: by 2002:a05:622a:248b:b0:55c:37c1:aef7 with SMTP id
 d75a77b69052e-55e38f9e864mr168737171cf.77.1796715115472; Mon, 07 Dec 2026
 23:31:55 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-6-16d01baa330a@bp.renesas.com> <sashiko-outbox-254969@kernel.org>
In-Reply-To: <sashiko-outbox-254969@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:31:43 +0000
X-Gm-Features: Aa3M54rqFUKm_B34PB4Y3prvWrkQOZK360Q6YrRFZacWTwvJ587GQIlWAY1w8nY
Message-ID: <CADT+UeDne0oqAd-bii-wzMXfHM5nomx5iZJ3LsnhDAqvq_YMog@mail.gmail.com>
Subject: Re: [PATCH 6/8] clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:04=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: renesas: r9a07g076 lacks optional 0 Hz sciextclk
>   fallback


> - [Medium] clk: renesas: r9a07g076: sci1async mux bypasses DT
>   clock-names for sciextclk
> - [Low] clk: renesas: r9a07g076_cpg_mssr_info missing __initconst
>   annotation
> --
>
> commit 8dd3473645aa760659e5b9da2a1041879739a699
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> clk: renesas: Add RZ/T2N (R9A07G076) CGC/CLMA support
>
> This commit adds the r9a07g076-cgc-clma clock driver and wires up the
> RZ/T2N MSTP and MRCR register layout in renesas-cpg-mssr for the Renesas
> RZ/T2N (R9A07G076) SoC.
>
> > clocks and the SCI1 asynchronous clock mux. SCIEXTCLK is optional. If
> > the board doesn't provide it, a 0 Hz fixed clock is registered so the
> > mux still has all its parents.
>
> [Severity: Medium]
> Does the driver actually register a 0 Hz fallback clock when sciextclk is
> omitted?


SoC dtsi by default adds 0HZ fallback. see patch#7.

>
> [ ... ]
>
> > diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/ren=
esas/r9a07g076-cgc-clma.c
> > new file mode 100644
> > index 0000000000000..5ca732b199037
> > --- /dev/null
> > +++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
>
> [ ... ]
>
> > +/* 75 MHz, 80 MHz, 96 MHz or the external SCIEXTCLK (up to 20 MHz) */
> > +static const char * const sel_sciasync[] =3D {
> > +     ".pll4d32", ".pll1d20", ".pll4d25", "sciextclk"
> > +};
> > +
> > +static const struct cpg_core_clk r9a07g076_core_clks[] __initconst =3D=
 {
> > +     /* External Clock Inputs */
> > +     DEF_INPUT("extal", CLK_EXTAL),
> > +     DEF_INPUT("sciextclk", CLK_SCIEXTCLK),
>
> [ ... ]
>
> > +     DEF_MUX(".sci1async", CLK_SCI1ASYNC, SELSCI1ASYNC,
> > +             sel_sciasync, ARRAY_SIZE(sel_sciasync), 0),
>
> [Severity: Medium]
> Does .sci1async bypass the DT clock-names lookup for sciextclk?

Clock binding defines this clock and is ABI, moreover 0HZ fallback
clock defined in
SoC dtsi.

> [ ... ]
>
> > +const struct cpg_mssr_info r9a07g076_cpg_mssr_info =3D {
>
> [Severity: Low]
> Should r9a07g076_cpg_mssr_info be marked __initconst?

Will add  __initconst

Cheers,
Biju
