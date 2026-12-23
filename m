Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063641;
	b=aVCGzHVm/CKOlknSVs9ElPP/dXOSp7LFLRi+qB72faILIpMo6Sxxt1cyj2K4k69QAq5t
	 wkFIdEYdmIW6Bg6Uuy2m1PMI15aUjHcm+JUOAIWroq/Wu2Xgslhv/0ZZwx1yuUmInTDvG
	 bXAHKSrJFPmblNgSj6i+udEAPjMGQrsKYlcO7qFXbBBsAERv/c20D5ON9pFAbNQsc4NHn
	 aUNwyDCR1vPRbUqVRq0hgBrM8iNNbJg160synZSOELKSQXES37+MfNvYbvIkhXZ+byUDM
	 UvJpuIBj8on8yI3fOe8uBKFgdQ+r0S1TKG5BfTDjbwdEaBrGN5zZgaPC2bwifkEA3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ohya+o5+rcxmXLYNRvZ3zSY0hWC1eqEEn3PXfCkqVbM=;
	b=qH8cL7ixsrQjsEXYJ1eAW+5crdLTiYWQ+HM7BFvRfrd4n01auQpQJZWMD+0Fu6SY96sl
	 8m0Ix2CkoCZZyXCQDJ1JSi/cxjSxITbtYn2mfRcOyQ7tZQkj+nxofuTEatVVdgwdgXYOr
	 +6c7wD3wGIgA1Q5HKgQg+5bfX/vaFtkWDD9fookShoMXI9/T/c2DuVyGWsKErBrmLcdR5
	 GsJ0iWsq6rw7V+er3YXW95H5Sue4e6MThoMrXL8zD5XNCNEsPrUhZkdJKKkOzKSlmmYUv
	 fHK3/EVM4ACqx92yI8G+WD+NwMrkF1/Xx/2QC5xIo+EpeWr+QDR0m+qz+evyKWruMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tajgsDY1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A37606A33E
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 22:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A37606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tajgsDY1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1868250f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 14:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063639; x=1798668439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ohya+o5+rcxmXLYNRvZ3zSY0hWC1eqEEn3PXfCkqVbM=;
        b=tajgsDY1xedgG7SAGR4JkqKXZiALHFzYle74YeRu/QYnty3Vl1TcJCiyY0ll/gbfnD
         ZVWpJxviiTa5GOSoBl72hPvolzj45FfNK6fdg6TNkWePT5bGrlH6MoV2K6JrAXoG8md5
         3l5KRkR0OcrMsFZ5gEefBgglKGPSPrKgwQvhQxEyd4UIrU+vtz1p+Bbyh+ji2/PV1MlP
         AjVsAiZ/+Fy2tpO3yp7MmD1E0ASLXSO3viHlQp0GOTgUYOvIC7oMdX7kDYVkJoxYhiFF
         HI081yYBOJdTrMLBjyIuKQEwPTdzrNtJBgTURSbvRUBfAgdGAfPVR5B0AXW+AFRqZkJs
         5gxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063639; x=1798668439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ohya+o5+rcxmXLYNRvZ3zSY0hWC1eqEEn3PXfCkqVbM=;
        b=TiG5R3pb857j8dEitqd7F7zV56lYveahCm3t+TzKB7oVQmiK5oNnGjZ3xP4F9FSxQn
         nvCsZoLB1K+0YtuStq8PfcMq9jMAbw/h1qjL8Dtm4eH4gBvdr8Kb2LOq3Ci66s45wWKP
         hH5eeAg0/2862eGEONEqfVNTbJCD/LGDK1IKEyy3V3QmgQAnuFqNI75WKCmhH/5dRHCq
         rVe0UT4Q+jlWE01kO+MJtBD0nbazIQTVIi/GxcAb8jwVDTF24p1+4UWshxRnECZKP49U
         jqom9NnvmYqqcX1FIb4ew1rKouR7nMytrHsfxH3rLEZQZCHmULCZqOPJQBNHl5s9ndVa
         FZgQ==
