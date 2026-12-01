Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122391;
	b=lnivorjAcPJMI32JsINjM1QTy0rZxCtFr1+ZHX8bHknmdPtSB3zyqq1V33OwdQ5tbCT7
	 MIar1JvZBX2RFQZJcTWqVNEv8KIiNEzs7QibNdZF0SEZs0Cr3ejRE1HN56iXkawFmS2xl
	 SEcbwXP8C7Wd30x6SUD5+y0lg98ptj1Aipt5/iVB+qA0T5NXm43dbIefg9RFEu4BByIUx
	 2CrNgz3ZRLZWuv4gcNkvbLvpM8PUQkANB2ihdSZqprfNrJArXZyHxxg36E91YwtfRQCzz
	 w8Q1td2aG53ctgSAHEtvVwhSbi8YBmqTZL7RuYlQf+oyISM4r5ZA7Y08vpd9f/F0Aug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
	b=pbSh+MHGzb5cJAdzYkoWN8A7WBKZi+5cePndDQkltJJSb64lJaWfBsVGRMAMrVT1my5R
	 NfeQ+tTb50aLrnUW8krQC7+c0r2HNcOEUnwf6nHsCi3iDov66uoL1SPbbvfVYoXKcTtFR
	 rCgevuSG8+TFo5oXDmJHB8vDIjLl42bseXnRk+7hZfNuwqrp5eNsIn0qi6Fh56lNZL/Qc
	 /trzHLhN8ZjkGxkCQKKKjKXmemAglXQqd8nS0uZ3VOdK+UbxKiN7aMDqyLo29I2fRdYXP
	 TAGQVMbVYC4UqwrevaZWCzHo+xP2bgFABbs+F4HzzSecdoNRToh67OX5sRG1RUyofMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK38D0wf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58516606A320
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 10:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58516606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK38D0wf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso110953755e9.3
        for <linux-renesas-soc@vger.kernel.org>; Tue, 01 Dec 2026 02:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122390; cv=none;
        d=google.com; s=arc-20260327;
        b=ndqMMHwOvL4bu6t+AEWopB+Eyi5PwlVN3rPngmFpnQVgvM8wccPTXtSmn+ZufUOlBH
         klFt6crtyXMGlUQ7M2IkI/ty22b2eCZEBVo1zE/urHOxaN3GTnmWM87NkzlBANUUUCpl
         HfAH6HxpciffAwe219+B21pTbzJFJ5vTvWaMpRa/3a/PgwzgvV86H5M4ndSkdE89otyF
         wfy3TqJYZP0Jfzs85G2upBqzg3OmTjTqkolqId5rxnpyz5F95kEolUJUy+CmivEpyKc3
         Vta0uCUXhWFfTLj+chYspWNC62e95TKjkAd56xpM8YmOK82bHrwzzDJdPNQVH3oUxob8
         y3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        fh=CvEdD7VIZbj4QbtazNISqqLn8NepsqUu9v9xgo90sSA=;
        b=W2huD4Ybi4gBGD25JmXuDorezhz0WZq5/USNAgWyrWuik3I2mYiGx+R/HVINhtrLKZ
         wcEsS19VF+9nHXVQOGgHGmUN+k18m99HvS9oiy/GS1kdi+G7yWILs31zARaBVu3icwYF
         0ewndoGNT92oHnJ0rPoioB2u9YJG5vDWQKUZZJItWaXqPiaLqpBMytbU1IYGkgv37xK4
         WQ8w7YX1HTIAsWMmGpItZP2XClNvrt6FwTvD1ukm/fWd36WTHhFelkEyRAYNv2Imc8oj
         s8JmO5x/e1ESjBLqkB/NmfKShGKTMYgxTwSf90LVGzTjdRKkO7xke1URMJB02IacrHBV
         6zhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122390; x=1796727190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        b=WK38D0wfetUziDPaXdEgUNNx1qzMoLB/8gE0CUJYVHOGiYwglvuL/eV7IgsIWB8s+e
         KhdlPMP0MeZKzu2sohfej9Q5nngY2UOSGbI5AueaT1XCF4V7GTkh+9ECi3WMxNDv/Uln
         DKDM53BeQm0cuJEKA4T+DW2opsEtDNwToY5kiutX0EONBZBQcPKl+L4B8twUfxGpIzrD
         fWdiZMuny4VneKmphN/YZQFiecsogZazQqlwH5aKv68LDYKCoJjcFQpS6+oB5qGgp0Ww
         gcLDHX+n89jvTEEW9NUiG0qkccg5pm0lrpVy740xwSvVJ2uwI5LdMijrGfCDED6eB32x
         vb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122390; x=1796727190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        b=GYphUC1ruqy5dVZ33RI9Pb+pOhFJnKXh+3MhYUbEhwkWIkR+jpdPuPfNRd4Nl8rh7a
         rfURQLIge2FtWJb69WdYnjYYdF2Ad+Sos5MqTOTqsXIr/8Ab1D/pyadi8KRRIm+vhXxE
         Rx09l2Ol6amXdlqebTBnYgFREJLE2Mfx/8yPiq2iUE3eYdQF5z6veGLWJ7OvlaN8GI40
         CtwR99ZdcciU5wt1hvpoZIt+j6b5/BeraHDKPso+na/2bP9D3vDvkXHo1Haf369YSKp0
         8Ac2RGUZjSJa+S/XuitzlUqMNxTluYTyvgT5+cSy1UxAZgeZ4U1Znr/RKMEYI1nz5zsQ
         fh9A==
