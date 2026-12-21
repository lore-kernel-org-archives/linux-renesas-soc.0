Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860020;
	b=xw4bA51x9rFeKIoSXDPObSlDQYbXnC0TdoS6H43+4YYmtI4vrr8fXvwm5y+qfR9aRnaX
	 cD31uHM32KH5VSK8UQHY/O6h4gmzVWbridHPgQZ3UrDnZv3vKl10RmFws0cllb6SXpWl1
	 uBrtvgckl0fDpWZ5g+spJdY+sHOgKfhfMk2iqqcl+pARttY+WebXwmFbdH3UqMdEMc1rS
	 EkuwNa+kuGZ8X/RZvvoU68+4yJILukymaN8aTdAp7ylfqf6BtRsIcUhvRI79un7Xfj9S8
	 gWJHaLdXdbmTh3a8teHKqXbeMtB2dquJEhHUIrhVYLokX5keu2p14kwKvVCTEpdDqcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
	b=sNCDhkbqO57PhK4am+njlCoUwYJDOu0bcMDV1mazipmwtlvPG8j4XGLdPtEbg5wQfoG1
	 sWBGo6P5y8LUjLOBDNHCFnIhu5JvZk21VNEDSTkL/dlijFPW/GhN478fUcWWnaVlHMH6m
	 I7RPqYSnfVuZ3FWMKPgo3jtrCHlGaw1kXlzLtouYXLQLfg03bqC1vbLCS1g28M3lkM5LD
	 Mvg1jejNbEogf0S0uOD6JG7cXfJA+amKXgbK8huWFeZBMElci/BhGWsyVcWarF3tI+cQu
	 u9zNY9qymK9AyigEQlm9KrByJhQ1v6eC+bhqVIKL10HJN8f/kMhJSMH+NGVqqEvs3fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAA8606A33B
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAA8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so25617015e9.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 05:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860019; cv=none;
        d=google.com; s=arc-20260327;
        b=R5v9J7hMfP0bF8VjlrEVxjsOFJCF1Evq8rcHRhiVhewNkqfVfOe9iLFenk6g5ZY3uj
         Df8e+UBJHD564snnCoyp28iol8Ad12j1ypzr5lx5kamBmq6jZNcp066bttMpfPUNgkDf
         vUhqXB+XZc/iHVzW128e7W5EMn0YTsi+svEdFe9n5acEsze2Gi6t0SLSDSoCVv0W6jw+
         uCD7sgXtULTqP7U6rmhjAaYOJ3jcTgy0j679KAtGopFVk6XiUG6V99F7z3078k8K7VVT
         1iZFt55AsdltaIvizFEC2DDp76rcJd5KSNDN/fbzZmlbjNd6Ul+0eyuYZNMm64sxBzQe
         JeAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        fh=Zq+j4AiytamBK5q2RONYTwfh4QuoviwWo5mt1/h0CHE=;
        b=UIq5f66ezK5jNLj7H2kB7aIMmf3qd68s4Mgi//0b3f1mtxYBkodlhW6v9BEZR5xrfh
         5pjSMgK7Pp+1O9STXKZ4O1eCYdVFoIB022rddC0jwGQvMKg6jzxZ8BMBJkFpudqC3UpV
         zW36TljQEJJaNhQY3NvraK7EHzLwBQuJYc3xxPjlUvHF2XC/pzEF+BeRkchHjojF7Geq
         h/MmhMZw/Uk//axJNrNdNfxNX92R8DsQLDW0P3X0y44ZXu2niyUg9cl9usMyU8A+seSh
         eLvptmBk7FQnIsALQOErLPRVv8/O5r+lh/J/i+j9lKZKx9EJ1MZsc8MOWvm5QRq4pYu2
         +3ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860019; x=1798464819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=pl3NzJwwKD6RuFPvqni8oVr3vSu6De67ws5HkkTqsnMQl+10bNEdfDitrGut8TG9Dk
         hjpSpquGNAmZZXexajFe7p0dIKwsrqtsOVNRR5cvTWGd4hrBO0nIkzZ7ZfrpIi/nIJVN
         RkcVutcFHQQdLcPcLn9M3Awwb4p66KmJwHH5n1hMRv7TQ2EzI5kWESmPAfQM0NpGvufo
         +Fs75sbABSlcBShEq5n/EDk9gNRpDHAp3lst5uRjFysQsyHEMNyTIADjtTlvfF+at/aA
         wY7GMgcsJQMmxdSl8DpiXq2VVrs/jG/CuMqZfErrtLDrZCaf+OjBLEyuEBHqGSG+J4ED
         NoLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860019; x=1798464819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=U+9srtwsq/34y+2EmVexySk58j7RLlKntD1oJnxOfG4efUOxAMYuO0b+QcPYFB+vb/
         UG53SUMx2Iuf4IluNmHYJ8OfeuivDXvmtnu22v8/dUyrv52Ts8kNa/Cso9xBnGVP790l
         9Ibz96T5RyNr4/Xr6NhFvYrlfNdXUNobdtTo+4nBLjSzvIzQqXPnelNut980/mEKjVqm
         u8vtwcKiR6bYdL+StVanjTJVE8fOTVJkL13/bp1dQOsRZN4RB+rfCnHWESZsUuT5oMUN
         Apwnig5XTT0Igu4AEfTrrDSsEGemNYwPxfmvoXjF275jOYdWmtjamWfb5YhmtLXhVXkQ
         /wZw==