X-Gm-Message-State: AB4q+uGgI0zIrdNc/LCM9zQeQMNqGHupwYbjS6KeduhlynnNgD6dO69a
	x+gI6kQQkr1F1pK1g6KjbLEW4RuXSEut6IR1/aogZs14QUpqXTGWVmX/
X-Gm-Gg: AZFdTZdYiMHoiE1kWFd+xIxKsT41ZmyQob+3gkCP+RKfXKfr6zfrKEijWvqd5155wmA
	F33VyDKBRw60R0gnfF67p/e9MWkcg+dJ9IvpGsRjypvdm80Ga/7KHQSm2Db5ySifnqhe4cxERDx
	zJFVilDCAWmBI0YO3usdRvxTchAtrPd13G+R8qpdzIN1LPPLBipbPQXrk3OnQktCtgo3CE+SGz0
	NR7867No171uolSfCjJ2bOR8LZgGDjF9c0ilDB6yBggi15P1pBqpCW9//xadYSGOBNNmAI+db7D
	Euan7YjCkM4tdJw453FQH1TLdNRPKdDlKD52/7rvR+pZeKj8reEvgGn2I77c7LnTT+1Y8vrVeTx
	T0hC5g/9WNOs6Boc0dijahMKIOdFyxtIs71+mtbWI8P6oNEMUjvt8iWeTRgKwr6eRCf+EDgTu2u
	s26hYJ7bFpo/dvCd4kvwFHk5Pi877QSmjZyBXDrVezTSmhrCtADtXKqxYWWfFYpSrFHIHwJvmnB
	bE4ZJSW/yQ3QaMWAvuEc+xCLQWG1oToiC8po8CHrAt76jqtZ7oG+M2mwe4pw0C8r9BybyGgTwBf
	LNGizSJFOTTk+6ZpwHm/U3cTfYN/5FgMDweOkIq7Nu3HjuoN1r+7uK3m/7V8onHkZSt7OjzR4FJ
	gWLQ5LN6TLOj1JYj6b/ogqPB3rrCnQHq7P0R+5vSDmY2JLmIZAwYu+RmnRw6lz0hUZwwNg0yYoD
	hY9EfLecI44OjEI9fVj9H8krO9ChIXl6o=
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr12061825f8f.24.1798063639150;
        Wed, 23 Dec 2026 14:07:19 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:18 -0800 (PST)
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
Subject: [PATCH 2/7] arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
Date: Wed, 23 Dec 2026 22:07:04 +0000
Message-ID: <20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The RZ/T2H and RZ/N2H EVKs use ETHSS mode 6 by default. Supporting
other modes through overlays requires a base device tree without the
mode 6 Ethernet configuration.

Move the shared mode 6 settings into a separate DTSI and include it
unconditionally from both board DTS files. Leave the board-specific
PHY settings and default configuration unchanged.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    |  2 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    |  2 +
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 70 ---------------
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    | 85 +++++++++++++++++++
 4 files changed, 89 insertions(+), 70 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
index 84b9d535d6fb..403a799410b1 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
@@ -63,6 +63,8 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(27, 2, 0x0)	/* IRQ3 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(31, 1, 0x0)	/* IRQ13 */
 
+#include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
index 6d6cf3457d6b..b5c208f13b8d 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
@@ -78,6 +78,8 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(17, 3, 0x0)	/* IRQ15 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(13, 7, 0x0)	/* IRQ14 */
 
+#include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 /*
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
index ff5e43ac9348..5ecb5ee91dc6 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
@@ -8,14 +8,10 @@
 #include <dt-bindings/clock/renesas,r9a09g077-cpg-mssr.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
