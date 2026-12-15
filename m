Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338483;
	b=q3Kb1PQ4OzngdDKkfkdhehTi1WRMyzWwatCl9sFcUM4C06mQ63iot1OtpsMNvBWo+UlG
	 7UFm149oneYO/QzzmJlnIugWdFxHEFjDKWOZBLaTaS/o2gfJ+nboEfKBsiUFrtkmWH2XI
	 1vqZJpCNf62z83YMUlSJe+cf80rKoPPIX6dkK8RobdmxgL+s3OxJh2TAVYQhC6OTMBPvp
	 m2AnUFf29DE131Tpwobc6i7kR06eqmdF+9COMblvf8CMgCHOEK1zjqWqvQ4Z9T92Jvsh7
	 4/DgrVcA3P57g3CtEj2fDQO8wLmx+KO53pp7Ds/Gg9LA1PUBqpXxiYUuf+GqUV0DStw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
	b=SKw/NtC3uDtkbS/uxMC2efRQcg6sAvX7FryCGGDQaR7rAKSdcv30XHmdr3hH0vTozZcU
	 kb0HehvsCefkS+AZbAni9NlBfjfkZVWCXt+5Vt3/HCaNZ9K3PVGOqmZFy+JsriH7T7Qb1
	 VFzUGuA4nopfcEwq6nOY+/Zf2TQA1f+UDcM52SW7w0/seaYP0zul++NdvN0e+I9+OcyZV
	 9yiB6oteFd8VzTI1twXT7hNHhzwrW2uc6W8BkKsKPT3tZfEKl96tWP53eicQRf2rxGjNQ
	 bW/996D6JZenQYVez/RWwG86HUbc2tsPpLr4OaolnD7GKb7CVuI2sn5NdUTcTOqxSTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGZCgqXs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3215606A31F
	for <linux-renesas-soc@vger.kernel.org>; Tue, 15 Dec 2026 12:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3215606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGZCgqXs
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-560292028e5so4600761cf.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 15 Dec 2026 04:41:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797338482; cv=none;
        d=google.com; s=arc-20260327;
        b=YpKU6OeObKbTrzLBT3GcSEUAqDzmpIy1MUaON74IFhnSs8q6txbtjdNs+sJ2BDnsz7
         tDSQe5wo+NalSn5KEhewm4frqCjN20D8NSDAXN8I9/iXGamHy1o4dJaX6TzzVkxWjEsH
         IFmVUzHt7RNvI1GME4RVSPF0BxVrUWb0GA0s8pEno7jZeEO1dkNLfI5wKeb7thjR48Ve
         rBB6BKS7lFzJIVJ+Y2aRprFoT9XfDoLOm7hqVzz2lhmNmkLk5ubCw+75rLCSlfP4BvVQ
         LvSWsvPAprL4O+oLlNfNrQkpJumQ4h7vbNTzfFu6mkExmgshuYf98vUSDowzmQq4ACAp
         Vm1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
        fh=nOVqPi1XYluPbp/a5uZVgcdXGPh2SAgR8CwOXyj9UvM=;
        b=gVdv0K2XQYuR6P78ZVX6oRiAtQVowcILNmmKsTflvdpDXZfnE+IzoxMoEqW///P/iT
         UWA5Vw6F/ecj1CwZTgfChm1CGaIroxRxwDguo2qgEzPwvomI0twlxk16no82j+RM8Zd5
         V50QEqRPAuOQBTcc6vzyK8cyJKFg10xQ7tA344SSegsMTgBdlHjJzDFvsCzboyqzXnno
         PfPin+cSqSKoJsqReRnvdU8xx6Y4iQnVPBuPasx3n8rXiXnnDHidRLK8jCgoLgeKylsB
         Vs/6Xa08Bjg4Ba+tNHKa/gYkUNdYV5dSeaDGZ58/M2MJCtiKQx4Wk5Js6nC/yh1KKpKg
         o9eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338482; x=1797943282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
        b=fGZCgqXst0P7dHQQATZQVfA8uVznLDBqKcEET27DSzaKQTK6bJDyvhy9pchurlqLoh
         SwfTYwmuvAoJR7PtbvXRxBOgCCq8momm48c6RTf0jBcP/4H/gpEA3BLsuX2JOmzeCiae
         1ZVumILWCjAZxTDw3fgIFqgPNitqwwxk7NJQtSe9GE1NHgdcTDeBT00RuDxRE7cFRKO1
         FE5x75+iKUnLNaGChZGCdVEZZ/68Gc3ErWsO/frMAmfAXa8JvtfoZoR4Lor3kFsfCTi+
         WR1hQe6ZTCQVd8VAKOR/lURBsQI2fHP80u2P14r/yvMtcB6xYSd5ON96UONyXlp4gSWM
         B1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338482; x=1797943282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEx7G0M0STstsSQHRMrn2xDwMUHTKgPxqXFYzJDrNEI=;
        b=R/6OrBsXotVhK3+X7Cu91uUnFrCf0f8J1GYROdLGw3FE05zP1jkBe9+3zvVBJSxSf4
         bjIIi0HY/ElCJ1BCbvDmkcFPKkRsUADRqn2nHlVHNTxbCey6740H5rDg2Nvdoz5gFVoh
         +4arojD7gZI+CtNwZjPwxBalGLu6NJYXCfvHzzxkCWa2d/+Nc8RQSaJ7UXi4e5oBp8Yl
         7HmQogIdSQGXNAZq6/If8Jh4bZvoPlk+5Z9DTXGq/sR1bmqSdl4LonD7Loi4wqzUvu3b
         t4XfecH0/G+WO/PvtDnTY+4SnHZ+/JrIoWNcydntPobDWHw9Wwc4bIOBLn8elhLr0M+N
         xmfw==
