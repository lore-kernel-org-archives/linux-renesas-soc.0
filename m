Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294535;
	b=i73mz03MSHKkUAD9jBHf3UREKi6UnK/lKeJkeCi8pRATnJ2iMS5PEohiv7VCUB2aHdK8
	 rU6r3pwc4mHNJeLqaQnxpzrHKV9K/cU0lXSq8Ru07BAovILofgsPe9HUGLzkKliv+RBqM
	 6XtkI8oNa7pgWHznCSjwX4pYBEwXd2Am+TwanBK3JCkPtrRvFRtcJGlZkANi+tIgOr001
	 kst1QmZeicaiEbw7vInwqCFkd7n/j7+HcIZ6t7QymuXpYQiqxNZWvSEnIbNSwEEAjDG/9
	 QVGsREVUCebtZ2QNUXNb2cpU6GgigoF5+IOc8qsaHIAnCvSGg0XrrtvbPwFSC1BIITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294535;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5xg0X+X8QxNRtukm4M6/JCOh6sGg/jzDeC5AAB/3NVI=;
	b=oZVyyA6iM/PItAUfuVigI+St33FoXSgtNTNX1lLn0Yb/smeP6lCTUM1MKH/knlukV7Gu
	 o9pHwfgA/BMORbqIjBWgK6s2719xXWQ2gGW4vzgdllEBoszi2tF5+eCtLx1s4iqHVXJdW
	 rkDfm0MxclG39qVI79EAS9man/p2pooXzW5dQWN1ahRGWKe4uWtIBaa2lYpwkO8cFY9CM
	 UT4Q96oJlyNRNLFdxsLcG54U016leJg3tEAbDELCT/j9HOtEw9PF0yyIqggmEZMM94u5u
	 ZoDQVQGuCrQFtooTM0k6cgfXJW4ykcbtE8oSbYB20Xs+GhKfLW/jmQHQPkN7c1QDrOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5F0606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 10:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so4621661137.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:42:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294534; x=1796899334;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5xg0X+X8QxNRtukm4M6/JCOh6sGg/jzDeC5AAB/3NVI=;
        b=e67rUI7n/CDB5hSdnUk9N5hpxnREYlDTWKnd7VKXFuhNXUTkJpyo5x30oHsG7YjUuq
         jyvkPD0JX/fK6mVR2eiJ8+Gi9r5KEzwtBBX11jDDhLf9Eskx4GbERRoQof+svhNdZ6wR
         3PZ8L2/c/Y5LutKtQzqPNCqq/7pzpc6YdsxrXb0xj6fNumgVY7pFCDVh5XR9xrG1bfHC
         kRXMs6fZLXN0lPVXEOAH5FIXxeKK9LZCTjdoBzFNPjheXl9J050cqjJNutkBIZPxs5Io
         feKA+5S5EVLOps5sPT+8ErWcFk8/X6UaeDh2Apj8ceJfzmmydBXuaigqPxed6ai4cLBY
         606w==
X-Forwarded-Encrypted: i=1; AL+hErGvKip2OUah2scdy55lno3aQXebDcUeN7QOpg50zSIiQwp+c2dXhNLQtD2AA8GalJ0oWCpYycRTYQNydq0L20E/CQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8D6PDUt4ry7J7bpYSzi0qlDfj6WusySzedetQe8LgSd5BjUYMo
	pej9QKzi903fpyKAXRqfSFYAIGmulOHB8qLotUY72J07ZrvStV8GreXDqRj6Mu21
X-Gm-Gg: AZFdTZecgAm9Uh4jT05MwUUl549w5J0QQyaF4+TjLvOpt7Qcw+Pnz9+xglrWNySek7O
	is8wQdxGbf/L1CpIpYplFtpsJVx5Zj/n2pyZsQWIPkuLZ/uYQTKbdoYhrFGN8l/BJLAzVMfiloT
	RJr7MDLxNnlsX5FxpFuvR6vm/nSVE3Q1yswywcknCu1EKA6gpe2JKmI83GvREwDReR6fGoDUuwp
	hgP82KU3PRhxBqrichG8/JI66Zhxw+y2qid0qS14Yn6d9s/bAM7U8USZKHIprCkCdmStFW3gclV
	hAHU7q1zGZrkxkwDXRTt0dTiPwvwASQeBTFOt9VmMdhR0XklUXoVvGfvbOObvj7R7eRbEI/a9qD
	8ThpiPA9Yltv/6Oqh7tk8xpTp96MdB+jphUCMGj8bv5PWz7E55GKC3qX4Cwkxk2xiIASaWlEflI
	Iaunoy1HPhLqsDPEB5aM1EJlHDIoXtwCzcPC4WCKd3bBN5ykbRycUMh19H+MS3GYD74QiQ6K+cU
	g4MO9hhXHDNUt03OwCGbuF/0YNgeoEKtTQNuKdzhTPlXfwL4tZL+5IhW5aOqEhl6OH/pSAtkxrn
	cuZpVY6HUni+0LodNaaz0AMnasbPDaUecH7vHPwiLveWe64EwXALDw4hpHCacddCH4I=
X-Received: by 2002:a05:6102:5494:b0:7cc:2cd0:e74f with SMTP id ada2fe7eead31-7d7398031b4mr25904058137.30.1796294533822;
        Thu, 03 Dec 2026 02:42:13 -0800 (PST)
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com. [209.85.217.43])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7fa0467sm44524560137.6.2026.12.03.02.42.13
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:42:13 -0800 (PST)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7dad1e3e649so225791137.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:42:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqXvobVTgrSYqg+Xb/Ndt8AFir05/B7+rpXbVnMoB+3SKAnc6ibKOdF8iSscXLTXeQ9EOr+pzwld3NBUgjGnKNpg==@vger.kernel.org
X-Received: by 2002:a05:6102:580a:b0:7cb:288a:b68b with SMTP id
 ada2fe7eead31-7d74432e4a1mr27076060137.37.1796294533397; Thu, 03 Dec 2026
 02:42:13 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001094041.135697-1-biju.das.jz@bp.renesas.com> <20261001094041.135697-10-biju.das.jz@bp.renesas.com>
In-Reply-To: <20261001094041.135697-10-biju.das.jz@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:42:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWPbhTPf-bcs_92jUtBHXvJEmCSCe1R1oZ47ANU3+sacA@mail.gmail.com>
X-Gm-Features: Aa3M54oo8SCWxGHLQ9sdwLEMZFUr20enBsfEPnFpSN2DoB-jNtNvL6QsU3blF5c
Message-ID: <CAMuHMdWPbhTPf-bcs_92jUtBHXvJEmCSCe1R1oZ47ANU3+sacA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] arm64: dts: renesas: Add LVDS overlay for RZ/G3L
 SMARC EVK with ITE6263
To: Biju <biju.das.au@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 1 Oct 2026 at 11:40, Biju <biju.das.au@gmail.com> wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a Device Tree overlay (r9a08g046l48-smarc-lvds-ite6263.dtso) for the
> RZ/G3L (R9A08G046) SMARC EVK board to support LVDS-to-HDMI output via the
> ITE 6263 HDMI transmitter.
>
> The overlay enables the LVDS controller and the display unit (DU/LCDC),
> and configures the ITE6263 on I2C2.
>
> Update the Makefile to build the overlay as both a standalone .dtbo and
> a composite .dtb (base DTB + overlay).
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v4->v5:
>  * No change.
> v3->v4:
>  * Updated license header.
>  * Dropped reg_1v8 and reg_3v3 nodes as they are redundant.
>  * Renamed it6263 node name from it6263 to hdmi.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