-#include <dt-bindings/net/mscc-phy-vsc8531.h>
-#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
 #include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
 
 / {
 	aliases {
-		ethernet3 = &gmac1;
-		ethernet2 = &gmac2;
 		i2c0 = &i2c0;
 		i2c1 = &i2c1;
 		mmc0 = &sdhi0;
@@ -169,34 +165,10 @@ &ehci {
 	status = "okay";
 };
 
-&ethss {
-	status = "okay";
-
-	renesas,miic-switch-portin = <ETHSS_GMAC0_PORT>;
-};
-
 &extal_clk {
 	clock-frequency = <25000000>;
 };
 
-&gmac1 {
-	pinctrl-0 = <&gmac1_pins>;
-	pinctrl-names = "default";
-	phy-handle = <&mdio1_phy>;
-	phy-mode = "rgmii-id";
-	pcs-handle = <&mii_conv3>;
-	status = "okay";
-};
-
-&gmac2 {
-	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
-	pinctrl-names = "default";
-	phy-handle = <&mdio2_phy>;
-	phy-mode = "rgmii-id";
-	pcs-handle = <&mii_conv2>;
-	status = "okay";
-};
-
 &hsusb {
 	dr_mode = "otg";
 	status = "okay";
@@ -210,48 +182,6 @@ eeprom: eeprom@50 {
 	};
 };
 
-&mdio1 {
-	mdio1_phy: ethernet-phy@3 {
-		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
-		reg = <3>;
-		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
-		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
-		reset-assert-us = <2000>;
-		reset-deassert-us = <15000>;
-	};
-};
-
-&mdio2 {
-	mdio2_phy: ethernet-phy@2 {
-		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
-		reg = <2>;
-		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
-		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
-		reset-assert-us = <2000>;
-		reset-deassert-us = <15000>;
-	};
-};
-
-&mii_conv0 {
-	renesas,miic-input = <ETHSS_ETHSW_PORT0>;
-	status = "okay";
-};
-
-&mii_conv1 {
-	renesas,miic-input = <ETHSS_ETHSW_PORT1>;
-	status = "okay";
-};
-
-&mii_conv2 {
-	renesas,miic-input = <ETHSS_GMAC2_PORT>;
-	status = "okay";
-};
-
-&mii_conv3 {
-	renesas,miic-input = <ETHSS_GMAC1_PORT>;
-	status = "okay";
-};
-
 &ohci {
 	dr_mode = "otg";
 	status = "okay";
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
new file mode 100644
index 000000000000..3a66b7d95de2
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Ethernet configuration of the RZ/T2H and RZ/N2H EVK boards with ETHSS in
+ * mode 6 (default): GMAC0 is the CPU port of the Ethernet switch, which
+ * controls ETH0 and ETH1, GMAC2 controls ETH2 and GMAC1 controls ETH3.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
+
+/ {
+	aliases {
+		ethernet3 = &gmac1;
+		ethernet2 = &gmac2;
+	};
+};
+
+&ethss {
+	status = "okay";
+
+	renesas,miic-switch-portin = <ETHSS_GMAC0_PORT>;
+};
+
+&gmac1 {
+	pinctrl-0 = <&gmac1_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv3>;
+	status = "okay";
+};
+
+&gmac2 {
+	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&mdio2_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv2>;
+	status = "okay";
+};
+
+&mdio1 {
+	mdio1_phy: ethernet-phy@3 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <3>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
+
+&mdio2 {
+	mdio2_phy: ethernet-phy@2 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <2>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
+
+&mii_conv0 {
+	renesas,miic-input = <ETHSS_ETHSW_PORT0>;
+	status = "okay";
+};
+
+&mii_conv1 {
+	renesas,miic-input = <ETHSS_ETHSW_PORT1>;
+	status = "okay";
+};
+
+&mii_conv2 {
+	renesas,miic-input = <ETHSS_GMAC2_PORT>;
+	status = "okay";
+};
+
+&mii_conv3 {
+	renesas,miic-input = <ETHSS_GMAC1_PORT>;
+	status = "okay";
+};
-- 
2.56.1

