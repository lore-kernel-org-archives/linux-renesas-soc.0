Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280454;
	b=xkZTC8nXIxZ+scqQgx1cRANXiJTMtx5tJXVmM4CQifYP7sHqe9XsZolCf7rv7714MBkm
	 gfv43/3YKeyDNf0LisV0tt3mG/qrA2IVesjXiiJMGcrkUiDe5RCfxByYdE8ipyprm1lcH
	 55HYa5a8CAOaGO28+SYLuAa+Frb5Oywcc91mpgjWRwA9uBN9Gzo9C69PP6WFlUxYrKyMZ
	 uvoDiG4Nfc+ZuirXH+XhG9S0HVyhjOT6/px6AHOebFDyrfGF1gQ+GV4FBK59bd1DvQdU8
	 KuNj0UBkPuAhkE/aAW/udwHE24tFfcmSWvbSRTnbdDuEBjz0S+HcbURHHOCJYNjZ8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280454;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=BhCzGvsb1WIq+dP9ihgxyUztXDjf9fSnWcjxXitxISY=;
	b=V6946y1fymU3cNKhf7N2xrjx61oKGe+QJk6jWMm2m7KfUbbuzgqqKefPf7ZPPtGJne1b
	 iOua6Dq92M5MCeNWcxt765pfJryVr2hLNfDqRv9MsVPcJM8tMDvWZ3x3W3sqcQ12ZeBQh
	 bck7U+qfHLotsYLHBjNAU1/qwCTfKQHig89gQECZj4aAmjpZ4IB2f3l2/YSYVPWBXn8Yj
	 YomnF3MsEkpBFdsS9lBCRrSpotTvMhbD8cnSeGHymoimzViEdbNFtOgZs6UpXiGNOKPHi
	 Mol3tY+C5OcARTKoOSeEggtvwrcoWybL72j6tWQl5mJV00l2tM25uWXngDh8UNysMIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="M/a82Kgp";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ltxh5PKQ;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75534606A31D
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 20:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75534606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=M/a82Kgp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ltxh5PKQ
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 4ABDF1307CD7
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 15:34:12 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 15:34:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797280447;
	 x=1797284047; bh=BhCzGvsb1WIq+dP9ihgxyUztXDjf9fSnWcjxXitxISY=; b=
	M/a82KgpvoPcJPGpG921OYxW9WsMFRcEA7XPCFpiJdjgEQYrWKUCvnlyj4Vy8Yli
	IriwR7GEnyRwloZLcVfI6aMWeDg3vzjXajzMXh2zbNfWJ9vclJxmTNnF0ALarbz3
	PptPIvGcj8pXzjTizBUhe+6PxTRsxrAbObPnFiw7fWkRUO+C8TlyP/epmAv5xMCm
	NXH/12eTh6E9jhU0tT0sz2TGl6YyUQDCP8AcuCHpeXUG8AwicToO4emE3WiROzRu
	bBAFsd1FyyMDMYn8xilCeC4FjWMajgDY9L+U9HtVGoLWku2KDI0jyw/eyrSVHxl5
	atg1FnvurL23d1NZnt5WjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797280447; x=
	1797284047; bh=BhCzGvsb1WIq+dP9ihgxyUztXDjf9fSnWcjxXitxISY=; b=l
	txh5PKQgBGv4UMLEMe+LNBFeXoMwOGEGgER/Ua8lSseP+dYSkrurYrgURg0Qe0nn
	sMGq6xVDSrIDtLZEfrchrd1HnxDooThyWytFrDkF0EysHGu/nb0Ehmjr99UPXJ3G
	5KB+bmpsbQtOmMceAoJSYetp2nM0cOYFHHcZ9BAWDR7PE2oz2SA8UuvIRqecUMIv
	X5YBLiPSTv5IWR1RUykMux4YUHPalXGM+MnrNFk9O7yp2iHiRWVbzjowu/U3U2KC
	wtkUQXYb+xx6BZ4YML1IBBi7Ccy8pbDkZM6cMSvzvMebPc1goYYI0x3mtOfBfjZ3
	Eejl+t/HG7k9suG0Lhirw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797280447; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:KxItxKNowytK8DhXHpjwQzfM7PK5aLGkpRfP4IDCXBNGLbF
	G7ObRiFAS8oiEhd4bnKnIZGXKJGrGnk5BvSeOMZLfkA8iIDHo+cxGnrozXHRJLmX
	r5m+sudALoF9VtgHfygj2jub1LwDnwfjIVTrCrUdBfkmnylkv/bIAeh4bvUiEU6P
	eKSCSRKsnPrqNP5z73ruyDchu35stIz/izgRq0CWnWZXUpRAbi0RmzkxPtikkSsB
	LHaLq10mYBhMnPXvUVAR6jzVpEljZrXK8RqfHKTdi91EEC71FxccSYGWsllRc7mh
	OZlxNCdVjxj/y6BtPBmUy3ZjXr96V5mdIDhpaZw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n5PVK9TRDgXE3/N0+OOnoCeFPEf7SWnOB2k5L1q7f34=:BaCovx/r9l0gY5UODowNWx/EzKPG6EK35fC8OfoxkaY=;
