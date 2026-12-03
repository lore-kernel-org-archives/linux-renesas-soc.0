Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285822;
	b=fVtTAkLTvZy809IEFtbF/Tk86QgpIosyqTAOydd8trxONfab2BWTPJ46XOgaEd6WDE16
	 +PyYYnc6piiBfHBDO9V0A3D5UvCgNmtk6rKZtMhsImiRy50UVis+sY2AcBfG2K5Xhn5HI
	 vGv0OQKiyMnHoqwGV3oMCtEYAgkMle3PJXgp7EkH1s4RCMo9PSMWZFXd1gh0S1j2HpP+v
	 2FVXxxbMdDFlPFAW1u1Al9I1Xv/8hYbiNkG7pkqL6GE9Uo1GdhtVEniIEoVD8gQpG02vA
	 r3ExZ74XzlrqI28cfv6hg6408WbpATJnOVqCcyVOCYj+mTl0QGGaAtCgqxFt5vdIodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0FLFHNZ4NxXHWJQBdP/8KYix5RlAaZgZw/AuddTssG8=;
	b=Kf74DQxNMNRHSh0qQc0IoKQbXO19X54mAwu6YBSAP1WBswQfTSubCj9ydUZR7GU0qHcp
	 /62ZctzOsdREmDQLrZqHfa/wmOWQPRtIdsnVEnGRQkmmzLOpWHmUmhbb/G3ZlAR2Ztcqm
	 r8137UR22f9giloi8Ze1t58AB3LGC/6EiBBrCdQnCeFSHQjjz9sKT2WAixykQVPb2yA7X
	 xv85YPjkyozwQ+Ti8P92REeiSfPAGFTc/iSjw78XNnpJK070gM9ikzVVclZY+AFZAQCAV
	 qbG85xOxuDCNSgeBeljUisVgIxUKqcpVXxMRYlv1lsbfvMKTlgnN23Gh7UAz4Fqm3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=A+p2Xgdd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=D8fWCrol;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2706606A333
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 08:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2706606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=A+p2Xgdd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=D8fWCrol
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 8AD5913803F2
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 03:17:00 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 03:17:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796285816;
	 x=1796289416; bh=0FLFHNZ4NxXHWJQBdP/8KYix5RlAaZgZw/AuddTssG8=; b=
	A+p2XgddYuckE75qBOFmKmzlWDkMoR7WC1yypf+QE/18N5XtH2mhMkmeifATIR/h
	kyTNQDfAuc6JH4LfsuKYPM5yjE8Q4SxnQZW1eKDu2G7AJHxApThNNk/vYFAqelrW
	vsrZ7iHw6bDh8CudzRtbkU+gKf11v9i2apKRYDCnHSjDPhxRBUtzjZFLatiHqPcz
	dUt5fb7pwTOFWCoYowKFL7daXoImVHbOx+YXx+zNBgG9C3Trgwa048aD1hT/e9V1
	EKbpkzVjw4yTPIdXX5i2NOiSYcdQzvbKK8OP6H4B7h4L/gHnb+jzRN7zpQyWgoWr
	+/ntF/N8J6UvdIo267cvdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796285816; x=
	1796289416; bh=0FLFHNZ4NxXHWJQBdP/8KYix5RlAaZgZw/AuddTssG8=; b=D
	8fWCrolOQEJEXC1IU/N4GuaDTqyGkswAiW27uXHgHgfGD/o25vVAMPFu57Djbxew
	a92GDcK6NrJovnY7nj7SPd7XFZlDWoiup5LjqGzqce2B0MFCWdFfYsjrzvIvNK4w
	jU74PDb5TIxl8V/TjDC/hkiScpp5kcmJqQlv0stR8N3zO/HQ0emq8l3FOGKUfwc7
	G4VV9ws5VGKMpQeRp3KiVgc7sqSOB10iTmtQom4QCVyQP63dgUOIFLveNmt8UL0J
	oRF56HJBcZzeKyFdYpIHpFmpPYvBmVtN8/0UzpPFZS2VD5d28zTqbZIuBShwH0Xn
	88McNba8FP6pkhz0nMnCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796285816; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:NynuHX2c5vEyW2tA3WBOfSQypcIy+MgXgEkdTdztu7DhZ7O
	XmwDEE5t8FCbLP6DUghi1+c3jNr2WRx0arv7c+zDuQ3p2aVx1R3MCDY3c0xluIV1
	uwjEOBV6IcAAoMEtxvges4ulZuz2fij5qgNBzEZabbnZIyPskHIphZMwIWKjlRl1
	onV08d0885H34DPhbCYqgGR19u26JQB18alb1XI3ag1dvbL7QfDEkg7b7DRBVtlC
	vLu8z3m29UBJXTph853OJBQfzVhSZRtL6eXOcP2Qw0mHuzhjzrWC6nir9vm3KIHh
	HhQt4aVQJF1YIJJTyaOxLV//tgJjzOssQTVzeug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZfIy4ur9i+VzXaNMkiDZixPt43h2C1nEmaK0F9AD3d0=:jNfSFyqhV6v9i0m5i5REX0PDN7gJ9GqtxjEwv51gXes=;