X-Forwarded-Encrypted: i=1; AL+hErHvEHm1dr5rFBe82oijBPQcn/DYXjFA35GkRSFyx+13UjXLb1WvIry1YWPORMAWUhmfDwh1OtZCCikEf0Sx+CQhlw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVdu2ATKxJV/4zdRv7+NBqAX5CIe/PTFLY6Q2rbkZP1g2k3Ht2
	tJzZXOxDrwoW+XXuAYIgGU+6O0Bn9UryYnrAnD5I9d3exvLvkHw7IgI/8/fkwmqIqXhBD3LTiuu
	KbYy1U1UgO/ZT/yZrkqMacNuLpcSplvk=
X-Gm-Gg: AZFdTZfIkedjv/FLXIZe7hE7zlhxsh4YVXQ+qiBVlMOo8SsinZOTmeXRgM0b6HeaiNH
	f7c9ebxUZ2gPIOqyg9PrJNdeHW0iW9zDYM9fJfv7hMU8BRYe++g7OOvx/0f4rm/xzzGwmyswM3o
	vlR6elf4CdVGVp5fo5OaA+NYjOLrLi+IXlRp2KGq6He4b4RhHG7x3HHijuP+PJbrDvpYKw5qmuT
	gPHdGfQHMm7NVSdptDSf8LOqOzo5fqlcAAFsO1zYgwjZLAEOuShpDytpXwtWbGGynp3eHDyq+FL
	KIShSMYZfykREEICneLM5r5kXavKrRPnvcdTbO431JwQJuF5n+TIwBm3rzOCNhSTlXYjyxhjmvY
	krVrcmLNTa8eP5kHy4fhY0tQISKDXJ4JDSbsEPBmE9AMMoKNWANyU1+k0WYQtJ+cDI9/mtxyLWl
	F000HWRgrid7Jqgh7I
X-Received: by 2002:a05:622a:353:b0:55c:9b4f:f35f with SMTP id
 d75a77b69052e-55eab5b3069mr169132701cf.49.1797338481482; Tue, 15 Dec 2026
 04:41:21 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
 <20261214-sdhi_hs400-v6-3-03c8ec67199b@bp.renesas.com> <sashiko-outbox-269267@kernel.org>
