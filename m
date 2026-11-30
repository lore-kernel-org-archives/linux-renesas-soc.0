Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053430;
	b=3NvrgniPgnLkzjkDaBYWyCqywpr7Z2sTfFJb4pZbIcyNwWfdypy2msIHzL0lfmEBzLl/
	 rDIugRGbVo2qxPKsISzNX4lPS+8rpauwKI5HSMgZHv91MWBpZkFJ318t/C0BtXIsxQ35n
	 OBTsnNazvlERc1UDxqCslozgAB1711YKIaLunvxJHcBduXv8tc7sdpHctpV0kg/n5kc6d
	 T3sBCg+bV/dS3TEdo2d4G5pY5HxZye0HXlxfMKxerxMEJ2vLAc97e2GUhPtD4Vb6ejpcq
	 wbDzLyKJ/XFisvWZSHqcBziMYKr3GtT6qfBfmqNIp7emd7TmBVpYE+90sIHgAOH3blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053430;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=WMRrT7UU/tdav4a+0Q9YMnQ/DfkSTw2S6BBwL5c63KM=;
	b=kiVxvOH0mM1iHS/wEHW6Yaiwkqaj4QRvy9fvBsy9ZmqtlfBbshamVSLe85u0TaA9InwW
	 xBWj1r5gySO1mGqyjwFez/5vl9XwL9YMdiVCfIkkCNCIGAOE7kgqptCPn/eMb+7d5wYgr
	 I/8+nuLPeqjb4J+kRXv8oC4buOWgiX8Ls/CqHpiT0n4YHzVcDUPjO5K8zQCf3sapI7Vc7
	 XnuzuEPTiE/m+80klOM4d8h3A5pTZakffJQ83MW8/BZXKE8BxtRZKnaaypyHnvEsJc9Ib
	 aHBKHktTUSkvDXQevoe4TwXeMiuVXDN4JCzT9OL/1a13+T7nt9MYrEI+47eUO8IAZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Mk5HUwv2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Xm5JjmPG;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB49606A325
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB49606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Mk5HUwv2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Xm5JjmPG
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 1B3B7138064B
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 10:43:49 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 10:43:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796053423;
	 x=1796057023; bh=WMRrT7UU/tdav4a+0Q9YMnQ/DfkSTw2S6BBwL5c63KM=; b=
	Mk5HUwv25wHe5qyk0eBNQBrKB1wnaLC30hLGJzh3hNa6mifjiyL1d/r0s+gP+crK
	oJK3nRdHNYd7Nge9fGSMxs7POXqGnlI3Q/htgr4lPILSaUObg4ixeiWMpUwVFx3X
	4J3eNrBlhiIDwRr7zmD5G64FLKCMGPingMI2WODBopdZd+M2fpXYeeO+jORsfiWo
	J/HntZFOCGYup13L0nkt3rflH7sHwcN3cNdQPzhEH1OhRYRMLRtJDUFv3piornw+
	soP9Qg1/Nyz75wMn4m/wx7d510Hxiqn7iQ8yMIIpvDTYR1hiVZ2xiAHa7x/KIF9u
	EU+huQ6E29G+ax5bgpLVvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053423; x=
	1796057023; bh=WMRrT7UU/tdav4a+0Q9YMnQ/DfkSTw2S6BBwL5c63KM=; b=X
	m5JjmPG40RsT4S2K18jH9mrjqBzP3ILG5kQJmn70XqrfWV+V1nfF0GkI4svQpswI
	6MCClKKPRXbXR+xh1Fa+wcxcc4ydMY4ii5kvsdtAYBmYNXH0AOoNLwUXks7pYH2m
	uh4BusawSG68ZXHo8LWH/5l8NDD6OfK2J+3beGWdt/CnJuZ01FNGXfoRQ/Y6cwMT
	ZynoUtJou1QvHL01AbDr7dQ+IdVUNXCzeZrbDk27mGeO9lXeY5oucM1YT9O56T4P
	UgbFoylyLqwxDKMlucfkgw0XTqx0Y1xFBP4rrojhBZgeCrI2kFK2DUL48b2Jkb+H
	ksKi0vzxSmNeayaGTy73g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053423; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:OQZ/njpf9EtOjXNWyz95Jdw+E/+GcDyvlAXC7eVce7VZ89x
	c7asqOHl3wczkmdhqRlzMmvjPUUFMY3/Z76t82/a1+oeM8Es4ZMMrGs7L2Kjqx4s
	yKtrxsPpw4rqEMytxbN4Jc7lR9f6FCM4dLr/lu33nSasc8t9nhh/8JDAJTFaLF9A
	HXRFOkuD7giuhB9MhqUQE5ypSKQTaAyHJSNtFwYY6ddMgC0A+r7L9v8q/dwpTMxc
	yHiVRZ1mapsnQpmV3e0yMOTc2uyTVq/eKnUAhTyjHrO0q96Qa2s9OfLBPz1coK8f
	Zbef0A5ySnx8wHZ5hvq3U8ACLhKZ+dRXltJcAhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LsWSfIPYOr3RIQLiw6p8kIo62u9WRin9di5qHDx92gQ=:Bx1+syDr0yeE5zv42bdI/B/QaDer0jH3yBMKCbP+I6s=;
