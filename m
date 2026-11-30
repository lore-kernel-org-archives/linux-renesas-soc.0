Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053387;
	b=njQY6TdoKQzMtANsiId0GQrIxKa2vRGVz5OJWmy3Auq0mY+lYY9F+tRcAVWFYY5LXZzR
	 BX3y7t2zwQjhLbNTvAdAoX/x74GCdBtJAlqLsKz1tnsvYmM5OvacK1yP2MobJ/L57yZH6
	 qCoLLg7EAGuhEeaUFBnPi8m9dHTHLU29TeoeWBAVig+znsWBGNwwlfLi3IpkPEWjZ5Iig
	 UJNVMB5q7qFIf8EOVEDqbgoiRUEG2mRwl2oIShmP8xM5ytZlqTU23T4QOvDvURD+636lK
	 wCstknbpRDQ5dGSukSwKjT4meoYUgfB9FeWIij7fw0mCXWU7LWNSq/4QFDSK6cc7tlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053387;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wG9PYnOjZ1y8jZhbmgwRWl4AtfbNBLpNxxR8o3C3RLU=;
	b=3oGOgpXzj8nUj41t29czlZTyO+4flvkLBwaBl4BlX4c2cWXl5gWaH9i1YiYeAcCF/2rk
	 bLbZ4kPX2vdVPrS1jUuhPPdb77hpBL8pj7i4LookjUH4Gxbb5Hqc/LwANHmgXPEMaPGSS
	 aM9WrJO1wPnJWof4QvIH0r+TDr9niLZ8YHFYHEw5whGFQE9EpFSho/U2Z9WhEvYZaA2Ix
	 VrrGUZgwBa8NC20E3wDQ1022OPgavYdFcsrsZWdOqgM1b4pi7Qdfn+ejhYdOO2RI/yuT2
	 r3ILuhCPX+Fm4E1XLli4tD/OwFHyHqTnopZ2xKMjjPaoG7s9nYwAvYr9rDsGgjWMEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=a4B7c2+L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dR1QOdhV;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D37606A320
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 15:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D37606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=a4B7c2+L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dR1QOdhV
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id A1CA61380639
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 10:43:06 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 10:43:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796053380;
	 x=1796056980; bh=wG9PYnOjZ1y8jZhbmgwRWl4AtfbNBLpNxxR8o3C3RLU=; b=
	a4B7c2+LZaVjV4kcv65VnbbotN2GZgIaxXwjAj0orPLeU90TOUj7CS6uV2Mw4daF
	CIa9pim1NAa73ms0tcY2Ka+mDcavWeZ35/wrgitQPIbwBPdiU47GwXZ97EttTOzU
	wfWhPz8DrL8N5/RLjif3O3toA1k4jcGoScdunlrkds9QAziBDulIhx7G05lAhbbX
	FQmbmviNRghjixlrAV03zQy1kItXnj82B5BghFDXYkajzPi0P4Dgm3OuA3cbLxeB
	9kGYmmvMxn5pWd3XC1/vMr3x7eY2EWlO/RKEGLDx9XwhBWXgNfTbv7vWLgVHte+Q
	WAJzA/qs1MuIoS14kZtLsQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053380; x=
	1796056980; bh=wG9PYnOjZ1y8jZhbmgwRWl4AtfbNBLpNxxR8o3C3RLU=; b=d
	R1QOdhVgF14DFP67VqsMfoy5ztR0Km5rcyW1uTZpHF/Pt3qLbU5jtrMV4Rcgv+CX
	aGS5PgaGaH1Oh/uW8+ix8PUlkAWBi5sv0F7vo708bbAzZlQ7Cg5T5cQaSJczVuJA
	ZtU4IAD7zlcfxs4TDH0OtUUDdKBtLwj13MSOLmzIyUHNxF32ZqRNGBogh8/3DhUQ
	h19U09a65LKf78Xyh0MAeMiJpLLPcTSQwl0k9ykLKNGK9TwQ81I32f7xqbZpXgs3
	sNbnIIvrkgIzTwu4/qPU/Y81KEdEJKd1jqG2hnuwaXh362QjzMO6StSaJ5Y3F1Lm
	AwtLAZh9U6eum/urll/8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053380; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Oe9tdjcPSDR9AmRhnUfH+F5CP5U+/FkTdxX1WzvWFEib6q8
	ZNsCOq0Wgv1cMA6rTaJ4ApwsRCagzOf/iTvILltr+NM9VztAMszD2Ja2+rycqOH7
	kS297HiLtR3In8fUJuwhBFpm4sZD84DItWXnm9VN5crEWGHrxS6O667ib2VdsxpK
	k2gpehf+9Ifs3WCkh0B/oJ+RCFF2reztSW9B9Icd2szjrXyTnR+MOvDF2nqq+KLR
	5xqLBmruAduSEZgoXz+qm34N3es8gX0NzKD2JvvmNljWgvPCsgwjkRUGoKeu2lvd
	JDErpZz1XZzl54l/j7fDJhVImjNkcEMBJOfEiEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:W68xn7fgcIYcrokPj0CkvplRlYwJqPscnTGK1e0I7/c=:/GQVgkCMdIOm01QaWuFnPwM+7NpxW7xHhCfRHyQ4A/Y=;
