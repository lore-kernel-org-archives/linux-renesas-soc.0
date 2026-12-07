Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650743;
	b=CJedfpT+O5hMFSQq+0CRMQm7/2+I7yO6i5VNUu+pIX7cJ7urPc/SyWN10o+StDZKWDS2
	 yn41aeErw3T6XUsgieByBfZ5geNIReZZA9uXMOk+MviGA9mOHMwRjmJjomwm9sqh+MbuT
	 hyqrcv23woksxXzBsRPE/XJiVq8wxNHQvlCZVD/0B73Md4WSCeyAc2yiHRP9bRDJZNtXa
	 H3U3DoTkR+8m/vg4/YgY1taaQUONOVuKXVx2mNX4Gc3dZEbqveMlt8UVLR/awN+iKnHo1
	 8vfgLTTd/g1o5re6HaFmw3CA9WSBttsQhLuhvlfKQRrGcts9p/n3VBcINssgNnMa9Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
	b=bqCTZP3QbJ5T9B9yd69tc/XpqPc+C+WChh2gm/1nfzCmxhlmW2L5XTxPfhhr1H0OUMau
	 waf8kxs8/ToJsSwZ3mUgEPQwCUkd/5t93i4u7B0oINbpD26+Dk0SsAL5keIyCveLsfDC9
	 idObac3IELnhJXA6IwfMtYgdOqhBo7efWqneN5XRiavYRROHvm69IszMEz1oH2irbTADw
	 Q+/s6+ZJWjNvfZGms+RH6e25OCqoVpK0QXliny9SuK0fPJvefEiae/V0Okpvbb6IXLEg7
	 Jnb79oJodsYwngi0tsfWdFWUKGbSGae0J0zLMe1X4KFFlIaZ80oIqp30KPPhd/fKlkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vvk/Xjs7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E42606A33E
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 13:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E42606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvk/Xjs7
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2801396f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 05:38:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650738; cv=none;
        d=google.com; s=arc-20260327;
        b=EhtxRglx384sSINusjE8ZSp+qF0RPZ9sQDum3DhHHRPt1TOEVkKjw1LrFXIoHB8iDC
         XXc63kOW66tYjpvKgN8t+XA+OTisJpyBnagMw1bAJG7fS+Wl45HkKrC9qAKCjEgH9nWe
         IwqR8XCYfvGUKIwOJIwMYIetI31XvMzcNQpP5s3OtCOGgHQ9RbjLbyEUtM3ybvp+i9Kg
         BwCWjkE47X+usFgthZnqR/Vfw0TFRllK1Nwqrj1FuNOdZzf9DTsubUrYH0gDqQrSWJA1
         dMP1tGMn56iNck5ZNpAvcczI30+tykaIi1qydjmKQcMLnOcefP6tmUuBoRAVx33ogZ3U
         IHfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
        fh=FBgHNUqlmsQIi2bPHMlC7gfH/RDpQDcFINbMeZGMYF0=;
        b=VAmlks5Gs6+wCSdxEzc1TUVf9yPyL0Fvkt+Wwca/3Qld2+ozt4coAt02GZwBCpBBmY
         zeG0LVnvQhcth0q5tNwdbEdJYmPkcNtNeN7+hvUWZRuEy5o2n7RhT5RH6T3IWUiT8XH8
         aViSNkPvINRaKpn45HyFNQnpu7gnI7LHCiVJjQ1wILTgkVyN6YLL1IQb6Fg0uHZO1Lcd
         Ihh8PvYGw4uE88Fdmdn/upA1jbASpYAydwJngVhOG3mAfDv6niaWgOCH20gMRIP9bM73
         qwXXcLcspFa5W6BxP8rA4WH+QIOueMXMr2GuDG/3dvA7/Irq0guZk914zO7uqtkjpRYi
         fx9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650738; x=1797255538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
        b=vvk/Xjs77ldn/VaqlHDbyNvRlJWKXVqe8W+TbW2y9TmeC/zqeGSof8wN7zi58Y5/QC
         y/EDi0Q4AvuqnbK0cic1gG1uL8Aur5gkU4EU0fbz/1i3+W82a4aS5+HdrMtXxg5GmSxV
         IDYDAqoQIxgE1wtGwUXE3Tj3GA3Xn/7Zaa9Og3dV52fkvvNvAgy5shlPvevteP2Jz1Qs
         eT4A/X3sRnCB9lvRAi9Inrp1bJscSTnxpKjC3662pW/PC+oLlkPrthh/9pKE0g+2Vyqg
         9x0Qa4pXZoOZwkdhZgQFr5L7nvrXvKwqh7JOgIihV9m7h+qs+KzKIMma7NZ5IcfJMyEK
         06iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650738; x=1797255538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMac1ZSeACg1IU/QY2yWqIbafQypdfK4Oif/pPOx9Hg=;
        b=qU4UlWepHzwLWX1jWouDnWT1wU5VHwkVDIEGMhi87gKAPPimZk3sVYymaFWYi5tlRD
         2S8xERyzaIGLsr/33R0JrmCth71Cp2qiBEXMyKc1Z8YHjFEGd/pm1U5lMhH0XFziqXZS
         aj/8vfArCkN3i+6s8X9tD0Kl5MgP9lEpSMkt2Eu2UpAvxpTzzQubmKso/Zqr4bOcBBJv
         AAONhzXD3/x45SpaEure4JFs/Pu8WTRrPRYEQEVOimWihTw2G1X7lzBwsxLEYbXk/+fs
         cyDe6PMwQ30jWho0vK2fNXgf0gT4VZ/sco9oOcj6d4ZPM/Iwy0nvFO4f/ugUi/ZUdzF4
         PcKw==
