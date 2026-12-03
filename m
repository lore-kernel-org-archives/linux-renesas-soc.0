Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335203;
	b=shumiUxGjTclnWsGvE0kaqqjyvdjFoBTTpmAQgYTHLiuK/5bg7L92jBDo0jMmkGL/n/J
	 4dU/cpcL+4zbLKQs+/I+9zR7ZKTRvPEebQK2WoxUSJSYgV6vUGjNtCrGVr/lPQtTXKHMM
	 R1h3GtARDMX4PqDabAKZ0mcgaQ+Edv20yX0e5jsWKaupnkwAfn8FwASU2zxuGRT3pPxGw
	 RtRtXv9l6G2TSeG3NzoegSBm/hwRWKXy22a2c+O2xKjpO8VAw2ZQp6aQ/DV7bSyZthzCk
	 +IcagWAKTRJaL0Wu/PEQT/qzAxI96IpJtDwbZxTwymlVv+RcFK1a2mCV1M+TqlL1KQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
	b=bI3lcbivKCoeUUpr9UyD4AxJHZrPaBh5flnTp7J5DIC8RBiItUKac+piaNgWFfV5sjDs
	 sFWyKF2ld0aejZ5pktl0xPEK2OldnUwRyrDKnqcv7fqa8+VCwSHlKbuEaHHGlHzRMKWOc
	 bQkL4VbokODqEjqntQAF296SZ3kxdKgGL9gFu7da8c1WF3CmDijMzWpyKfXGC04/F8iVE
	 j8DY4BJ5r3R4tl5lCmxJ5Y9HsbV/koIc7GcvRHa2+L+Agt+caB0CkpE3PqbsgYmGmCQfy
	 nE5sb9hajRA5riurVwULZkoBsBT7e8qFOpzBKUv74EXaEjnvsmc3PdMCc2iyjB3z4+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SO+XC/wo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD566606A332
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 22:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD566606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO+XC/wo
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so193405f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 14:00:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335201; cv=none;
        d=google.com; s=arc-20260327;
        b=nxeVKQ4shwaLvrZAHI2Kqi0rqqAE+t+0LTAM61uIMdkjEyjU17SW2MJZv4d5EX6a0U
         95kF/4UKRlagqp02+6i0iGwhhUkho7O+nqiB6gpmoqJ7YZ30+3OhUE+ghgK/ttsyP9Gv
         RAuOtspDCFLGwUgT7cf6dXiwTj8xEwWVYgs+cShs1cP5Lww+DvPFP0Po7pMBBoT1fgzB
         sBWrRM2xgnzGBDQAvVOxxuLFUByPBBpMx0WetOhrm5G4eggrripHOMh/IaJ98JOhq3mc
         iyUzW8BIw9YrW30E1e2E2qwI67gn/CHRk6V5ozI0h4ftpbdxCApqw/QPMWIFk4X7BQDE
         IRhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        fh=FVMqVsp9Kllz2foioN/h2HwOWCq1o3GGktN4Kqpamqc=;
        b=NNtgZdRPzzkoU291+t8AgSiWR7702t6duD7/2lck5dejpmyCyNZyD40hi225Bd++Dc
         rlde0ESHC/X8sruzHD/K0FFZK+Z5HFkHZCxMsaO/n5PZ5ggz7dJ8pxAkLw6HqRL1Si63
         RASmO72VJgMRtmlKar4NDtE1OWJC8FYwZyAe9G4gJKAX7w5Iqj3p8XTajYAVKTPcAaFL
         +osxShhKqAAjsdLa4FBnikfzRsqCy68/Ej8fIf50RapnchI1sXigm3VPii56DvskuS/c
         70nGKeKU2gmRHivuqAj23ZraV75uuWU4xG1qJiZe/68xNpImHzyx8Az+dpvXrIjKpPt9
         m4Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335201; x=1796940001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=SO+XC/woz6FPWwQr7o0Rt5US5UU5EePawR9dViqJ7UQVyZiGIzn1NPRCK/ovK7/axa
         yueDpEu6lmbxr2AsAxPRKPrOt08J/bRe+LAFjSJWIUW0m24u9TmeH0HyXWZ7GwXP5Hkh
         oAn/OGHEvyKoDPW9LpF3fmFGzKKR61qDWgmt7hvKUNL7pksM4akxaQLIKgPXzcomzT+W
         u3nQwkE0F48QvhBpcfHFnTSCr9kZM9hf6Qsvyv3z1aQ+Y/wbWFBMrFsachC66b61sRIf
         2coM74c9dc03uu5+ecB5AKAW+reHpDAiEKR71egiCyTaaDl/l/NQfz5xatcD0xPbmeGp
         zlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335201; x=1796940001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=rdYhkIc5Z5pJH6GP7nQWAY9YSwrU1jHyuFN4H5QCAplg8ywh3xy/CBfVCZafSY9JtN
         NK69sfWB1y7JbUPKGf149Dj8BnaQDpnTK9zo9WfO8BeCB624I4Opy6Qn0qoh8PG/jfO+
         GeNi7xqJsiIdloXbam73r+ZIaeEclK63eHym2UoGGCLoNeh/3F5HPz4rxnyr5FLW4aDg
         y0UVDPRlPHRqpFLR++csV7WQFZZD36aLnlEHcY0ZIAicRapahA1zsO1/i1Xl2WH6ZtUY
         0xIwRyv/Q2bhRv0Blt7e/xMnBlTFiVQkMG5gKr84116fnMz0sL0zsulo0QkNh3ii7x11
         CPuA==
