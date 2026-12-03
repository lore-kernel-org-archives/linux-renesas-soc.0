Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291304;
	b=pkUtyZ1YjMkK45Ay0Qm5Z1X/t+1WdTgi5yqZVf6wiVu7db9KaYF/a4W0LB0Wr/ZsZOHC
	 v35vE1u2s57ak/WFjrL/oby+cBT8fthGC+SpNSAIq5GAc/p+l6aV8cIzEsAsLKtSZebqT
	 L7qWdpSPDvznCiqnq8RBX0waiXZAXFQthw1Y8IoLWlvR18uJu7uchGMFvnaj8CnnkMyXc
	 Kho7npw275s/ExkdK0rW1+abFZZNjGOM51r2GJFVDsb/zkfbzBhwBmfO4kQ3baAeizn9w
	 LG1pjawISTJvNmwgCHDLLHYrRYncuQNvP7c4b67bz/IifZiiOkodba5hg0OFnNBUrSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291304;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MEQHV5PYN4UVW15Cn0uq70tOBGG6qtNNqla5SXlSk5M=;
	b=EmaXc3RFEiVBoGqwvNs+sqsLXyVeg1aPovvDZXeePY9q6qrBFqeXTt97Z/Ze/0vAskW1
	 Mn92g3ZerCJrjLM9l5V09/AhirAlFsbZySaPW9qV9IfBRwDbdeFyhLbm5MpRyqI3t86lO
	 oCl2VZ0vtpD/coKsbYUUAwjTe5C/vkmRdhizxizQWlH3TTFt6TGhVZycgFAGSFvcVNiM7
	 9pngN7lrGYRjJ2L712euOHpghalUy+ktGZtAveuuoePGdvuqL7DoJW1JgWWdGb1CzOWBc
	 FDma6KalBLMybf4tQV2FOchqIPwP2Ao41MI9yUd0P/F0zfmKjWYUDUErO2wb66zTF1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=nMMKeMLz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=o+kBSj3x;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577A3606A333
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=nMMKeMLz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=o+kBSj3x
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 4A19A13800FA
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 04:48:23 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 04:48:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796291298;
	 x=1796294898; bh=MEQHV5PYN4UVW15Cn0uq70tOBGG6qtNNqla5SXlSk5M=; b=
	nMMKeMLz6r5ELHa4fftzQyKjOUENUPjgLTCHyYF/K1Qn4YkExQvuFO9BqtRpBb2b
	/m4Z3rsMZU8FEo9NCROTAX8NRLuhNESP+6lg6cQVwuZrQJ832dmzYo2/ZT46zIp1
	dLjWU+U7c33hWikKwZzwRtMqjMqzwYfVVczITGAdSGpnfnLNYF5UioYU/MKDlmL+
	WDm7D3viAFQWu60w6dni4SmVafY9AGxguAgKzdqg7qTUgS59PLj5KJbgj9hH8a96
	DCQA6A04d2/QNLrtY2xzo4CPTJMSPz4+pd15laHNfYKD2NLqx4R1dxaxnewMz8Il
	87NggQlKkx6rEH93PC0Rqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796291298; x=
	1796294898; bh=MEQHV5PYN4UVW15Cn0uq70tOBGG6qtNNqla5SXlSk5M=; b=o
	+kBSj3xxn0LzzAnG9KciXDweGv6uF8ttJZr9RpKHil8PLhgN7Dha0QLtTh1uAAJS
	pHdZCtE7BkfjxOHH5rDibcqoAZdChjGTlvamDcBGZOYbIJNy6XdXMRZZapFfuf8j
	yiCQyH5YQn5gUTAGoJ6O8vobXV7rdRO3vTXtO0sCw6CM8bDASSzDPKjKS2qGo3Wi
	x96COvBD/uH2XkX6M3G8tgcrK+WDqmuMNPSOB4dK2z1BI24LQJXv/VC8CrO9m9Ux
	aQ+sRv4WWwAbGxjM7oDlN8+XmAlTS6O5F/cydCMo2eckieuO0jhLmKJoYSCml0Xt
	tLt457NTkd8dJRDKmt5dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796291298; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:ebezq8Af1jl6zrnyTKIdprzkkfz5T1pX86HINlDU5Q/NOVi
	Phrqs3fvsrc9VE0k5GasensmSHvPmR0RG+/U3oSCD2AAoAig/FKbYGtnmVs6Vnrl
	2Kk2v1jIjBtWF4uUQFIrVKu3MsBV+JAWh7kSvl+gxTVRjptgHGY3gheo8HwGCos8
	AvI9LBwlzVD4aKu8CBDac0jppG5UHBFOcaxp0A262oxrsW/F4JYlrk3dfYxLBFxY
	YY85n0gM+PlRYMgR9/vwArW6NJ1CbBLWn7IZ1DUTJdT6C/UpwDbJ5SKSaJZzT4pm
	+gwA5HM/CgyfDxah22vJLYLrzNyZAVUddzSzriw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:s6ng7+htRIJ685AONwUrO2rzaCMG4fQj3Pn+yt8g6fw=:YtFvgcWTOuEU4yxRv0BvSIzAZtzXzV6Bw5hieA29z7A=;
