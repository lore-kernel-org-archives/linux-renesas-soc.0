Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053491;
	b=i1gZLVQuUY1Yk/uRAitV0AG/51VQGeB580UNJZazFb37GQQmPcjJDmt5qbH37CbtCsIk
	 tfj+yGqztStaxVlHue/RJkTd6lY8OlyCV+RVTomiDR20R3Dk4tCEVwMM/FyzofxfEVfOP
	 Y5GQipXpeYD+gYCdBBeXXIZPiVkozcrjgR05ALv15BjiHdeRWQ8vKTqi3vDHBKA7nQwvl
	 IF/J2C6tNYLgBDmnlmZ044XlwZNJ63M2K8BD+qs8/g6cjifm5W9p2cI6r4oY/WOeplDlJ
	 l8WMmyJiZxud3qMx0HGRVBQcZ7iToRUEb9IC3wdQlcCmjSwzdl4MrNG1J05GoU6knyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053491;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=amPbUjcpftxbldUFD982eTsZp+OXimMndHarm+uLEeE=;
	b=HR0yjxF7LHtYvEG0by8N5mbv6jHjpp860JriWmMFlGv9UY63fh+0lRAWnQwOYKflPm8d
	 xxj25H0oFvjWH9Uze7p99JPs9XCbBrxncJP4bup/w66KQ19vzlDnYya+LNlu36nTrFuJI
	 pAiUI23PbdKuutv0aYgcQKRBhQQjyzECug28SngJ/Cqx2M+T17ZLK0E7llu94jmeEaUnw
	 uBbccIBVFuZ/XFcTRyD123ptk9+hWM3h7Zo3Y8CAA4fmTrcFJMm8l161ElvAKQ2xvyyib
	 LdwH4rrshhim0oUSLXRcEFerHHobuSX+XXja9yhbEYV8XtmhTTLvRqHepQNIyg9kPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=m+1BKFeP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ufa+W28F;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14CA606A32A
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 15:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14CA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=m+1BKFeP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ufa+W28F
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id C2FF0138064B
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 10:44:49 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 10:44:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796053484;
	 x=1796057084; bh=amPbUjcpftxbldUFD982eTsZp+OXimMndHarm+uLEeE=; b=
	m+1BKFePRwYa83PMcDKt1IE0MWBljbMTrXnaxtYWwfwtzspbnjp8OoNtVgg0ddds
	EvrdjNz8qBTqfkuRBu/9WoQeZP287It/yonbTraoIBuX/6cO+B7g0WEb+Vk1/pDw
	6rhT0IX5sga6W+2zoSXEn7pxvC7yZEvu3o5RypQLzt1DA65CjlZb82ea49PxCg8W
	PsvgxLCr9qYKlhUSsyGrIw44IAqO/UdYX6cxqCWOpB01JPkxkW8UgCT9LcbtizS6
	mH4lqQEyn+bZErI1MeyyDM1yrahBiVGN/zbA6Wxq/kDq2ipgPT0wruPG836blJXQ
	2v2l7behv104w18SL1/5ag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053484; x=
	1796057084; bh=amPbUjcpftxbldUFD982eTsZp+OXimMndHarm+uLEeE=; b=u
	fa+W28FAo9d6yG44PntMsXG98SGnJlNMSyJ7RuptKf7Qk5JZp2YmAEza9+DK359/
	TR5TzcyH8gku8r+xfkNXKRL9T1mR3xn37dFkT4/I40cdy1fHL2qr0+D7qk0V81DO
	7MvL3gTtOVCOvWSbCwPK252JgfqiPL+nGjPBKFwVNmP8w6WtoMeUOzccw/IsNF/U
	NzOtOTkO+eTku0Zyps/gSHirnxSq3N42lajn7/Kf2UA3uipJYXMJ1DXOuqKdG+Mu
	c+3zuF2GL2XzqtMtU+5ursROzMFhgYlNWSEG+pvWPBaYxI0ktGOsRda/HoqQuZFX
	taE4ztAg2YOdAM/D63c1g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053484; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:ZZJtIWq71XI03RouNGVP53rnXUSi30oQPe7HkYZLH48vQiW
	FAzDWkVsADDxVk52u06mZhRSH3Ec4hXgMpS793oMrJKwe6s6CHIJa1rdXNnmcV3g
	bFgAF5SfrZpImBbGZtHPFeBsE85MIO00usxk/LSYIHQqHrbYml+/gEjnyPjyyI8C
	aP/hlHPvK+5s+4jH0xLq+Di/vhl40GuUKOsGj47oxEgSDCz3p2FHEoPHZTpHBihc
	uMqe6sh6xyzXe9EMhX7GB8qC4rTRoyKZiaHduu10i8f+sBdN7ubThXU+tp5EKYV4
	xpvL64mbp6GFaUYPKjau9YxHiNQwzVg5MYgpzPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CC4L2tc+CF1geGh3RAbQlN+4sLLp9OGtLwznHiXx9nI=:ZL3JrkBovBzLwCo9AWMB24BG0oJe4tYx8Jo9Ux2xZ5o=;
