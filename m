Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650680;
	b=APJjnFp4Wc1b7DVHOuTZGmDRtQsP5Vq+gqGIaxKj+u8+uk2PcwlOPPMYJvJR+ceVnwtK
	 u0qgPLD5bdD9U0BOjDXuyQeBR4T8XOJXkqJpbzNciuYKh+5mHuHnZ5h4sHCZyCtXSKeCr
	 VPi7bMZxbdm6F0KnrV7lbpScqYpyMFk9/OL51IfalJUbOFZ5fVFEBbO0yP2X50JaOfMAS
	 7RC1cyMgwml6ueBAymeOHlpFtNrzSiybJTgsfpa6fRKt7N4HxHHfgjUf2GJFmO7qYG3aN
	 wcn49UVqWo+I4qLp5CIbp++H2k2jHFfzz+JJz5sBQoQBrDAbbDYmUZiAArhBh33JPOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
	b=SjDM5tj1lI+/Vkdm3xwzuJVS8d4UsCfpKWDVXrAM4zpmp9TpwMiu7kXWkI+I7ClSX4j/
	 RmoCg8ArOWI2Kc8j7Xbui1KsEFz2GOJJf8bnCzLyA1Gy1EKef/ISniWo3V/goxQAn7YbW
	 XC6XKtH/OCJSfapSPZu7MgI3Vp6o66LVVUcBhfqVuwo/7W7AuQvZOHP0uUuKfcu0uE+B7
	 4fYwiDvHfdPYdAWx17EC5hKUi9knK9qO/fTrAM5jc6xaz204N6GElxHGsVX5BQRVj4QQY
	 UXSFieaozvhoqfUpmfQuGeXHiMVzJGkHFTQYRsFOJ7/ub7wAc6yyghu4nP+mxPGt4Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gScJJcV6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAFE606A31F
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 13:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gScJJcV6
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4444656a12.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 05:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650678; cv=none;
        d=google.com; s=arc-20260327;
        b=F4eoWi/v9YL0w8MIDX443cN/ygpbhhwlBX02uZs6RkJIl80OLyQ0eRqGvQaqFQiYUQ
         kmjzIgJt3bjsGNquo1ue5qBPP2HCQqAEu9d+i2J73W/8O4gHzaU9EVglRniBBpCH7wzd
         T7S6GOv2cD9EwLmpLBOmM30i9lZxxKC8dunMFyrKKOIoXF5jUeqeZeh2UUK2Mv7FmAgY
         PAx8w3GAV61DcYGPMv7DwPZkhbecJLsVaFgvNv8oV3RoEOkFQ4a558tzZ7dMnj6x1CVX
         4mffrZEVzNlc7sJ2tKgBUHSwnLKWEsMV9v5ResvXExVvC0kvRwbQY9aYr0NCHLbyyjBB
         8GuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
        fh=B7ksD9Ywa2Q1vRGm5Wi29EeLZ7eUpDSKL1iMoC6+F/w=;
        b=Y0UNLOEbbBUN0X6U/Wap/Z3s1Kh+RNu3YYjo6LwKeQDWjbhPSZw/5n2R9jhG8RRCyJ
         uVdSj/rKTJp5A5vNL5NkIz07vrKYk9E8Ig3aPOgS6z2G3ZOY6darHrRS8+JTj4JpN91y
         0h005iQ3+jmE88j3AGPQ0GnQWVsy0Q1RNY66Jq0EQJCa+PkeVWRAD58Bc71WiYDG9KUT
         9dd6yjv2vyA99bxK0hh2GLSC+p15y/jBz7Lc742McaFoWcJ4iMcDD1JiQMlvlh8ywY1S
         o0/P3FkxskRVl/06zKzo5xYcPBd4tN7tRXMWH/E8KRhqbfh4XsIa5faq1AoHvZVl1kCs
         H17g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650678; x=1797255478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
        b=gScJJcV6uao5rvqZIoKjc8Gu6gDbCx637BiivTOLDNq2T2RwEGiLCjEfmbEUiSqSXR
         qUGr6UsyIna9fQ55DYianho7Ju5nE5CA+Vt4f0CU0fKI3iThVygW14idRlA0v4dGf7KO
         kxY6sNkGPBPmPZg8CSAnvwU+OKmr4Y4wxGMWNgZvIAv0TigUQH5TFdbK8m1eEm6t9xb6
         1Lhh3kmLqPvcuzobLmHu0gpfI40Lnh66LcPdGJpM38He/CpkYUhkq/FJPM9y/zKwgQGa
         yDZ67fR8UhEd6deEd0+k5X9uxNOpauxfzm4BScejTwlv/e8Kj2M1EsC6zG22qt9xM2pF
         Woqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650678; x=1797255478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9eSsPKlpzvhfBrFouDDs6lws7Heurv+rpanGlnz4cw=;
        b=f38XgFWjn9mgKU1MZDCO+mETMh2U29l1rigcm2eiaiDZm4pwMrPiV/4Ww7dADDm7CD
         lllnmyxO8sRAWqkjYk7lDYMmhxj5diBSIRhi3f/2ZG6FhCY2hZCGsc7Cw7kNj0fd/BbR
         2NlW21YKwHBeDshXyRapZl3lSOKW8kxip7WXYAi2APyZ1FfaJOQz8myubDVaTUy0Mq5f
         00vTs9ipmUTyRUvfMDtKIQfSQ0GZ/FZkujt1+mJl5BACFK5k5tgEQ1e2c4XDrF4waRpw
         t0wUOdhWMR2+SNA7fpbGCBWXIEoMmxjv/iMpfRGoEaeewgCWl0L7RRZFUmKLqBxC/9Ru
         5oCg==