X-Forwarded-Encrypted: i=1; AL+hErHftQzpMdKOaNCR/zwmxnXnR2mSggkPe+pMPaHJt5oWiyFJLvMs+ME3YX00axbDex4wHDn39qwx49QgomnlgM6DUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGERFUaL59iob6sSHFPVNXfhEHml+7rXU6L6SgZlDGcS5ErJ33G
	1iO2IVfCMsM6fSoNW1EmX2ZYWlOlsdXHMuRAp0yMJToeUnAr11okQpDZB1C5KK/Gb840LZtsgRJ
	BacWvBI47xKCYXfHrwXvb3f0WGkionZc=
X-Gm-Gg: AZFdTZdJW2AHyIGvUPA/HFCInw4Ry9V2CwQMwrcG+vo/TBnZyCov+x8Zz0IbfpVPX5+
	8VxSDfzE8E3WY7t2sz1KVBchesxkfJ6wRqmrIcA7QpXVc17Ssik+r0FEWHm05oND8y9+6zpIbWD
	Rpvdp0lqVBdLOPE2e90uqSitxOd6f2aBegL1gcUArsj8sFhZB3S05w7XIrDU+151a44EMVeZoRU
	nTXtDA2hk9bcHypmo5eFdv39ybq4ewZ/gGCjCF1DrU70IN6RkveHzU8ulIZT+lBz4nbL+ID5HJZ
	UI++BvDErsIwAYnfT2nKGKFQch2mrF9t2GZNjWdhn2OW7mq0TExt0A27qlQTJGVXBw/QCmhY1rM
	TlKUOtUvxfWw/9uBsFT10tM69iZwgUGvsW1StwkWVnAakUzrkD+Ekh5JcgYoXkLMJTn729CPu1W
	1HyEVV+juc0NZTmjCrFZE1L8FzCv/cEU+R8Yfk29zGBxjQAWRtQ15Jnxpzu0npqjZ4GpDbyQVTm
	P2+GVQmc+a+yyU4NAHExVRp1sDBFSDIz2ukF5N5NQ==
X-Received: by 2002:a05:6000:45c7:b0:4b3:e605:163c with SMTP id
 ffacd0b85a97d-4d1eb030cf4mr12784128f8f.42.1796650738408; Mon, 07 Dec 2026
 05:38:58 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com> <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
