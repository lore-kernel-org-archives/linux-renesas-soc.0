Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290744;
	b=2rt9s3/nnvt3Q0/sb1hQ0nJANLl9wolIH4aWpo2ByW2hS40B3Wm3ffvF9vMsXXkByFBm
	 /xQ2SAbBsSo43OLeYlHemSkEHNahKNPFjd7WhjnjM3xyO8sZKojXobYjtNzPr7B1EF8M/
	 ZeFq6ZHKSnEkXTOfjh/Bm6FQqIa/o2KhXIJianlHwBESgzq9R15SzNzoTTO4X7kpkcj/z
	 +K/Gt3+bA7TpcU2UgJ43Nwyn680Gw/nOJoGhC8w3o4v+Ka9WZrKZEm7NOQnNSjz60k595
	 blx7eDNJhkherUqngrbWswBiHllrKaxJolEP8HwXTR6xH0rFqaVg3Ncz4SzXRUDdhdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VWy70v+Vb5QcElXjcYMTLglcUKjB6Poua3QAgdlJu4U=;
	b=C7HZ1rE+5EUKNmkcxmPhT6tGrHAlRdjG5E7HkKScRkD+y90EaletVAt2Go0+xqL6Bc7s
	 gSvifbAkosRzMdn0FZ0AD2YD4pUVsG5QTtxEIUIKI2VAVcrdjYylvklcHRT6K4EnBqf22
	 HAqzxNPop3T+X/ADMjnobYI1VWc191jEsxq9jtA+tTHfui5reDd+dORaXX5Q2cyZ4/gzk
	 H5BZKthpiuL/jPO4hnWLclyABdewPg63QkV8rV68ThzqKIJH6wMR92rPXXsE7htRou6Zv
	 PTLhDpn1qiDIhDDkltLCvvz+FkFL5ErJuhrrlKtTx/evG/dWEVkdHVS0USFn9aiWwWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKzyepku;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D61606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKzyepku
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so115878285e9.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 01:39:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290742; cv=none;
        d=google.com; s=arc-20260327;
        b=UA0enOlROzaxKi3fmJf9dxfYXcQb3s8U/9Jpa2urTW7WvaIuMdd+x461aV8rLDmCMq
         7/UaxuR/IiIP46HflpzL1ZKL56LgROvfxDJWR2dmlIleLRTV/n6+p9BfIqKXHgPevkFI
         +dhjXP6fzxxEg3HdnVPI0XmPqSWYdLXSdrl8s7FcTFJlqOzdqRI5XSCRsieX0D7e9zXG
         Y4y7Bz4hx0CS7ocJtXX4rDBQ+uqY4XxTVuQL3aEOLqTylNponkfxKYpy6qOmuCiVb+ZZ
         aYG+cNVg414sH5ZuM7lpKkHVGciOetTpjWnlZ+HO3vKsklQL5/LegRQk0MITCEdhH9oE
         ZSIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VWy70v+Vb5QcElXjcYMTLglcUKjB6Poua3QAgdlJu4U=;
        fh=Vwgy8WhsRFO2Oqm0Ru3+nCneU1ljGKkTJAoRqk6eGL4=;
        b=dukQVGf4Q2YOHl74+WCpYF49Oo7r14rgXBSaS5B8Z1JpN2GWLZ2qUy6fUok7/QIirZ
         xT0q2M1iCJ4zr3ifQzO0CZI5t0MHI/Nok8pMtzNg4r+W23x31fifAVseCjqv8krFwUFU
         pqmY74oNV7GRbJASZteXjxlfZM3FsvEMf7GH7joYsNQSkmCr1uoGviouekt0CtBJHAy5
         GzL7afqCp6iIptpQTdPhVnFxmr7sHRqCljh1YhR92IqcJR3v2pYQIQ8KzEOpx0OOjquW
         dnSWB4/RcyiIYk+r3KS+4JY8MS/37en9Z/ZhMET1ihMBQwiBlk1DtZADEDQv5mD438Xo
         kCkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796290742; x=1796895542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VWy70v+Vb5QcElXjcYMTLglcUKjB6Poua3QAgdlJu4U=;
        b=PKzyepku/koIe6E/gklHGILAI0f/RfUIOaV7uMlvJ/Z+zY1pUGiUM8kOB80Dj+gUYa
         LXD2/ZvilIl2fAuF1ddG9I2QvPjyqrmJf/gJpyIDwEBy/yt0t1COnnD7KUlfzveQtvjC
         yEuVxfZK+A5th78AITRja+BUvNqCcD7gxTneSxduLJKLfNmLLE/M/seh6m9ozLgfMWGr
         ghJN4vb1gDHSTFfz0pPSTbkHA0JQQmmx28mnLpIhvPVW5rVcTg5iaRk80EnvAJ+YQRbB
         BPKeI596T7pXbxnWN7uknhnKDF4hY5WRfIr2y6KNKS3wLncBCXpBd6AhW3DiXnxmyNq/
         gYNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290742; x=1796895542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWy70v+Vb5QcElXjcYMTLglcUKjB6Poua3QAgdlJu4U=;
        b=a8OIQ0SFPcNNL30wSbeJtVjBm9bAKHHhbWXBQT64NoY/S2mq71G4gx5votPjxiIIFS
         T4cXfiGHHIien/4/g7Ji16kRP8poOxVrkEEZtlqgoxPON+FEGlnNvbMmnoNbzRhcKOgA
         qDhcc52PjdfaH2bHzXyG7g1C44XHVQ5PQ2yMDCiyjlKLoiXIB77wUgkl7JvBvcmr4H06
         asDzeGpuqasd8Qo5SpT2VuMzDlTIZ7jfHQxYyw0XI16omKP0CR/xO03TRdJhi++gEhGa
         N0Z7b6tCJRcQLFOz7VgQtyBvCr7kuIvmDgeHUdKt4ZEmB1vftXvzfC2R3c6thCyUKx6v
         IQSQ==
