Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291730;
	b=J9dkvGxrNyYUHDWOp85DY6AFZjddHv1/u3cQGfR6RdOtSHf3k+piNeeEMYRqSyoif099
	 SiRZnPzGyihG1iYtmnT7Z3ERAPOFOS4OSq5FttQs85SiAe4blWumQmVQKdLOdwoAPx1qO
	 jzhfxix6lKyaDQmfp5okc+6yemKGcIWteuGzVYkB8Yd8GJacxBb3CBXGIjD4AEzkrzKyC
	 oPctFAmeF7YUO2a5QiLLTOQJInwbRN5yAomoCIhQ0H0mc9d5YWMsB+waJngzkg8LQzHwE
	 fmA4zeA6tXXP+Srnv/xLlfEVOlrt1LciIUUZS6MdkuIamukYpUuhwK5hZy6Vv0R8i5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291730;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	b=5Lx7svxhR2POtthrDhIKgPECdoFAdQuMp/TANfamZPOY6M87GwiQAkKlj/uIYzlGrqzb
	 aZQQTmlnJeM/yj2bh2rQFI1qSvndHp2Fd4lTCQp5B21V7MBb69J2sCEZQFBUzgrlQ2vsz
	 Lroy7+U7xa9dfmjP3ifQTnRzgFmtwzKCAQFUpblBWP/QPWR9yI7MkB9gbSqZQ1jsqIpTu
	 lE/SVmDBzZwfQtfCLEKZdZ/2TtVMCm85qjNqi9VNc6lD05dAfFVJZslRoAYStD47/fZoB
	 xL3U2tXwsJd4ARXSGUTSZ5vgR7YvJQHv1bBGi43Yqb8wNsfZ+SpBi7Ur5/F9YyGMLow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F1D606A320
	for <linux-renesas-soc@vger.kernel.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504701F008B3
	for <linux-renesas-soc@vger.kernel.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291730;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Oj2Rkf2WGflhnT1G0w3AVhKMVid/Danak07p83kMfL9MZvWz/pwKmZrxjcHt7GUo8
	 KjQ/6HnCxMeATMmRNpJKr8JXcWh0o6MXs2yYpA1pQnBPW6HTsIrmVJwjbCEerLMLcq
	 Iq3dfm0mWK5Mxr09U+gwGLuEyvmbsOatv+YbMzUmGLcvo9qz0mO/BaUljAbX7yJpZl
	 qU/fEm7sv//PrbHSWqVE8nnM4DVnEs/dGE8pzs7nzVsM5/EMG2A/vwgScOnlDauzqS
	 KrA/gME15zBSQDTOeT6H2rwAB5Ze1uKv90Q89+gKJ65V3pjy66aCNQ0MqxEFLuD907
	 0Fg3clM9ZTY8Q==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c2e8ed67acso27550881fa.2
        for <linux-renesas-soc@vger.kernel.org>; Sat, 26 Dec 2026 05:28:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeSqYUgRgLtbKKPZa3DSoOn7W9aSRWmHyqjustPf+zjbXqYwacHMpvuRR9zPLJv3fyXNGP+yWB2hpjgnl0ar3bVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsxz+aNZtAWBRPb5+7F7VI4xjrW78P9CcxeA+Gq3UGsLeqTgjw
	vRDXbmUFXTm/1+Puh+RPl0Cjb4Sg7AiRApDO3cNIaqhVbN8wom+nSTF36SVtvMLlggcGjLsnw2W
	BGx0agdpWWOECvUGnyoeiMXb1sYO/RkM=
X-Received: by 2002:a05:6512:3c9d:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c5a4013623mr3362815e87.57.1798291728995; Sat, 26 Dec 2026
 05:28:48 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
In-Reply-To: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 26 Dec 2026 14:28:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
X-Gm-Features: Aa3M54qerit4A-9cMcrBzOlQrdeV4jSGdi_IXA7XTN4Io7j7Go4qJw8hgXQBKg4
Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
Subject: Re: [PATCH] clocksource/drivers/sh_cmt: Start CMT1 early on R-Mobile A1
To: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 6:20=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:

> On R-Mobile A1 both the CMT and TMU drivers register at subsys_initcall()
> time. With PROVE_LOCKING enabled, boot hangs in the RCU Tasks self-test
> at core_initcall() time. The first grace period can sleep for HZ / 10
> ticks to recheck runnable tasks, but no timer interrupt can wake it up.
>
> Enabling lazy preemption on ARM exposes this with the default preemption
> model. Full preemption already triggered the same hang.
>
> Set up CMT1 in the always-on C5 domain from timer_probe(). Register
> the clock event at early_initcall() time so that the delays between
> register writes use the calibrated delay loop. Reuse the running timer
> when the platform driver probes and attaches to the power domain.
>
> Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
> Reported-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Closes: https://lore.kernel.org/CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42r=
P4izMTwddA@mail.gmail.com/

Forget about this one, I sent a v2 in a series with other Renesas
fixes.

The idea to initialize timers at subsystem init time seems to be
confined to three Renesas timers and frankly I consider this
a bug.

Yours,
Linus Walleij