X-Forwarded-Encrypted: i=1; AL+hErHR8eDo2CeMvRscGP2nBGyYrbNxa7ZggV2QIgAs0PW9WU9EjjVlYwTdpo00lia1Y7yFNplt7aIXdByV9qGX0Ekw+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/yKwk0QARzgxqWTCPOrbPoDi8Z45MB82dl3NyFF6TdcC0TDc6i
	zSY9n3WojxwtdA3dNmZwzzleABv+ekk9BxN197GaZtTgzowUs1GlWLBEucTcfqwxuukLwuH8/c5
	9XffiHmWbh9BGal4x7lZ8VQeOGeWmZKY=
X-Gm-Gg: AZFdTZcWJ/N0HhshNe/TzdFHk5HKfBEUeifARxtGjQvaBBhI2BjsXG3ocUMsxKJeU/l
	7NdY3uy1Gl2rnRLQmTBXT1pRS7J+4R99MOlpg1jPtpqTn4Hy5ADrRhc9E2VwPu18oodzUnERAxW
	Mgr2SevcFjl4iJkESK0UpZHLU42/gWv7eWeqmFBw6IqJK7NN2pJHsFhRAi1oeafNrW5Ogm/dh2f
	wIrBX/3BlSk4E1z3BN4kHj9koSnoBCiMnroqE8B0ThLOJUXnGKkk5thAL4qwXy6VB1ODGnvYMMs
	M3wfjQtmrqnFI1c3DcmW12Ia/anzdAJqdUE3gLHG/YuIG2wUXTzbUG/IfByqe8JWiAz8AVEyqJI
	ywrqBTQEN/WiPHRxIuo2Mqm2eyie1Qz4prNS09ht3IW1eHrTGSXyY0fgjUQxP5Q4UvHMiyXYrl7
	0p7GPcLONwS7dwifsXey6b2Vu7BLFPl5GbmXpCcdRJ3VP5r1nxnMNCJmOjPw==
X-Received: by 2002:a05:600c:46d3:b0:4a3:12fb:1ee7 with SMTP id
 5b1f17b1804b1-4bb88812c9dmr757002055e9.25.1796122389574; Tue, 01 Dec 2026
 02:53:09 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-23-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <179548718931.3135.3714317987961155691@kernel.org>