In-Reply-To: <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 7 Dec 2026 13:38:31 +0000
X-Gm-Features: Aa3M54qdi_ZUiLRvz9dZDcDJUNegCYwuTk9BjsgAJdz-juNzvvjx8gYqpwp42hE
Message-ID: <CA+V-a8sJ=SZ_RheMPH=gOevi1mhQKucYf+jGDyUdA-kvdNMYXw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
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
> riic_bus_barrier() returns as soon as i2c_recover_bus() succeeds, and
> riic_xfer() then sets ICCR2.ST right away. The recovery ends with a
> STOP condition, but the controller clears ICCR2.BBSY only after the bus
> free time has passed since that STOP. The hardware manual says ST must
> be set only when BBSY is 0, otherwise arbitration may be lost.
>
> This is what happens after a recovery from a slave holding SDA low. ST
> is set while BBSY is still 1, the controller loses arbitration
> (ICSR2.AL set), drops the start request and BBSY stays set even though
> the bus is idle. As the arbitration lost interrupt is not enabled, the
> transfer just times out with -ETIMEDOUT. Every following transfer sees
> BBSY set, runs the recovery again and hits the same problem, so the bus
> stays unusable until the controller is reset.
>
> Move the BBSY poll into a helper, riic_wait_bus_free(), and use it both
> before the transfer and after a successful recovery. Return -EBUSY if
> the bus does not become free, as described in
> Documentation/i2c/fault-codes.rst.
>
> Fixes: ba9e1b525478 ("i2c: riic: Implement bus recovery")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesa=
s.com>
> ---
>  drivers/i2c/busses/i2c-riic.c | 42 +++++++++++++++++++++++++++++------
>  1 file changed, 35 insertions(+), 7 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/drivers/i2c/busses/i2c-riic.c b/drivers/i2c/busses/i2c-riic.=
c
> index aa5092d10ac1..69526e46f91d 100644
> --- a/drivers/i2c/busses/i2c-riic.c
> +++ b/drivers/i2c/busses/i2c-riic.c
> @@ -145,24 +145,52 @@ static inline void riic_clear_set_bit(struct riic_d=
ev *riic, u8 clear, u8 set, u
>         riic_writeb(riic, (riic_readb(riic, reg) & ~clear) | set, reg);
>  }
>
> -static int riic_bus_barrier(struct riic_dev *riic)
> +static int riic_wait_bus_free(struct riic_dev *riic)
>  {
>         int ret;
>         u8 val;
>
> -       /*
> -        * The SDA line can still be low even when BBSY =3D 0. Therefore,=
 after checking
> -        * the BBSY flag, also verify that the SDA and SCL lines are not =
being held low.
> -        */
>         ret =3D readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICC=
R2],
>                                  val, !(val & ICCR2_BBSY),
>                                  100, jiffies_to_usecs(riic->adapter.time=
out));
>         if (ret)
> -               return i2c_recover_bus(&riic->adapter);
> +               /*
> +                * BBSY is still set, so the bus is in use. Report -EBUSY
> +                * rather than -ETIMEDOUT, see i2c/fault-codes.rst.
> +                */
> +               return -EBUSY;
> +
> +       return 0;
> +}
> +
> +static int riic_recover_bus(struct riic_dev *riic)
> +{
> +       int ret;
> +
> +       ret =3D i2c_recover_bus(&riic->adapter);
> +       if (ret)
> +               return ret;
> +
> +       /*
> +        * Recovery ends with a STOP condition, but BBSY is only cleared =
after
> +        * the bus free time. Setting ST while BBSY is still set makes th=
e
> +        * controller lose arbitration and leaves BBSY set, so wait for i=
t.
> +        */
> +       return riic_wait_bus_free(riic);
> +}
> +
> +static int riic_bus_barrier(struct riic_dev *riic)
> +{
> +       /*
> +        * The SDA line can still be low even when BBSY =3D 0. Therefore,=
 after checking
> +        * the BBSY flag, also verify that the SDA and SCL lines are not =
being held low.
> +        */
> +       if (riic_wait_bus_free(riic))
> +               return riic_recover_bus(riic);
>
>         if ((riic_readb(riic, RIIC_ICCR1) & (ICCR1_SDAI | ICCR1_SCLI)) !=
=3D
>              (ICCR1_SDAI | ICCR1_SCLI))
> -               return i2c_recover_bus(&riic->adapter);
> +               return riic_recover_bus(riic);
>
>         return 0;
>  }
> --
> 2.53.0
>
>
