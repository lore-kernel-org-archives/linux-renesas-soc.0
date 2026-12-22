Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947655;
	b=VJzNfOd+VsHXRAQMCUc2obB+X7juUnxGYxjdB9/Az3ypG0ccuOLpoKn++r7nW+RxcyJr
	 CaOpuPrhKvqB5bZ2MQ2zXl29ExSRU99nwcLavvobGHyeZYDk/LYct9z6RXtwSXVSQ1RDq
	 nqyRcJldFWLm+qHL0h5eA6jBzpHf8FD/OI2LbQ6LzVwut+QcsJiQLDSq01RB9CRtbls1x
	 nB5obYQD3a6uiMp9WagIWUqNctcpDTFrSIS/kztEhktZJoZ5AKZI7efujA581mMQWs5Eo
	 BE3W5wupIdEdyKfBbe5qqp+NNNYLmQ3VSmp7bEuIq3kdMwxY0rkVPL152c3Ag4ougRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
	b=xcUwqNiZvbq20HwUrq9aDy8WQfiFuUqUfmIlpM0Zv5ZyCpnoA8ssh0eIOsULgesTLFt8
	 MeecHQ2uKZOF5H06gYtgHRmeKCNaypQvAtC/5HCoyoPWNXfC+bCuv7sm77uWEDyDfKAYl
	 gEWrye+r1DHVI/UiW5Ugy6Iu2Kbofkc+98M0TiOe2OLBnztyeASZChclEKB2QePHyV5rB
	 jEizLLGdWMBu9MxjyXlNO8HY53Yc88zvUtinbC0UqxT718aJuumGaN5B6aGvLRvjecJjW
	 8r/9YKm35I/YNtQQvS5oDS9b7ossdkb+cLqkwPSoawS1wA6S7n+7VKimWOtMYjqc3EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hu00zCCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19623606A334
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 13:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19623606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hu00zCCz
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681dc3c31ddso890658d50.0
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 05:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947654; cv=none;
        d=google.com; s=arc-20260327;
        b=EZoJbRrMpsRzywsOblR+Rg3+ABb7raKbljlzKxA7QkWubIkdA0Cf5jlD3ZxG0tvOSF
         NHBRHJwpR4oX0FFAB4LTs7kNJof9YlPBBhbcJg5N2n58QQRs7gHtMYf4sXRG+BvSKAZv
         /K94mWLk0HZtWby48RvaWm/GKTFtXg43lDf/Tpm+TPCbfg1dyUdQ+kIghE4e398wR2Ty
         oHnVYzt2u3FLK3rP2+hm8KgvCdAzNpl/5zSMq+az4QLRGhsM/qVuKdk1zEQQvGPGHw3N
         RDn45fXMJd0uk05sJlnAnoj0fMSr7g9MQpWz3g5zORKHLfbZZ9q5CxhWc4ue0z7qmHHU
         4HzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        fh=W3T4DHkKcI9Eizc2YsPCzAlYSYentJo9W7Qky63voeI=;
        b=K1++BnkqdsWOiB9GidDuhyusvOmXU0WkouWxzB7+HMghwbgXCTWMSwycgjGdhUdd8N
         ZCKGOIj7mPV3BFG+nWp3vb71wMAUP60ODSObNI/4hcT2bQWs8c0ly0Qro2mbZiyh/Evh
         YtvkGSGcB5cV5e5VrTGUMVkp3OAVbg6hNsnhDlH2TYQ40qllsu7ltuZIBe769GMNRzun
         RfrrOdQh8/Bft1YyUMquE4cROGZgfNxXIyiCgTAKhLnltC2MWpfitpaBR0IVEXvTv4/0
         F+tLuYgeB3GbscKbr+sUD9r5MQ7Y8depIHWXxIHPKRPP5Yalg8oHx/23Lpdj05Bz+X1s
         qyIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947654; x=1798552454; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        b=Hu00zCCzQPvWNmv7PEBlqRkEUZF4pj5rbQWbJMyshy8zuo04i4MYja4xiCj8oRqjz3
         nmJWMqjp2Aek+bQ2GCrqaXAWgxUZrXSNWIqQSnL0hB7DcMKxH165Brn7lAHfBvlp02DA
         QcY+7t8HFiclS0Ql6SBtIlRufj/vQiNwFjZxSLijiLiyWnReJTst55oTqPwbdmUfWJjt
         IlDVAKMNv+64XGe8m1G6jPU5R0H8gikj74H229aIhZi6T0202afTJGeDjF5j64cKVg5h
         CahRGXxQYn/dFvu2GycUuOBhB8mJmyPtCF3iD/7r0utdIp+mpvFIP23lp/gzVWevj3Jv
         vvmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947654; x=1798552454;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        b=YBLctJIXvNjGBKlGTjSqS+rfdHoSB57pRZfx4osbOQ2whAcHImbZJwIRSWncQ2pMAs
         WjPcSakTmDs7JE1wQZUuMt9ow8LpMvnV+BqBRHEfK1gs+uLfSTFvDjxgrBzlSaq2wqp4
         fdIykWfsDPT08PMfVA91R4ozWZxqG/uuwhxtWI0BQsQjUTRcTTy0eZUsbjnIpDa2Z6yk
         ND5XBi82wFaA/tvzT0F6ui61ahT0toNyFu63UVXcZvTO29mm8LaSUMXt0905pqdM1XUh
         /89bz6KguJOLXJZtvZgI9AeBUOrdPVimDKRtsFdiSBVlqWCG4RWFy5d9CAyeSx+nL0l3
         wvGw==