X-Forwarded-Encrypted: i=1; AL+hErFDVQdcmeiKbFXBz4HptdTP7HOK8HA8Bjp7MX9/ydMX/mnZJRzpJ74SG4lwXcvn0hYyrPJsnmlsIlk9menHyZ/o9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/osVpZbLX7TgSF+VSlKvh4Wz34KColta7tEONcdHzXCSRKXWLa
	zF9J88OgMOqNzkivSY8t6N4BDaLURyBONopPvaQ6PkgTXT8ux6rWU5fJ+NwhTnoTGtDwhjTTi0y
	5n4pGYmzOkkvr9Dnaq+6Jv75R9x0iMC8=
X-Gm-Gg: AZFdTZe6vYn1v8U44C4qo/LKFjAMkcV05wvuMxhj7iRdfPLTsh10066y09SsfwUKHfH
	uYZJlRdGssYUmB8Tqz3wO/YtSAcvWTFkNTJdIzn4adEoaUvyzZakNYoiFdSaU8b48HmwoEyKuBK
	n1urKNn/ncRFmDwhJ2KaX/ctkIHkLsYQ3sxE8Pac69+2IWN+NR6kJRk40S2K/m6FkVUK+2x0LVP
	dWVPYhaXnZMksCikMQ/wpto4LdTj7Yix9zy7ggfH0UjxX2z+reowscavupu01Xi0MTccOcoQ2Cb
	kxOSQbe0GgFARF2AXQvmMmPfO2Og4VdRKgPvOGaH9efuMs/Ge2uyEgoJA8fvgJpOOc7L0fPEynH
	N8z8Y+D3jtO2IDW7fk83FFaIg7b52W6JjWJTeNxvJ1qmWtt3i0N04WHXu+mR35glitBhgrzJyWB
	Kev/+Cm71I4zuNbpebsiWjJndtalXlMJ+PxHsF4TaBi8FHAH87cZcvQPlw/Q0q5k6X0V7jdbj37
	03LhsRc
X-Received: by 2002:a05:600c:4fc1:b0:4bb:53e4:a7cc with SMTP id
 5b1f17b1804b1-4bb88820741mr915789245e9.30.1796290741866; Thu, 03 Dec 2026
 01:39:01 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796288797.git.geert+renesas@glider.be> <250bc2535f4f451e91a1c06d61b80dff2a106bed.1796288797.git.geert+renesas@glider.be>
In-Reply-To: <250bc2535f4f451e91a1c06d61b80dff2a106bed.1796288797.git.geert+renesas@glider.be>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 09:38:35 +0000
X-Gm-Features: Aa3M54pV9G7LaiEDVGtY1NWJXqThkVaKNNiesnOjSHtwTZGZfu2QBj1InZj0wsk
Message-ID: <CA+V-a8srjsOeBfYdzbUg0bcC5zpo=rxS8JyXeL-vG6i9fgqTwg@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Move wdt1 node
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
> Fixes: 830558b4aabac59d ("arm64: dts: renesas: r9a09g056: Remove wdt{0,2,=
3} nodes")
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> ---
>  arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g056.dtsi
> index f4bc722d139ea5b5..5dc2cb08d0402696 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> @@ -616,16 +616,6 @@ ostm7: timer@12c03000 {
>                         status =3D "disabled";
>                 };
>
> -               wdt1: watchdog@14400000 {
> -                       compatible =3D "renesas,r9a09g056-wdt", "renesas,=
r9a09g057-wdt";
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
>                         compatible =3D "renesas,r9a09g056-rtca3", "renesa=
s,rz-rtca3";
>                         reg =3D <0 0x11c00800 0 0x400>;
> @@ -1129,6 +1119,16 @@ pcie_port0: pcie@0,0 {
>                         };
>                 };
>
> +               wdt1: watchdog@14400000 {
> +                       compatible =3D "renesas,r9a09g056-wdt", "renesas,=
r9a09g057-wdt";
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
>                         compatible =3D "renesas,riic-r9a09g056", "renesas=
,riic-r9a09g057";
>                         reg =3D <0 0x14400400 0 0x400>;
> --
> 2.43.0
>
>