X-ME-Sender: <xms:3joRawzXDk2W467-XkTDGkBq_n9oHe52Uw8lAtkbRYPu-Eytz1eOlA>
    <xme:3joRa_ErJaenWouFQYyZkhcGI2F8C5zV2j0FfGvZerom7Crgwxzd2Kntk1FeMmv_1
    my3zjdoPsBo0JCLix6GUbSfdQ6uAS70M7hZKMhLlfo-6bGoP7aKFbE>
X-ME-Proxy-Cause: dmFkZTEX0TY//oOWHeV4ls40DCQJcRLb3bHb3B4R5KAnAQefQ0rLvjbCTihl8dlQGpa4ei
    /eJiA1A2QYlT8+um4R6kpBCt/jRVAwA31UgPNBRLGljxsKbtF/O4X7rIvTuDR+/Kf1nzxd
    LOiLp89oMHKAbwZD82UbB6T8jw9KFiJ8tvX4layRGXRGV8DsnsSpnneE7TLGGZf1bPcRmC
    4cdqMjvtu9Y+RWZohS8yHeyclCa6N6wasgjeAUMVaursY4sG+4Mt6xQC+dTyH7nvCa1nU+
    pFUzpUTvwM21//UcTDvHGrSImmNcnDkBaxAXe9a+zGTOIw3VPtcT2+/TCWWIZoRqyLH6An
    369HxTzVdLPmNfXmDy+p/4CnDtQGcNgP/aSVIlzrzM8Z8eZ3ZiWXsIDjt7fj6pW8dnCS28
    UwRqoryBja5j7vU8IT2hr+8uPc0LDHgEMH28SC5G5F2kTRHgO6i92GBMPudX7c28wMivaS
    A8XdbylaK8HM6fomCdOGNmAmHZhmWqudxSgGQBqm2mUsHfkNYowAz6d0GYo20+DUgrK6X7
    5ynSufXV8BZhBExk3iYxCsyicaGOGY72TcAlwcMM36Ipg5VrG76teAqxn2n4rkst0WvVXN
    8uW/u6uUH3ggmhEcdzn3HEkgsWutZsZ4k3mSndX85uaIXuvvWos1aaHx3v5A
X-ME-Proxy: <xmx:4DoRa1UCV1nllUjRsO2LkRONjoeX5t_kIfbjMb7jG2bweDI7csGubQ>
    <xmx:4DoRa3KZLkXHzMxeh-XJH2fNIzjZtW81XCe5WNRHDC7fsVVDC2sQXg>
    <xmx:4DoRawpYVupFUUPpOV3Jgea-kUV0dfFCDr5sdVTn-PBV3zYVk4YutA>
    <xmx:4DoRa-xJE1rLjfnq4D004VFba1aIprEaaHBdkMJih7gO47CN2J03mw>
    <xmx:4ToRa65BWtcaoMB9DaiWXj0MmOp1wxz-m980rmCmkvqP3dnJRm3sHYgK>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 69909F8009E; Thu,  3 Dec 2026 04:48:14 -0500 (EST)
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
X-ThreadId: AJ_su15v5Enw
Date: Thu, 03 Dec 2026 10:47:53 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>,
 "Magnus Damm" <magnus.damm@gmail.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <df866c79-8aa3-4dc0-8ec1-3be5d7fb7396@app.fastmail.com>
In-Reply-To: <20261124-sdhi_rzg3l-v3-3-67cdc83b7e48@bp.renesas.com>
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
 <20261124-sdhi_rzg3l-v3-3-67cdc83b7e48@bp.renesas.com>
Subject: Re: [PATCH v3 3/3] arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Nov 24, 2026, at 17:57, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Enable SDHI2 on the RZ/G3L SMARC EVK platform using the internal
> voltage regulator for voltage switching. SDHI2 signals are muxed
> with I2S0; the selection is controlled by the SW_SD2_EN macro in
> the board DTS, which must match the position of switch SYS.4 on
> the SoM. By default, I2S0 is enabled.
>
> Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Thanks, will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