In-Reply-To: <sashiko-outbox-269267@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 15 Dec 2026 12:41:10 +0000
X-Gm-Features: Aa3M54ownGpLQMb3fDMP74Ni70ttDm9r7bGiaC5dED1BtNEiS2Siynsb7lU2zlc
Message-ID: <CADT+UeAB_p5uaj9fTC1DFJycGEavNpF+K7pPviNDEoAqRBBwgQ@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
To: sashiko-reviews@lists.linux.dev
Cc: wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wolfram,

On Mon, Dec 14, 2026 at 6:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mmc: renesas_sdhi: asymmetric mmc_doing_tune() bypass breaks
>   HS400 retuning
> --
>
> commit 3e342f71fed57a33d965d56f76eb955060cd052f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> mmc: renesas_sdhi: Add RZ/G3L HS400 support
>
> This commit adds HS400 support for the RZ/G3L SoC by introducing the
> TMIO_MMC_HS400MODE2 flag, programming SDm_SCC_HS400MODE2, and tracking
> active HS400 hardware state for clock and divider handling.
>
> > diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/re=
nesas_sdhi_core.c
> > index 0e105512babac..f9a7aff6a7e3e 100644
> > --- a/drivers/mmc/host/renesas_sdhi_core.c
> > +++ b/drivers/mmc/host/renesas_sdhi_core.c
>
> [ ... ]
>
> > @@ -149,14 +150,22 @@ static unsigned int renesas_sdhi_clk_update(struc=
t tmio_mmc_host *host,
> >       unsigned int freq, diff, best_freq =3D 0, diff_min =3D ~0;
> >       unsigned int new_clock, clkh_shift =3D 0;
> >       unsigned int new_upper_limit;
> > -     int i;
> > +     int i, max_shift;
> >
> >       /*
> >        * We simply return the current rate if a) we are not on a R-Car =
Gen2+
> >        * SoC (may work for others, but untested) or b) if the SCC needs=
 its
> >        * clock during tuning, so we don't change the external clock set=
up.
> >        */
> > -     if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2) || mmc_doing_tune(=
host->mmc))
> > +     if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2))
> > +             return renesas_sdhi_clk_get_rate(host, priv->clk);
> > +
> > +     /*
> > +      * hs400_complete() runs while the core is flagged as tuning, but=
 the
> > +      * HS400 divider bypass needs the parent rate to be reselected.
> > +      */
> > +     if (mmc_doing_tune(host->mmc) &&
> > +         !((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_a=
ctive))
> >               return renesas_sdhi_clk_get_rate(host, priv->clk);
>
> [Severity: High]
> Does this asymmetric mmc_doing_tune() bypass break HS400 retuning on
> RZ/G3L?
>
> During mmc_retune(), host->doing_retune stays set across
> mmc_hs400_to_hs200(), mmc_execute_tuning(), and mmc_hs200_to_hs400().
> At the start of mmc_hs400_to_hs200(), mmc_set_clock() lowers the clock
> to hs_max_dtr while ios.timing is still MMC_TIMING_MMC_HS400.
>
> Because ios.timing has not changed yet, renesas_sdhi_set_clock() leaves
> priv->hs400_active true, so renesas_sdhi_clk_update() drops priv->clkh
> from 600 MHz to 200 MHz (50 MHz bus clock).  When mmc_hs400_to_hs200()
> later switches to MMC_TIMING_MMC_DDR52, priv->hs400_active is cleared.
>
> The subsequent mmc_set_bus_speed() call before tuning then hits the
> mmc_doing_tune() early return and stays at 50 MHz.  mmc_execute_tuning()
> calibrates HS200 taps at 50 MHz, and renesas_sdhi_hs400_complete()
> applies them before jumping to 150 MHz, causing CRC and data errors.
>
> Also, renesas_sdhi_hs400_complete() calls renesas_sdhi_set_clock()
> directly instead of tmio_mmc_set_ios(), so tmio_mmc_max_busy_timeout()
> is not updated after the clock jump, leaving max_busy_timeout 3x too larg=
e.

How to reproduce the above issue with retuning? Plese let me know.

Currently HS400 Works on G3L. Not sure how to reproduce the issue mentioned=
 by
Sashiko.

Cheers,
Biju