X-Gm-Message-State: AB4q+uHA/45ZPOetVnJawVjp/FsGwwmZnfalGwwL5gMkK4giJtOiZIPA
	KVplmw+OIhIkuNt8XhXLnigwMK4C9cpmSXPyxPdHlsgh6FyIAx1vQ/YD73akbijK5PHOL/jSkB1
	FxpAkedTM0AsSeeooze4oRXick2GizFA=
X-Gm-Gg: AZFdTZf9U1U0Q77Ro3AvHy/uB0lVybU5gSI2yJPRyVhbE/Yf4OjVeDC3eIdYCiaV0yx
	SXOcXPOke/v3mLymbn8b3VvQ4H3aE9wOrAhpWnZ2/ChGVICEJW60PGdtdq2byLfMeVE5VJiUqi3
	3GtLidsJu2O7kZYlrh+v/F0Lsyw84gom0XI1Bb2W36LO10Frpn0rxhf5uPbS/guEGzg2wvvwNfL
	43+2F4x6YJD0iEXnuHHQmeb/XnoLen+B1TCjX7QzBhVIEpJP14iMytUw2fwEy7K370D4WpkJbto
	/VyqHI2+Bh9wjRILZsS0nSi4tYWFXLQGaSlVDqGzUl2fDZpuoVUy5ywrOZV5HXrRNz9awrY+qyU
	N0xnMoDoZw+m/qFuzRV5RU9ZGNxLTRBABlJSY5S7Q5UTgqm8EMFQYvlBTdnTe4NjSXnIoktxSaz
	hLmed4ZfSJ0tc9NBXBZq6dcOQ0vIprazwINNkwwiG4x7w2r4H7Qh347aemnZsXDlC2y82awKGhL
	bztmazNPZ288eiSNDjxNx1IqYQcPlzdZggSQezNNoSuJg3kiqShOaHTnwev2A==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdc3543c3amr44811005e9.2.1797860018735; Mon, 21 Dec 2026
 05:33:38 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com> <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
In-Reply-To: <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 21 Dec 2026 13:33:10 +0000
X-Gm-Features: Aa3M54rLZokdUY4LlKYrdlieiTkspIei_wCetymKoXtSbxNx_UhQMXaXELQsplM
Message-ID: <CA+V-a8vFhpyhpGf=Y7TVSau5_9c580d-5D3TBshpmetscmWvOA@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Guenter Roeck <linux@roeck-us.net>, Magnus Damm <magnus.damm@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmai=
l.com> wrote:
> > On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> > located in the CPG/MSSR SYS block rather than the watchdog register spa=
ce.
> > This series exposes those registers through the CPG/MSSR syscon and upd=
ates
> > the watchdog driver and device trees to use that interface.
>
> That part LGTM.
>
> > Normal start and stop operations use the syscon regmap. Since the watch=
dog
> > restart handler runs in atomic context, the series also adds a lockless=
 CPG
> > helper for restarting the counter. Existing device trees using the sepa=
rate
> > WDTDCR register region remain supported.
>
> Probably it is unsurprising that I am not that thrilled about the
> helper.  Are you sure you need it? According to the comment at [1],
> you can set up your regmap for atomic use (flat or no cache and MMIO
> regmap)?
>
The SYSC regmap is already set up for atomic use (fast_io, no cache,
MMIO), so sleeping isn't the issue. The issue is panic restart:
smp_send_stop() can halt another CPU while it holds the regmap lock in
rzv2h_wdt_start()/rzv2h_wdt_stop(), and the restart handler would then
spin on that lock forever, whatever the lock type. The helper avoids
taking the lock for that single write; normal start and stop still go
through regmap.

A possible panic-restart deadlock looks like this:
1. CPU1 is starting or stopping the watchdog. rzv2h_wdt_start() or
rzv2h_wdt_stop() calls rzt2h_wdt_wdtdcr_count_start() or
_count_stop(). That calls regmap_clear_bits() or regmap_set_bits(),
which acquires the SYSC regmap lock for its read-modify-write.
2. CPU0 panics and begins restarting. On the arm64 machine_restart()
path, it disables interrupts and calls smp_send_stop().
3. CPU1 is stopped while holding the lock. Its execution halts before
it can release the regmap lock.
4. CPU0 runs the watchdog restart handler. If the handler accesses
WDTDCR through regmap, it tries to acquire that same lock and waits
forever. Changing the lock to a raw spinlock does not help: CPU1 still
cannot release it.

regmap_read_poll_timeout_atomic() has the same problem: it calls
regmap_read(), so it can hang on the first read before the polling
timeout is checked. The lockless CPG helper avoids the deadlock by
doing the WDTDCR read and write through direct MMIO callbacks, without
acquiring the regmap lock.

Please correct me if I am misunderstanding.

Cheers,
Prabhakar

> [1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/regmap=
.h#L157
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
