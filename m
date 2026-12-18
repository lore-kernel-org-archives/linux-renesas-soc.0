Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602527;
	b=uAt15CwyYI6fMfLd2Zr2XIRt8gzutObJI5/3y2/vQvrXbCoo4XZ8qW6xe8q+v6uR3nVO
	 eEu015a+UlSY9GCY9a0YbsQgu1jrCtKk7xg63Ygvl/zs5r2SKVcnCQpcscVoDfElTsmNY
	 SzP16td/8Cgjy66/6ZVDmYdkNUvkTlqZ6kmoCNBNbrSet0Eh8xb8upqt4nhWnvK3+JYAS
	 /QoYAyf7EOltKyh33NWiwxVKOV0SJ9fBr9sgqgjsOcsU4ur+vB5jSzSagfCT7Lyzt4T15
	 Koi6SEiglzhEppbnyqrQq47E+IVMB71VxwILYTDZC3lEKNBP6Kh/D5M2OzMR+wESCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602527;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=otsc18MzDMQOXiGb0RRh5+DcFEV4X/2j2oYqxpZrrUg=;
	b=LNU4iecOZf3a0eNue9Rbu7g2U5HbmxePKtCWyEGfOxiugLW7+/YUrvGjlK30jD9FELii
	 qGyddFm2wDLZgE1em9GPmb6OZnFBXN0NoPZAWa/4EuxBBPrGRj9Dr/+5R1JhV0qTpSeL/
	 gWePpgmhMW4NotXzt4AbARdZvcUJnIiH3R6gRlRM/EqOBhVz/hj3yvFOOyJ+UwIzBsHtl
	 Lhdt1e2w+bJVLhSif+nZTUHHe5QOzh3oPX7QzATirHSpgSdkhGz0uLxrwOYOq0kkdtXqF
	 /0BSN5Buek6N/+sIg5Hx3bUO+3lUAe6xaIw8m36SxZprjyCo8xAZSUQnUe/b9a2m6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=jQzLNXF4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mw9wgfGm;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AEF606A337
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 14:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AEF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=jQzLNXF4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mw9wgfGm
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 58E72138018B
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 09:02:06 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:02:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797602516;
	 x=1797606116; bh=otsc18MzDMQOXiGb0RRh5+DcFEV4X/2j2oYqxpZrrUg=; b=
	jQzLNXF4PRgjzHosvN9h3XdE//8NrBvIDCTMOOSKCIP5YBJ0+EcrxPqqMRKB6KKP
	TUH6TCFVgGbET9sU7Kzxh9coN0gBrz3IbiweFYyaDecVZ6oR3fn0JLkK1PXzwYQP
	o+fPEtQOP/FCq2SpKeI2uPK505GENATd7Nf0wAeQfL5oNQXePynYpLToP3D3asBJ
	fPe6XjvGQaZs2MToNJyG/ktUhVkg58phlV+af6USbPgsQcu8cQnmAmF/YNdcWJwW
	GTgU//Lwl+ocx2PRd6koJhv+XCgIqjGwIDY/EGEImwuigyqeSXH5DjwoD1TuKc9i
	p7HDLpNZ0D6GhiMm01lg9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797602516; x=
	1797606116; bh=otsc18MzDMQOXiGb0RRh5+DcFEV4X/2j2oYqxpZrrUg=; b=m
	w9wgfGmtdrOHB75A8UrY/oUkx49x+qgNpK0BRkyGXyY6Z8mUs6xlFUW0OGt25BTq
	aRBR9MTQQZS72VGREY9SqCRAfLFgw1Pta26eEOmFx+gZaWhcobkQQXMyDd0bHFa6
	rhzbgBEZ3IWRSKIIztHrfztdZfWcmpSFxT937FsyonkUUnmwqFdbq4JfXMt/91N4
	VyzapMb1mfzPKaY+UjXZP3k02dI7IRerJyu6HUyS1oVCguwjp14LeLQUdpOc9afF
	6hT/h50qqDSVwjuoln0JCobLzRrOT+8GH1vpEYM49O0wrhZdje5Bx35S+62ribAK
	ZWepReB1z7lwPtZw4FBkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797602516; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Rztlr1L/3ovF1d4Hyr41Xs3CzzR9uvCFbNRkKvXOKKD0vnY
	VJp2Mms0qV0DTyHPzjoR63nR5IyYicrYX74rrfM6gbg2JN0+rR4bn5+8bGYYzF1P
	DczmoE0tAphrBReyPehWfu/2UFPSjVwX1m086BnblAu9A6oAmilqFuMRMwV7oaRL
	g0wovS6/5HSK1JobmWJOGPzStpgmNMTWn4cT/HcjVLYQEDsryz3HyWFn5jU/8oDN
	nXa3AGv654xbN/+rtrqcD0X4/FIIBozzmSeyKmM9c805pJUvL8zZ3Iu2zpLG7Eic
	G+cFVTES9wxpi9gpZ0JdEbDA9I94CsbI03/GJDw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iPD6ZSek1GDK7D+Lm+7p5e/z+wSfzBz8e4O0pDEVgX4=:V06k8kCrceWeW0w7EO87I+sPh+lXNPR1h9m1eZc8M5E=;
