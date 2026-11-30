Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028171;
	b=0nvoAWOAOXd1N/0Ym39aLoCkP1kyjnz1V1odGkxUOLEt3STn9F44kErYWAbHUjYACEdS
	 ISJYw1gVsv98QQ5HX+NvVtX03PMqbE2iEcubRvndkeRy6UTuf8p9uP6D4pFs8cqf9D/FF
	 tIi1Zp0Wiz3ipazQp0n8DyBjCnd+4Fc+G9ecH09tjVq38kRfYSjTVs6BlBBK+Mv55yqNU
	 n/smfnzEvQTPFb7rqdVRZPKdIBbt7qo4g/ai/ERQwtrhRuNTY5cObQWsURmZQCHF3mu96
	 TwBXHhnRaXLyw/mNZtKSMyb6ktUbK+AOZ6htO0NOjUVim4hRAhPgjxxu5i3B7kcJqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028171;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
	b=KvHT5A/Xvwr2xs9gIB+jE3Id25ieI7vAknK0TrkaczH+eKZH7vmv7fdjDrP34WecVLRd
	 RtJwu+ofFlCO3pL9Y1FCKWBps7K8aX1itUIPxeUjBq16wn39lN5P+tCmZemo0jOgnhwxZ
	 l/Ad7VWxvnrvO1y3iQEMdrALYETONDr0t/XoXNgyWOiFnJ/DO5KAWbZZMqvnDOP1qlobT
	 5Hx/tX9aDDPHlLEn8VJ+lCzk9pUQUMOVY4wlPS9VSvC9Px3wm7Icqxnj0cl7/FsY4O+3W
	 ReBvavztn8nn7Y3uNmnEaNLBkJzg6X8IdO5L5zge2fCPLWw3J4WHNR3OH6jgt9XPEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A97606A695
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 08:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A97606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6e560e00a86so6250572eaf.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 00:42:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028169; x=1796632969;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
        b=vkxvsldxJSkAkjprfwTuAuFxgn8MIuvrCRb6nxXGLHXXPqrbOY2Pd9Aw4jdQyMIk+8
         woy3tHFMbjEQFPtT9CEsBTFqXJESOR7FoWvuW1pYW0oNeh23qHu40OM0kckWDznPqddz
         aDdR3EaRqJzScGWvlA9bBpuMuR+qJRqUS2cfJn6d9KTCDR3Uy8NlujTy+SXh2cLMDjKc
         DmHI8yh1XUmj5A6BKUjanV7Jxve72trPZobThhAcXap82q9GXMF4bvTbdUkMyAU9tUX6
         /zmZhmKHX/u1W0sQQS3T1nxRssU5IrrlblDICi3MWuw02C+8wFAS9UMmL/ZEZs+MkiSj
         fw2w==
X-Forwarded-Encrypted: i=1; AL+hErGsfUWxMayGcqGTXHLr0AzcB5DeVF9So087b8ORTI3fnNNrGKv0WGWEyf3ZEw1PrjNbPtjulxV8LnbRZQWzOBiNqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+kzk8+psCaURkjOAkUESi3agHdUupcg1oqImzHacHx6DYDMD1o
	CEEcBBynqCF6nBuUeA/jeImPkbTyaNUVweWNt5y3JWz1B5kFkfUF9iR1bpTJfMIy
X-Gm-Gg: AZFdTZd7ujSBhSpyntP95a2zOD5Mmm9QLKxNaALlZ24LIVDAyMEBravka533KvJJIjj
	E5mo7V5mHyS/E4QDKBIFnov0Cw6JRY415UgS4iAhm7sgzUcQ+7imbTi4ImtfNLD82sEVyR8SuHw
	xjCkaqxX8wfpGVoN55unIChSQi4Kt3pFcuQBS964UU46r/MStGijFQr1tgFyJD93nl+5DFkgW0Q
	kOpvY8okI+ZuQrNjcV00fZvRuQMWE4nrbFxlz4GJ1gDoH4CpR+zko6L3kvWfkQGf4cX9rsxWMuO
	iTnI4DHVGl+T0AsGJyEkm+a9EZQjjRHyLkL+/+lTZVxAdVDPW0OPCBa5gidQ+9hiRmrVs1FrawM
	Y8SrmsPMBb2qzIjSbDVhOLrCku4b7JAI909xCzIhytw2PJ3glPZNSlX7nO2GUVYKJLw9ZMaeuFu
	KyMhX9HLDVtQGt3tRF3KVlFQJZgH6J85BZv+RSKp1ta3DUcKNbbG63j5LlB/iDUetJeoHO0olVP
	ZlPQ4zZ3VE9Fj4+qWxT2YPWchcQmj+SBE+Jz6U9EJ2nFvZ0TZ8hrBrxi7ZnvKKdDVx9/Z/Rj/XG
	yXCLIjPiGidZ7xkASaZEblxNfFyRWqsMQrLauFkp9vgjakkQU/NcrAgb8Xazs3nhZIVDNP0=
X-Received: by 2002:a05:6820:a74e:20b0:716:c018:ed9f with SMTP id 006d021491bc7-71b3959930bmr19958775eaf.53.1796028168739;
        Mon, 30 Nov 2026 00:42:48 -0800 (PST)
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com. [209.85.167.182])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380e4a6dsm23044311eaf.13.2026.11.30.00.42.48
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:42:48 -0800 (PST)
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4f14642adb4so6199414b6e.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 00:42:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDe/edU8ZPcRfu6pHcyg5Rle3hU7ibSltAiyeT2cJK/6nQFDAazh9ltuak+6Ql109t9HKZY13gArZdaoVBM9FJZA==@vger.kernel.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be> <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, Paul Walmsley <paul@pwsan.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