X-ME-Sender: <xms:6ZkNa30mROmVm9y4KL7FrFzkjmoh1cSkyQomZyjTtg25NX_MqZL6Ag>
    <xme:6ZkNaw6FY0mGenDKEhL1RG_476_VEJ7phehKgja3mhjfq5eGnW93k8KqYWMiECuDH
    4-pgAc7EIt2UEpIneMk89OaDk3ozaxmbrtn1w4yQGqc4RlZl1FhQsI>
X-ME-Proxy-Cause: dmFkZTGrZIP52Xg1lMpcd8wfMufzcDX+TLBwZUXBbpLg3+cgpCK9L4gzNEyw7b2lonfCTX
    UZ2PsZa8ml/iMU5LRsbk7wpq47uj8KsUf2eZcsI3iltDyjVGe7TdilEN5ndmxM7N8q5+Yu
    ZMsRrg3U5oWZs+7t6m733LwbdME13Tx3lTgZ5RxrsZfJrIXbsZMZYsHrrNjU5rQ93h3P5+
    V3Rwn7S7aCd2eRa+vf6mcB4/iTx42XTj6QsZJUdj8auxByjeJj1/MwEjoIixbGXTZbhIkj
    G9+FIuosY9Kmx5JeYTycXvcZklGY6F2Iy4Kq7GglymbTKAqlXoalKWD0SQ4fOCKNZqnMOb
    H7KPQPsGTEjlrjC8uUtbqPKyVqb+DYVQ5fcvd384YiD7Q6fO6afaojbzfGPN54BaeHvWQY
    DKP2vwe2I5cnDMGqJ9AelVr7bHwKky7E4I22/yVxKLzyGuBY9uJxDC+yGvnQJqtRfYpOl4
    jaGwzI6HLP6y85ig3ivkvLFbLhWjwr8OUUjLkdHxfmkpiGNHezW4GGz2lzCteKRhhQ2znV
    DF92DMN2/lqMCt/flt/n5d/n8plxB9rGaAGuvpsXWG6R1TYGRa4VjNalMZtSOd68UZaHPS
    zrforaQJGc5GCgMV7kOxMfjvTZGc65bP0kb762Px7+C5+RWd31cQ8WMD8yJg
X-ME-Proxy: <xmx:65kNa_YP8zVH7LEd-edtnDXHv1DAbGMFmxfiyMvqMHEFF14nOBtmKw>
    <xmx:65kNa_8MS5a0aqNP1PKglhce3pLDs0bWIyjvrX5niAv-I3iuC56nlw>
    <xmx:65kNaxM5QM8IR5FhNJJf92JUjyNPZ7D_67r_XZHXwwnextZ2kmyx5w>
    <xmx:65kNa8EwIjQw7thmrmIDDQy20mgYqfcgI9FsVaKKBVPMzu4NOuD-Cw>
    <xmx:7JkNa2OkV3EB4jRTqM8urmWM1d165S5DMMXClEibZ18QjSf8w1uDu9l8>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A674DF8009C; Mon, 30 Nov 2026 10:44:41 -0500 (EST)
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
Date: Mon, 30 Nov 2026 16:44:21 +0100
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
Message-Id: <39b37942-5213-4ae1-adaa-331b17f60dd1@app.fastmail.com>
In-Reply-To: 
 <20261130114635.2828952-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: 
 <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261130114635.2828952-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v2 4/6] arm64: dts: renesas: r9a09g057: Drop GBETH filter
 properties
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 12:46, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The GBETH nodes on RZ/V2H specify 'snps,perfect-filter-entries = <128>',
> but the IP provides only 32 perfect filter entries.
>
> Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
> discoverable from the MAC hardware feature registers. The stmmac driver
> does not parse these properties for "snps,dwmac-5.20", and derives the
> number of perfect filter entries and hash table bins from the hardware
> feature registers instead.
>
> Drop both properties instead of correcting the value. There is no
> functional change for Linux.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
