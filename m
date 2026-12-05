Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495894;
	b=dJ07+C43csMbCCA7FrE0JtEJmHzzpzptstQmwuyiOuvUsG4Btw3LJhNmYfo7C5Wfv8fu
	 F677NkIx+BGOQWAtq76PlFiJbaNNi1N2du9JjKIYivxfwyDDraZv/A0AWbfKXcAZRh76E
	 mnIMeHZ7gHlGG/5nja4pusDn9SQM5VCI20ST1W/1Ov/ygwfXL6D1bJGovgmVSb4fCFQe2
	 RPmYD4MOpXOLXaRrDiHQNDkyA5f+GeMUGIdQzRZeCVkTnKNw+0nSfQw+b5CgB/EWs7vn3
	 3iau/Vlf6ZAkIxPKCXryCvCprOy1HaZHM5IHsSVMjF8DwfYJqafsYhNWaLfyjl84leA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
	b=veTWv+gKec3A1MnqEqL/fQhTO+vqfw2+zxLpnqlAC4ITtjDBM4GO0lkQrPlqsEZaa6O4
	 kfCsSYy/M/tEBBResErBRBgeButb41+K6ImXdEtEVTmKyoVNo3JccCEnel//qGIPjFr9j
	 BD9JXIWsXBQI/JkVwhBIjQ38nUqL/v67ImwrXIh0ffs9jpMxsN7Vqobc29jLH47H03R1a
	 gupN7MdXtX9xOzQuCdQE4Ej1eHOGgVtvJcKoEZyg7PnUzYzAnK7XRtCQsOgGZmavlXVE5
	 nG5gwsPiFKV2nUAenR6eAcKViOsJBwLx3laMuJuYw1qDofyKxAcMP0Di32PQfRb9sWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7CH3Lwz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81591606A322
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 18:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81591606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7CH3Lwz
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20b304c0so204091485a.3
        for <linux-renesas-soc@vger.kernel.org>; Sat, 05 Dec 2026 10:38:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495892; cv=none;
        d=google.com; s=arc-20260327;
        b=neIPw1j1CCanYfup70eQPL1YEir6y3q1PIBkyOwi6F8t26BZO+PyRjPRX9OWyXX6K6
         7U1sudER9Gzno1XfQDihm6at9kxmUxexpb9krqZZGM6Wei1I6iX/u05JAgE61nXWdcvO
         R7UJ7Yb4FRB+kPaoniaAxn+AUWB7lVwyci4QS2WGb4fO7yIxSRNLBELdezjIkhA5Fhjv
         fjPzRMSy6/oOuOdreotfSa0zVJj9GMzhxmiVhS+WAK8HMTLVLWSVJbSFQjQ67zCjCPAx
         p2RnQbT7Cmg8kthcK63Hk0FIPWZQD/DgLDW4Yb0TGmeYvKmS99VVlaicqDqd908K8DXJ
         Vzmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        fh=5mAuythn5bwDVwToGIIfh612XkLXrStNpMBZ7ywurKE=;
        b=opeGfcCkU/9h1k7CndjLtGKLvI5oY5ADg23c+IKjGTVleD8l7rs20LNekLejCWNcPI
         gyFhtIgIVm3ZMiBm1/RJ+jkruSi5ofuCUdQTYF9z0+VjZ339dbGDoZcFkI84xx4J+bzF
         WrX5UyxJid+mcQ2ikpYgGjhov0jwatOl7wGdvAPcfbwccFMsFyZQl38vYSo607xT7K2I
         JLij6y8fOcnvzI3e/+NZ046JeENxV/YNd/sbUUkHAv25GzvZgxY5kYuygBiL07i17f9u
         8wdzptW6NR7KE1B9oU8tx9go2NKrvNvMrJwtQRHpdtwLSWV9Sz+L2XKrWgOqXHQKMLRp
         XHRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495892; x=1797100692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=s7CH3LwzUMroWuvjnOcV99c0HxujCvxjWorXjkH+MjSSRXHjjr27lfpVaa9ghm6uo7
         xdrJJQjEaEeQHUQzJ6pknsXQNwxP5g9UtwPEFepSJcPERkQNQSKOwP9F38w/EVT7bGTf
         c+9Ltc2N6zy5WkbtVbWIHCeTHk1dj6ZjdefbmLeBQYV2xulhFupv0j6G1F9srD35yIuE
         +M7a/k9fCIktk3oKqgWv2+5YmiPiK0MsvCF6niR42GYZkD4eIavQeMHCarhWzNBSRKoy
         08855I5VPJoESxRqtKqZYbHMEik5S8fSYmNvwf3QXQkh8a8cLq3qj2fQsxtY6A5rCiDH
         2QYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495892; x=1797100692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CtKPbrOhqEnjg3pJsasIS6mFtvE/H+7sic0nCz22Tc=;
        b=Az79fUvrN1Z3QmP8Z/BpM7J8Mmzzj6OaCT73f0y6uCnZiRQasYbkXAAe7on2naAXjM
         8ZEcliSghHquLF2GbNO49IYC8qeReUTe72AQDMkiRV0v/o0YZMOSgQEUogTebiujNw1Y
         qZjWUYPOZfbxbcty7YfeLuzzcOJqg6gGRbQ1PLgpwS3sszt1lyuxmyTyVcolM9pd4FpI
         geSDp7NDk5tmmnxaZ9jYi6P54Jeu8x/arJoevPiV8wZmoGbDEVFDu+4lB+hyDo00IE/W
         fPhXTQh1dd+rOlZPNbM+TZ/azOHoQjv3VjiV/w2S33XO7XF7vIhohcEkPQNGAB9u4F4H
         EI5g==