X-ME-Sender: <xms:ulIga1nBCW76Z7PcmLmhcbeYkSQgkgXSfwb91BWhpkAtii-mvIR5xQ>
    <xme:ulIga7oceOU-aZGNZc86oX3OVzWvictxX5sS5JX5RcNNrL-j6TMf0nhoxOr1rkLIC
    ep5ON1w79oAA_r610HZcvuxyeBFDr1yKeqFJEAXC3Df09GYeSi7uXXP>
X-ME-Proxy-Cause: dmFkZTGr7X5Erss2Li8M7PoHKcAPmOkjgbb+XPuz1LQmrYtpmSWXfGw0tNedEFpnCZX+iI
    WQpzph4HSQFbasunuY6lesXMvVk3CGDyHHf82fvl69rbdwxhuCqRjHDSUpULMN5eWQUmqJ
    F/oF+OSWnlre0GP8xmrNQIKTs+VbbgcRUWxK/gkH+O27laMNSLpfJM02tLlEy8awcYaBo9
    dl9P4kiJfB+0bGYkNAbo5Wgld4zh5N48B3tkZ6wm03NO+IQp+IEUC+1SVgPTAYB2wANP5q
    Q3YYpSMTn6BrafjdUq9PEpLQrwnybFjqi3GcsJjYO9SeA0XGPDWFKsFCqGo+sIBQXWLYYr
    S7fcr3NNWj1gvGMQ3wJQgFmcpMjehILrU/3ZZT2tsikI76teK+iJjfjEaHb7BddDI/TFlq
    /JCoKxmI31ZcZ3iF3544qEIE5585STxziaRkAx+jyV7YZAKlYyHBRG9IOVQb1kbXPKCnHb
    k1wm+kDAVIgPylIN85ppY4KMDDF93O9yYz9UlQyk1aEtdV9hQNwDSfYj4RYU1PmgTVcA08
    hQfTo1/+ecXO9V+WQSfVFSmYEwgJT+Avzb3YwMm36kWweSsof+jhlOtUJUVl6AR06nwBDt
    uepLAzQId7eQZsJp4+rYMn83a3bVODqbV03Hmn71B1KSQBW4vxcgdDhZ91NA
X-ME-Proxy: <xmx:vFIga2C5cE36Orqa0QJVUFvfABj-YdhdNvEXHAO_ejJs-UOcohfepw>
    <xmx:vFIga1fjl3F16sUjDgWjA0MLFozMJkdXwZTXZQlNAbghifDiNo7-Ig>
    <xmx:vFIga90loFvToFHTlMciAT1qOokkIc_XsVn0lDXkFvxSm-TYLGfZzw>
    <xmx:vFIga0hjkoRtjwxoPifkdacNeMOZAF3fY2huOx0d4kafgBawtIgyIA>
    <xmx:vlIga5sUXbtv8uYJ2e6t0GRIn-zKqmd_FpeDfbid-E8oQeVnD8TtBUip>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 78D4AF8009C; Mon, 14 Dec 2026 15:34:02 -0500 (EST)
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
Date: Mon, 14 Dec 2026 21:33:46 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Frank Li" <Frank.li@oss.nxp.com>
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Diogo Ivo" <diogo.ivo.sx@renesas.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Frank Li" <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org
Message-Id: <3e72681f-d966-4e7a-91ef-72a47ca94c9b@app.fastmail.com>
In-Reply-To: <ayBLFlqzk9tvExWN@lizhi-Precision-Tower-5810>
References: 
 <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
 <ayBLFlqzk9tvExWN@lizhi-Precision-Tower-5810>
Subject: Re: [PATCH] i3c: Make bus rate constants unsigned long
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Frank,

On Mon, Dec 14, 2026, at 21:01, Frank Li wrote:
> On Mon, Dec 14, 2026 at 03:30:13PM +0100, Geert Uytterhoeven wrote:
>> From: Geert Uytterhoeven <geert+renesas@glider.be>
>>
>> Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
>> have type "unsigned long".  Hence add "UL"-suffixes to all definitions
>> denoting I3C bus rate constants, to make them "unsigned long", too.
>
> Any error report without UL?

No, I was a bit surprised not getting an error when dropping
either the UL suffix or the min_t cast...

> according to
>
> commit 80fcac55385ccb710d33a20dc1caaef29bd5a921
> Author: David Laight <David.Laight@ACULAB.COM>
> Date:   Mon Sep 18 08:16:30 2023 +0000
>
>     minmax: add umin(a, b) and umax(a, b)
>
> Patch 5 (rewritted for v4) allows comparisons of unsigned values against
>     non-negative constant integer expressions.  This makes
>     min(unsigned_int_var, 4) be ok.

Ah, that explains it.

>> Replace the related unneeded use of min_t(unsigned long, ...) by min().

So min_t() was unneeded before.

>> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> ---
>>  drivers/i3c/master/renesas-i3c.c | 4 ++--
>>  include/linux/i3c/master.h       | 8 ++++----
>>  2 files changed, 6 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
>> index c473cc99d270a842..793d295859a24228 100644
>> --- a/drivers/i3c/master/renesas-i3c.c
>> +++ b/drivers/i3c/master/renesas-i3c.c
>> @@ -603,8 +603,8 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
>>  	 */
>>  	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>>  				       bus->scl_rate.i2c ?:
>> -				       min_t(unsigned long, bus->scl_rate.i3c,
>> -					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
>> +				       min(bus->scl_rate.i3c,
>> +					   I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
>>  	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
>>
>>  	i2c_parse_fw_timings(&m->dev, &t, true);

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
