Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063642;
	b=vDnEZjQmDgF4EDv/y4XEnq787aLAtoHI03UMsLKNQwL6mohJdHjjMPlT9WX4x1mVI1ep
	 eOdZiU+h1vOYV459XrwImsHrYrCQUC+TVAS562JhMaWZVlxMaGd3aPzo4eBr+GsG1KSmg
	 u5Onbm4vYe/KfDh25e6P9lNIXPKTbxVj/5I1WUTk2756fg9UFY5Jgrr3J+VlRjna0hjGP
	 F35cYMnLJ/OxbldyFX1Xu457IOYrU/MTr9E8Ak8KmnXOvo7I2eB2vUwkyGs/3/X5Z5Otk
	 A+5TlPw0a5a6Zztrz2EIm6Q1jAvjqiEP0GLnngXDSp0WJrs+P2T5t/c4715Pr2O0+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7XMVcGvf2e+tI2HWfeC43E/cuA053W0IWndyep5x24g=;
	b=qiuwbph5mYYT9MHoKxLgUKlvvOMTvWEabf/Aky1JY7oL0bgf7Vb5BWYEgM0mqPVwbmNT
	 yn7m0HHrAkl3BR1gstk60A9ZgoQSLDNbAKD+4GUuyo/LjoTtwF4MW4ko9eRmsYSEfODl1
	 qYPFCY9XVumdSJIodb2S3+nJeJ3DuFCmoIQ0HMithoC3gU2XutuLQQkDh9syC+F8fgIA3
	 ZYgCK48Bx6siQm2IgLF+6fshGfMUOGVDqB59SL3iI6GxJp1CrXV/lvfMQt4IHTU5UAhkP
	 xt+gPqRANQzObMFOYhTVGKpZen6rVtZI9OljG5skGqKgVkdVKjAhfel+iKIkL+TCxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLXg7hQE;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901DE606A33E
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 22:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901DE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLXg7hQE
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so647837f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 14:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063640; x=1798668440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7XMVcGvf2e+tI2HWfeC43E/cuA053W0IWndyep5x24g=;
        b=PLXg7hQEe00UYYDrG9SsPjApSOnJCvQamhXU8/WcxzCGf2JVb7q0uoEm/M58jmMewH
         fTes91B1P0LipzMYbrOGs+PI8XTuNrhWgBX2tW3zVGG0Dw2Eiqjn6CD8Kcv2TTGJe1UI
         S4PBrthDpYcTLO33ymQmGANlyUfEGZAV3YrPz23sRfxoFwrnqDHeO1dDmaspq17eTqCF
         yNocTTfqsVpBqenL47ZSbLB3xtjOnxnPA6vPiwXJdgd+mk5rFxqR3fHcR09HszmwSB+d
         fWTpNqphsKJ+YXhM0pNDULgNtBy+QdTxEsKIp7meqvdlSw0yW1nRCmUVZf5oABgnVttn
         kerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063640; x=1798668440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7XMVcGvf2e+tI2HWfeC43E/cuA053W0IWndyep5x24g=;
        b=SxdEEt6O94V+GoDfh4r88lz1TIM5FzrPacdzXeNg1/fPBiUEjwEtI7Hc0SC9/ndRne
         Mw648MyRlg5docN1Mr7SA72BUZjx4yqdtYhxzMJZ+2vl2FiK1Ut9Q9ERtMgeO6/j6QjT
         jbZTCFcOG0YDWD/3PhRSpY+sVBtqr2w1UoSnlMqW5VMeZlSrwBY7kL5BXUe6aPb++pjx
         YmWzzoTErOkqNvPIltlAgbh7kFlc1cjrEZh4mqKVxSf7w2qNMSNXgAiFf//VqCX6FoTK
         jixX9M6lR2q0dRt4vSVNTgIaGJzfoIRa34zENIvC4rgcmnplc+hw3WqN/gpy2MQgfu/l
         ciXA==
X-Gm-Message-State: AB4q+uHyMtXOBDantMuM6vMLBuy0Q0amm4zxZ9zvVHvOMYDZqSuY5chB
	H2nlb/VAwBJXC5K55M4AImKgYtIeRtOk8zbmdQJ7ywFnC7rhs2Wws/J/
