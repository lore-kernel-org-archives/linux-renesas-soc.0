Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228404;
	b=q0Ty6VduRveKMytDk21Nt+kx6CiPpQmbrJrvLAuCL58WkFZCzHJ6ggc4YPzA1Sk2bZza
	 FdzyU05E3N4HbJlMSFI6CHlx9UmtGSxbjkWnKGGoPtdsEhe5hXevo0xHt0mNgGvDp0w7P
	 jQ4Kt4RR6jCL2pDWuLKDGegs3CQLaHcPeSJj6chaTb5oPq7qROmLK6FfuwWgV72BHGKpr
	 lum6r/qomSavD1YnIcjLDf2iAmQy/rJt86WHo/KcA33NlodCSNtJRZTevfy/kman7RNJY
	 0u1MCSYpFRxMUtRQvP1urXufQRLqbswUyUn2DncJA6Yt1A9aXeG3gAnORFjuFEZa8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228404;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=RYBW/0qT5gsSVT57rPturEhLPcin6bg7fir1hBPW7Uw=;
	b=ynhC0jYwxQvyKseufGbuQYI9E2yKA76e9u8YF6Tbn/Ht0Fjqtj9wVWW18eMUCJQvTpMe
	 Qn/F8ty8N4cp/1l1D4Y5JJDjjyiRp1RuMVHkeK5ORr5QrXbTlgv0sVoJwuP1U1PwVhGfX
	 v80Jxg6o+6i7BZOlrnRlrq281GOBSe4rI7pcHvnM3lXfxY71fxG3yllPByRhHL8LEWAVH
	 LR0h2jtoCs+C7YU1sG+pdWCI1IJEislF7pp2y/aj2JvUAXSjlpQKyRRczC78WTm9iu8bC
	 DtCsi4ALeAN1b5L0v4J65ywwrFMXDHwF0ECLN0vt32hfVX93uTxj2Dpep+KZDvZs5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27A0606A32D
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ee3e658c72so7185188e0c.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:20:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228403; x=1796833203;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RYBW/0qT5gsSVT57rPturEhLPcin6bg7fir1hBPW7Uw=;
        b=BIpVvY40j2Bnt0LC309uFeNSnP1IDnEz8fvfMqRtE6bs1NySLRyRQQgZsP+60j7mob
         CYQLOaiUPXnj93sxB43d43RKnMo3EoqSWj24J7H6qcDxZK1zHlDu+hG5bb2EWOKI25g+
         RHntQrg0k6ySnz7jZfpemArZbMM7KVFiZhw5HvTMhcbhxALRYbKf4o4hH0rOhPwTP1KP
         igKuveR2BmRymngKU8lLRTqGT+4VV6lK3wa3vyPZXOgZ3H1rYJKkN4d7ofhdi0FuNm4N
         yNRFXJzXQIE1oY7dcQ8FTuaNMo0nnvP/GzZibGtjpytesDVvGipb9QQFWZSCQxOzUtwF
         ylIg==
X-Forwarded-Encrypted: i=1; AL+hErG8gzcJaZNuVDBsVMyE6CuJxct3htabee2Y6Y52KwiLNir5Gj94nQ1+DYPpOCYJmwoUnoCJ3Yfu37hnvmhvLn0Tfw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VMyk7PfFB/ks+DIUgdliuCQ4oqZEmUrgz4rfBuWX+AFguQns5
	zeDatOv+CX1VRKpwcC5/jDP4yitcAtzcsMiC2FiwAXjrCDZKjyJNTyBla/DoQut9
X-Gm-Gg: AZFdTZd5dV3UwMCXACdOy/llVlwwllYePvhrgTZukYhx9xDOt8D0FkNb6f/wCniNR0N
	Vm7dIKZYcP4/yoIZZTbz2iJ/5th1mlfYW9XwSzx/poyK/WlzCgzAFXoon67M1kLqp7cMS5+aF+Y
	ScHQe5rBZzFWXBzREtCreQzeZB5sJr2mW1KcVz8DfAnMk3Ui1v7ZiOMunnOkVuRq1WiHapSVgKr
	SY8u/io1g38aKJz3AK+EYn0cqC1q8IuGH1AXidH4f3oKq+PpqdPueHpRkweMgRvLEvKswe2jAFJ
	4otnh3KtIPDzedQ7Yf2lAQccFiPGuk+PynBofeOE8lD4SE4iojPGx/uUnG1N4aXEiU0FRqgC1Ws
	qWiGctu7Hf9P/yxb3AKWA2YbxGKjgflZklsGc8hPQTdF1Wkkl5J0EZaun7ACPb2sE/cVGT42iTb
	sgVnUIHJXKdtS1fiadTop2iT3I7IyYkIPyDRxYGFZPSQ5ZMHUfBu6Si55h30z3BjXeNeMWnK713
	JiHu16WQKCmnUladg0349uj2L98f01u7H5VeZUJDBrn/nEAogCdKjr+jrRM2WIE81FnW1ckRClB
	wYqW0qLZfShJMHW24BcJyk8lb0W5v22xa7mW6UeDzkjI8kaFZzUeNtxz7u8gstY62UloRvU8/3P
	oMQ==
X-Received: by 2002:a05:6122:288b:b0:5ec:d5e1:ee47 with SMTP id 71dfb90a1353d-5ee8aec1ab3mr31493295e0c.5.1796228402634;
        Wed, 02 Dec 2026 08:20:02 -0800 (PST)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com. [209.85.221.173])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b555147sm39520463e0c.6.2026.12.02.08.20.01
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:20:01 -0800 (PST)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so8883139e0c.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:20:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEAlOqflP6BSdgk+3hhL8W34Tmfe/yhKsftEdPRWlNLt0HIfQGeARb8506ZrbIb7C3v2DMg3rSuk26fVFKO3GOujA==@vger.kernel.org
X-Received: by 2002:a05:6122:3c52:b0:5ea:e179:326a with SMTP id
 71dfb90a1353d-5ee8af0e017mr27488647e0c.12.1796228401302; Wed, 02 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:19:49 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
X-Gm-Features: Aa3M54rDJs6uQxMtPscoTdnUDSq8OwonMS6-D4pLEVGrzgyEurR7s5I7gSZKZ4c
Message-ID: <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
Subject: Re: [PATCH 1/4] arm64: dts: renesas: r9a09g057: Add ADC node
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Add the ADC device node to the RZ/V2H(P) SoC DTSI.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
