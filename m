Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063643;
	b=CO+cu6gdZcdNoUS1gWDcd0wDwUDS6dCKFywWSZp7Y7M+qMPVDH3nUZXbj5m0V1Stigqg
	 6F2tikmh/5O2EQtPPLrRltCL6KECj+JY8CpSwFKtizDTpsta+OqUkoDpcS4XLsXTA62dz
	 Sai2fsDPSGBQU9EZ/VzCUEQU2GYAx4bkSDW7q1rnU/Z4TVJptOMvG5GxjNSFacWIjMVFU
	 bxytYhS4TC4+JcoZX10u9BXrDJj5x/+4z+E0ZXhGJ8Rz4O+FU9M6SpH8epXAAQThr+69O
	 5D9h6IDhuWp1bFNJ7W2EqwWhGCyAyhg+1p5lF1DMkWrunPn+Ps6GyRGp3JyeyezqdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
	b=rOaCbMcnjpAtn/CyYWwcouIpBk5nccPLRXW+JzJIPJHETtR6m03KMeHJuZFoneoOOh5I
	 BQVE+4Mbfv/CJzn7Hst5vsBwHyPYTJOxW6A+KH+EkL6a3U0b1CP829zy2c/BMBMERJXwq
	 e7WfgminQmuWswI7S/iJ1RihrDvbrlLqAaDsiN+tDwyaDFg5jWAyKgbHeTIaXGgcD0t7e
	 /iHAAdpwsj2WwHr+6NQp1ASO9eV5NbjfVaRxko10cFX8yAO7UBjXoLIqfEQhZBiyEDYIj
	 PKIhkyVLF9ek2zPIfVwQTkpaFZDMqODj6ZPjw6OaYObmRxfNlGpocoS8hFj5izlT5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZf53uPq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63A7606A69B
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 22:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63A7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZf53uPq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so21326775e9.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 14:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063641; x=1798668441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
        b=EZf53uPqUG7Qtjy7qvWbQMhryIsQFLxxHyd5LqG1goQ2D2b+90onMqmuHViHI1xgmB
         FrMuMZcN/2F2QusI9qROZqli4fU1R4pXEnlYEsvD2EcBRimlbBH9VxG3n2+Kn5R6Oo+h
         BOqbQaXr8CM2VCv6NOFEUkVCY9gOos4xKxhcfrj5vPcEuVKrxx34co84iFsJWw2yfC/B
         9IoT56+5NRYDnJC8mw53TRSFqI2MgNPiUv08IusMgy9M9mhL5bHVCmenZSfK5RZVsfDo
         sPmASnPsGBGDRUzaOtC+tlZ/g3NvU37Ds+G2LCx1mxvtjj3phF9nl8PSKy9zmMbAOypS
         VenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063641; x=1798668441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
        b=jVq3w2LASorsDbNWi8ixS/N8jOxQL/R1jla8m0gcSb0OXLHO5MEFX61bK1Mn/CCtT6
         tEGVrnLniMxC5k8+48mnAxaUqLn14m3uStc4XTkXGxN20PLnzD79T/j5VfI9bBn7E+g5
         V8J6JFU6IYq90j/I7y8UHn04xAUPPsZ1dyC3zdOFsJD4gIm6rX4c6KUfxCJEYnDkCckE
         gSbwPxHqBXzKKcAanIdgKqIGhYEv6cTUUiBHbwC8jGosQIf1gAGfIS8B/0cUjhvCqAK3
         vAIe/0p8y6MyDnjTH7dOaKt2BvC48HKUHAXdSwu9WsfuI5/CT+szMgEYlPugFX+9XgV4
         7oag==
X-Gm-Message-State: AB4q+uFIOWRLcuHVoZ9e+JNFLid41Np1VRd00eDs9HY1G0zSUbu9CJ9H
	IKGCNJcApan3cB6rE5A4mmvNhPDVCa8QyPuXF6R4zWDwJFrNIGrWOz1oVwIbKKD/
X-Gm-Gg: AZFdTZcBRt+dUBRXVF80Sr9TKM9Q8hsL3/p7iOgf/1COZ34HG+yj4zj1VCRfoMO1NCY
	/3kssdepK0pspYzCugfNqdAxkPKaDxUN65PtOvMKJBYI9CgmujEfRLpmMjiW76/7YWLPx0Km+9H
	R0dJC9OhHZSvMK+JjePZc/XY5YfKt7jCrozrAsDvnCoDADKnfrXsFH+A0Rf5SSfIjbKrAobSgd2
	1J2qa41M+JSy9pZdFhT/61j5DEtwoSL68qL+cSj7tp10PsaLOWYUuAQ0WGL/cs+bhAGnbRGXnSw
	yadnkL0wu46p9jXzRqYCD5/Cya3Lc+718uqEU+YxYQeC4KHWKZCJTrtpdq57GE9syyQUU0YgL4P
	TnivOatyufWkOs9hzU4trlpsdfNrjWzTA05R9lwoH+uBwrwvR/TdeRQKkP0joPUVfh8e1gNgfk5
	3TxEWShD5OPtJDVhzu9tYduqcF08S/jbKoVwqk/8ds5akNoR0Oku8qoaGaC/P82L1Up5fej3MRA
	vc0Vx/NJ/9dK8mfcornD+Pns3mmViWhKkZ0zzVKhBSdnn/nDjJNE4sAkoYsHPTG8FF6SrhJk5wI
	rM7c3osQjGnZ67W8gjxcSNTpurGcd0f/+paqnk3VbezyJH0d8WtcXC5Ic68aMHfmDinqXe+ErfO
	cTsmbiGhyg9vc/t4JhWU8yU+zp4CnKNSmr1jFuvCraUS+wm5PSDHGVSxPDHbKy0ey/LyIKFwVMF
	m0oIZbhmsHHJ/dFf6utsAnqAZQfttVGGU=
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr124529645e9.1.1798063641126;
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:20 -0800 (PST)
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
Subject: [PATCH 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Date: Wed, 23 Dec 2026 22:07:07 +0000
Message-ID: <20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