X-Gm-Gg: AZFdTZdjhy2iatNknQkCY8iSTK5OrYbvJzC548WCsN9q138OV83SDx7jpKANam5irhf
	hUrUO+63C6qAIWPhWAJOtNDqUFRGiqrWuETk3MJOQ7pmyzZirNveSLZ4AIIlcfEY4smmP5q1NkD
	rNQcCMeDUCX7ph/9bcoWD45I5olBUJRDdNBtq4tcMkOo/aR3o6VKisJay4h59Qa+OD74cT6uWQ1
	HhijVzmy7FvK+b08xvyOZlOKulVyaWZXqPZBPAHuxA/tKFkk4kq5pJF5orSrzleZNj//IHYIp12
	d7VeC53jZ8HHfVASaafi6nkhJj0Mb80lcWNdla2I8eA7z/Q2HPl0VOCWt4x0WR/roC9iKYSw32m
	VVuE/NHbDmH4WR4OxcnmOiZ5w5VRnePHNbmP4Y5O+kF+ZBlHS8EVN8WYYNpoq/KUpptADDh9Hvm
	DHOjHpgW71yV+3/Rmk0iKcmek51yOyknfNGWVl0dC7tk9zaXzl+kfW8+eJdR+zcREdDnBNuba3D
	2FtOqrbqhbB2fCu3wtmIdX8tFhl7rwY5jhNeuKGzJ5uEovhap4AOutChvXk7J222nAg7gMORt6W
	xqhKgPUGkYeYWLDT7c92fa1KtfQcxiuSdO8AtC6vwM4MtLVL0hVBr60hoIXuaPTjWat9TkKWQ0b
	ZZzefGGzhJ7uyCKftTCfmVyDS1X6XwjMkIK+h4nKgee4dhMQwxKiPbrlOtMyt6kre6nML2/+ZVP
	qT/URGJZGkWNubM2YA+JBe1ng7sFBNLa7/OjOEn+CMSMNjeUkLH54=
X-Received: by 2002:a05:6000:2381:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4f00dbfc84fmr12114029f8f.14.1798063639798;
        Wed, 23 Dec 2026 14:07:19 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:19 -0800 (PST)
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
Subject: [PATCH 3/7] arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
Date: Wed, 23 Dec 2026 22:07:05 +0000
Message-ID: <20261223220709.169970-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Configure GMAC0, GMAC1 and GMAC2 for ETH0, ETH1 and ETH2, and
register mode 7 DTBs using neutral ETHSS base trees. PHY0 and PHY1
share GMAC0's MDIO bus; PHY2 uses GMAC2's MDIO bus.

Default ETHSS_MODE6 to 1 in the board DTS files. Set it to 0 in
the base wrappers to omit the mode 6 DTSI and the board-specific
PHY overrides, leaving the Ethernet setup to the overlay.

Keep the EVKs' common ETH0 and ETH1 MII pin groups in the shared
DTSI, with a separate GMAC0 MDIO group for its mux function.

Document the board-specific mode 7 DIP switch and jumper settings in
the overlays instead of next to the pin and PHY nodes.

Share the direct GMAC2 and MDIO2 setup between the EVKs, using
board-specific PHY2 interrupt and reset definitions.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/Makefile          |   8 ++
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 +++++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 ++
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    |   8 ++
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++++++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 ++
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    |   8 ++
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 101 ++++++++++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 +++++++++++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 ++
 11 files changed, 339 insertions(+)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 12efd427aa96..3efbeb109924 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -305,11 +305,19 @@ dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk.dtb
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-cn15-lcdc.dtbo
 r9a09g077m44-rzt2h-evk-cn15-lcdc-dtbs := r9a09g077m44-rzt2h-evk.dtb r9a09g077m44-evk-cn15-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-cn15-lcdc.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode7.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode7-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode7.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode7.dtb
 
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk.dtb
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-cn20-lcdc.dtbo
 r9a09g087m44-rzn2h-evk-cn20-lcdc-dtbs := r9a09g087m44-rzn2h-evk.dtb r9a09g087m44-evk-cn20-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-cn20-lcdc.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode7.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode7-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode7.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode7.dtb
 
 dtb-$(CONFIG_ARCH_RCAR_GEN3) += draak-ebisu-panel-aa104xd12.dtbo
 dtb-$(CONFIG_ARCH_RCAR_GEN3) += salvator-panel-aa104xd12.dtbo
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
new file mode 100644
index 000000000000..94c1ca00c80f
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/T2H EVK ETHSS mode 7: GMAC0, GMAC1 and GMAC2 use ETH0, ETH1
+ * and ETH2 respectively. ETH3 is unavailable.
+ * Apply to r9a09g077m44-rzt2h-evk-ethss-base.dtb.
+ *
+ * Setting                       | DIP switches           | Jumpers
+ * ------------------------------|------------------------|----------
+ * ETH0 MII I/O (3.3 V)          | -                      | CN37: 2-3
+ * ETH1 MII I/O (3.3 V)          | -                      | CN38: 2-3
+ * ETH1 CRS (P27_0)              | SW4[1,2]: ON/OFF       | -
+ * ETH1 COL (P27_1)              | SW4[3,4]: ON/OFF       | -
+ * PHY0/1 reset (P11_0)          | SW6[4,5]: OFF/ON       | -
+ * ETH2 RGMII data pins          | SW2[7]: ON             | -
+ * ETH2 RGMII I/O (1.8 V)        | -                      | CN39: 1-2
+ * ETH2 GMAC2 MDIO (P30_5/P30_6) | SW2[6]: OFF            | CN9: 2-3
+ * PHY2 reset (P17_5)            | SW6[1,2,3]: OFF/ON/OFF | -
+ *
+ * Keep the factory PHY interface straps: R191/R155 fitted, R23 not fitted.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#include "rzt2h-n2h-evk-ethss-mode7.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
new file mode 100644
index 000000000000..0417a22f496b
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/T2H EVK without an ETHSS mode configuration, for use as a base
+ * for ETHSS mode overlays.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#define ETHSS_MODE6		0
+
+#include "r9a09g077m44-rzt2h-evk.dts"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
index 403a799410b1..98ec1bc211dd 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
@@ -63,7 +63,13 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(27, 2, 0x0)	/* IRQ3 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(31, 1, 0x0)	/* IRQ13 */
 
