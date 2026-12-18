Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597979;
	b=guGxIJHDNvrqsMc4gm6zsa66turDVqYzCv+RduZ5uwUBbzA/IwL2rTaYmA4HwKLAH9Ly
	 WgSsVqanUi0NprpL4OuwFpoB0WQG0ooYHNNxLFeZTEc7+ryL5Ni4OrsteG/AnR65ZOR5r
	 Y+zGRtsG8zUzInikG1w+zGY7yvYkvcQf7yMFu0I73fTqtXS+0OdqmXjKWc2yGKm2I4Kv1
	 Zu/nvz5B84xe0jkCVMCF04wCEwIBJCdx87TYaxUIbi+jWCenHiFko948WAF/HEHrArgHb
	 N9jtza81eWY1nB+f9GXxHwzpO3qdc76vBoYVOqdyLccQNOTburWjz+SqpP1J7Kpi9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597979;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=A/IoiArhCaatY1fZfn8chemhcuN/TD0FYliBQI0Ea6g=;
	b=kbE3RJNRVnlBfK9PVtnCGPA0fIGoO4eBYiMypJnVowrBRcdVefEhe9ZkP6FU9ZUOaOcn
	 6QI2YDZEWT/bFYR+7ahpzisYGjRIZpm0ZtQucZyR69yv0Uqi7g/qwNTLHUCnZHSn4ZREW
	 D1OROxrQUYanRpME+Xt2w7KQeSAhixjos8kw81teUra6VXghuZDCNRtHFbi9FqxOa95y2
	 5ozm74pcz3JTXG0cYywxhhWBPHACidHIuG/68HEkhDPmb5ke5glNJGDyGEaOc+oAuCcQ2
	 I281wcFOP5h/EUJaupUZ0VYEjTtlfGp2f7jqy8Rv8Xn1xQCA4SBTnEY1vDOy1xceRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=LYYxbbYS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A6H9ilhL;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BBE606A333
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 12:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BBE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=LYYxbbYS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A6H9ilhL
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B3D5A13806E6
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 07:46:16 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 07:46:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797597966;
	 x=1797601566; bh=A/IoiArhCaatY1fZfn8chemhcuN/TD0FYliBQI0Ea6g=; b=
	LYYxbbYSPjhiAfog2XCvVQpSQ7TRjIpsA/jFi/M2la7oFMsZoNt/CJoAEnYO2WkT
	7PCmy7ZFv2fmQgARR7gQYtxuFZO9Yf4CzpUYmpqoJtaenDsb5khSLp/Iy2yTpLIk
	1lNPojwPeyusRLn5rI4wQaCuy5bnJSUhF2/R4y8aQuFp59y4tzWc4PF2tL3z5HtB
	Ku1BEzpYfyVuz1Yden7mEk6lZFhTiUWk2Bs2tk0WTmNFIOHi9fz0Ck3mtbEA/Mgb
	b7PuSPbg6Del6lLpOb5RbqKpvxDIuJNoCVWD0dqNSCKMN21YpjkjRDpcsK8SxnU+
	za0Y1d0cXqG26mN03gZrUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797597966; x=
	1797601566; bh=A/IoiArhCaatY1fZfn8chemhcuN/TD0FYliBQI0Ea6g=; b=A
	6H9ilhLfigXssqDXBJofHWZHKD1B3Z8fXrublitIEck9pu5ryxGqgLmBj9/77ZSX
	z10HdVpgaRdxmm9xdzEe6Z2UAFZuejwWSZSfYs2nC9Pd4gVwJ9Mvd2Vr87RKhckr
	43vhnnpJHYKEfo6SUHQQV+QljHWtC/EFe1imZcJ+4k3AVITJOMVSmNI1SW00C0ET
	pJ3MbpYFasU1rtV8218n/SmgPY2rtosJQBVgVfULN40EaLpEA3Y5r7jxttHKHxI/
	Gzdwcvn2kf0QdyI5Jg1bl60GqqtZqxn8FV67HpuHN1p+6HMl4LM3EHyg7MtVWL5G
	wgpz0q/aQMLMYm2BbTLoQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797597966; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJlbmVzYXMtc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:CCMNrdew1d75RbDEYC6urItWJuf4YmER6zyylVuylPLZAjA
	JSxjceHjqF3S8fUICEIr8F3t+y6uC8U5eUBFqfJOigeNnSfvOU96agUhDFl8VlPH
	RaPXFyhuRk73/W3qOBwrCkir7+eH8QW464mjvTtu3+6v1KfpxcV4+VO2VIDZYR/n
	oz2hpswoW512nk3GjwZDh/0oorFyGxXnvOvm64syPn36y8Yd4X44E96A2Yse53eS
	2fqx1+OL8ZMsB0HLkEqOKZ2Xpf0gLk7D7h3pscMehlEQlyACRqqiBeH8rWmABQbg
	lD8PwcZdAxCuA4sX3FjdeOsN8swzbEMgb6BZHug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YkuvFf9N9djFA5XMLrtVLHhH3454J+Td6QdtUhVXOXw=:EV3vIaOdx4S+YRCKCbluVLaZAM+dXMZ6CarLLo2LSa8=;
