Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291117;
	b=BQCveJNnSBGlpEuxqyHB+Lj6NEacZajCPX7/tqf5CefC0XgBcbSVaMZ7MrJGtyybBeSU
	 xVOqk3rqpV8zEC9kCatiXhdoNCUak8VoWP+ucGE9IdhS6BPQwpc9EjvfWWDLJbRMAawOk
	 y8rXArgsG8x0Wl7KwX339WJ7aPH6mhqCxdwhkrA/rrAhOjkkDVGwoVcFe6s7vMYuQWTFt
	 6nuvkQRtQtvTj9ulEHrF98CN5Z6pixOc20XP7TCuYxJWzrxlmWeGGSKX9Fgixq9bPO4Og
	 FzYChG0oSsPAHSt66NhDuNF6XVzUNSPeJFMsD1/orxILYpEFUyNU265YOrYYnDYhiww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
	b=ppkdtBzwvjPlVo/wtp/47KNGN/6A4FTEwmtF+tScw4+sIqwPhmJ8QqMKYMKHT5YhxJ6p
	 1csxNVPtmH8OC+GlfNCLXHKHpo/6CxeX03Z+g253RsdJu4fhxEp3k7YF40lW6VP/p2+Pi
	 x2qm24+IJZK1vjmPVe3hmBoA8dByeXNm+Wy/SIPglmY3vSTzECvCjVlJny8m/aq9u970X
	 j5RH3enGga7yXgeO4LhgBOpKh5WEcqCz4KRAh4dMttzVkdihl16tr48A/4E744bK02EHL
	 cRAicdNEw44rjAyKF6CrTCB+1+vazGaTvAr1Yx8SF8PcuQBJJHrR9yVManoMX+mNfbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5GFWyfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FEB606A332
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FEB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5GFWyfU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso99364815e9.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 01:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291115; cv=none;
        d=google.com; s=arc-20260327;
        b=lat+0gr/XmSgqIiNBODvXUhWzYy1AtdRjsTuME0kydcE6iq/voXGVB3+JDLxsa5MUw
         sRnxjMR9jr02zWgg581B5MD9V6eroaAnmOvbmO0USIMcI+46sQT0+l2XCojdg4nISQKe
         B4J23tmQYMySv8+tNVJGVHN5zkgnT0Xy/zPAGjiT1EAlxSck5SeWgdLoWHBJghziW96v
         +vCIOP/etODSB3iaFmLZ1gS/d7L5uIrUNOMfGfFepwKJKLe1hTORe3reQ1UkwdnCbUZ9
         P969LbJSgjwpYcLeXdtmWb9/5gB373Rutz6/42uPtcKL2HEawyumAoiXTRBmQvyrxq3n
         iQMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        fh=eM4RIH31Xx0KfkfYK+Z7Dz1CodhyHUcetw9gIgY3o6Q=;
        b=F92yCv8G6ZteTil3iiAVoX/4kB2r/Y/tTI6lnluPbQvK/XY0+6Da+ta6MQhIEwKf35
         ROAlpqhHfSTU05WmO1UQVY8RzwjPQiCPp3ORSjZn24p2f2kSJTcUKOWSbdmTb3+UD36Y
         Y0DO/MvCyT/hI3DMLRIj/OXN75Zv+6Y/BHjUART4qZRWb4gFCrEdYv3I0jNGELpN/t+2
         HlNlW9udYbhb5L2IAmHkYI4eHeH3Cngd8mQCZY73SJzcqmHLYOM4WXH9dgiOd2OvhoB/
         a4mOK5G9rmeGqnggYQVAXaZkweolIrJEQSVYcbyYWlsC8qlbO5ZpYlW4prSI/mKzBQIP
         dVRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291115; x=1796895915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        b=y5GFWyfUbzVSCPeOnAlmfK6jXFqfgxrkPTAYG1MGreupOirFt14NqVw6kyhUBMfjSl
         CLJmXc3lnAMG1pW8hsRE7Hg+Jv9WsBR2BFwVH/kYneWKhlKzFXuZ9KH1ez8qNmghslvU
         GEisOmdrcBoo9hJXQez8aOlwEA6pYq2Fyawk2ixspBKe8isTxStLQlVP5iPZyiS5yzNh
         USHq93hBoPeY0pkFKEZ/RaHQXmBmbH9Eb7L9gHUyogto1nFK/iDS9tc7uL/BFJzxOBNR
         wmx1quHwfFVGWXBw0DRarR/aUVKTHdFTDuaSz1MxJsdUS2DhFBwyDyX8uJh/2IvYPI3V
         7/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291115; x=1796895915;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GumyUR6Jph5FbofatqyaQr7/mQ42nZNodcZ/hYziq+4=;
        b=k8vEv9MLznVNnP8s4B7quWOcCq532YplakIRsyxxw71V3RG+b2v+yrnBV+2Orpx8a9
         ZmLEyTo2tcs74UATAlSQPBCXiwPOG4AfPOL2McZmPNr/flRg7QeIl0fwwVQPPpbhkosB
         Qqt5YNkZQ3OVcGW6vskIcdl3PTYW9ZfwNcUSW0hl/1VlGZK0bgitDTO+vYNDZJlC1ntP
         tJy4kBe5XqDT1gTF4QGChE0ObjTTSS1qdB2M+y1alkLMKXhwzCajrlMTPPToyFVk8qne
         V6KPYF/wGGp33XmS6lTk668Bi0HSqNmxSG78QkkNk37jRluYWg77roNc6ZvdrQKqJPOc
         CyvA==