X-ME-Sender: <xms:zjwla964AKYZXgdqM7qLHio5DiV95tUMNma4CNQZSDhvbbIQRs8XsA>
    <xme:zjwla1v-nCBzCqIznkM1uhzfDsOiRAsV5VwVNJoq0I8Jvadyc1XCGDIbYpStpBlkS
    ZWjD7dtIuBNIk3a0eAzW3AszkA0qhBm_gbQHL4syLl1LHFL3ZdL>
X-ME-Proxy-Cause: dmFkZTEmWucOoLXmn7LkGrMbLF/6cDCmoMWP6MarH+ktT87rH7zS/uJgjwnyys9TawbsX0
    lnL3g/zoEEfBpOHwO02pDQtgou1XlCjD2oXBLfdPycrLWSDk6Kh1ATSHqd4hPZ6fmfHrhQ
    9tiunZ9HAoXQ4rHgFoaQga69HSuiCfLNVGjTVQFH26vs43e05gNuJh6ECDdCY/6d6tYQVI
    vsk8nsBiWFeT2qjar4l+T4fJlrIyZFdkzo7mcw5jSqgy60HeTo+xjhek5HBHUhDjyMeXev
    pOouQ6ktvJRYqE0S1T4PQGf3xNntBvcSaG9cWFfGnBEyiylD4LnOb2c1xwW8eI2asdsphG
    kzhUCbay2cMlKfNtBWfwQjItyXhSHDPzP7CjMwWEuoiEOnoKBAOLSG/o6fRaJXVQE6iM6+
    rLNYACHAPqOKVKRiPQHG+bzD/FSA+iHgJz415LeWK8Lb/tQ+sQtTMqCUWs9CeZzxgRNcR2
    KQfcXPQ4hyz6Rno2bFIEj8/4Zx++Al6lTrC9cCOEsLT/aDYi7I8QdsqV2k4uy9mdOEO9xc
    KM3tNoxh1mBOcrQKGFYabRENyCO1VdHoIa4DZkf6x53RZyGsRzZQQXJpj5EYuoYKxebFff
    hTy3qUKTUaUXDQvDCOZU5G7qj1Xc24nrwr2XxVhD7XFmSjDDroV0GTG5EITg
X-ME-Proxy: <xmx:0Twla_p70rtfK8dlkAGGIKLdozVieNNyThXW1Ik6Nj7VYxtUE1Fq9w>
    <xmx:0Twla6Es5kXcH9Vzbi61--9Qq2a60ShXEaIk9DmBP-0t0fl0HittlA>
    <xmx:0TwlaxrqQyZXWceq2YLIHn0kIA2IFl7BSbFb9axaW0UWihbFI6wq5w>
    <xmx:0Twlaw1gbsG2hsJdIHShaQYgNZRKpT4jCAW5YUc1ee1Op1iLbmSBOw>
    <xmx:1DwlaxFSJVbsDxETmhypZmL8y_1TgNFa7v-vJKBXUSVNksbtI0nRE7IL>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 66616F8009C; Fri, 18 Dec 2026 09:01:50 -0500 (EST)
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
X-ThreadId: AFdIBjG3OH4F
Date: Fri, 18 Dec 2026 15:01:30 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Conor Dooley" <conor+dt@kernel.org>, "Hai Pham" <hai.pham.ud@renesas.com>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>,
 "Manivannan Sadhasivam" <mani@kernel.org>,
 "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Phong Hoang" <phong.hoang.wz@renesas.com>, "Rob Herring" <robh@kernel.org>,
 "Tam Nguyen" <tam.nguyen.xa@renesas.com>,
 "Thanh Quan" <thanh.quan.xn@renesas.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Vinh Nguyen" <vinh.nguyen.xz@renesas.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Yoshihiro Shimoda" <yoshihiro.shimoda.uh@renesas.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-phy@lists.infradead.org
Message-Id: <a45c6f8b-ca23-468b-9053-9c6a9ae8138c@app.fastmail.com>
In-Reply-To: <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v4 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY
 driver for R-Car X5H
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Marek,

On Tue, Dec 15, 2026, at 19:46, Marek Vasut wrote:
> Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
> This is a multiplexing PHY block with inputs from five IPs, and outputs
> to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
> and ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.

Ethernet

> The inputs can be multiplexed to the four IO blocks as needed.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

> +  renesas,phy-type:
> +    description: PHY multiplexing configuration for each PHY within 
> the MP-PHY.
> +    $ref: /schemas/types.yaml#/definitions/uint32-matrix
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      items:
> +        - description: PHY mode (PCIe, USB, Ethernet)

s/USB/USB3/, ... from <dt-bindings/phy/phy.h>.

> +          enum: [2, 4, 7]
> +        - description: PHY mode index (PCIe 0 or 1, USB 0 or 1, Ethernet 0..3)

s/USB/USB3/

> +          minimum: 0
> +          maximum: 3

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
