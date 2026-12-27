Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396060;
	b=OOU8s8jeirQ2TRj6QmGjFbNdEGYFoPVVyxnjm+OLpkdu7A+6X6rc0Zt4tBKP9c4VIh2P
	 HraY0s1AQBpltX5i1JR6U34N3292JTIViLpa+/mhCu6ZLhuX4BK6Nd61Wqj9OEj5P00x+
	 zdhpHT+NcE81+QKCXrRZM0n8PFmfzD1qMsQuXv9+c4qfdEgtWP2hIw3dHdJnZnfD56Uyk
	 aBsyOJhSZ0WGB/b1eI4DYbtHTO+0QKBLbZoyyAl8UisqXvtF8sNbIP0XDOytgMowh84xo
	 df1y66GI7QUUMdxClHKEZesTsm+kqmCVa7RvnYE5ppxBUKGkQkO5KfoFT3zhKiDvAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
	b=FGQH1yf6Mq+J4ThEcfchKnsvl7CabCa3sjjqAi9ZbKqEUgXdEvhdzbbZmK8P+rILiEFc
	 bu/B58nqaDs16Xlnr/Gl0J34fKc+rc2gl0Xtv6Oj+Ab0WVSSQiqGipEIoDALeYRnW420H
	 wHhVazxkvXTEuEfFzVBWtIhTEe3519Ey8xkf0BFbDh3T0Papz1GBN9917GV8Z4FELSwtz
	 F53oL19IqLKXHoPn2o/DhghY4qVkPTwpz3OaUnvvRDZi8Hb6DaVI1znKDya5ujmvu3CLc
	 qD+X7T5inmVHndegCeVynUzOb0ltwVXJZSaJQbkuXfxzVIZKrVRPeSwFjV4cxWKEcDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/72egf4";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B6F606A693
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 18:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B6F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/72egf4
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16b711e33so117663f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396058; x=1799000858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
        b=P/72egf4JP4CWi91RyTFrVz0rQOeyzETtHap2I4bZB0H0xdqjJbDB/iIQz3M3flWgl
         /hEomUvE/HCV8DX/I4IpUL8AiE3idNQOiXd5BaBZtrBwxgPaoTkB+Zg+FzOK8B4Lu6Wo
         Tj129etyqeME275oZX41dLmH1L0Z1bohlmhKLPzhFmegW69XzUzKQBGdGypfnZ3brqc/
         pvTaT0Kn+KindTIFnuoZ6BPVQB2lX7SmL8A6zftzd1s3OXkYYbElrx/BLVSQ2qtiqlET
         awWFa+ieqJxWfLdChoOv3LYCEe0quiDYUpNb8kBVvES0xSyPyTYr6/jcrosqwiwog3yB
         mSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396058; x=1799000858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
        b=WeMCkt7zCENirFB3Wda0oZh2aD0MVqNJf0IO9kwIRdyWv4FXaDZUSXMV5YtJpnpn5x
         q89keeoq6wp/TVlDyG/bVy29d6NbCOOXem3XqcIgrkPGeJsYtiO34vxEpTn6wzC96x8b
         noYHwIiNoRqwhVpJ93HrhULl/CzDjMR0KoSjMw0OYvGC087OVLix93/KpRIRN156GKN3
         wWrhmeEnv/EzThhzJPcCLgxuYjOAwskuOXp8OMvP+ryWDUI4rx3vFQ6mgzSMdJJ7QLw4
         Smewp0uyTPk9FHNXN6JhRQfPR7Kuqov04B0FfqRRsH9epsdsfYw9jV60yyXfEijFU1bz
         DVgQ==
X-Gm-Message-State: AB4q+uGwjES8zTrGEZu/ETX8Whu6OmdQtSdrhjZLt/3fdXHxbT+YsknF
	9uM8CznwHonzx6MFA0g6wdzxeq6scJYBoJnMB9nRp9gqx8B3M6nAXAee