X-Gm-Message-State: APuU4Z+qIl3aHB4rTR7ThjIv0HVKVGgl96aAxs+p0+Ip0Dz+4jow71ye
	/969ku76n9/CI0lZWUMLU4GNkwzR+QsrDos6oKBBWGprWpMEXwyC1yb7/ZihMk0IhqtnQ1nI3HJ
	GIDgGbN42Kt8ql6qRoH57CG4/huUjByw=
X-Gm-Gg: AZFdTZfabbGJfix0bU78TUOwqdLWZPHJesLnVq54N6xxasSjnvntsB7LZx0r9pTXJHr
	HA5DpOohOUHwHc9/N96kGNOg9NQN0mQXpK/Chl0aIU8Evx8qbEVu93P8X4xRCcCzHiwAWbmt86W
	xItnovYJwYdPSuGcGGKtH2ud3B05XgR5AdH6jrC5d890J9sO01x9pFuSzrOcAUPDMO/fuguvUgc
	6ynWpKrKI6Nab/RHMyi86U07qUyk/HrTVxYfaA7xNqPLXjlwE52MH5d0s0pGzJ7rhZiexVYyK34
	8V2PDgVr/LWVoA0x0+U6gwqV3p5hXPE1r/bhyXaZRntfKsXIgZd2GjweJRYJa0AKBkZVslweJcG
	jPcv+oTgk8QT6pKT0qgeVPxmdtSsapp5fEBaDVwhVgBU6MycwVKg+1VqezvdfjrMQv04WAYwcuw
	ybpzt9zBMkNh83COpFzsAvnw86c7hyTbJ/LNYuEq053Yr1gCR79gs0NFfFk3PF
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4d1eb7d82d2mr321856f8f.51.1796335200934; Thu, 03 Dec 2026
 14:00:00 -0800 (PST)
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
In-Reply-To: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 21:59:34 +0000
X-Gm-Features: Aa3M54qD_CxVvmw0AHoZdqUxi5ZLdWdL4ForZva-rvLBDRdNEIXYJknUSofH740
Message-ID: <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>, Guenter Roeck <linux@roeck-us.net>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmail.=
com> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> located in the CPG/MSSR SYS block rather than the watchdog register space=
.
> This series exposes those registers through the CPG/MSSR syscon and updat=
es
> the watchdog driver and device trees to use that interface.
>
> Normal start and stop operations use the syscon regmap. Since the watchdo=
g
> restart handler runs in atomic context, the series also adds a lockless C=
PG
> helper for restarting the counter. Existing device trees using the separa=
te
> WDTDCR register region remain supported.
>
> The device trees for R9A09G077 and R9A09G087 are updated to identify each
> watchdog's WDTDCR through a `renesas,sysc` phandle.
>
Gentle ping.

Cheers,
Prabhakar

> v8->v9:
> - Rebased on -next due to devm_kzalloc_obj change
> - Added RB tag from Guenter for patch #2
> - Dropped WDT driver patches as they are now queued in WDT branch
>
> v7->v8:
> - Dropped patch "watchdog: rzv2h: Drop enabling clocks in the
>   restart handler" addressing Sashiko's comments
>
> v6->v7:
> - Added a new patch to introduce rzt2h_cpg_wdtdcr_count_start() function
> - Added new patch to drop pm_runtime_resume_and_get() &
>   pm_runtime_put_sync() calls while accessing the WDTDCR register.
> - Dropped propagating WDTDCR access errors.
> - Dropped converting WDTDCR handling to regmap as this would require
>   resource address comparison to get WDT index to call
>   rzt2h_cpg_wdtdcr_count_start().
> - Made use of rzt2h_cpg_wdtdcr_count_start() in restart handler
> - Added if regmap is available, use it for WDTDCR access
> - Updated commit message
>
> v5->v6:
> - Used pm_runtime_put_sync() in rzv2h_wdt_stop() function.
> - rebased on top of next-20260922
>
> v4->v5:
> - patch #1 is new addressing Sashiko's comments to avoid potential deadlo=
ck
> - patch #4 is new addressing Sashiko's comments
> - Dropped checking rzt2h_wdt_wdtdcr_count_start() return value in
>   restart path.
> - Handled the regmap locking in the driver and introduced nolock
>   version to be used in the restart path.
> - Added review-by tag.
>
> [0] https://lore.kernel.org/all/20260817192540.423994-1-prabhakar.mahadev=
-lad.rj@bp.renesas.com/
> [1] https://lore.kernel.org/all/20260814191415.2110732-1-prabhakar.mahade=
v-lad.rj@bp.renesas.com/
>
> Cheers,
> Prabhakar
>
> Lad Prabhakar (4):
>   clk: renesas: r9a09g077: Add helper to start WDTDCR counter
>   watchdog: rzv2h_wdt: Add syscon based WDTDCR access
>   arm64: dts: renesas: r9a09g077: Use CPG/MSSR syscon for WDTDCR access
>   arm64: dts: renesas: r9a09g087: Use CPG/MSSR syscon for WDTDCR access
>
>  arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 24 +++----
>  arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 24 +++----
>  drivers/clk/renesas/r9a09g077-cpg.c        | 35 ++++++++--
>  drivers/watchdog/rzv2h_wdt.c               | 77 ++++++++++++++++++++--
>  include/linux/clk/renesas.h                |  6 ++
>  5 files changed, 130 insertions(+), 36 deletions(-)
>
> --
> 2.56.1
>