In-Reply-To: <179548718931.3135.3714317987961155691@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 10:52:43 +0000
X-Gm-Features: Aa3M54pe5-F1ayrzblB9romssHj8KHNhPNVFmc_O0CNd_IOAq0CbqIz8ZsegeiU
Message-ID: <CA+V-a8ugSnbPruPU-o-SuqzoCwBMWDSPVsshoqzUBrdXoCFEWA@mail.gmail.com>
Subject: Re: [PATCH net-next v5 22/24] net: dsa: rzn1-a5psw: Keep MAC TX
 enabled on RZ/T2H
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
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] This patch's stated invariant for keep_mac_tx_enabled SoCs
>   (RZ/T2H, RZ/N2H; the next patch, "net: dsa: rzn1-a5psw: Add support=E2=
=80=A6
>
> --
>
> net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
>
> On SoCs with keep_mac_tx_enabled set, this patch stops clearing
> CMD_CFG.TX_ENA and gates port transmission through PORT_ENA.TXENA
> instead. The TXENA bit is computed from both the STP/admin state and
> the link state. CMD_CFG.SW_RESET is no longer written during setup, and
> the probe path pulses the switch reset line instead.
>
> > diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.=
c
> > index 751d03b0bde4c..86d5b9d52f8db 100644
> > --- a/drivers/net/dsa/rzn1_a5psw.c
> > +++ b/drivers/net/dsa/rzn1_a5psw.c
>
> [ ... ]
>
> > @@ -996,9 +1037,22 @@ static int a5psw_setup(struct dsa_switch *ds)
> >       dsa_switch_for_each_port(dp, ds) {
> >               port =3D dp->index;
> >
> > -             /* Reset the port */
> > -             a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
> > -                              A5PSW_CMD_CFG_SW_RESET);
> > +             /* Gate TX on link state only for user ports */
> > +             if (!a5psw->of_data->keep_mac_tx_enabled || !dsa_port_is_=
user(dp))
> > +                     a5psw->link_up |=3D BIT(port);
> > +
> > +             /*
> > +              * Writing CMD_CFG =3D SW_RESET also writes TX_ENA as 0, =
which
> > +              * must never happen on some SoCs. Their switch is reset =
through
> > +              * its reset line in probe, so the statistics are already
> > +              * cleared; only disable the MAC receive path.
> > +              */
> > +             if (a5psw->of_data->keep_mac_tx_enabled)
> > +                     a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
> > +                                   A5PSW_CMD_CFG_RX_ENA, 0);
>
> [Severity: Medium]
> Where does TX_ENA actually get set on these SoCs before the first link-up=
?
>
> The new reset pulse in a5psw_probe() puts every CMD_CFG register back to
> its hardware reset value:
>
>         ret =3D reset_control_reset(reset);
>
> This branch then clears only RX_ENA. TX_ENA keeps whatever value the
> reset default gives it.
>
> The only code that writes TX_ENA=3D1 is the full register write in
> a5psw_phylink_mac_link_up():
>
>         a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(dp->index), cmd_cfg);
>
> Unused ports never get there. User ports get there only after their
> first PHY link-up, and the CPU port only after its fixed-link comes up.
>
> If the RZ/T2H / RZ/N2H reset value of TX_ENA is 0, would unused ports
> keep TX_ENA=3D0 permanently, and user ports keep it at 0 until their firs=
t
> link-up? That would contradict the invariant this patch is meant to
> enforce. The old SW_RESET path in this same loop wrote TX_ENA=3D0
> explicitly, so the register does accept 0 there.
>
> The following patch in the series ("net: dsa: rzn1-a5psw: Add support
> for RZ/T2H Ethernet switch") sets .keep_mac_tx_enabled =3D true in
> rzt2h_of_data, and this behaviour is still present at the end of the
> series.
>
> Would something like this set the bit regardless of the reset default?
>
>         a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
>                       A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA,
>                       A5PSW_CMD_CFG_TX_ENA);
>
On the RZ/T2H and RZ/N2H, COMMAND_CONFIG_Pn.TX_ENA resets to 1 (HW
manual section 29.3.6.2), and probe now pulses the switch reset line
before setup, so TX_ENA is already set on all ports, including unused
ones, before the first link-up. The SW_RESET path wrote TX_ENA=3D0 only
because it overwrote the whole register; that is what this patch
removes.

That said, setting TX_ENA explicitly is cheap and makes the invariant
independent of the reset value, so I'll update the RMW in
a5psw_setup() to clear RX_ENA and set TX_ENA.

Cheers,
Prabhakar

> > +             else
> > +                     a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
> > +                                      A5PSW_CMD_CFG_SW_RESET);
> >
> >               /* Enable only CPU port */
> >               a5psw_port_enable_set(a5psw, port, dsa_port_is_cpu(dp));
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261120002549.1908299-1-prabhakar.mahadev-lad.rj%40bp.renesas.com
