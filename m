Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205631;
	b=IDmx4fMYbMBD8NGdthaiwSuhftseUdsVnQsQZIcj82QWPXnBGBaLAjbKjur4dpnCZg95
	 oAYEfr6apstKKljn9heTjqXG1Itc+2ZLuuWU0gf0erycqVvbL+Dh1vwu18NWHLfsQHF3/
	 RMa6Pl8I7pCIv2BPzGE7IHmbReTksFMRhlDvsyVBKbWx47q7N/ZLFfTSn1Z27x+bl8c4S
	 xs3KSkoaGS2A2jUEg1k2yGYsrX47EsePRlTxvQ0shUYQHyHB/tl6qBSmdCh1LrUAvma8i
	 6mOi4yzVTmnrlW6X46mS9zlXYcnfg9yGeV+TVcGXihcGYyKWnC882DZ8cFG9PCcStUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205631;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dGOgTlB3Fa32+/Rpf6DIDKAfXV/Y5NTHanOc0sb+3Nc=;
	b=OXBrQCzwl8GZwYO6qmk/1zZ55R3G+fMGZUfkrO281Nu1iFk7fcc6YtW/JMPTHnYHP73a
	 nR2NDLnx5aQ/PhlX/pirIC8rQFkOKXy3mXu3KnpzEeV/sp41Hm+zVqFbrtH09mBgTNRI+
	 WUXh5GSpzHKuqnpXVqpV2aNakRNRYnMEifsDJRk05oeYvg884n7iuk9Q6gpFAD1t/5C/n
	 Ex5D43Mx7Ndy/G7ETLWnGTi/IxEpI8c17mVGLlDLTlcNZpT8aAmSiDw1OEFPlOVWs738l
	 zSqLYbBku9yWrjCmczit56D1lEa3SNN+8E3CX2W2XoQMf+2er9LF6pO3rf2qUYAAUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=nikFhZVn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3vOwNvIN;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4253E606A339
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 10:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4253E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=nikFhZVn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3vOwNvIN
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 2703B1380184
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 05:00:30 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:00:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796205616;
	 x=1796209216; bh=dGOgTlB3Fa32+/Rpf6DIDKAfXV/Y5NTHanOc0sb+3Nc=; b=
	nikFhZVn41fp/eppfQm0644VMtpsVwwKYyFDdyDwNEBpXPkHj/0ZPuh3mp8cQHnL
	fFq8J7ynunKzoYygrmQxw9j5lp7Dg/pr6TTYVAcaGFacWytdcXy9kPzRv7nRDizO
	lgeKTupMv/VniI2WrVi7Ll/92vrmC7a3m+4FNYTF8uLdZz/TjH1qDAjsWSUUG+Up
	aWTXCAZk4rQmDaMe6TJiPL9b3Tat48KyOA/kfAquwzeADVO/4VEiAtR+LsT96VSy
	e3bi6++tyRT16xcV/iGiPsuduiXUi9g7pYO+prUmM4pDOgkYpXe5eeicU+1A4tMo
	4+Nxom4ltlmNPN7OMBuUIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796205616; x=
	1796209216; bh=dGOgTlB3Fa32+/Rpf6DIDKAfXV/Y5NTHanOc0sb+3Nc=; b=3
	vOwNvINubrfG+GHxTWtLckQnxdsfs79qBT6cA5OwbAAMwmG4g5GAJ+wGuOESmlDY
	mjCw9SVGvgLXtRDfAwtfCp62j58h2twpblxPKVKCx89AVwfVGF4PbMJD5AQuV8KX
	tVY1LTpQ4S6ZxVafL7vXvbq+6i3IpAlgYkLUgNdtyhvbU9Bv5eeWAHFQHmhsDMr/
	nZjMVPrStU90Uk5XscZhsLYtavYEkYOFZLlXflISJiZB1ydGl+UgmW26/0vkKyCY
	l9+jKbX7OFcIi2fo5/jlnarLZfeYVNHqud8i0Ff2V/cIeIQimJROlH2lpW5rShXc
	eW6CNfqQaU8AzSaMp9gSw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796205616; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:c7TnCTUOm23BKkQgrNnrc2lPbQCTf39qka6cdMp4fnk+Kmd
	24GJYjLo/hGcn6U3yUWCjK7xzxKaLJLEo0s3bVFP/FKGWLWEfWn/4eheH/I1wIh8
	1+En+z56h2xRRR+UnLSYplNoh2617/gb/GWXfRRCEIjYEMg+c3G9bwuKMbkOYLib
	qj9TbethSoM0CWNoF/FvCkAJj4IsJilqm5f3acQW0huNkqctRItjgsUyf1qg+ku8
	JJRP4i8NLCeNz3oyKL4qbrDi/BTVJPeioyRVOUtokZnCbXc9NAw9cZJlHUF2rJOY
	CRrzn9IYhMTQck1GVdx9cQQKTOzinBw4IbjT0bw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xhGE5A0np1J+eeRfurmcVdB4AUHbpgOS1Rrouv6BMkA=:n6X2wVnNigehBp9vBtYZxg2boCVAekt34yZHDWA7Z6Q=;
X-ME-Sender: <xms:KOwPa0RJWlBEBqqB9cJzxxk7eJARxuxwD772B1Ni_AsLyJGMP5Q8cg>
    <xme:KOwPa8kdg7KjVXRbExVmZH9v_2Zm49TPDzX1yB2z90phkatNz0u8Jntom-oswXwfO
    VHPctF8YkkiYzmIDM5MgI_0xnoztCGQ_F8nhBsMPEuvIwtKsMtEN9nH>