X-Forwarded-Encrypted: i=1; AL+hErGffpKyd0t3fgpnriO7P4p1AteUN7zA1+KxHqFpqjSoNV4/wf75Ewe/En+VcMnu8IaeIrWeCi9QUaD8YOH83DV1vQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SFN/h2JGazbqIsSs0HhJU1srgMk2n4/pNJTRPnfECaNWiWJTG
	ZzNL4EYy8ufTUeKJ7Y2OU1mTYYfMZxiBfv3Y1LtxcElO0ra/ewxlZ5oZ7OuE+2h5TMXGyqJSK17
	8NjB6gRopFdWNcrVZJXQiImccjV2eodI=
X-Gm-Gg: AZFdTZcXEl3VsFDBZM1iFcgbTJ4WR9qOPBOTL6p+Q2eU2NyHc14NmnCVCQeM8DQiuT/
	NNNq+YNXkSDUoJ955YZa+01vDNL6kBQkgjtU8wPaet2H8EhyqpTAFl0Ndsv906pwSJqx+gQSxQh
	nHyOeEoWw0GH0DIgjrYUfJK/dDYobt7NHDo6fEvpskFnxF3s39lO6Erg2FWENtcMsX5fOrrUJnw
	M9Zym/cGsrFS9Fu5x9C0rVmy1v4QimngETcJh/VtggPfCrPXnyeVmj60FL9Y4B1fAPzf3FX0XkV
	qR+zYxKAloM4lamUqbQLuyJWhlHt5sSxlYiG/pbNreaPZ2gGLJEUvxJ4KKV9rY5d+xeDyOVSIl9
	jzFv0LZ0Xm6hCU7DtP6fGPfE1mp1ESZE8B8BIarFmekS9omJpXJ0QVNavdS0HCiV4q9VeNuVyIp
	3TtlRmWS9Ew2d4sklGtM6Y+Z+xBpU=
X-Received: by 2002:a05:622a:4d47:b0:55d:6cfa:3e66 with SMTP id
 d75a77b69052e-55e38c64c7fmr89769201cf.28.1796495892502; Sat, 05 Dec 2026
 10:38:12 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com> <sashiko-outbox-251755@kernel.org>
In-Reply-To: <sashiko-outbox-251755@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:38:01 +0000
X-Gm-Features: Aa3M54qj03DFtycANcSufe6XcRXyNQ9UfG7RYtL0_GBy8MePd9RuhmZMEq4iMMQ
Message-ID: <CADT+UeC+0feNaf3ULja9wKRfd7rvtdCns1ZDDYB=Emmsn+9BDQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] serial: sh-sci: RZ/T2N clock claim unsupported by
>   rsci_set_termios()
> --
>
> commit 05c1400238002902941cd903784bfd2cd2a1ac11
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> serial: sh-sci: Add support for RZ/T2N RSCI
>
> This commit adds the OF match entry and earlycon declaration for the
> RZ/T2N (R9A07G076) RSCI, reusing the RZ/T2H RSCI configuration data.
>
> > diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
> > index 40db9daa4272d..fe947826f52cc 100644
> > --- a/drivers/tty/serial/rsci.c
> > +++ b/drivers/tty/serial/rsci.c
> > @@ -725,6 +725,7 @@ static int __init rsci_rzt2h_early_console_setup(st=
ruct earlycon_device *device,
> >       return scix_early_console_setup(device, &of_rsci_rzt2h_data);
> >  }
> >
> > +OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_c=
onsole_setup);
> >  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_c=
onsole_setup);
> > diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> > index bd58bbfa65aa7..5ae02b88699eb 100644
> > --- a/drivers/tty/serial/sh-sci.c
> > +++ b/drivers/tty/serial/sh-sci.c
> > @@ -3667,6 +3667,10 @@ static const struct of_device_id of_sci_match[] =
__maybe_unused =3D {
> >               .data =3D &of_sci_scif_rzv2h,
> >       },
> >  #ifdef CONFIG_SERIAL_RSCI
> > +     {
> > +             .compatible =3D "renesas,r9a07g076-rsci",
> > +             .data =3D &of_rsci_rzt2h_data,
> > +     },
> >       {
> >               .compatible =3D "renesas,r9a08g046-rsci",
> >               .data =3D &of_rsci_rzg3l_data,
>
> [Severity: Medium]
> Is RZ/T2N external-clock handling missing here, or is the commit message
> inaccurate?
>
> The commit message states that a separate compatible is needed because
> the RZ/T2N serial clock is fed by a CPG mux selecting between PLL1/PLL4
> and an external clock, and that the driver can determine from the clock
> frequency whether the external clock is in use.

Currently the driver does not support external clock. Plan is to add this
later when we have a board with external serial clk to test the feature.
So driver is using t2h device data for now, later will change to t2n
specific data once we have external clk support.

Cheers,
Biju
