Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430362;
	b=39l34tEiypsBCdm7JJHRey1Lk8oRxfgoPlQTEeJ3cWj020i91ozTfHbjBcoLGa/zH95g
	 sXE19nb0DsYX/Evtrqqpljc2+DyYOyrTWkQrfOsHowcen7uDzHidZqJSWVekdRcVtlFzW
	 q0B8bxWPDEHayd+kknC9S30oRkigax1BSPexvgBnSHiGJifqdWRYmE8oCVKz+W0rhM4k8
	 rYRju4URLq3GFK/9zMZNhhD8NKIPv9FBp+b+jqhd9xe+7L0ZyAroremATOvNyrC3ZC9Pd
	 7ufAVBluLEDkg5h6o5ie6oyqaUFZ1VcWY16iaE3A8/4GjT3l5tG7ftMzJCMEbnkVxMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430362;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LQPkFtbp9Aku9dijIcIZFVOQOr/6w7EWRHPs0r7/hMk=;
	b=P83oGKqV++ByoeFXouMsg+Y9sTqZhTkMQvJOB0I9fkrQSnzWWuhmMdy0+CKNR49N+xgC
	 HVUFDIWRt5LkvLVfM5CFZGdte36+zHVcd1FdTl1cViUUd46L5yi2w/79b865bEd0B1NwB
	 8Ggr4HUT++5U5PuBAIXbJx6C+iFwiBBLQC7erF9KO5LYfqd/oKynCPp63vO+8EgiNhQlq
	 cA4LoB6fROj5I/FVbiqd3fB5RakJXX6SYrK8c8/yBnv+aYO78xWkeXYBb9tDFY3xSz6JE
	 VrGeIHgz5y4CAZmgipQA4MxQ2OCV9G8GjdiJpGExwrMtm2H0sRPx6ghVuuOjKC93HLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=EmX8TNLy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QLm5Ejc5;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84C8606A33B
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84C8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=EmX8TNLy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QLm5Ejc5
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 1130F1380307
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 09:12:40 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:12:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797430351;
	 x=1797433951; bh=LQPkFtbp9Aku9dijIcIZFVOQOr/6w7EWRHPs0r7/hMk=; b=
	EmX8TNLykCecOLE88LnP+i852ao0VD8XfaCLtVy/hSv7JXMHOhTxqlUUPXhg0Gcu
	B8quZxOB7sVZtFmZUBGkI0rvh0ZLEN95hSiMHoTIYEIRqm30vcF8YNE+axopH8DF
	/X9uEgwL52uVqO+uPiMw2xYX0lh3CBmCpNM5d3M7Quso1Gl4vZjYT/2uPpk7uhUO
	WMWKTvXvw7eB37TSYHCGEcpB/xn9rNjxWf2CxhW4oEqxpFT3HkC3GMLGvpbq5r4S
	lawoxw12+MK2Kp2Pq06KryId9qMrTYx58ySwKloppyClkHhH9yN3QzjwpMb5sMM3
	A0Ht6Yy9tgXXiPcGYYTMCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797430351; x=
	1797433951; bh=LQPkFtbp9Aku9dijIcIZFVOQOr/6w7EWRHPs0r7/hMk=; b=Q
	Lm5Ejc5kYff+wonhn73Ko2+37lFCo6awqf5yhsPYWjXAHytfqOkOLariCpV8NkCE
	Z2jvAAA9EGXk0UYURm9RNMrFLmgr1BE20OVMDbU8+crOh54Iu/5xuEpkaw9rODu6
	56MZQ6uHMkNh+7ryDni4WlAg1o5U29E1jJnF7QGfF1LcSHfDjXbpGLI/8t8Yd8BK
	+hsUC/rwd0pCbuutrCH2O5w7zDvP6RnUqynsA8Ym75iB6qF5NtLcnt2errC6nH3y
	XNUUtznzGG3gERAf1xlEhvTFvTgjg/WtMeecXx04c9QYa47x60mw3trnd3voftma
	8cj2Wrl2+msEDAZ5kif/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797430351; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:RNuhDDtoygRYWv3BygiUPaX/CmC/Jq67ZRgv4CkKH72pJf0
	zmBtohqDl91G33luuhuXVi9dhw5qUAuwrVoU792AkfAjj+c9RNt61sbZqHnu6KDE
	EsiqavpM7SY2rOz9IkCtJkWGRWduRSguftaKRRfnMS7z18llKM4zCKMrYuI4n1FG
	nw+YXbtF2V6onu0mrUZnhXDAt/SZAysY5Wt7W3bzwWWTmMqw+QaiNGCuxBPV4+XP
	em/u9F41p5fUtdDf9UGyAq7604Lk1IV0uxCwwaJE2noN5Bul4G4bTAg8L4AGqPdE
	OEhguBCQVVL63TSxZJF1hh9Dr0sjZg+B8zi1xcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:COdLlV3g1jzeLEu6eOsqOGiukuIKLF5j8uW3ROyuZkw=:8T5fgKzgyDiIuWCo+8iErSoKVvjb1hR6Dms54GzNF/8=;