X-ME-Proxy-Cause: dmFkZTEcV203YD7tVXzQUlM7Isql8+TfhAZAnlT7eDGJPXCAgyESNuNdAYLDAhUUlBkaSF
    eYlVedANJylTyaZZ1uDLyxwUqoE4D0Qzrviq08YS+6PAdEjX7RDxesl6Y/ACgAn7SoKAhK
    o/pS7BYlYCxG2Tgg5iM+7S7u8AJPGTpWp8kdoBDCTxHCSQktqp4wDeuhsI7bPyFWi6e/kJ
    JBGnXKI8ApCLFSuVij/UD81+rJ5oGjyc9CqpMmuJdD70xo6tMmEa0ggFtCJIX1rhzEhFVL
    tFCvOdaRv5yfiWZsBW00yH6OL5Y7aWm558/IMa5nehBl/uSZSHo45o+j9EIw16HqpBYBVw
    ybc0KKurX2Vb6tobSx5rxOOnmBo1Vo0tRmtDGmbFH6jBF3U59dE0xkyoKvwA0gQn8WrKcH
    sTC2LxjmyySfH27pIAFzQ5GGsJrmari8OrSphjPHd+u6PtlHxhRUz/vIob6Vr4sLXtmROG
    ykLb71mmMbrpAn3iTPOyetH19i9rEgrXORcIY4F9O9GfsSx6PQD01mNXXN3s1ZwGTlH+Jq
    b3j/MOnyl5o2UsZOTiQuxZ5/r1nSx0LcfTMAgotCZo+dt5kVWOnJOSSyLQv6GrRmh+i7yv
    3bl6MJzvHYFdcB2RLgyVCEIINPhjFRLY/+qBB0i/O+z0hlXG9m2+DWLsFuIQ
X-ME-Proxy: <xmx:LOwPa3R4_8r1mGwy1X7Zs1PT4rNRKdiyuh1KMPS50dpk8jBhxhjK9w>
    <xmx:LOwPa7bA4yuG4h7v7G25vQgAahV9d3A6jA6D4yC2Rhi73sHpPcoOHA>
    <xmx:LOwPa8U__iR5Kv6XO-6ONClgSZaI2qSHWhjHElgzMrSwIOnQu1cY0g>
    <xmx:LOwPa4UYrnwHf65Vp4tXX-omrdh8iIrzf2xTQBVBQiyIJLvin04c4A>
    <xmx:MOwPax7JYIKWBn5PpD9zmkzIE4pWcqBnIHSuP1e4bDIcQxHcfll-vK0p>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 171A0F8009C; Wed,  2 Dec 2026 05:00:08 -0500 (EST)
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
X-ThreadId: Ac42IrEerAWN
Date: Wed, 02 Dec 2026 10:59:38 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Geert Uytterhoeven" <geert@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Ulf Hansson" <ulfh@kernel.org>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Cristian Marussi" <cristian.marussi@arm.com>, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Message-Id: <05d0d641-a65c-4cc9-b126-12255f61d196@app.fastmail.com>
In-Reply-To: <aw_o942HNn1zoBHp@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <59fef401875be3fa436de1e46d51d4a7c93b73c1.1796043912.git.geert+renesas@glider.be>
 <aw_o942HNn1zoBHp@ninjato>
Subject: Re: [PATCH v7 05/14] clk: renesas: r8a78000: Add SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Wolfram,

On Wed, Dec 2, 2026, at 10:46, Wolfram Sang wrote:
> On Mon, Nov 30, 2026 at 02:12:36PM +0100, Geert Uytterhoeven wrote:
>> From: Geert Uytterhoeven <geert+renesas@glider.be>
>> 
>> Extend the Clock Pulse Generator driver for R-Car X5H with SCMI support,
>> to remap DT clock IDs to abstractions (clocks) offered by the SCMI
>> firmware when running on a system with SCMI, and SCMI support is
>> enabled.  Take into account some peculiarities of the current SCMI
>> firmware implementations, and fall-back to fixed-rate clocks as
>> replacements for SCMI clocks that are not available.
>> Support for bus clocks used by serial, I2C, and SPI devices is included.
>> 
>> This lets us avoid putting SCMI IDs in DT, and allows us to use the same
>> hardware description in SoC DTS for systems with and without SCMI
>> firmware.
>> 
>> Note that fixed-rate clock IDs are now offset to maintain a clear
>> separation with the SCMI clock ID space, and that the default fallback
>> map is now populated using a macro, to prevent accidental inclusion of
>> SCMI firmware clock IDs.
>> 
>> For now, it is assumed SCMI clock IDs are stable, and match SCP FW
>> SDKv4.31.0 and later.
>> 
>> Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
>> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Thanks!

> Only some more places to add a 'r8a78000_' prefix if we want that.

Do we really need large prefixes for all small static inline functions,
some of which are inlined by the compiler?

> One further question:
>
>> +#define MAP_FIXED(id, rate) { id, FIXED_CLK(rate) }
>> +	MAP_FIXED(R8A78000_CPG_SGASYNCD4_PERW_BUS,	266M),
>> +	MAP_FIXED(R8A78000_CPG_SGASYNCD8_PERW_BUS,	133M),
>> +	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_BUS,	66M),
>> +#undef MAP_FIXED
>
> Why the undef? Couldn't we find a better name and keep the macro?

To prevent using it below.  I wanted to have a clear separation
between default/fallback clocks that are always fixed rate clocks,
and the tables for use with SCMI, which can contain both firmware
IDs and fixed clock IDs.
 
Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
