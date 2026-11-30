Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058380;
	b=VSqpTbIRJA+ZJAlxjyTW3SZjWO5dMbKrgTXIuyHH5jgRp8wv2UjriPOUDBXVCQnY9xdM
	 xbLLDlr2F4nDMlMLLA3/Vnw9i3SXIALxctwIrdi3t7MxjRYFrc51RWdnntJtTHs5TdUlC
	 mYA5tDiZGJImmdL0YAH6y1CGYKH7ra8Uhb1Vscii0odybZwiiKipKQoCD4hkLrbLk28sl
	 2FgQ59p0xSElWduMGkjupHnJZ+BaMS8m4mP9IKZz8F6Si90jEUjoRuqcjM4U76b6dOHbI
	 qApSJ3tL7p0xUe+1HJ6XXJD5gKUQsPdNgl1V5/n3HAR8G/EXZ5d9Je9CZWjgz+GmSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058380;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0My9Ziz0FuG9udC3R2uYNMdf2UTB4T/g+mkDKdRyf6U=;
	b=BLSFi3eE4FFqw5BTgT6OY2sIHTHgj12PBLjXSFvU8o59EMcO4is439Hyr4JGNYYTU6NE
	 SzFMKFXxT8+ldUNdoaM75lbchA8Ze1Mr5oj9bO5V7DZpqy+4T8FiU9BRCT8LTHbyBAYh+
	 PAmnVJQHKSPrmY/qEv5AvUJJP+B9g5luOX+cspspvxC7tOSbkt2AjiB642kHY/YEYqahy
	 HzkDUG1pGjiecsfJyaxLbXWBHjqqWFlqA9O8r29qscDQNvgFg8A8R9AzPWjMob0DhbzD7
	 jQZMFj82N6U/NFTLyfstifyXaWZ5Gd6kJYtak84aVxwfpbYCt+s3g+H5mjW7qARoabQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=g2iTEo6n;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Vg5pnJWl;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED39E606A32C
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 17:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED39E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=g2iTEo6n;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Vg5pnJWl
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id BC97713803B3
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 12:06:18 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 12:06:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796058374;
	 x=1796061974; bh=0My9Ziz0FuG9udC3R2uYNMdf2UTB4T/g+mkDKdRyf6U=; b=
	g2iTEo6nmxBo53QglumPaGRBMaKZ6c6v9CpOcfvraldXmRhvY0PBb0ZWitWA9zlf
	R2p4BzuQVZEmXaNcIT4TJhsyLSt1ZB2c8440sa440It+YrhadR5TDu9Ww+TMT/9x
	hlaNyaByk26fdGTWu0gksucpTUF6kGorRBkQ3/B+HU/eD/R+iTGnUqRD/PdXpPs3
	UUmXZnbQHvTEAQrWIcHSRQuhpbysRtRqqQtQqL3LQXRCFFgVlbyS3ypiqlhUcZ3g
	doyA5dklOEuLxK8+Hro5f/G8vU8u0GkK9nAFDNMjRBiXJYdSbVeFC4g7vLfTaDIV
	i0ZAxLRRWvMhRTwV4ZIE3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796058374; x=
	1796061974; bh=0My9Ziz0FuG9udC3R2uYNMdf2UTB4T/g+mkDKdRyf6U=; b=V
	g5pnJWlOKmb+xJYBv618ebO20JjpIgcFIkXrxu7kbrWLfmAVTkN+55fODGPPR7oY
	c65bbKb8IFdUBPVVQ81fndNDoKcvaFUi6qsLOMd2obBIg+tKWlqayBjMP42uhKX/
	tqcROI0huZ1AnyKRoONnxjrZ8LIqK+LGbd10dK66J9LDOSA16b4BQXDsD8/kgBEf
	ZMqaB5D+359dtFyRs40pRb3d06fIad12loDBapGSo1aQjt63M5QFIinDaBga4b6U
	2AhLLKib0Sz41Mx3vXBgg00XZe2pJqpq0Y0Z/QV592nb1OUMxwqwN0MUi2ykuBrh
	DUix29br8QJ4mFL093eYw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796058374; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:NU1c7M7ClmwDng+E6gB/1wl5KgzusZcjgAWjo7Rdi7eAG5T
	TzbBcENP9HosIyCEGX/bhaqp9zCjDBsywFj7RQdHmAR3wsoJFPFOz/ae+6j3iow2
	3DvJICMTytqLeM1aIotUyukW+KFLz+7VHbMdyrNnSrkQ2jWsCIJk6E82O6bFK09l
	0Tfy8YUFuynVIqgp5jZBan3Qh+rZSkUpZxnJuA1raTXMOiFJ/GDHk3bBBcwz7nSg
	ptRpZsR4TmQCxipgamacFugorJmXk+oHkQoZ+p+EabebK5zfrE6a/CCH9Opvuj8i
	1x8Iv+zMQ095p/UO8ktB3Sgrs7c+qyYQHMhSlRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vKS7jxaV3EWg2aVo9zkQqci+Fwa/olyVzwqnT49xz4I=:uURyEUcKZwSl/ZPG6/a0Izel0ZyySsLFsks8ORtZJH8=;
