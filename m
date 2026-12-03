Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290804;
	b=TwXS0Dt6OIT2i0gub7JKKzj1t4oPPS18p1q1Lal5d527L864EhmSEbg0cbgf8z974enp
	 KAyVTjTh1wJmgCMGaQDY2sbk0snjRSvNJ3WCc4c6FeqKKDEt0qmV4GYNMq6/UczXA3ypw
	 IYzczpdmUklunn0vAL7oMAT6Fw+KoajwZgUQ/uUKYkll3iJHAAQZwq2lwTJgoN8ESxrms
	 0ZUQzJZuw6Bl+PaUpLsZ9+0c1ai5w1pcAN7eHSmE0Sz+/kZ0cwLjDleSVUoi2U9QIhDS4
	 eTSW5/xOOwBy2v/Qu22Erb8dukWOTGDjxt2wtPSQmdCqpdrg6BzSMZytj21dHEjx+Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oVanhismbHsz6mlZtDgMshAzYKK0VeKRKtfRWVg28oo=;
	b=FssDoRyXQbHJNmGoPsQqlwnxZ7eVoBANa9HZx+Uqf9UKv4PFjisxd0YQ59o+n6ICTEB/
	 PsalRGTGu+iDiHAh94O3weKFEOMRQnsQCFhWejJN4SpIrZ5Myb9dwzyI1nQEyXg0CIOOc
	 yi7vgsAU4H7GYvEXlp1/qc7M1Hz7fPrYCL4uXts1Fpuzv081onVmpxYl+C4uyXFnNg66q
	 2q0XLKhsPv7TXOaFC4QWmmOB3wlR+HL+P7IA8uOZcHNifMBQx1mtGcSc0kFEjZ64fIruB
	 Yh5fz0Eam8EP62DoUUWQOySWrvPwP+hgXago6TQ8v1Qb+0X/D95+n47HMNMhc7vgctw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKsZQ1nV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A89606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKsZQ1nV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so77462795e9.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 01:40:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290802; cv=none;
        d=google.com; s=arc-20260327;
        b=VCbBuPHH2s8QkJ955Qwf6y1M9iY79+GwqZvlYknl7CduK2Mehp2s++Sdh4VZpz2JuT
         yseIujCGtU6azRDMDiiNzTiA65CqSJSqMwtkxBTdHlgItCdKcIMRS9moI8Naxf+/QqeJ
         Gg71NjuGSKWEqM/r7IK94jvxeaJ5RYn0BIUCpqxmzlKuB6SsEtF+vqKXwc4UpfGAILLD
         lDChbA3RF0ao5NouFZHnJBeVvvZq/GrMtVaUVhA7UcCrnSjzQ4VWMfPG5E2w+jWAZ1/y
         bKrH9Ys1TAZHC+vm3BmbujdCR/wItEFMPm9zgCb3IHIckqHbzYb+jduIAMnag9xcgCcE
         LlRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oVanhismbHsz6mlZtDgMshAzYKK0VeKRKtfRWVg28oo=;
        fh=AUW68pUE8vnO003DNaF99TiMyNatAv2AqHkcoHfQOQE=;
        b=eJzpRynNkWqOpobtiKsxhdVJKTSdI8ocRS301TEwN/kwbsVi1aR0X558tjhSEp9E6x
         VBKZ4Fn3/QGftgy6GYkwdLg93yc+v0wnkmD6VUKYOMliPKfpo24E1sI57msw0xRNdBEH
         IajSvXou3S7OqNmbPsccf+SVs0HTllZRrOJqq6zWFElHhN+EuQoJRnT0UUQdqAllDqbE
         ZnQsVmR8h4uCSsPiJRGL1GymFF8NyB2e2v8U6jKYN0PDRq8OOn/fyjzFVXKwacPWF4tv
         WT8rJ0LvDowLYkXWO9H3XhRKoHpqpxTJKPHZp06eX3a+NRrs970wj/Sf7B689zQrDCnv
         jRlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796290802; x=1796895602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oVanhismbHsz6mlZtDgMshAzYKK0VeKRKtfRWVg28oo=;
        b=DKsZQ1nVNMEjjcEj8RU1Wdy08lQvUJ49EAYE2EJKiL9wXt6KX5Evakz6oYg+gM5lJR
         eDuvxMGl4JbxQNPOstscSn16UL450IQzfniyeNrp6OhnaGY+nqN3/U6Xjgb1WxuOA+EU
         5k50H6fpG7fNv3Wz90Fzts+BMtYYU92HJGr+9ouQEr7nWEb9IKSe2vGbV6w0UzuloWP+
         jriS+zO20TcMO2gPhyNcTYFvkOX9ViDqzJmJsvHVKO8YihY+fct6R0zxHsicgUN5+Ury
         phxeUAZAAGwpmMaucblcQzT4xlicL0dfTdFs8EzOMa3LSKrxC3eoAwqqwPVh2REpJ7TT
         zLBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290802; x=1796895602;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVanhismbHsz6mlZtDgMshAzYKK0VeKRKtfRWVg28oo=;
        b=vnstY1Gf+tw5qyVMWt7/rwL+9kKKKKBbJSTgDPGyNWb0wP2J0rtoa0gwJRw4eYtWt8
         BrLHBZVxMEn8aQ9IWa7cnvLSkRcYNckXnzhuDPTv0ZodVZo5k4KCl0SsKMXeGvWKE6lc
         zUEGmFikgpW705mdQVcLqfSja+mCxzkc35g8Ae9GSUEVOdX6gaZMFU81S3TpO5W+i7rX
         QZlAZrDI3s9BcqcD7+NOoq/fHF2XL0y6/kWIgwhN3JC/P2xNX3hiPPO1gZMVhaPg2dC0
         XG5Nmavp0WmsAjl2xfmVWBMCKGlgk3MF9dAW+QaMNRWGqUm1+rOpeCW0ezfH4rvVjP2w
         BRtg==
