Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=mUOn7pessD6euYnd1hWH+pXwlJBtOk3hbTMKDSXzkah/yB+Q9BI+Yczu1V0xhi52w7VL
	 eAw5O9yt3X74xmwFYW37Fiuy3AlxhGQ+zzGS/w2woR/x6nah8B0w6a5OJUTMNYajLlNhc
	 u+1q3xzoefWVunMOiqICokiHC13SFlbAtAswkTg5T8j2rZ201/Q1mxJYHu6XIR5L0c9SB
	 p2ppNndI7NKF2i1Abdb7oyUrVFAbeQawW0tIHY0Hb7F5tzSkj8DvMKnr7A06PgIOvxjcg
	 KgzRRjJTbABCa9hVEppRu4JvOfGEEqyPkxBjdPQ+KLCSaRnqiW1kFz5D/9UiDCQxU7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=NjGi0EEaYlB5YR4IoKf//onYSZVh4EqueXoWc7BdqEReyMg3aVf6JSopv3slOSOWEh9P
	 snznLbmmuyBzUU3UYt0LdvlgzFzx9aaWI6xLlTkyYSPYY9uH9x5tMMX//KJjfX+qaPBKg
	 1kSvCBRBKFaAN2kTZ3uY6zpNCNRrPb58r3zDiv9wTTFwulJKxRrbtuRP/VZiTleIczcFo
	 /UYIjnCZSetm/MyTbl92jFkG1BCQ64P1hlyb9hzNVx7ZFU008Oa5xu0uCSUxx8VjoMq7A
	 65phWQRLJcOV8Q6UlLV1r8QDOJsl0Bsay3Aq2Esn5fM2+L7E5vmAk/WvS8OLJIRL18A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8AC606A330
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8AC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5587af3de8so74697866b.2
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=Y2WHd5sZFR2b3tGvCagHNfDE/yZ/z5PQKJDKAHtV4kspqhBeYhGaZ4bSl+N5ZN0JAD
         Q8r6rmxAFEmYOvqlwcPmk11CgLm6bL6y2Zq6yest8i/A6xVR83GM18QFURffWde9QvRX
         v1dZE5fvQ4yIFK8MIwzjb0IBjtVID7tbz+CUyP0Ygowpeir6Id6lmqGD/k0odFx4rFty
         PJ/WO1NgDSxXgRR9xJ+r1ROB6KIJTXcu4YFTYYUpgAzqeukXTDEgmH8nO/mRRvxv+IC1
         NtMRslXW0jkpEmBisTlZo/4tLMGnrRqznxbI6JzjK3bYzuaYjKlygohjT1ZSs9Jjj4mE
         GKow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=08eYYcnlDyDI7xVNqB+U3O9QDbXXzboElv/uRx6buHs=;
        b=ijUmgB6R3tqj/Bw7+sHWKxjVfCGh4eLFSb6M9v6/dDFJDNCUfaelvIVQ4yRT0fz+UV
         80A5ALNhPc2BtPW5rCt1yaYPD80LcfhICvIrFlIZkUEaVISNyRYlJBh0RkNRnQAw0S3s
         6ayLel3DoQHOtCPm/qNbEIrrf2to0Ql8UiO2yqDpFbhLTvx5JeAGAQy3bcgd0iosbSDa
         BNg8WV9ASQJkFP+hc8U+9FRyCpisiiM5TtJwT/xxen6qWFNsfNfOmJYfsvAl5LATp0Gp
         aBDNJeky8lUgpD824Aho3jehSxC6lYJW3THfydiWa9KwjHQV3Zhb5tShUYmYVV1KfUk8
         m3mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=NADDQJKI637nSk0mD+1/7z60L5KcNf1g3Wkj+39aeZ2IQHtMz/sX1nCogabvIvelj4
         DNZNEZIxdDQLyOBjDyqvgjY4uajoU8Mu1TKOwsDyyGwo6LYy8VosrE6dYDTtx7j+DVZZ
         qyX4k9BgdPHt8scBwDfT6t0mZSM4x2fomW7hniiAI5qxOYoBbSGY3a1MKACWRcIM8aEc
         ODZpZqgMyW8eOkPKKUviwwmALD66jKlBY5zn6Hd923qOgvdtMxU9e3xeYlg0ICH5awaT
         BBdDY0I7g5P07QB4db87FbmetpWcb0FjkVGHUN4o22UA3SwSbJeejpJ2IcBsbSvvWo9G
         +5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=g7/yBPNiM3mPygZPjNiPz3HmydE4f1pVp944nAdwDMUK76AoXQCAkaZFwTPAOvM7qq
         TvzyXn5O4PHOkehfrx5jz0q5j7a3qxBcLSpPQqIIff95vh1PjfJBJO0kETvQQvCyAhY0
         H6/mvqjPc21iM5ZbIJhhFflXx6xOvGo+jl4kUvcP/uutnNrN4qUxcG4bH3sWcoWFDHKL
         MtCtVrcR93RL6d/mub8wfYax7KScYSeRxps9blBz1/AHxThAai7mi6rObYq6NDHUTIiW
         XoFIS82ySzhwhhqbEMWhN0KUXbWhlz4Z4xXhB/OcSlSwJnHjywx+01t40lZIp/FVLxV1
         6S4A==
X-Forwarded-Encrypted: i=1; AL+hErESTwZ5Eg5k1WVDQAkLmBS/giXQSsYf0MSYCK6mv8yZWqPtM/xb+/MLtOcVAE0KsKf+YbDu826xx9MtL03hz8Mo4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBpQS+m336TT6GkA9VbfhHXQfKZK1P5bGDatsFK/h59Y/JHjEJ
	VBNzRu9/NJlX6dojm9/hb0i3LVqDSn1OtmusZg8dE/fE2TaJPd5ndEK0QHR+67qMW98gul4Ti+C
	mThkST9K3ve1HyexT2KwmHVCwTAC525lAklr5zrPXIA==
X-Gm-Gg: AZFdTZc94/3TNXOaJA3SHZoXMyP2PsT8cld9LeBmwrEoPbls8aW8Al6QB+o53OE/pq1
	4mV/stAnzdxLEuG4L2TLgNlwONYKNKHHlqLyH00u8uNk/fBsMB7jOyFBTjqeP07HhB+TjCfv8pM
	FV7AXGAI5bqciQ/r+lBp8ciwuXQSb1SzXCjfBHrhPvRkVdkcLXBa6EM+P1XazGE7A51qi1S25eB
	oO+q0+T3S7EuHkgRXAxDYsFqSzdvrN5t1tbGsrffZRe0TlkElVkVbDozta6cvtB0jaoh7f+tQWU
	xHUryNf388c1SUHP9jsnwdRpux7Z3g+kuBwIVOswbQ3Ew/Jofx6jfzmFbfNmHGiiRkypYT4opm2
	dp64rqTQm3OGIiTDa/haNVwx/ez39XOIpVPpAeUgVhSIkxbE7pZCKg5KGbITol7XbrVpEPAHbTY
	NO6dsZLiyUCxU+cLQ=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