X-Forwarded-Encrypted: i=1; AL+hErETu3MwIwLSoUQk3ZXoz9MGofvNL7+l6Yxc5VCd6m4aiYxapcqezEfxNfE+G3ZIzuDXrHnlEqIK5I0oAXabZ7oIGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGU7s5Hv6Am4hSlhBYyubg2qqdzrp9phIPWA0n8T8Xp8n8fHPOO
	URmKm5RA81UIs7RD5dO3+azv4Ay9GNudAcIdQ/icoccOWZlQEGMA+byAEduISbsKNIRpv6LNKw/
	qOMXQ8cyBXjzyCqDIgOD9Qwbluv63Wrs/PKY5xF0=
X-Gm-Gg: AZFdTZcTo5DQb+t8CggEx3hAj/RpyaBOPmRDLw1/Rnek1ENcUBRa74YBafdeojWNDup
	BnPTAdDnCH90RLBuCjIt+Zp9zqVwLCq/8VdvPmprtMdr/bIJ/Efel2aQ7oExVufssy2PEcvazdR
	bdStI8TjpXaxhvnwUGwKQjKznmTLqgvT1UizJMOdlf9JI8QjPCJiPg2wHsLkBpEI87e5wM4zTl0
	7bda6NTKv0Szmm0cGtLD9T2sXBSqDFdzDv6oEC4l8zavFDbAlDj7Q8ZPsiSJ19ewzzUCXEhK5Jl
	6TndoxvwqC8VapVeqIjLTAGdUbJJxpBnM7+soUZVqH6e0clc24t34n4Kvefvx5z+2D39w3F/qWk
	RbNHFr3fWxMCFpCiEQHIKEQrgq023iPto7bOgIPpNBaAKDCAlSJWTXw2s
X-Received: by 2002:a05:690e:47de:20b0:680:46e4:1df with SMTP id
 956f58d0204a3-6820eb2200cmr500756d50.21.1797947653925; Tue, 22 Dec 2026
 05:54:13 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
 <20261220153856.26124-2-davemadmaxxx@gmail.com> <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
In-Reply-To: <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 10:55:22 -0300
X-Gm-Features: Aa3M54oAj5JAccGyHFx15jhdoPspN-oQ3F4XucbYPsnklSn1z-O8SLu3T0nPlQM
Message-ID: <CADy8qZhQa+Fvhf15q4RfEKDz8Jr2-Z-meTsWocVie=NiQCpULA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values
 in smp_prepare_cpus
To: geert+renesas@glider.be
Cc: magnus.damm@gmail.com, linux@armlinux.org.uk, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Geert,

Thanks for the clarification.

Static analysis flagged the missing ioremap() return value checks.
My intention was simply to improve code robustness.

Other maintainers have pointed out a similar limitation during early
boot. I now understand that if the system is already compromised at
that stage, the patch does not provide a meaningful recovery path.

Please drop this patch.

Sorry for the noise, and thanks for your time.

David.


On Tue, 22 Dec 2026 09:31:21 +0100, Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
> Hi David,
>
> On Sun, Dec 20, 2026, at 16:38, David Maximiliano Hermitte wrote:
> > In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
> > ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
> > both mappings.
> >
> > Check both return values, unmap ap if the second mapping fails, release
> > the requested boot memory region, and return early on failure.
> >
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>
> Thanks for your patch!
>
> > --- a/arch/arm/mach-shmobile/smp-sh73a0.c
> > +++ b/arch/arm/mach-shmobile/smp-sh73a0.c
> > @@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned
> > int max_cpus)
> >
> > /* Map the reset vector (in headsmp.S) */
> > ap = ioremap(AP_BASE, PAGE_SIZE);
> > + if (WARN_ON(!ap)) {
>
> Please do not use WARN_ON().
>
> > + release_mem_region(0, SZ_4K);
> > + return;
> > + }
> > sysc = ioremap(SYSC_BASE, PAGE_SIZE);
> > + if (WARN_ON(!sysc)) {
> > + iounmap(ap);
> > + release_mem_region(0, SZ_4K);
> > + return;
> > + }
> > writel(0, ap + APARMBAREA); /* 4k */
> > writel(__pa(shmobile_boot_vector), sysc + SBAR);
> > iounmap(sysc);
>
> How does this improve the code?
> If any of these ioremap() calls fail, the system is dead anyway, as
> it ran out of memory.
>
> Gr{oetje,eeting}s,
>
> Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
>
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
> -- Linus Torvalds
