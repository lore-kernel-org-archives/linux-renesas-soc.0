Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122299;
	b=MmQlGvxTMfCKbWZxVlSkArtiIFYuE7FjkBnDcX3gcVazscVIRxva6bSOZcPkbDta1+uz
	 NjiK1FuSFmTBs5v/L7Ekqg7bJpJwX7OMyLebFW+lV7wefCrqhYeUQzM6DILYXISY99SUY
	 TnF5/90FckE4BG7U90HeEfc28QOW7NWBN7csqvW9XyCw63ass7Qx0tL2dnhcMS8K8dTQT
	 3uwnoSERr5phaSZyHb17Y77iCTyZGVDB3Y/2Kdqqls3DEIpvW5UMRNYOY49B//tZThq2z
	 FBlFwT/HaRppL5GTzEIFwFReleONpOxLMFGMjBxuc313svQv8ibMym1Bn3jGd1zXDDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
	b=JXbp0p1gLaBbq+Q7JFZwMGJI9i0qe/rBafu8SWB1eZgIfJ81re+2WFdAJ5K6UkgcXaUu
	 oTZnYT9Y3Dt5KKqvznTWgbakbliqFh4jhEdnvBC1fUdoSNBUIah6XWZpi5qFMQ0PVFxCu
	 QdU4Ee2sDifzHxoLksotQ8HO/nej11F1e/UXdEvwZqxSM78Dhn79CCdpW47QdJtIKxwrp
	 F4uT/6pzp7cOSJ1xnQrcYl6M6NZGy+cIMWw5FCUM0/6EwcXtrZ7GRsnnCzpJaElxkPexN
	 1liKKz5YrVOA3mIgu9kLb68qTWy55/KhG/Fi5rr2MFxQhAn7J4uMuBGfRiGRGErsRgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRz2aYLH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED30606A325
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 10:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRz2aYLH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so119413645e9.3
        for <linux-renesas-soc@vger.kernel.org>; Tue, 01 Dec 2026 02:51:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122298; cv=none;
        d=google.com; s=arc-20260327;
        b=ULhSkAEDDLBPZPcNv8TTqa47p8jg1LjsDdVku/SbPgfspe66WYT1ml9V1poD+zEkUl
         YDbkQwHY2wiTsyEuHKs9QvFFegfcMXTOs5cynT7KiHvYxe31mirlFav37PPrjW4u4wDR
         s+8+WMmBM7/HDZSlXDktyfIS5A8PhdM8oLliGj2zWhxVYkUJXJWvkCzAdWa7S0KI0Dx+
         AuaymRYGNAjF4r5/JtDDPdTC8hdQH2aUrmxRU1L/+GWDQEnKcoZ78jsle657UyQVzZPI
         yDDycZ+wJ7x+W20aOijGIma2HDUAUbPod+6TZghxba6+YGcNRd42d69CJ2nB0Mw44OTM
         wC3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        fh=lKbUebDzcuvVwqXO/7L3LrfKR6XLUMPy7fiL9U3Y9sk=;
        b=S5XWwMhM+lkJHohZlwEYRCIffkFCu+GZJijSLqoZ+XjmFph6QueWUPvjdldpXPNqgr
         aSxmbklwedOyB9h04Kdfddpop9BJCvmsdPdR2pFmQ/yeSu/QMiiASdEL/vYr/+2eXMWC
         IM1133NOMdcgFAK0fT2nMBlxCYFF656e3nthf5ojXCtz05jRfB36kzr6xEFo0mg0jTda
         NE/reHaLPmBZDKmI8obpxJYX65rQuZfxN6Z0UIHAhg0XMiPcXJhSTo21us3kKvioAUY7
         SceeKYVbMd6vTWRfjbRPoU8wJnvfLCWHnoNO0yC4Jv4aIsTUOtmOOUYUZufvd8+D/Ifc
         ziOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122298; x=1796727098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        b=kRz2aYLHDDLFjbCNm8l8q0xyxGP5BwVBkSYZLss3WdPtqjg4RxkQnUpJ8nO3l0ePaX
         D9pqu/pYxZiW/dhXDzBl3fsLW7zOvEP8tFbALFlv71QcdyfoF5x4hwdaJyhc1BRQ00Sz
         X/nIjyJ0lEWhkcQaVNP+RSwZWXRc2jNixOM5ajvV9gIEbLClla3vq6O5Sd4zvaqqvBil
         3uxZ5PffIO60YDfWdwQpt0BVpRQrjUlzs1BZF/r4HB4/QTkuQvqSyI5QzpgQ5kcK2ryS
         h33Q5qovxrl6vh8hPLcFaFsgtkh3hvE9fQmAnRck8UIKJz9c9zT7G2gTHdNo4k2c2B65
         MJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122298; x=1796727098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        b=HzdUSFGFajm+/EzaAeiGSbdSJVWssK+fgl2rHzXnjfuOxkbNMPkn2D00fIcPMW+t7p
         x859AmGM720LhfptChLWWpuJWs6FX2V9lBZ2S5O7f5AHObzfLZNKof7AFUvWgEVgLS/7
         9tk0J+CuQYYQx0+/cS292xHK7/MiP2IsjxKFJ5h1sd4QcFLGJVQ4Dw6SxVNekHfA8ZzK
         N7Lv6gfP77J6A1qBVW0nmn4EWqgmcQBJ8ShU+j2Cuo5fHzHjL8jkm9hP/VtROl/z7R9m
         5EGPylyei8xkMFEJpDfELyKMrXT1oYwHdHalU8GlL5fK0fKCJ2JGWBxRWqnIxDvYv6Zt
         vC/w==