X-ME-Sender: <xms:gZkNa5xWZRURYNekjkn_Xi27pBSJBG3Q6iTXVpDWsxtoTzdFGpM37Q>
    <xme:gZkNa0HcVCNJ--kgXTEiZX8Qcq_QhZ8vJV9hpDAIXBvg4NXN80ZAWWDt5oZEZhVNT
    -H89pdU9D-qm_jQ8-Qsh4CGQlRvuuU2cnI9mTBLG9m_pDXED2jdjco>
X-ME-Proxy-Cause: dmFkZTEYTlU59PIiSfaJZ52rODuaAMH/elDWpfq40gOZG7Rb/e9wm0ghGwF6ucAHdSbuYX
    /mgfAeH0rHF+CNucW736t/W2dEPXJqky7Us3fOGK2QL+4ecgGHK+caOFQkTkzi+GnndV6N
    gL1NW8cTN13PI7CREmCoFM6Kr9s/U2ysRA3sDxx70RWRGZ2flOlS9s/gi1W8w+YVb/akmW
    ohap119CsPJdftRun0JmkR4rlMMUw266uE+t/QC/ct7Mpd82wQnnJvNkLE6A8okCWb1ym6
    nFcTfQiu+cZwCDt/BnyQpayJc0fg/MBrqSLE0f7CJ4wShzcafoE5YNLkKpab6FMurbY2ii
    Fy67Vl4nBkX1iCMn8PZQ/AnUf0XudHwE5W4wP0l8kexq/QlAY3B6h0QAv6pL4dp8zcl9pm
    7Pe+m0SPCGk4iPEQeUeW+m3OAuTUaxjoa9rp03YdoJh5b3gFRugWfNrL3P5DUKNssF6C1k
    0leAXgPcIKc3IuCwWPMywKGzJNQdIv8nPCnGIdap6A67+/c4U418WRrjw321BnlW/EFZMZ
    DMUJUzU1KNLLTZu8RhMNuqptXr5qVc3nQB7tt2Z5+ANLtTckTCvY8AZDX8wGknlb355Xsq
    MTnQ8dw+Jce5gaK4xSlpEpGPrLhR1OfzvreV6S3QJojo97gxz7c/S5KhsV+A
X-ME-Proxy: <xmx:g5kNa-V8nypI8RqTdn3dzuO6IN02rI7q2bHGCX4sBs9KJw6no5PMSg>
    <xmx:g5kNa8Io6FtGnYUgupNAd62_X2U4_YExM2yZfnf9b3EAIdSRSRJxXQ>
    <xmx:g5kNaxo92stqaMFkxUp1W0j8MSS6I5PeQ6I6GT6wQArC34no_Iz3Cw>
    <xmx:g5kNa7wxyOkWYdAfNoBEj96xhnkEfk-Kj9Vy-UlIoVwgRfa46kZSdA>
    <xmx:hJkNa-6oneZtmDpDp4wyHG_ksh9zndokPGqIkMZI_H1am1SKSBiSMfKE>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8F52EF8009E; Mon, 30 Nov 2026 10:42:57 -0500 (EST)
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
Date: Mon, 30 Nov 2026 16:42:30 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>,
 Prabhakar <prabhakar.csengg@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Conor Dooley" <conor+dt@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>
Message-Id: <11e39600-fe32-40ac-8bad-ad3be28ede05@app.fastmail.com>
In-Reply-To: 
 <20261130114635.2828952-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: 
 <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261130114635.2828952-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v2 1/6] arm64: dts: renesas: r9a09g047: Drop GBETH filter
 properties
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 12:46, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The GBETH nodes on RZ/G3E specify 'snps,perfect-filter-entries = <128>',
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
