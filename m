Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886747;
	b=dXvQtroxwfHswz+oyRCWAIpwFXyKDxLtgdjpLDcvF3TMyi04TsT8RltMggOExw6HTGvY
	 PdjT6DIEJFEJN3R+JL5VIwhA2MbFg+sWEe7qMaQGEEJICgCSgDVNh6+9RE5fSTCls9FxJ
	 Nrz5ELJ7ZlPbg+F71+tlxrYzKmZzVhOmoog1uMXYSTi517/jZPjP5nUnKmp2jri5bPar4
	 4xG1UmawNXP8BkwjwL55Wnfgc9wfkHZyxfIF8uPMQgWHK9VXk+0yRC/iM0yjcx3YDx66p
	 hkucQYi15v1jBxQbEZyvhpUlWAccr3KKOj0FmaCHlmCGhN/8ONGk7fHzn9h8jivdEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
	b=2IjoPET8o+L/5gUdk7mZLTTYp9zRESKBdeZmBvWfU7Cs5P3Ko/XNTDErCJjOfFdgd0lQ
	 sweT044Vzv8041dCVwUncDzkC804q/0RTO/yppOAmkLauYCxgnZHsUoEAN/l87grQqCZE
	 qiznpUpN73TKzpcOn/RLPf/zieNqcy3rj0Y9dDPdxJtfs99pd2/3CnAygrzH8xv/hjrEs
	 RCZJh5LVr/VgOFEX+pvIfhle5ZzbM6godn6PynsMRLv0aJKIt3/YXt/vdhBrlaCml0cEg
	 7wxSo/BrZR2jPO2h8uxIoh9skfvW77qeOiT01NSE/dmMBwKC8lThlw+6ha6AoMuTKpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzgAdUyo;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74124606A325
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 07:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74124606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzgAdUyo
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so1028939f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 23:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886746; x=1797491546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
        b=JzgAdUyoHaJXXlb3nwWP/pQDayN9TGmD6sdOH5jXUTl5s3FBDag3Tm3aiq2hv6gEV+
         97mpaUtto+28vKxvFymcChv+FMgKhvRtxy8V2FTNSa1YJQtJXYiRcLfD1Qu0R+XYDufc
         +lXUoKGsB0GyRRmM3bA4ke01yYUxLU/BBKw4uz/kDI0YTAGCo3IDM49sFgjxZ3eqBj3H
         CFFZXYJMqxgWpWg1P06iPF09AMjp9L3iHZlc1ibJAZzWX4GVDdemgIJmJ6dDTx/fg8p0
         7JB4O86DIAzmXAyfqNNOdv7wTcHnh/NE2WlGBfHUuG8Jurb6ReoYff35AhVPl2Q5FoCu
         LSyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886746; x=1797491546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
        b=YyqYAyZ6g59Iceq/U1MUTLD4Wrdt9j8BDE9xppXnn1zvTegN3rvLqPcyox6Ja2kH38
         DM5cfeC4izO/MfGWQbpaF3OOGRcscSBR/1wLMcLfL4K3U3qj9bW/OuLdZQ5XxecOtH9n
         8NVTyUGwex4qbAse3dKcUZUSUcOYonajlsOT7g+Zjt9XAYoeKcsK5em8lMQpNOQxJQRq
         2QPlBZU2MPXcfMDZhW3qlSzUtDrhmGr9kuxGeJ2zYgdEpAZ/34Bb9oKq6kinxGGZptz1
         xlpSBtnlP0p9oh7AAZQyTGW1K4scrJmE0RdPzRI62tRuRK8CRF/CSOwXcshkahu51Asz
         fskA==
X-Forwarded-Encrypted: i=1; AL+hErHFz5LPwcmQM/zjbx8qBNwiQsA9xSpP2jaYXna4pP+x9Qj6XmlqJxiwG8HspX+CA1LZdL/UJV9Bm1L58RdctAYiTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9XKBPmkInbO9TRN8QQazAJMkSIsGGjVjaPF/g2yVUR0DLH8ruX
	O45uNq5yy9SHUdmBUlLi/cODE8UQG4aklLMX++F0oVI3CAWCj96otmO1
X-Gm-Gg: AZFdTZcO1joAeqTlw1+VeC1CGlVdsxZG97ipGRcMMTg1/Je/FX0aCWNhnnd6R5wx9QT
	FelklOSz9/I+Rh4MsBokiR2nqBSARwAwaTDmOBTjXNEisn7vd23FMrEPHu4vQbxzcirDseKAXU5
	AU2GQ6qpNuhY7SgTc7IKGaIrUMCGK++vc8Fn7RCME9A9EE5Gs/tCQGbQrp4AWchtEawPH+CV/lx
	A8nMhwVFvMtzGLNFkbL4dBCQNz1lhr9YL1jeG0mHlA+QbRsopgnk5utHhbdjQbRd9MMqbEPWUHe
	Q6WdmEUIh9bT40bEWwMihpX5dSzWTYo3pSurkdZQZVHxuUDZUi/rk15nXrDd9FhnUtewcmvCgKL
	P+o2RPjcVlFaHv9ETa8A6yABn2iqtQQLTp1Bb+E0SSecVyoaer+MmAl59QjPVh0EDosCuge3ljQ
	gZFpLKM7MqIJG0egJXgobvOlboSlb18JPHBUcfqz2zIYFgC+AG1DFuaiIdltfHH/50sl8WTbjef
	Q9x+XgGVX7ReviQkYFNlsudB1FvOyJoMgn/mTPqfDKjqmTDKhcjwf0SVYBKl5kDvzsNQ0QDLAI2
	Qz7fGDb30b/pKneFYC5qzCmIehGx4C/hLYZo2Yvvw/ngGHRx/6t7qZOkmffADvCFAJAXTnawWeb
	deL4Dv98WNg==
X-Received: by 2002:a05:600c:c11c:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bc0ed1e228mr73950875e9.14.1796886745746;
        Wed, 09 Dec 2026 23:12:25 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:25 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:23 +0000
Subject: [PATCH 4/4] arm64: dts: renesas: rzt2n-evk: Enable Ethernet
 support
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-eth_t2n-v1-4-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=1125;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=sYOLTWP2+iGYcfoLkPuZdihjjbv/1Y6dzJDMsguqF7g=;
 b=Cm4tJRYB6MIhh7U0v7xF6e67VY8w9ejX1T5MBdk+hkThSU0BVRZJG/SAd0Xm3KELEvxQ63UNC
 cXyidElg7rbDI4xduk0WX6Y9247IqJKfGvIp2wpRHrR2HlzArSCweYV
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (rgmii-id), for minimal boot with the bootloader settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index f786be88926f..79bfeefcb302 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal {
 	clock-frequency = <25000000>;
 };
 
+&gmac1 {
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	status = "okay";
+};
+
+&mdio1 {
+	status = "okay";
+	mdio1_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &sci1 {
 	status = "okay";
 };

-- 
2.43.0