X-Forwarded-Encrypted: i=1; AL+hErGrgyFJr1PEmSHXtlUGxv2Ja0e16Knb1MFcWF95g8i9oxKcu2Il8yLIMJRBFN/z4S4qBc1NJkN53va6TjXIU1PDvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPccCvSS+rl62Bna6rjSkfejQceHnJrZeeqBf/cAXZ4hBdYgVp
	h2uclPrcnnQhwLhdaJIB4SPd3tIDQ+7xlX6i3vlXV3Qww/yr6pmvy5sVUmPwdotMZ62cYPJN8VX
	yWN1X2rELNSFDkdzvlm7ONzMAVTdRtetBkeFm0uE=
X-Gm-Gg: AZFdTZf8V/f0XdXlVbrsR4hzW2vL9u20UUHL9gKTuqG3gXjy/pgCrDIb1JjBMBhTOMz
	WUXSKpaG/TbSX3wz1AMaoQHMw95thPuRbIOYmDmHuzgbHjAFOWLUdu80Va0pyUbI6DSIW3iDrzy
	Jrga3JHUKEV00sY8qQ1k7eEIE2S1oDzUpSx9l+lYLMdvKh/FXnA3tBTMOsVMXeqxq74XqsXQUpt
	VkCsCmbn1aZEQU2YG5wvulctN7+r4s8UM63aylosZuIn3b7agJp09sdBEIDo4qAUt+dWzemFzUL
	5EFS9KzDL0yuIoprBf7Yi6AwSpdzGs0M0WDb3CQhtGujE0qQUIzMtySIzMt54rXblwxiv/1pVFA
	XpYKbai/8JTZaO4v2CpCt3QTVRkfcaV8O+lsJzlT5E4AGvQObxevJiWja6koNIfivXnMoEaSikZ
	Y4VxdvnBLiDu/NwhkVPGvDuDyEupzAgEK1UdubTWYjMTezZAoLASP03wKC8P1lapARPcOaAktON
	BkeRZ2wSvpqAxLpIiXs
X-Received: by 2002:a05:6402:1f13:b0:6ba:37ab:bbea with SMTP id
 4fb4d7f45d1cf-6bcc1f2a622mr5758666a12.18.1796650678119; Mon, 07 Dec 2026
 05:37:58 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com> <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>
In-Reply-To: <20261207122016.153186-2-ramesh.shanmugasundaram.vt@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 7 Dec 2026 13:37:32 +0000
X-Gm-Features: Aa3M54oGr9iYH4UCX6S-xyNNTDPvfU5ji5LIH7wumbgJnds744MCX3HR7NyYjb0
Message-ID: <CA+V-a8vKxfXZKF7SZJJNjQss9mEYzErsMw14taVHFCxFa9kKcw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] i2c: riic: Fix the bus busy poll timeout units
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: chris.brandt@renesas.com, andi.shyti@kernel.org, 
	wsa+renesas@sang-engineering.com, claudiu.beznea.uj@bp.renesas.com, 
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org, 
	andriy.shevchenko@intel.com, geert+renesas@glider.be, 
	fabrizio.castro.jz@renesas.com, linux-renesas-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:20=E2=80=AFPM Ramesh Shanmugasundaram
<ramesh.shanmugasundaram.vt@renesas.com> wrote:
>
> The I2C adapter stores its timeout in jiffies, but readb_poll_timeout()
> expects microseconds. At HZ=3D250, the default one-second timeout is
> interpreted as 250 microseconds. If another master is using the bus, or
> a slave is still holding SDA low and is about to release it, the driver
> gives up waiting too early and starts a bus recovery it does not need.
>
> Convert the adapter timeout to microseconds before polling BBSY. With
> the default timeout, the poll can now wait up to one second before
> attempting recovery, including when the bus is genuinely stuck.
>
> As the poll can now run for up to one second, raise the poll interval
> from 10 to 100 microseconds, as i2c-rzv2m does. The flag is checked
> before the first sleep, so a free bus sees no extra delay.
>
> Fixes: b31addf2a08b ("i2c: riic: Add `riic_bus_barrier()` to check bus av=
ailability")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesa=
s.com>
> ---
>  drivers/i2c/busses/i2c-riic.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.=
c
> index 26b9d608fa28..aa5092d10ac1 100644
> --- a/drivers/i2c/busses/i2c-riic.c
> +++ b/drivers/i2c/busses/i2c-riic.c
> @@ -42,6 +42,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
> +#include <linux/jiffies.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> @@ -153,8 +154,9 @@ static int riic_bus_barrier(struct riic_dev *riic)
>          * The SDA line can still be low even when BBSY =3D 0. Therefore,=
 after checking
>          * the BBSY flag, also verify that the SDA and SCL lines are not =
being held low.
>          */
> -       ret =3D readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICC=
R2], val,
> -                                !(val & ICCR2_BBSY), 10, riic->adapter.t=
imeout);
> +       ret =3D readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICC=
R2],
> +                                val, !(val & ICCR2_BBSY),
> +                                100, jiffies_to_usecs(riic->adapter.time=
out));
>         if (ret)
>                 return i2c_recover_bus(&riic->adapter);
>
> --
> 2.53.0
>
>