X-Gm-Gg: AZFdTZc05MbhhcL5AYvm57kRjfCt9genW88cUXS92p4n5UYe1E/1hEdG+evdWI8PRyE
	k88/dO8I7PBRY1EWz4EqJJEQDF7WiPeW4G5OJf+Cxxb0JeK9MiTXrxOHtIADuxToyi0g18xX7Dc
	q4YjFXMPuSh1k/OrVcAuV+RLvoLnXwtks2LG9+lnmLH4z+0cIhGXztIgOhJwoyRDaODB8NSS1ck
	0E30/DZwli6X8p0cpgSsyodiE0YxfhT7ct3fRbvGJwQFuSgZji1LWE489LBiq61mpEKsLKwI+ut
	UxXDQH3EMEk+VJvJxJin7pUZ2RI26yhd4F6wau3nG3TYRnzwHSdZi00o2Q/srYGvEw8RwfGDTKm
	j4ynQum3GgQCKzZ92CJWAGyfWm/rIMoP+IR1874MlvlsB+G1JMbEaqAAqJYFmlE1OmIPc5np4ve
	h63mMGnTXjSvGm6fjNjc2UA1OyNXb4mIjcrcm+7SOOCB0znZgZpBRaD+X6Q9aFhZCNEQTpr29z+
	h2qacgVfTSSlysJLXmd1yRtLeiWqWxrcGqwjCUg5uG108wTTbk4zV+boB0BIYzm002WpVoCeP7t
	4KWt+QtQdLOG4VOuTt3/9PLnkKB+B0/88dWr0QNjQsJr4Yo4M30Fw1f7yILhA2FYISSIBfXMl9K
	cRicqlW2257LBVQSFB+uqULkiGZ6Az+UHUQCMp9BWihnvY6osMvr7W3+2dTdc/QuYQb807D3/CL
	UWSnNcvrVNpvrYir9dAi4=
X-Received: by 2002:a05:6000:18a6:b0:4f1:5c65:3432 with SMTP id ffacd0b85a97d-4f15c653688mr11326823f8f.33.1798396058193;
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:37 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Date: Sun, 27 Dec 2026 18:26:42 +0000
Message-ID: <20261227182644.3573308-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add ETHSW node to the RZ/T2H (R9A09G077) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
index 4904d03ca1b4..de874de60b05 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
@@ -1027,6 +1027,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g077-ethsw";
+			reg = <0 0x80120000 0 0x10000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 563 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 564 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 565 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 566 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 567 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 568 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 569 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 570 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 571 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 572 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 573 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 574 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 575 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 576 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 577 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 578 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "switch", "dlr", "prp", "hub",
+					  "ptrn0", "ptrn1", "ptrn2", "ptrn3",
+					  "ptrn4", "ptrn5", "ptrn6", "ptrn7",
+					  "ptrn8", "ptrn9", "ptrn10", "ptrn11",
+					  "tp0", "tp1", "tp2", "tp3",
+					  "tdma0", "tdma1", "tdma2", "tdma3";
+			clocks = <&cpg CPG_MOD 401>,
+				 <&cpg CPG_CORE R9A09G077_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G077_ETCLKB>;
+			clock-names = "hclk", "clk", "ts";
+			resets = <&cpg 402>;
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ethernet-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				switch_port0: port@0 {
+					reg = <0>;
+					pcs-handle = <&mii_conv0>;
+					status = "disabled";
+				};
+
+				switch_port1: port@1 {
+					reg = <1>;
+					pcs-handle = <&mii_conv1>;
+					status = "disabled";
+				};
+
+				switch_port2: port@2 {
+					reg = <2>;
+					pcs-handle = <&mii_conv2>;
+					status = "disabled";
+				};
+
+				switch_port3: port@3 {
+					reg = <3>;
+					ethernet = <&gmac0>;
+					label = "cpu";
+					phy-mode = "internal";
+					status = "disabled";
+
+					fixed-link {
+						speed = <1000>;
+						full-duplex;
+					};
+				};
+			};
+		};
+
 		xspi0: spi@801c0000 {
 			compatible = "renesas,r9a09g077-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