X-ME-Sender: <xms:A60NazhOhA4XwXvB7qrAtQ55AjDYmNAtk3tkUgsBVTSbtZyPpJu4CQ>
    <xme:A60Na61xypM-8qhFHOYDiSAZ0tMF62K05_bDPSfkfi7dO3tF6WFx6OvHR1eUtNboG
    2IMX5-MciHzxdwKja7xx4q6fwnYPmdDKlNDE3Tg8g5MA6txKAwEMTc>
X-ME-Proxy-Cause: dmFkZTGNIenuVZxOI8o1tYcwWIwMumzSi6zhaI5KKufL3fL20ic6048i9AjGwDVsDLqV6y
    i8FiOiZ85G8hgpg3eOge6qilNTr3YFL4IH6TDVR4/nOXAEg+2BB79vb3n61rwSex/4MZcb
    lBInwlzt89yTjlo2GsVZZpe99hqw3dTxpERyB6nvj+zcVu5RjONno6BpKqeJG/LEUnhnlZ
    TX/ZtliGugDkS3fH8B9AYHvgN/BAs2scqzBoEohuGeilQzlC6zVN0TOPQn72kxuQjvyYpa
    cTvfYrBFareMqgZhBUCq1dBxXe84cZrurJhYyDqe191Z1ObdevEEMjoR5K5cpYlxRXFGE+
    JYArcBqQy8Lg9JV7I8zzLHUIvZZ6MOccodIoipAJFsia4iVDqnOdGfDaE2uXYgEYjszk+H
    h7QHL34gBUZiM/3r7wSyJ//tokkot8Uy/QDnVNzxa4qrskGfRYzlQzX5mSuNxx5Go+j/3z
    OtI+/kjCLQEGx3WVV+ZYRCgeomAR2orfXno/MFC2Z22tmBzHYVHO0YScQSbdkvNeDix3GU
    cchyXVmGJMVq+Y8IYTFKcu+Ic9tuhn2LjDcyEnBEvUlYB/BQJVn5Dg4d0XVNtHEhRx2eHi
    ZJTCeVp2AkFs9zc9uXf7WfWHSmA6GFyap67KOuaH44LuHv5mIcn2Mw8cnvYA
X-ME-Proxy: <xmx:BK0Na_Bpj5dKXlr_uF7Uz86j8k-za85UiPc_46e8beMiZ-pu2kjIqw>
    <xmx:BK0Na4m88lrbqEhCTMB0ir29eh-aZLY8rlVt4-jb8JCWOzY5zowx1w>
    <xmx:BK0Na1M0J8d7w3Cj7bVVdZi1Gmtc5r5CBlcG5GiZjJLC2MtOg_42pQ>
    <xmx:BK0Na99QOhQgrMtWEChyMLUEQMnQ-5sdevUiDSSy5lNkfgE4m2JTIw>
    <xmx:Bq0Nax3IrgqNtUArSOz_Z0TY08N-okj-VpAel8lKgMRUDL3S7TnkiCwA>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 39539F800A1; Mon, 30 Nov 2026 12:06:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjkTS65LruGw
Date: Mon, 30 Nov 2026 18:05:50 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <a28cfb14-8259-4ed1-9f7c-5cad95cacca0@app.fastmail.com>
In-Reply-To: <20261129-usb_rzg3l-v10-2-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
 <20261129-usb_rzg3l-v10-2-35311c80e9b2@bp.renesas.com>
Subject: Re: [PATCH v10 2/4] arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device
 nodes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026, at 12:02, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add USB2.0 device nodes to the RZ/G3L (r9a08g046) SoC DTSI, covering
> the USB PHY controller, OHCI/EHCI host controllers, and USB2 PHYs for
> both ports.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