X-Forwarded-Encrypted: i=1; AL+hErFXAGGj/jFCJ9sc4Omlv4Fu/4aXtdmQ1anu+eaqubGuQHCcl/upxtfr5o2mzPPTRPom9hbIzhnGH/0Ef30/eN14Lg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/RbuInFbT/5jKI0HfPbaZWcUH+hLqTrnNC6UPF3aHvKUey7p12
	sK+TAQJvFkgCgbkw4BVQYsUkU7ujY/ftjpM6pG+nCdMDNvKmWKxJFuVIhsCss87ZIbk+26rE2mv
	X4vGWw6hI9md7CD1y8gPp6UhPrhQukIw=
X-Gm-Gg: AZFdTZd6/MYKMhJvxmIV5BhzFbW9j5VLq0nBaBLie08y5IC8Z81ji/eq42+VvZAotCc
	m+d8d/Ibf7+H3CjFlHxEkW2/h9zaMmUwWjPmmxdkVH30EJVhg0QMb1yqL19UocsaWMJfvuYhBQ/
	NqEnJy70XW1sH8u7xObC+6Vya/otwz3YmPGj8tsHFHAVPbck+dnjwWCKIMK0vhQhTb2l9qbBuvf
	QpbqBQp04GAD0fPPOVFGJT/rPTiq/6Mn8Qm+G9rSioVVU7Mm2+RUftpNQa+JRYQ9fPZ4kySZ8UU
	Iye3D1EChefy+ChLIQ063v2m1kcHttdYKQVaWqaCj5xGSA6f7jMoB+CHGLJwVIfU5T1qQVa5Hue
	no1QBlRd1RB+xl89sH0skWnkcdm9hrbIsVZ0qeomQdebiauN/d2LPM9nmsfKm0ystDKcsRwHMSu
	JfrNzQaOg4kaGPdIyfUSRUMNVPsR1ayxSkDo78KCXNqPphJwgIYifBcASYoV0=
X-Received: by 2002:a05:600c:3b83:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bb88822242mr977397005e9.28.1796291115256; Thu, 03 Dec 2026
 01:45:15 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
 <TY4PR01MB4439297A38953121F8BA3837DFAA4C2@TY4PR01MB443929.jpnprd01.prod.outlook.com>
 <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
In-Reply-To: <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 09:44:47 +0000
X-Gm-Features: Aa3M54rw57QqfIvG3Qxr-HMmd6oqVGs7_20OUAWTvhKgf7pans7WUTqAW-MdyHo
Message-ID: <CA+V-a8vN9e3GMrLhTE+vVZ1hH6wHyHCYCDLRZuK9PU2jup4QVQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Thu, Dec 3, 2026 at 8:26=E2=80=AFAM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Dec 2, 2026, at 17:51, Prabhakar Mahadev Lad wrote:
> >> From: Geert Uytterhoeven <geert@linux-m68k.org>
> >> On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com>
> >> wrote:
> >> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> >> >
> >> > Add the three ADC device nodes to the RZ/V2N SoC DTSI.
> >> >
> >> > Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.co=
m>
> >>
> >> Thanks for your patch!
> >>
> >> > --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> >> > +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> >> > @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
> >> >                         status =3D "disabled";
> >> >                 };
> >> >
> >> > +               adc0: adc@11c00000 {
> >>
> >> Please preserve sort order.
> >>
> > I will fix that and send a v2 (along with patch #4)
>
> No need to resend, I will fix that while applying.
>
Thank you for taking care for it.

Cheers,
Prabhakar

> >> > +               adc1: adc@11c02800 {
> >> > +                       compatible =3D "renesas,r9a09g056-adc",
> >> > + "renesas,r9a09g057-adc";
> >>
> >> > +                       dmas =3D <&dmac0 0x25b5>, <&dmac1 0x25b5>, <=
&dmac2
> >> 0x25b5>,
> >> > +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;
> >>
> >>
> >> > +               adc2: adc@11c02c00 {
> >>
> >> > +                       dmas =3D <&dmac0 0x25ba>, <&dmac1 0x25ba>, <=
&dmac2
> >> 0x25ba>,
> >> > +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;
> >>
> >> I can't find the MID/RID values for the second and third instance.
> >> Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer Requ=
est
> >> Detection Operation Setting Table") is 0x1b4?
> >>
> > This info is missing in the current HW manual the next updated manual
> > should have the updated info. I got the below info from HW team[0]
> >
> > [0] https://github.com/prabhakarlad/img/blob/main/adc-dmac.png
>
> OK, thanks!
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> i.e. will queue in renesas-devel for v7.5.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
