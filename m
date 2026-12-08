Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689431;
	b=p/p47ajRxZXXasOHC35r60qwqP5/kk2wRVbd2VfPaSKyzSmnAWGadE0jJaQtfafPU1cz
	 sNiRMlKHuCtbpHpoWCnUFxCGHq1Mb8ZAq9G0BvjU7Duc0L3zV7mIsBN7TXPE5XegbNF5F
	 DUu66iv2SZP4Ph2C4w1DpWgaiwkRXO7d9e/Dj5iOLrR0/9bt+JXMR/u/NoLu8yS9Ucze4
	 ALYThy6s4dmZMfz7+Ikx8F/P0CeOQchQ4AoQOJ6HD/w+G26nicyPyiAZzJNduuF/WfBmG
	 Cqs/qZJTcbEU8pFpjVxqK8WU53ID3i4mHa0mWDCsMniLcd6MOnCporDStql1NVWXCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689431;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7+h3fM4eX21PgER4PLLVTL2qCkgQ9k6orVJ0KcCd5uU=;
	b=mZ+eIIUvnQVuEysagnY8xqHkByh6BBtw0LdxAxXlh4wOCOcEi5RVU35qkHhWqCC4iUIY
	 Tvy+jMLwhkq0lxLdPsfaeLIFfxOPMvy7ugr12DpfIuIzy3Lpv5F9s8+TW9DND1/6od763
	 W+hhSp8bhsLCpGqXiX4KKb2hg2tBftycRQrWs054CVH3cdC3JtQHdDaZgTDblxHHsZbbD
	 5I8+ZZrmqBbEeDXE2aGTZCWv50bG/sDWKUT5+ei5wO/fwQXhGPV9A27bkR0oZN07Osk46
	 pTjM4KZQZMgEhH5TBocvtUSnfLUxSyxMorlUmc0b3S72eswXIln/ormTXPCKsbCiF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDXTl2v3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D60606A32D
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 00:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDXTl2v3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92031F00A06
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 00:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689430;
	bh=7+h3fM4eX21PgER4PLLVTL2qCkgQ9k6orVJ0KcCd5uU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oDXTl2v3HiCxByx3ijt2Ze2CfRPzguO4Hh7qbs4+rkC3/oCOrvsrSPgxbPlXghdR/
	 gQjk+oo+TgF999RK8jjvr3ajEs/p/RlaVftq/eDvg5KWEfZgAdvbWNLwkr0EX/h4Cd
	 bv0ehJr6MBqsh3+VMesI6Th1pLImroozz3U/iSB9DvlDs7LdjMqDLJiqc2N2huogYN
	 nbf/txoS7nNFwh6YqLSpzb9QsA2GvKmm5XdMETklg8tu0JJ1SiU/ZMNB22SBVsKC39
	 rmz5rDmvfJjpH7i2BV4k3vAMLLF5/8SZ3ejhS33LaYsKuoFW2AZypCgkqClBC7RArO
	 eHrwB0GPIh0VA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02426c82cso15456191fa.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 16:23:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGm7ZCuJELbGqYlWObrEMZNNMd9QomlysEAIH3MI0ylZL3SY/LMYgJWLW4iix0P1RhpcSThu30tF9tOIGUoyCttbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKwSLMCoyMJLrwJX/uzIvnjUXtcGF4rua5LCPoeYUiGV+zkxVk
	gSHl5DkR2iUNnQKW+daKMSsNhasqTojY7Mk3g6CgufSUK5R7VmhtGa0rPZvzp8764XPWGSE3KIf
	oC0e4ihsCFL2xJT1i4y3i4/GUT29Odeg=
X-Received: by 2002:a2e:8949:0:b0:3b0:10d3:260b with SMTP id
 38308e7fff4ca-3b010d32ccemr15584821fa.9.1796689429739; Mon, 07 Dec 2026
 16:23:49 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796654955.git.geert+renesas@glider.be>
In-Reply-To: <cover.1796654955.git.geert+renesas@glider.be>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:23:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLm=WF54Af+mhC4exQQ_+Q9Cdqsr=nWtUnoxyGOqbpwtvg@mail.gmail.com>
X-Gm-Features: Aa3M54pDrS6u1fXg4Ek4La94pAnGgIgPvsIc4VrBBo86OD0QiD6r1H2K4o7vaes
Message-ID: <CAD++jLm=WF54Af+mhC4exQQ_+Q9Cdqsr=nWtUnoxyGOqbpwtvg@mail.gmail.com>
Subject: Re: [GIT PULL] pinctrl: renesas: Updates for v7.5 (take two)
To: Geert Uytterhoeven <geert@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Geert Uytterhoeven <geert+renesas@glider.be>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:59=E2=80=AFPM Geert Uytterhoeven <geert@kernel.org=
> wrote:

> The following changes since commit b2a4ca3e3d4af9a3a1e02acdc934b3702ff8ff=
de:
>
>   pinctrl: renesas: rza1: Put fwnode after parsing gpio-ranges (2026-11-1=
6 09:39:17 +0100)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git=
 tags/renesas-pinctrl-for-v7.5-tag2
>
> for you to fetch changes up to 370881a01b26ab5939f3e328d21953c5f4cb0a5c:
>
>   pinctrl: renesas: rzn1: Use devm_clk_get_enabled() in rzn1_pinctrl_prob=
e() (2026-11-30 10:00:38 +0100)

Pulled in, thanks Geert!

Yours,
Linus Walleij