X-ME-Sender: <xms:rZkNa-HUbFKJj-2FcY4A7lkpr0iW5y3auHCOSeg2wokxksUXha6zqA>
    <xme:rZkNa6Kdkxi4xZbJoVE6XRUaug8vhSVX2oYV4mO_QPUImj4pNPnqRZ5Ba9o1muGUx
    lEfkItDr4Bc3uuwPYnQQ6-HUa_neTRF_rsODgRNCV01JTeVSKKyH7U>
X-ME-Proxy-Cause: dmFkZTF2Y8XMZk88Ex2Rgp6o9PVu7bkeU4xu9B90F+xen7+IBA1vTki2o9cKkjODOuxvWs
    UgY/ZZLYhGhv1PdNgivy+8cGfl9u4upRFXBpSLcaKVt8jnixqSYSE+pSNRtDLsknYzwJI1
    NO56wE6Ld+q8L+myP72pByyENSwyNMUROsExWqqrzq47G9KEEj0xeSeD0+yxE6ANOxD+lR
    qg9Jl0lJs+yMI4b0jO4XtTjXm+gSjan83bb7Q8ugLU0yNqc9TY2KUP6poRnLT2uiztaklV
    +iwLeZtExww2mjcxIiVLzT5yWlttaVTgihoIYb8ym3B/jzj2fcf9tPBvUvBRAggADrGmRl
    3+WhYsUpox8ULEqqOjR2Frre/Mx5e3DOYdcgLmjysdkWpR2V29bnOup2xHnuPNgfoTbNzx
    b1uKEx0ACkSeyTOrEB0DYA4tzK36Nn5DpaAbzqsfqNEMYqf3pUIWWyAgQJLzBM1OvEVTZP
    C3P696ujf+3ovjbsQmM6IoS3lF8ftGXAuGipPFmz9pA9iuil8sCREKxxfY+Ik1WtIQs+/G
    6yTNZp4b3vLyfBXlA+iTx4yMKogXl/Ajqh2YhN/G2KNpRqOlQbCnOOfyA1ZVIjGEFbCPt8
    Be5jumemtWGWCPRGLvCAgQ7aKeGwJnO+KiuHsxBPDtN2vJIJByGmt+oTnVgA
X-ME-Proxy: <xmx:rpkNaxp1HZZmVQUCTluseMvWUtaFd9JFOCduyC-JxiHur40HAVSftw>
    <xmx:rpkNa1N1ZhQP4UrPQIAkUTPR2QhFQo1Aa-5ntsc1lrLljF9H1JO5gw>
    <xmx:rpkNa9ccFybJ55JHBDhrdn1q4n57eekc99r8smgI6UFzDuOE-3d-1A>
    <xmx:rpkNazVD8y4-WAB7T6ltiT2003X01i1fHAJyMw-fCLCkWJJgNLvnZA>
    <xmx:r5kNa5fq1UslaBbFERtHzv5bkPLceOkjupnhPqy7sna7bQmpWv1HAwWy>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E6A11F8009C; Mon, 30 Nov 2026 10:43:40 -0500 (EST)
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
X-ThreadId: AfpHIwylh7nw
Date: Mon, 30 Nov 2026 16:43:20 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <229e3df5-55b4-4cc6-bb2d-fb9c947b84f8@app.fastmail.com>
In-Reply-To: 
 <20261130114635.2828952-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: 
 <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261130114635.2828952-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v2 2/6] arm64: dts: renesas: r9a08g046: Drop GBETH filter
 properties
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 12:46, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The GBETH nodes on RZ/G3L specify 'snps,perfect-filter-entries = <128>',
> but the IP provides only 32 perfect filter entries.
>
> Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
> discoverable from the MAC hardware feature registers. The stmmac driver
> does not parse these properties for "snps,dwmac-5.30a", and derives the
> number of perfect filter entries and hash table bins from the hardware
> feature registers instead.
>
> Drop both properties instead of correcting the value. There is no
> functional change for Linux.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> ---
> v2:
>   - Updated commit message to reflect the correct IP version.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