X-ME-Sender: <xms:dCURazLXI8m3Se5hTrUqyOKYNlx4N3qH45fr0ZCSu4GSwgeklTbqEw>
    <xme:dCURax9gQHEg9gDZh4sDIaTn7UAGyTrMM6-R3eiRSiQaFlnO9o_dF1RFUEdgk6m3w
    5KUNIXP08WMSvMNmcKu9yE58lGHfJaz6bzKCwp_xzb9ExWMxXWi9Io>
X-ME-Proxy-Cause: dmFkZTFvUSNZbWxkdmhjHeBCwQ1o8Sfu0rMMJkQK3jjN5rGlWgEgWN9U6GEeTKEr7aUsuV
    BgFctBeI7qQlddb7uURMZH2eQy1gaMFnW/PZgyKE22VIPcYrjtvz6NjOfQBiVyX1ZI6C8Q
    PZfL1PPGfOo/jyNXvY5GS+aAb9wX9GVpZtbQas/oPoRcfQLKa8Oz1zK0f3YDryMU26UVhD
    77ZmNfmRhN/2Imn5XNXNvCfX54kY47wFOiXghIu68i1r1odPOcTlWdJf6m0/qVtfCdjUFm
    HcUu+K9wXsk5rgKBxrbSHrAqLd1p3OqqAcyRxTdgrDDvlNcgwmiP6v8BBNvUATNmmb3wuD
    ztuJA2frDeAzJQbT9InMykS2Lv61p2SYNQ9YjdWDJMsNcqK7+CehajxBxgTEsqaEhxO5Q6
    IB+fr1djDqk+xT+0AEHmVcGPVRfknJrXcWa+dPj3fYCOk0mueZSiFTA/4QZjkdvP7C/fP5
    TsA60FmxxTTkvCCNm1ckuOSvhCznHDmggWLV/UKfdb5Ws2cWEj/wdkXYzxznLdnzWGlODe
    ilM4tJ5cutmlHMgnhd0OqzZirC/pq9LsRLfuj5Oc7b3R2gwssVt22heD4Sl6IZ3R4uVce7
    eTIRpnwi0CikwvpP81gI2dhaW7AiD1/L3/CmIBN6sNyTcq3ofFoNvvkFZzNw
X-ME-Proxy: <xmx:diURa-p8aeThfbro9P4CNpylPjfU5NGdYsiMQvqoHEm16aj0R84cvg>
    <xmx:diURa_tsUUv5yFM7ZrDbQUCAs0tOWox7lZjNn0xseV3HF1eh5ymWSQ>
    <xmx:diURa93AFreczpANeb4F_bjwcV7WpwSeUCQTLZX7ZWgLzdc9sen96Q>
    <xmx:diURa6EjtbBrpCLub9Uhl82gTFf0eIjHTwGgdotIAzipKeO7cLOudA>
    <xmx:dyURa_gmTnz7MfiHQxEx4_IjWxt76_swHmPdYoEarij9KsUZ0DDupBuY>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B682BF8009C; Thu,  3 Dec 2026 03:16:52 -0500 (EST)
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
X-ThreadId: A2Yc4009rlaZ
Date: Thu, 03 Dec 2026 09:16:32 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>
Message-Id: <05a2aae8-36a8-4632-9133-fa60ad5d6b1a@app.fastmail.com>
In-Reply-To: <20261129-usb_rzg3l-v10-4-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
 <20261129-usb_rzg3l-v10-4-35311c80e9b2@bp.renesas.com>
Subject: Re: [PATCH v10 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0
 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026, at 12:02, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Enable USB2.0 Host/Function on the RZ/G3L SMARC EVK board.
>
> Drop the explicit "disabled" overrides for the OHCI, EHCI and HSUSB
> nodes, as they are disabled by default in the SoC DTSI. Enable the USB
> PHY controller and both USB2 PHYs.
>
> Port 1 has no OTG pins.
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