+#ifndef ETHSS_MODE6
+#define ETHSS_MODE6		1
+#endif
+
+#if ETHSS_MODE6
 #include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+#endif
 
 #include "rzt2h-n2h-evk-common.dtsi"
 
@@ -232,6 +238,7 @@ &i2c1 {
 	status = "okay";
 };
 
+#if ETHSS_MODE6
 &mdio1_phy {
 	interrupts-extended = <&icu RZT2H_IRQ3 IRQ_TYPE_EDGE_FALLING>;
 	reset-gpios = <&pinctrl RZT2H_GPIO(32, 3) GPIO_ACTIVE_LOW>;
@@ -246,6 +253,7 @@ &mdio2_phy {
 	 */
 	reset-gpios = <&pinctrl RZT2H_GPIO(17, 5) GPIO_ACTIVE_LOW>;
 };
+#endif
 
 &pinctrl {
 	/*
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
new file mode 100644
index 000000000000..6926ad9ea96d
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * DT overlay for the RZ/N2H EVK with ETHSS in mode 7: GMAC0, GMAC1 and
+ * GMAC2 drive ETH0, ETH1 and ETH2 respectively (ETH3 is unavailable).
+ * Apply this overlay to r9a09g087m44-rzn2h-evk-ethss-base.dtb.
+ *
+ * Setting                       | DIP switches           | Jumpers
+ * ------------------------------|------------------------|----------
+ * ETH0 MII I/O (3.3 V)          | -                      | JP6: 2-3
+ * ETH1 MII I/O (3.3 V)          | -                      | JP7: 2-3
+ * ETH1 TXER (P26_6)             | DSW21[1,2,3]:          | -
+ *                               | ON/OFF/ON              |
+ * ETH1 RXER (P26_7)             | DSW13[1,2]: ON/OFF     | -
+ * ETH1 CRS (P27_0)              | DSW13[3,4]: ON/OFF     | -
+ * ETH1 COL (P27_1)              | DSW13[5,6]: ON/OFF     | -
+ * PHY0/1 reset (P11_0)          | DSW12[3,4]: OFF/ON     | -
+ * ETH2 RGMII data pins          | DSW5[7]: ON            | -
+ * ETH2 RGMII I/O (1.8 V)        | -                      | JP8: 1-2
+ * ETH2 GMAC2 MDIO (P30_5/P30_6) | DSW5[6]: OFF           | JP35: 2-3
+ * PHY2 IRQ14 (P13_7)            | DSW13[7,8]: OFF/ON     | -
+ * PHY2 reset (P03_1)            | DSW8[1,2]: ON/OFF      | -
+ *                               | DSW12[7,8]: OFF/ON     |
+ *
+ * Keep the factory PHY interface straps: R281/R304 fitted, R326 not fitted.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#include "rzt2h-n2h-evk-ethss-mode7.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
new file mode 100644
index 000000000000..85ec5d52cffd
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/N2H EVK without any ETHSS mode configuration. It is
+ * meant to be used as base for the ETHSS mode overlays.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#define ETHSS_MODE6		0
+
+#include "r9a09g087m44-rzn2h-evk.dts"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
index b5c208f13b8d..48ef6033db24 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
@@ -78,7 +78,13 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(17, 3, 0x0)	/* IRQ15 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(13, 7, 0x0)	/* IRQ14 */
 
+#ifndef ETHSS_MODE6
+#define ETHSS_MODE6		1
+#endif
+
+#if ETHSS_MODE6
 #include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+#endif
 
 #include "rzt2h-n2h-evk-common.dtsi"
 
@@ -314,6 +320,7 @@ &i2c1 {
 	status = "okay";
 };
 
+#if ETHSS_MODE6
 &mdio1_phy {
 	interrupts-extended = <&icu RZN2H_IRQ15 IRQ_TYPE_EDGE_FALLING>;
 	/*
@@ -334,6 +341,7 @@ &mdio2_phy {
 	 */
 	reset-gpios = <&pinctrl RZT2H_GPIO(3, 1) GPIO_ACTIVE_LOW>;
 };
+#endif
 
 &pinctrl {
 	/*
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
index 5ecb5ee91dc6..83b81e77176a 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
@@ -188,6 +188,107 @@ &ohci {
 };
 
 &pinctrl {
+	gmac0_pins: gmac0-group {
+		irq-pins {
+			pinmux = <RZT2H_PORT_PINMUX(22, 0, 0x0)>; /* IRQ11 */
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(21, 7, 0x2)>; /* ETH0_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(20, 6, 0xf)>, /* ETH0_RXCLK */
+				 <RZT2H_PORT_PINMUX(20, 7, 0xf)>, /* ETH0_RXD0 */
+				 <RZT2H_PORT_PINMUX(21, 0, 0xf)>, /* ETH0_RXD1 */
+				 <RZT2H_PORT_PINMUX(21, 1, 0xf)>, /* ETH0_RXD2 */
+				 <RZT2H_PORT_PINMUX(21, 2, 0xf)>, /* ETH0_RXD3 */
+				 <RZT2H_PORT_PINMUX(21, 3, 0xf)>, /* ETH0_RXDV */
+				 <RZT2H_PORT_PINMUX(22, 2, 0xf)>, /* ETH0_RXER */
+				 <RZT2H_PORT_PINMUX(22, 3, 0xf)>, /* ETH0_CRS */
+				 <RZT2H_PORT_PINMUX(22, 4, 0xf)>; /* ETH0_COL */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(20, 0, 0xf)>; /* ETH0_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-er-pins {
+			pinmux = <RZT2H_PORT_PINMUX(20, 1, 0xf)>, /* ETH0_TXD0 */
+				 <RZT2H_PORT_PINMUX(20, 2, 0xf)>, /* ETH0_TXD1 */
+				 <RZT2H_PORT_PINMUX(20, 3, 0xf)>, /* ETH0_TXD2 */
+				 <RZT2H_PORT_PINMUX(20, 4, 0xf)>, /* ETH0_TXD3 */
+				 <RZT2H_PORT_PINMUX(20, 5, 0xf)>, /* ETH0_TXEN */
+				 <RZT2H_PORT_PINMUX(22, 1, 0xf)>; /* ETH0_TXER */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+	};
+
+	/* GMAC0 uses function 0x10; ETHSW uses function 0x11 on these pads. */
+	gmac0_mdio_pins: gmac0-mdio-pins {
+		pinmux = <RZT2H_PORT_PINMUX(21, 4, 0x10)>, /* GMAC0_MDC */
+			 <RZT2H_PORT_PINMUX(21, 5, 0x10)>; /* GMAC0_MDIO */
+		drive-strength-microamp = <5000>;
+		slew-rate = <0>;
+		input-schmitt-disable;
+	};
+
+	gmac1_eth1_pins: gmac1-eth1-group {
+		irq-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 5, 0x0)>; /* IRQ12 */
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 4, 0x2)>; /* ETH1_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(25, 3, 0xf)>, /* ETH1_RXCLK */
+				 <RZT2H_PORT_PINMUX(25, 4, 0xf)>, /* ETH1_RXD0 */
+				 <RZT2H_PORT_PINMUX(25, 5, 0xf)>, /* ETH1_RXD1 */
+				 <RZT2H_PORT_PINMUX(25, 6, 0xf)>, /* ETH1_RXD2 */
+				 <RZT2H_PORT_PINMUX(25, 7, 0xf)>, /* ETH1_RXD3 */
+				 <RZT2H_PORT_PINMUX(26, 0, 0xf)>, /* ETH1_RXDV */
+				 <RZT2H_PORT_PINMUX(26, 7, 0xf)>, /* ETH1_RXER */
+				 <RZT2H_PORT_PINMUX(27, 0, 0xf)>, /* ETH1_CRS */
+				 <RZT2H_PORT_PINMUX(27, 1, 0xf)>; /* ETH1_COL */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(24, 5, 0xf)>; /* ETH1_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-er-pins {
+			pinmux = <RZT2H_PORT_PINMUX(24, 6, 0xf)>, /* ETH1_TXD0 */
+				 <RZT2H_PORT_PINMUX(24, 7, 0xf)>, /* ETH1_TXD1 */
+				 <RZT2H_PORT_PINMUX(25, 0, 0xf)>, /* ETH1_TXD2 */
+				 <RZT2H_PORT_PINMUX(25, 1, 0xf)>, /* ETH1_TXD3 */
+				 <RZT2H_PORT_PINMUX(25, 2, 0xf)>, /* ETH1_TXEN */
+				 <RZT2H_PORT_PINMUX(26, 6, 0xf)>; /* ETH1_TXER */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+	};
+
 	/*
 	 * GMAC1 Pin Configuration:
 	 * ------------------------
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
new file mode 100644
index 000000000000..f34c5760b426
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * RZ/T2H and RZ/N2H EVK direct GMAC2 connection to ETH2.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+&gmac2 {
+	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth2_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv2>;
+	status = "okay";
+};
+
+&mdio2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	eth2_phy: ethernet-phy@2 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <2>;
+		interrupts-extended = <&icu ETHSS_PHY2_IRQ IRQ_TYPE_EDGE_FALLING>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-gpios = <&pinctrl ETHSS_PHY2_RESET GPIO_ACTIVE_LOW>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
new file mode 100644
index 000000000000..1a6197baec06
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/T2H and RZ/N2H EVK ETHSS mode 7 configuration.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
+
+#include "rzt2h-n2h-evk-ethss-phy2.dtsi"
+
+&{/aliases} {
+	ethernet0 = "/soc/ethernet@80100000";
+	ethernet1 = "/soc/ethernet@92000000";
+	ethernet2 = "/soc/ethernet@92010000";
+};
+
+&ethss {
+	status = "okay";
+};
+
+&gmac0 {
+	pinctrl-0 = <&gmac0_pins &gmac0_mdio_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth0_phy>;
+	phy-mode = "mii";
+	pcs-handle = <&mii_conv0>;
+	status = "okay";
+};
+
+&gmac1 {
+	pinctrl-0 = <&gmac1_eth1_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth1_phy>;
+	phy-mode = "mii";
+	pcs-handle = <&mii_conv1>;
+	status = "okay";
+};
+
+&mdio0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	reset-gpios = <&pinctrl RZT2H_GPIO(11, 0) GPIO_ACTIVE_LOW>;
+	reset-delay-us = <2000>;
+	reset-post-delay-us = <15000>;
+
+	eth0_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+		interrupts-extended = <&icu 27 IRQ_TYPE_EDGE_FALLING>; /* IRQ11 */
+		vsc8531,led-0-mode = <VSC8531_LINK_100_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+	};
+
+	eth1_phy: ethernet-phy@1 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <1>;
+		interrupts-extended = <&icu 28 IRQ_TYPE_EDGE_FALLING>; /* IRQ12 */
+		vsc8531,led-0-mode = <VSC8531_LINK_100_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+	};
+};
+
+/* PHY1 is on GMAC0's MDIO bus, not GMAC1's MDIO bus. */
+&mdio1 {
+	status = "disabled";
+};
+
+#include "rzt2h-n2h-evk-ethss-gmac2.dtsi"
+
+&mii_conv0 {
+	renesas,miic-input = <ETHSS_GMAC0_PORT>;
+	status = "okay";
+};
+
+&mii_conv1 {
+	renesas,miic-input = <ETHSS_GMAC1_PORT>;
+	status = "okay";
+};
+
+&mii_conv2 {
+	renesas,miic-input = <ETHSS_GMAC2_PORT>;
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
new file mode 100644
index 000000000000..b74c2949c7f8
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#if defined(ETHSS_EVK_RZT2H)
+#define ETHSS_PHY2_IRQ		29
+#define ETHSS_PHY2_RESET	RZT2H_GPIO(17, 5)
+#elif defined(ETHSS_EVK_RZN2H)
+#define ETHSS_PHY2_IRQ		30
+#define ETHSS_PHY2_RESET	RZT2H_GPIO(3, 1)
+#else
+#error "Select an ETHSS EVK"
+#endif
-- 
2.56.1