X-ME-Sender: <xms:CCslawaKy2--ePYkx58ZtPT__j9wXxFD4WH1iVqPv-m9TFhsTxhWsw>
    <xme:CCsla2P8wcRnP5l7Hu1DzVzBR47D-OYKPGLavAuL7RgA6jjIPLKqlf1xpmdvSnuvK
    -AqR123pZSSPdw2ZYVQ6qFu0DSavFS1W9kgMW1hTKSmk8Itk2PDNCOi>
X-ME-Proxy-Cause: dmFkZTEl/QKVi4prsC+4G78q07dDRfrjKCexLsi3GMB3bjBnFKF3TPU8FPw/EHLy/Jw0+/
    ePe4gTUzz05GhhQdmNi0Yih/G5V6wExdrMnw3jPCYVzefCkQK7ijfTVFBD1p+7JgpxOXO5
    yAyldL5nBpbCWp97WoZcrAE7LMExGUgnSO3gMdNAwM5f3xcsFk7jy3pHbAEne18l6c/vSd
    /wI31oY+5AyGDfHjf99rUuFwCdZ4YC+I1fpTqZhf4rsPCO+nukohxLxirK5hxn3L35BkfK
    6sD8pz/rE27311TM1rLMNTwowCEmCOAoCupeNdiV3zS8lQYfBsICZ0vOIk4jDhvyryHMeQ
    z+MICsYN7jcoeq9mkjSzuIwLCa5qp/TjYplQcjik8bRBH6IDsUxmG0H4lH4owbzwPdn15o
    6RPzHl+SXzKtc484GSCmFgpzPDuHeW5e80zR2VMz6Hv1nn7oA+eP4SfzLEAMEUxYiu9vzi
    uN94BZUv4fGshnfluFXDsd2Ajr2qy9PagX1rxMrzx/9sVmPUOHm/OwrpWlA1CKuLctk1uN
    sXShV0dh06zjB44YGUm0kvXrfbfLvchSUzK9JX5DYkDDWGQte/vf/N49q2n+2Hu6HezhH6
    gZxkFnXdsWs9DRJ9XE8jK3JvP7Q2T3YC1okHz6PH0cgn4XmUDA/PSlF9OKsw
X-ME-Proxy: <xmx:Cysla6LU9qpYgK6EIjKAcNuvQInHNBEnfduoDzyt0RKa_LPWSB-E-w>
    <xmx:Cyslaync5io65k65v8TdWcK0J-gbaaMbLGFrZmHjXPSkc4Xa_ghq4g>
    <xmx:CyslawLXogZn1wgmM8o--UJWhRvpN2--2iUGaaidSCykWEGXLmpW3w>
    <xmx:Cysla9WukShfbBajpiCb2z6Fea1JzPfh7nPGo2slFbZ9W1f_GEG4mA>
    <xmx:Disla9nHoopypEaP7S-ID15NuuJYR2uVMRR859F_A1uGggjlgtAZ8odY>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 37232F800A5; Fri, 18 Dec 2026 07:46:00 -0500 (EST)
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
Date: Fri, 18 Dec 2026 13:45:40 +0100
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
Message-Id: <7a9d976c-a753-4dac-b9ea-eb65395b5f83@app.fastmail.com>
In-Reply-To: <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v4 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY
 driver for R-Car X5H
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026, at 19:46, Marek Vasut wrote:
> Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
> This is a multiplexing PHY block with inputs from five IPs, and outputs
> to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
> and ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.
> The inputs can be multiplexed to the four IO blocks as needed.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

> V4: - Rename and reorder power domains and resets
>     - Describe two clock, the module stop is now handled via power domains
>     - Update example to match hardware

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