X-ME-Sender: <xms:SpwiayJbyTyqhzPmqaR2-FFscjawB205Gt87Id_F3zWDxekZESD9iA>
    <xme:Spwia08tgyQs6GwvUtHD-xJaoZjPVq3X6r57dmuVJx0exmIDwcCzOz1Zb2mIGMOMo
    TNI6xaey0IwMLr_ga5uPMOyqSvAp63-91gKVK3fzFzFFEHPsgT0HRfh>
X-ME-Proxy-Cause: dmFkZTEfC75Me4VVb4lKocf4sABRjwooTrXsJcrqFeMSvR4oPzcoAiU5WbMG7KO5KSTGJZ
    xYvrIQe+5WV1ePgrIwKHF8CRFEyN7VuUF86IUveU2Ka8CZ4jVFxzbE4uhE/zPADP7mS+sL
    tGVHdMtgcuQNBIlOGZoj3hNgFLPSZT4sS1I9+qkzMdPCTNYOeO62IyZlINHK1Lu0LvMRpQ
    mqE36LHMOPZr/A/3RQQcl3ZVwUDtHpgsdm22Vkfnry32pkI2YhbPHNHRyiDUkHSPPYpNvA
    GLU2DToGZuMgRYRsqiTdmeWHtc34UT/eth7oAVXXe4+TPLU6sOl6a4k9ZmIqJhc9kpoEf1
    CbkGL5YVYfLUVtDEkRsPMX138e+q0LpQRERoWn/mGUm+gRolQ+QgX3wf+ut2gvNfZz9kH0
    H5a+Fcicmml1XI/8VpOeLZr+QRBVi4ESQYiFxekhC/M8w1GtD7EcyI/lFme3QN2GprbsLF
    Suro3RVl7LP3P2iqtKvWK8PBKKbmnvA8PlhPMKE0pJPGcIL7W99WhLmBnwkmEACQfywr3e
    RpEOYupOy6cr8nv/SVpDO3fjcKou8jtVbMciVdHIbZZfvXvFxnyoINveg/fR7yYTVZFtdw
    2IoocXYCGugbH6SI/PHg3YdleGvVToef1pvOSV6TtUNKWned1wHEDiqYgHQg
X-ME-Proxy: <xmx:TZwia7vgt-qADD2jxRRRpUJVkB_lvEsZXFUJ95yO1ofrcG6EFA6NSQ>
    <xmx:TZwia62bCc79H2P_YSkpPaWN07mloY79IVKPqkD7NvT3bJzfMIUhxA>
    <xmx:TZwia6xv3GA4nOUORVYA7d23gT01Be0m3bZs2x-D4Qelp3-GA1tHrQ>
    <xmx:TZwia9WqGyUcN4mSF4Pi1-lZTTKxCtIumwrCP0nOYP--iW0N-VA33A>
    <xmx:T5wia8fP9ROPxLJCgbKAL1vR_ODyRVZCAXhgnkNOlgKbz9WSsCCoVNr3>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 31FD5F8009C; Wed, 16 Dec 2026 09:12:26 -0500 (EST)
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
X-ThreadId: AuayKE0_oREN
Date: Wed, 16 Dec 2026 15:12:05 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <6b88f406-3ef1-4ed8-8161-b1aa0123c331@app.fastmail.com>
In-Reply-To: 
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-6-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-6-6e3098ede5b7@renesas.com>
Subject: Re: [PATCH v4 6/6] arm64: dts: renesas: r9a08g046: Add I3C support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 12:37, Diogo Ivo wrote:
> Add the I3C Bus Interface node to the RZ/G3L (R9A08G046) SoC DTSI and
> enable it on the RZ/G3L SMARC EVK, together with the required pin
> control.
>
> The driver only consumes resources that are common to the RZ/G3L and
> the RZ/G3S (R9A08G045), so the node uses the SoC-specific
> renesas,r9a08g046-i3c compatible with a fallback to the
> renesas,r9a08g045-i3c compatible of the RZ/G3S, following the bindings.
>
> The I3C pins are shared with RIIC3, so the controller is only enabled
> when the SW_I3C_EN switch is on.
>
> The I3C I/O voltage can be set to 1.2V or 1.8V on the board through
> the SYS.3 (I3C_IOVS) switch, so configure the pin controller for the
> selected voltage through the power-source property.
>
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
> Changes in v2:
>  - Declare compatible with G3S fallback
>  - Sort the &i3c and i3c_pins nodes alphabetically in
>    r9a08g046l48-smarc.dts

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