X-Forwarded-Encrypted: i=1; AL+hErF2Gcy05lwY8qPmOJeKqwCzXsztYGk3C/jDlkK+yZ3Mn/LgyzYDPwzqCpoMUS8DrgvEvSjU6WHcnNWE72znlWtMSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1zEUvb616xNvqyZ0ZDA4NePrsWRmIpylGqEwnr4dL9HdAwHYW
	L41X/Q1bp40mvLi/xiPQANgUqXNiAE6z/RdAa2e9d0XpzaMdbpanjFkujRLBTVC82bwtpyi6zhD
	+xfxFctgoT2vLdQKjlc0qHlaPzj4EkYk=
X-Gm-Gg: AZFdTZfNlrPj18AR3rs08aey0kfuW3um8+fjh0o9z53g2q1PTxn+WD1nY97gZvh/NpO
	bpt+CdnTc7xDmLftI/3Nma17sa1o7kvm30AsNQPo7CkCY88QXjA+qlyMgDRnrSgC3ak1++6eYbX
	k8R1nIZJvkHlNHVGH2A6s8ea3K7JQCeeYQs2pQlLaREMob+7srK21R6yMcrcNoRcOy0t+94CX3G
	BKdbd6/+G8IBZyMZpSMs9BK8JhBlmNI3EfbYankkay7mLlwc/xHkLjJm08nPZtj2AiazGAQDfLd
	k9LTXHYzsVbFghqMjHjxYE608yZS6NnVRuquuDzg3ryKK0e+RtyOUvk//Cu96WSk3MmZnIIKKi+
	7JTeRqdUhf5JD46gP+oOfqN7x/gzfhVPP/D4ElGoyv9gpBRkpD57WZ7ITKstJIClxfxhGTwXMLj
	qmNaEpveviq42y4y0s8lJpXCGW/8nMYqpcrO9xjX57tPGeNvGQ2OapOJSaiw==
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr705988325e9.32.1796122297460; Tue, 01 Dec 2026
 02:51:37 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-24-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <179548719178.3135.16247387052615724547@kernel.org>
In-Reply-To: <179548719178.3135.16247387052615724547@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 10:51:11 +0000
X-Gm-Features: Aa3M54p53TBHJt4EAs5YtzP36VcapI7y9HRcV4LbKAM2iAOyLwnraIptFapqcCM
Message-ID: <CA+V-a8ut1yFxtX+r7Kd8oLTt+GYZqUwogi2rr9=xAtybsSSd+g@mail.gmail.com>
Subject: Re: [PATCH net-next v5 23/24] net: dsa: rzn1-a5psw: Add support for
 RZ/T2H Ethernet switch
To: netdev-bot+sashiko@kernel.org
Cc: clement.leger@linux.dev, andrew@lunn.ch, olteanv@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, horms@kernel.org, 
	p.zabel@pengutronix.de, geert+renesas@glider.be, magnus.damm@gmail.com, 
	f.fainelli@gmail.com, ralph.siemsen@linaro.org, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, prabhakar.csengg+renesas@gmail.com, 
	biju.das.jz@bp.renesas.com, fabrizio.castro.jz@renesas.com, 
	prabhakar.mahadev-lad.rj@bp.renesas.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message for "net: dsa: rzn1-a5psw: Add support for
>   RZ/T2H Ethernet switch" does not match what the patch does.
>
> --
>
> net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
>
> This commit adds OF match data for the RZ/T2H ETHSW, which uses the A5PSW
> IP but has a different port count, tagging protocol, pattern matcher
> offsets, VLAN_RES layout and lookup table size. It also adds the
> renesas,r9a09g077-ethsw compatible, which RZ/N2H uses as a fallback.
>
> > Configure the driver for the RZ/T2H variant with:
> > - 4 ports (3 external and 1 management), with the management port
> >   at port 3.
> > - DSA_TAG_PROTO_RZT2H_ETHSW tagging protocol.
> > - A fixed management port frame length of 0x3fff.
> > - Pattern matcher register offsets of 0x3f00 and 0x3f40.
> > - VLAN_RES fields using VLANID[15:4] and PORTMASK[3:0].
> > - 4096 lookup table entries.
> > - The odd MDIO clock divider formula.
>
> [Severity: Low]
> Is this list still accurate after the v4->v5 change to rzt2h_of_data?
>
> The last bullet mentions an MDIO clock divider formula. However,
> rzt2h_of_data has no MDIO setting, and struct a5psw_of_data has no member
> for one. a5psw_mdio_config() uses the same formula on every SoC:
>
> drivers/net/dsa/rzn1_a5psw.c:a5psw_mdio_config() {
>     ...
>         div =3D DIV_ROUND_UP(DIV_ROUND_UP(rate, mdio_freq) - 1, 2);
>     ...
> }
>
> That formula came from the earlier commit in this series, "net: dsa:
> rzn1-a5psw: Fix MDIO clock divider calculation". Its message says the
> formula is the same on RZ/N1, RZ/T2H and RZ/N2H.
>
> The list also leaves out a setting the patch does add:
>
>         .keep_mac_tx_enabled =3D true,
>
> For the new compatible, this skips CMD_CFG.SW_RESET during setup, keeps
> TX_ENA set, and gates user-port TX through PORT_ENA.
>
> Could the MDIO bullet be dropped and a bullet for keep_mac_tx_enabled be
> added?
>
Agreed, I will update the commit message in the next version.

Cheers,
Prabhakar
