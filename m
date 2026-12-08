Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731443;
	b=WO6XiEoNOtzQdy6q1f57jYCTQ/E/qPXM0SinRvrpS9xL64v32xe1UY9bLm/CGgux2NKJ
	 qHpeT/ABLhUm2FL1unoGvbTD0L9FijensMtOiN/UdUZMpcpepVYHnU2hGk5r7h0Aa1iqL
	 Cmsa5JYoxfDzWNY86BwncRnlYd5tWCJrYfv1Q8FL+XPvR3HMDsVvt1IeE3pi8aLSCpO/A
	 MiN1469G5F0owmw8Bj8KPig2QbYS2mqEod1Q7x9BmZzfHlEKNeHq2GqYrGd/4OgoSfwDv
	 ahtAG5mLSOSlyaFY3Ld4Fl2tn8qr/SkDgTFCLH/wD8urG4dGEB5h3VyzM0lHSHXfG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731443;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=T+LCS3ReyvsPDDWMOPsw7FgeY0ujNKcMfSiTAPAeP94=;
	b=XHKZH48nlUxpeIr/kgynmstRsumGUSh4gzPA3+GrV1M2lpEPZ/4T/Xj3PzE89ccWFywO
	 A/fHSyaA7C7VLvYGuPxhQDdb2LIwdLEUH8a43oGKdlY+eYNJ3GxybzHmmkCCnaxgRLsRO
	 cZBr9f3wqeTA9MnYIdr2XrbmLCqmo8O/uiEWSzyZUxRiin9XTfKh36BDEQRp/o5h7jNas
	 LXsb5NGJ7qbElIxzzNFRqo4aeS0+YVXtVgNMWCJHXTTi3C1Er+yEcFQhijDrO7Ub9Yp2T
	 sfJbq90W042OXfHpx9JbMbCIzWnx7o4+nUnojYuRf6hhNRriTIgOq+PqH9ZvmJcB/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=DC9LhQu5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zl3WTJSB;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4380D606A32F
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 12:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4380D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=DC9LhQu5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zl3WTJSB
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 6BB9D1380367
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 07:04:02 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 07:04:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796731439;
	 x=1796735039; bh=T+LCS3ReyvsPDDWMOPsw7FgeY0ujNKcMfSiTAPAeP94=; b=
	DC9LhQu5tNec/QG3NCRGSz6FsMXT5B92beg0mndzsRCVc7N63x2osmFkIwuBC1Xg
	6UW+REEaIZxEipPbB2mOqPd+i8ewCsbh4sq57qqSA+lbrdAgHAhQXl5EzCLsPmIV
	/J8alDYog3MQITgAlb03q4j1pq5yLdh9cxUcpWpB+BkjWAK3XfnDU3TbO1g26U6c
	+Z529CGzIpFnz9vHYlpyLLrPWLpKz603pEVUroxu+0PpHPjtt5CWCJEvTQI1WkkQ
	MDXt3JiEzT9bs0Eljqnp+NT6x/CXDjh9fUrAH+wMM08AUd/7dZqMdE87L8svAyh+
	1FH0kruy4BdOuEHR7J+5CQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796731439; x=
	1796735039; bh=T+LCS3ReyvsPDDWMOPsw7FgeY0ujNKcMfSiTAPAeP94=; b=Z
	l3WTJSBi14wuOkA8mGYmg3G9IisaO5hziouSfOyy4AmjGWnRa49g2GqGPGb5fC/u
	e4pum5AGd3nH3myVyM4LgOO/F1fE6D7Um9umgvl23oSWbVZVV2aAfdGqmHAWTg/I
	agoVqQgHQSE4FDeoDWDSHEwBgBL4rmMxQGS7RUVS4YZZ9U0QUJgZU2fvE6DYJ7cz
	QWhvsoZSDLLSOuurEIm3c86H4nFjfinxDRwX0v8ahDwkb3DCy2/Z+0CS6IPa0iZ+
	K2c19B2bThYq8BiLVY9qrHO4RR56zo0G0MJ0JSK9SJex8xXDNtkeOhfrnW7YhKnZ
	Njyrhaf+PajtIKFFNm3Eg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796731439; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:F2S8AAHZ4TqZXzFxTXagscgdKL+TnlQAGblwTpRHfsrj4X4
	SDHdY2CzkdfnX3nbxocMUeQEwdTriqrYVLc5kU8mVldnx2taVTH00FvgKJ5/0IQg
	mcnXt1qQy0Wwp4A4UBodkFHPzdauAcmQaqH3i5S0Qbo41CXZ59634pd/I1Hf6bc3
	RS5OZQV460rZ0TaOpfRZWKWTox9/6dGK/dl+kQ7dXGK/DmpQ0v5b7Mdfvr0zJs+t
	aeErDxQjbm0IkWy0CxVOicz4PhpXc0HjYuPZLQaQeVpscHiY5w7ICt4QhY5nLl1F
	8arB2RgTOuO8DWyqhiaHDtGJx1LOnPffWTg4P7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kvM3lJlFhHy6vlOK7GeLa27twdNM0ZMLwr48I5/7jGU=:lAzKbCz/UZ2HyyEFUqjgfWafcM27wZAigS06/XCUxt4=;