X-Forwarded-Encrypted: i=1; AL+hErHqDl/cB82ayjgCulRaxB0hrsF2NiwhDYad5hKHm3zbYFglp8jHRC/4KrewR8wf/+IbYlQ69hN1L1jXbB8pJCpJBA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ujk6CgN4Lp/6Z7lcD8JKBrx7Ma6jjPhyWA/sZMoHdkXn9pu+8
	6afzBuvWqQhinNc7lSgvnBuTEgrCYv1D/rFNJXMQpTZqJMkWvsOSIY70s3xcxJWyY2o4a/AJ2PA
	27kyEKk38CaenOiDw4J1SWrm4QitI7J2c9kMNZXxVmA==
X-Gm-Gg: AZFdTZd71CisoaPFik4UwLxL3lAQ6sno4LeWcBms5fcrSI5WKzQIN4IzRoSNxYAT4on
	GC/QH31DlycL4uB8sBYWOzZ78gqUOHHyVVjk7FKCCnp9UxkT17jtUrNQDkn6YEuC1HVhtK4Vsvb
	eCLn2daCuKa40MnWxQy7n1wtNtISoihIwvfDscvJIyNqu0VsI2PYV3ycpxJMRJ6Mx8Gu5e6F+Qq
	G7f5/6qq+ZPPZeddzOR+5zlqvaDa4wR0VSaqWZ3Hf0WhT1hS7sRb2p2rkfJU/k+e+52HwUUB1cU
	SIPCKHTPA+VOjtcXrphlnD0gqm6d5sUrzXTYGXXPFVVFffINaiBtljFo0w7rUZCYthgiQ89atjB
	zDVwFi7nFLlOTCamGZ66tweVP8ibIOnMS93yYLn8i6eJKEaOjVUbbImopl6hWO/vf9w5PloWrZr
	8AeaOOItP+RaUptdFmNDYXz0ie/lAxl+eWrZ7beosZn4pawlKLNUKyxstsXRA=
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id
 5b1f17b1804b1-4bb8880c73emr867264995e9.21.1796290802061; Thu, 03 Dec 2026
 01:40:02 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796288797.git.geert+renesas@glider.be> <ee1efc9190f143d47ba85e969d6880c4b44ac8ca.1796288797.git.geert+renesas@glider.be>
In-Reply-To: <ee1efc9190f143d47ba85e969d6880c4b44ac8ca.1796288797.git.geert+renesas@glider.be>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 09:39:35 +0000
X-Gm-Features: Aa3M54r5D83AlfIwIKX_RSajRRBJ39eafhsShapAu8GHkv4hVq-xKQAo9H8H05k
Message-ID: <CA+V-a8t2Qbbh+AC0d0XPja-PTfufj2cxOp5F9SnLxO-QaNPaXA@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: renesas: r9a09g057: Move wdt1 node
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	Geert Uytterhoeven <geert+renesas@glider.be>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:08=E2=80=AFAM Geert Uytterhoeven <geert@kernel.org=
> wrote:
>
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Removing the wdt[023] nodes left wdt1 unsorted.
> Move wdt1 to restore sort order (by unit address, but nodes of the same
> type grouped together).
>
> Fixes: a3f34651de428713 ("arm64: dts: renesas: r9a09g057: Remove wdt{0,2,=
3} nodes")
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> ---
>  arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g057.dtsi
> index 3a8d1e0aef5c6b4c..0bd43e6d134adb54 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
> @@ -598,16 +598,6 @@ ostm7: timer@12c03000 {
>                         status =3D "disabled";
>                 };
>
> -               wdt1: watchdog@14400000 {
> -                       compatible =3D "renesas,r9a09g057-wdt";
> -                       reg =3D <0 0x14400000 0 0x400>;
> -                       clocks =3D <&cpg CPG_MOD 0x4d>, <&cpg CPG_MOD 0x4=
e>;
> -                       clock-names =3D "pclk", "oscclk";
> -                       resets =3D <&cpg 0x76>;
> -                       power-domains =3D <&cpg>;
> -                       status =3D "disabled";
> -               };
> -
>                 rtc: rtc@11c00800 {
>                         compatible =3D "renesas,r9a09g057-rtca3", "renesa=
s,rz-rtca3";
>                         reg =3D <0 0x11c00800 0 0x400>;
> @@ -1181,6 +1171,16 @@ pcie_port1: pcie@0,0 {
>                         };
>                 };
>
> +               wdt1: watchdog@14400000 {
> +                       compatible =3D "renesas,r9a09g057-wdt";
> +                       reg =3D <0 0x14400000 0 0x400>;
> +                       clocks =3D <&cpg CPG_MOD 0x4d>, <&cpg CPG_MOD 0x4=
e>;
> +                       clock-names =3D "pclk", "oscclk";
> +                       resets =3D <&cpg 0x76>;
> +                       power-domains =3D <&cpg>;
> +                       status =3D "disabled";
> +               };
> +
>                 i2c0: i2c@14400400 {
>                         compatible =3D "renesas,riic-r9a09g057";
>                         reg =3D <0 0x14400400 0 0x400>;
> --
> 2.43.0
>
>