X-ME-Sender: <xms:LPIXa-X6VbpqPvQj0PzcqXJ9-0UycznsKk7G3ktIBIXQVm0hFO0BUQ>
    <xme:LPIXa1ZlsFJjIiYyApIP2ER0lgx9pqFpK5Mpz1B1aTBZwHCO28nKzTuSpRgP7CgRh
    Rgk80YVUN5kbGgl7Sx0ykSlsCUkdMkLSo3MlwNj_tx5DzX4lVD134Q>
X-ME-Proxy-Cause: dmFkZTGnYLAb9fRX1dhbIymHwS4dk8JyBZT2PS4ZxH9/Cum2wnH+zDqCuKuu7N6pl/oOoE
    01u7j/CmRjxq0sZdvf5mDEELf64e00yIvSjPqLAybmAdn38ilN3VaM5opkNeJwaNY4PoaO
    O2OpmVefWAGlsGntBjAZwHrEfKjwoR6ZwX8tdG9ky969dkXf3Lk5BMrF7gZ+7zTT3QS4BN
    bOBp0g8ku9Kpf1PAClNqFgGkoYMOk9MA0tR7XO+2HiJNnPWJtpGskV6nlxceexNvYxgeVA
    Dc1cRZZ+O30KKX9rF99KlYeWMib6MbaV9ale9yqzpLSLc/HDQoVfztsx9aPkq56jQdtrXU
    RPZ2hYuBurOG+d//uRseTGl8XEiXooYsVXIWq9ahZhL5DprDkmau0T8p0RQVDgzkoaxK/p
    FoCdB9vy0Rq31HnavxSiFso2vGhim56a7b6RfG2dnzz1cnxkduEgtlOqdTa1L+icm8tAgD
    RsgFXwR4DegqMVibMdWrAvU1+y4XOf81T7XTdtO2W4+P53Fsbi/sfzGuPSfEqIbDyCWDG1
    e9mo0DFxXlBdOcgJsOOxXxvyAziI6haExcFQdOJwxeHnRz/Pcwy6LisWPH5Dhrsb2RSNcD
    4GUbUIL9gDd3ljkx22fl1IjJO7dsv97g5TTGwvHT1v98ZwPC2t22Bvl6HF1Q
X-ME-Proxy: <xmx:LvIXa1pp-9XC3tv4XRfTOm72tBBtyd48D6L6NcEsOzminYxHLaS_gw>
    <xmx:LvIXa7X4Gx_O4zwe_hE8ii1r-TfJh7ib3lIeUU30VOqEXdctQYKgBg>
    <xmx:LvIXa8Dd-uVpF3OexnqRxlvQO-3NcJaNgFtFaePqc4UDV7DJDkq1hA>
    <xmx:LvIXa31a-B_O16_xYKb5P8zxZCaSQR21CFhf6-YjLgX2rPrAHp964g>
    <xmx:L_IXa6zY9Jik6790K1kjPUXadNeRiDJr7g23r4JGpxbGBVXwUPLJx1tv>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 406B1F8009C; Tue,  8 Dec 2026 07:03:56 -0500 (EST)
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
X-ThreadId: AgJH47soSk6o
Date: Tue, 08 Dec 2026 13:03:36 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Rob Herring" <robh@kernel.org>
Cc: soc@lists.linux.dev, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-arm-kernel@lists.infradead.org, linux-renesas-soc@vger.kernel.org
Message-Id: <4445fed2-6078-4966-8170-a368c7415350@app.fastmail.com>
In-Reply-To: <20261207180339.GA1439594-robh@kernel.org>
References: <cover.1796654055.git.geert+renesas@glider.be>
 <cover.1796654059.git.geert+renesas@glider.be>
 <20261207180339.GA1439594-robh@kernel.org>
Subject: Re: [GIT PULL 2/2] Renesas DTS updates for v7.5 (take two)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Rob,

On Mon, Dec 7, 2026, at 19:03, Rob Herring wrote:
> On Mon, Dec 07, 2026 at 03:58:32PM +0100, Geert Uytterhoeven wrote:
>> From: Geert Uytterhoeven <geert+renesas@glider.be>
>> 
>> The following changes since commit df85c8ee22391046200bb057c85717eb906e464a:
>> 
>>   arm64: dts: renesas: rzg3s-smarc: Enable CAN-FD (2026-11-23 11:05:32 +0100)
>> 
>> are available in the Git repository at:
>> 
>>   git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git tags/renesas-dts-for-v7.5-tag2
>> 
>> for you to fetch changes up to 5eca4bca6022171c1e985373542996d17df498a6:
>> 
>>   arm64: dts: renesas: r8a78000: Add GPIO controller nodes (2026-12-03 17:33:12 +0100)
>> 
>> ----------------------------------------------------------------
>> Renesas DTS updates for v7.5 (take two)

>>   - Add GPIO support for the R-Car X5H SoC,

>> Marek Vasut (1):
>>       arm64: dts: renesas: r8a78000: Add GPIO controller nodes

> This adds warnings:
>
>       1 gpio@c9b00910 (renesas,gpio-r8a78000): "gpio-ranges" is a 
> required property

[...]

> Please adjust the binding or add "gpio-ranges". Clearly not required if 
> working.

This can indeed work, iff the pins used are still configured
for GPIO operation, which is the power-on default for many pins.
Unfortunately one cannot add a pin control node yet, as there is no
upstream DT binding or driver support, and a placeholder node would
cause the GPIO driver probe to be deferred forever.

I have sent a patch to adjust the binding:
https://lore.kernel.org/82760d1d522636f24cf48c451cc29acabf7a59b9.1796730892.git.geert+renesas@glider.be

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
