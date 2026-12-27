Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396062;
	b=4Jo78lIDephSupaiviXod++WrvZMDlF9KmEcwHp+D+blUv80374PSLJcm/49VMNhqwiU
	 UQgoupgJateQ857LLjS8yIjsJE0JjKxeFc2egLRXuD9MrOO1tYqnlgpzDH4gfyAvh/Dyn
	 Zj3Mpc7m1fwcYsi1BMNBDHyFrh9Tsxoje5qq+vhQxqfq6NacLO+o06D8pscWlh0JPr9Bb
	 oaGg2z8PwOTZtwdSwFKAO/FbtK8ECUV0bvp6Fa6w2Squg9qq+YrPUg5BJDlfFKzjnKMRJ
	 q/2ELRFqgZ4YMCOd35xgCrTUmwBGHqiWRNRHlunXnLMQ46T9R1z2Rk5JREDTXnI1KnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lANeFQMj1m0R8LDpUxaXBiN5TnvDBe7k/H/8cHjywPA=;
	b=KmQHJBzL0Xwvhm8LAQIw0HzQPjA4nRTQTtbe6PaQryABVPJ2Wm0QRS2zITfyKXEGcixB
	 J10BHCuScx79C6Y5+46iJRNhO0kqri6H868V/Iua4kUFcMtZUOx1xreIZvW/2NAwRDoIm
	 WyFm4dpqUuam8ZGZa2eWmtf5p+ks4WQbT9QWh1mw9xVadR3F7DRTUU3eZsuKXkVytQV8k
	 sBGdpSp+YNqtH/0kYVl+AtPgohBgMAzNVWd/BriySchPDSchHyPgwXLaVjqqdfNQAewyc
	 P6PfAtyOFw7hzc1DkmIH6oxfgrON2xdVMiVlpiSCF+fqd03OjugKARJg1Rq4lLL+sVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGUxqlqy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41B7606A68E
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 18:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41B7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGUxqlqy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1928094f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396060; x=1799000860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lANeFQMj1m0R8LDpUxaXBiN5TnvDBe7k/H/8cHjywPA=;
        b=RGUxqlqym3Pm8ZQG6POl5oc557ysHUMjIFvFo7iEgk6sGu9Hd58BovQhGjex2poAwe
         LoDn62i/qVH7TN+YqXsqqQ2NJ2Lb2TfJNQujWlPWgt9qBpAXhXZ3ta1Eno18ZyGNFPFk
         0HTC28kXjXG3NFXIHQ82tiXT/bienKDwZdKiLTItn2ZZXMlXcLNZlh1pjZUx85TTCuoJ
         dVNEN3F9iZcJc8Dwbxc+x+1uODwQPqstMQF+5p9Oczi++78bnx8pkfH7Q/T4H4FIOSmM
         Bgu3Zrw6IwvHmOc5fouTErVxQuzPicg1FTZx+x3L355dPXlu3usliNcv+KYKEge00fTP
         6F8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396060; x=1799000860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lANeFQMj1m0R8LDpUxaXBiN5TnvDBe7k/H/8cHjywPA=;
        b=e4+1RGacfk/GJzbB1jCzxxbEXCD7WCaedUFIYrYc8PYypq7I8WVkRKc71xcNnh75i6
         CgIYe49o4NmTFaxw6W/9jz/M4EUhXlja9FWPiRFZxnEoJdelqM6Vmccl6aRhyzSknjWf
         U7uLuQHHwkCCAosxmd9oqu7X4hYh5hFy9J3wG2emmggQ9kKbiNBavpsuhq4skQDko3Xh
         cZn/5kgInd6KYvZjJ9tWU9bL/vPjnif8IZGg5ySs9ZoHN5QIkLMbXSeFI9UDIYXTOUyt
         HNcrM/ug3X3s8qIb3RlnlsD5pgERka3iVkqVoNiNEJdhC6ePEYYh68osop2IZ9PiLjnv
         Jxqg==
X-Gm-Message-State: AB4q+uFJIAQykOCBGGKo4AxsO17nOkOEGlGe4XLZDMfLpwBcfuMXQBDD
	gZCMxgsPpa1inltvx3MZQndW8p/SpfZRGeNg20NVKZWgNhyu5bZg95sk
X-Gm-Gg: AZFdTZcbr4hvjo3KaXx7CyDYFRXh4MDh2xUyDGQoKOZD+5Ev3u18kkOt0ChiKhtMIoO
	w/V1yMSfJ7cMJRqx0oWp4T3GsO3VFSgZQq/8UxX3zQ64QTTnOtkNFhg0VrPer9K/PowexIgdHck
	sX26MMpsfCLTmGmOPtiy5qChaL6iwiOiaTwObhOqqUlfTnEPjebRBXOqQxElCjTcPZdcUVR8Een
	c6msiv+RjSSgycrdyDwVudiUtjKSeI0+FidK1GezogsU4iZohEY+dEPAjmqEdYbiDbwDiDlGJBD
	J+aqgkXNGxjm8ZXnxnbvVuZ2sDPViCadco08aDM+z57AquptXTv4/tAOLmEMGrS6z8Bqk1S8n0t
	KKN2q3DFQPqi4Vtardehk79vsFbxTh0Tryw3o5+5TiktzFc34ABK9oFTAj80FAFWvZGfa97myOn
	qykgHK33IgacBmUflTvRuiXWIpeZONNwlErPSIJzqqqiQWQUIx/tCau8ZbdAnhcvuXXMaBHyMDW
	4+YPBzQKTK7hfd2DPmzTHNURXbMffoewyyrr/RiLk39Z/K+BD5iOwuNnW0DrnMX1sVi5WaFPkcg
	gxFB5Yp73a6MuWVfgHrE0ogTpr35J1FEctNl5FJlHsv2Aqrd6AldsjeSoFjrhvk9Hx+WLRfbsHc
	M+k8lHF9ETbddY+NIiLr1R1DOXpRTr2eEfj6t+9OiGWMIArJpdqI8I+djbIp6cPCdPFdMi5Nbjq
	1Ttgnr+BnLZ80j40RpyaQ=
X-Received: by 2002:a05:6000:4b10:b0:4f1:3e2b:fc8e with SMTP id ffacd0b85a97d-4f13e2bfcfcmr22673877f8f.54.1798396060045;
        Sun, 27 Dec 2026 10:27:40 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:39 -0800 (PST)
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
Subject: [PATCH v2 7/7] arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch
Date: Sun, 27 Dec 2026 18:26:44 +0000
Message-ID: <20261227182644.3573308-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The ETHSS mux can route EVK ports to the Ethernet switch, but Linux
cannot use those ports while the switch is disabled.

Share the switch configuration between the mode overlays and the
default mode 6 DTS. Enable only the user ports routed to the switch in
each mode and point their ethernet aliases at the corresponding DSA
ports:

  Mode  Switch ports
  0     ETH0, ETH1, ETH2
  2     ETH2
  4     ETH0
  5     ETH0, ETH2
  6     ETH0, ETH1

Use GMAC0 as the DSA conduit over a fixed 1 Gbit/s full-duplex GMII
link. Disable its MDIO bus and use the switch MDIO bus with the shared
P11_0 PHY reset. Reuse the board's MII and RGMII pin groups, keeping
the switch MDIO and PHYLINK pins in separate groups.

Force the VSC8541 PHYs' LED1 outputs on and configure the MII
converters for active-low PHYLINK. LED1 also drives the PHYLINK inputs,
so activity blinking would look like a link drop.

Disable the switch and its GMAC0 conduit in the LCDC overlays, where
P11_0 carries LCDC_DATG0 instead of the shared PHY reset.

Document the DIP switch and jumper settings.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - disabled the switch and GMAC0 in the LCDC overlays
  - updated the commit message to reflect the LCDC overlay changes
v1: https://lore.kernel.org/all/20261223220709.169970-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 .../dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi |   9 +
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  |  58 ++--
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |   4 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++++
 4 files changed, 311 insertions(+), 20 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi
index d0242dc55161..ce7f4e6fc3cb 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi
@@ -11,6 +11,15 @@
 #define ADV7513_PARENT_I2C i2c1
 #include "rz-smarc-du-adv7513.dtsi"
 
+/* LCDC_DATG0 uses P11_0 instead of the switch PHY reset. */
+&ethsw {
+	status = "disabled";
+};
+
+&gmac0 {
+	status = "disabled";
+};
+
 &pinctrl {
 	du_pins: du-group {
 		du-data-pins {
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
index 7a4932490470..e9ebee409f42 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
@@ -16,39 +16,53 @@
  * 4    | Switch  | ESC     | ESC     | GMAC1
  * 5    | Switch  | ESC     | Switch  | GMAC1
  *
- * The tables below cover the enabled Linux Ethernet ports. Switch and ESC
- * (EtherCAT) ports are not enabled by these overlays.
+ * ESC (EtherCAT) ports are not enabled by these overlays. In switch modes,
+ * GMAC0 is the switch CPU port and the enabled switch PHYs use the shared
+ * P11_0 reset.
  *
- * ETH2/3 use 1.8 V (RGMII). CN9 (T2H) and JP35 (N2H) select the ETH2 MDIO
- * supply and must match the ETH2 MDIO routing switch.
+ * Keep the factory PHY I/O settings: ETH0/1 use 3.3 V (MII) and ETH2/3 use
+ * 1.8 V (RGMII). CN9 (T2H) and JP35 (N2H) select the ETH2 MDIO supply and
+ * must match the ETH2 MDIO routing switch.
  *
  * RZ/T2H EVK:
  *
  * Setting     | Mode 0  | Mode 1  | Mode 2  | Mode 3  | Mode 4  | Mode 5
  * ------------|---------|---------|---------|---------|---------|--------
- * SW2[6]      | -       | OFF     | -       | -       | -       | -
- * SW2[7]      | -       | ON      | -       | -       | -       | -
+ * SW2[6]      | ON      | OFF     | ON      | -       | -       | ON
+ * SW2[7]      | ON      | ON      | ON      | -       | -       | ON
  * SW2[8]      | ON      | ON      | ON      | ON      | ON      | ON
- * SW6[1]      | -       | OFF     | -       | -       | -       | -
- * SW6[2,3]    | -       | ON/OFF  | -       | -       | -       | -
- * CN9         | -       | 2-3     | -       | -       | -       | -
- * CN39        | -       | 1-2     | -       | -       | -       | -
- * CN40        | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
+ * SW4[1,2]    | ON/OFF  | -       | -       | -       | -       | -
+ * SW4[3,4]    | ON/OFF  | -       | -       | -       | -       | -
+ * SW6[1,2,3]  | OFF/OFF/| OFF/ON/ | OFF/OFF/| -       | -       | OFF/OFF/
+ *             | ON      | OFF     | ON      |         |         | ON
+ * SW6[4,5]    | OFF/ON  | -       | OFF/ON  | -       | OFF/ON  | OFF/ON
+ * CN9         | 1-2     | 2-3     | 1-2     | -       | -       | 1-2
+ * CN37, CN38  | 2-3     | 2-3     | 2-3     | 2-3     | 2-3     | 2-3
+ * CN39, CN40  | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
  *
  * RZ/N2H EVK:
  *
  * Setting        | Mode 0  | Mode 1  | Mode 2  | Mode 3  | Mode 4  | Mode 5
  * ---------------|---------|---------|---------|---------|---------|--------
- * DSW5[6]        | -       | OFF     | -       | -       | -       | -
- * DSW5[7]        | -       | ON      | -       | -       | -       | -
+ * DSW5[6]        | ON      | OFF     | ON      | -       | -       | ON
+ * DSW5[7]        | ON      | ON      | ON      | -       | -       | ON
  * DSW5[8]        | ON      | ON      | ON      | ON      | ON      | ON
- * DSW8[1,2]      | -       | ON/OFF  | -       | -       | -       | -
+ * DSW8[1,2]      | OFF/ON  | ON/OFF  | OFF/ON  | -       | -       | OFF/ON
+ * DSW12[3,4]     | OFF/ON  | -       | OFF/ON  | -       | OFF/ON  | OFF/ON
  * DSW12[5,6]     | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON
  * DSW12[7,8]     | -       | OFF/ON  | -       | -       | -       | -
- * DSW13[7,8]     | -       | OFF/ON  | -       | -       | -       | -
- * JP8            | -       | 1-2     | -       | -       | -       | -
- * JP9            | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
- * JP35           | -       | 2-3     | -       | -       | -       | -
+ * DSW13[1,2]     | ON/OFF  | -       | -       | -       | -       | -
+ * DSW13[3,4]     | ON/OFF  | -       | -       | -       | -       | -
+ * DSW13[5,6]     | ON/OFF  | -       | -       | -       | -       | -
+ * DSW13[7,8]     | OFF/ON  | OFF/ON  | OFF/ON  | -       | -       | OFF/ON
+ * DSW21[1,2,3]   | ON/OFF/ | -       | -       | -       | -       | -
+ *                | ON      |         |         |         |         |
+ * JP6, JP7       | 2-3     | 2-3     | 2-3     | 2-3     | 2-3     | 2-3
+ * JP8, JP9       | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
+ * JP35           | 1-2     | 2-3     | 1-2     | -       | -       | 1-2
+ *
+ * ETH3 needs DSW5[8]: ON. DSW21[1,2,3] also route P34_4 to the BSC1
+ * header (CN42), which must be left unused.
  *
  * Copyright (C) 2026 Renesas Electronics Corp.
  */
@@ -75,6 +89,10 @@
 #error "Select an ETHSS mode from 0 to 5"
 #endif
 
+#if ETHSS_MODE == 0 || ETHSS_MODE == 2 || ETHSS_MODE == 4 || ETHSS_MODE == 5
+#include "rzt2h-n2h-evk-ethsw.dtsi"
+#endif
+
 &{/aliases} {
 	ethernet3 = "/soc/ethernet@92000000";
 #if ETHSS_MODE == 1
@@ -119,8 +137,8 @@ eth3_phy: ethernet-phy@3 {
 #endif
 
 /*
- * The converter inputs select the ETHSS mode even when their switch or
- * EtherCAT endpoints are not yet supported.
+ * The converter inputs select the ETHSS mode even when their EtherCAT
+ * endpoints are not yet supported.
  */
 &mii_conv0 {
 #if ETHSS_MODE == 0 || ETHSS_MODE == 4 || ETHSS_MODE == 5
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
index 9ed64a78a0c6..11a272bca036 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
@@ -10,6 +10,10 @@
 #include <dt-bindings/net/mscc-phy-vsc8531.h>
 #include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
 
+#define ETHSS_MODE	6
+#include "rzt2h-n2h-evk-ethsw.dtsi"
+#undef ETHSS_MODE
+
 / {
 	aliases {
 		ethernet3 = &gmac1;
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
new file mode 100644
index 000000000000..371c71f02540
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
@@ -0,0 +1,260 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * RZ/T2H and RZ/N2H EVK Ethernet switch configuration.
+ *
+ * Port | Pins (function)             | RZ/T2H          | RZ/N2H
+ * -----|-----------------------------|-----------------|-----------------
+ * ETH0 | P20_0-P21_3, P22_1-P22_4    | -               | -
+ *      | (MII data/control)          |                 |
+ *      | P21_4/P21_5 (ETHSW MDC/MDIO)| -               | -
+ *      | P21_6 (ETHSW_PHYLINK0),     | -               | -
+ *      | P21_7 (REFCLK), P22_0 (IRQ) |                 |
+ *      | P11_0 (PHY0/1 reset)        | SW6[4,5]:       | DSW12[3,4]:
+ *      |                             | OFF/ON (1)      | OFF/ON
+ *      | VCC1833_0 3.3 V (MII)       | CN37: 2-3       | JP6: 2-3
+ * -----|-----------------------------|-----------------|-----------------
+ * ETH1 | P24_5-P26_0 (MII data/ctrl) | -               | -
+ *      | P26_6 (ETH1_TXER)           | -               | DSW21[1,2,3]:
+ *      |                             |                 | ON/OFF/ON (2)
+ *      | P26_7 (ETH1_RXER)           | -               | DSW13[1,2]:
+ *      |                             |                 | ON/OFF
+ *      | P27_0 (ETH1_CRS)            | SW4[1,2]:       | DSW13[3,4]:
+ *      |                             | ON/OFF          | ON/OFF
+ *      | P27_1 (ETH1_COL)            | SW4[3,4]:       | DSW13[5,6]:
+ *      |                             | ON/OFF          | ON/OFF
+ *      | P21_4/P21_5 (ETHSW MDC/MDIO)| -               | -
+ *      | P26_3 (ETHSW_PHYLINK1),     | -               | -
+ *      | P26_4 (REFCLK), P26_5 (IRQ) |                 |
+ *      | P11_0 (PHY0/1 reset)        | SW6[4,5]:       | DSW12[3,4]:
+ *      |                             | OFF/ON (1)      | OFF/ON
+ *      | VCC1833_1 3.3 V (MII)       | CN38: 2-3       | JP7: 2-3
+ * -----|-----------------------------|-----------------|-----------------
+ * ETH2 | P29_1-P30_4 (RGMII data)    | SW2[7]: ON      | DSW5[7]: ON
+ *      | P31_0 (REFCLK)              | -               | -
+ *      | P31_1 (IRQ13, T2H)          | -               |
+ *      | P13_7 (IRQ14, N2H)          |                 | DSW13[7,8]:
+ *      |                             |                 | OFF/ON
+ *      | VCC1833_2 1.8 V (RGMII)     | CN39: 1-2       | JP8: 1-2
+ *      |                             |                 |
+ *      | ETH2 on switch port 2 (modes 0, 2 and 5):
+ *      | P21_4/P21_5 (ETHSW MDC/MDIO)| SW2[6]: ON      | DSW5[6]: ON
+ *      | VCC_ETH2_MDIO = VCC1833_0   | CN9: 1-2        | JP35: 1-2
+ *      | P30_7 (ETHSW_PHYLINK2)      | -               | DSW5[7]: ON
+ *      | P11_0 (PHY2 reset)          | SW6[1,2,3]:     | DSW8[1,2]:
+ *      |                             | OFF/OFF/ON,     | OFF/ON,
+ *      |                             | SW6[4,5]:       | DSW12[3,4]:
+ *      |                             | OFF/ON          | OFF/ON
+ *      |                             |                 |
+ *      | ETH2 on GMAC2 (modes 1, 6 and 7):
+ *      | P30_5/P30_6 (GMAC2 MDC/MDIO)| SW2[6]: OFF     | DSW5[6]: OFF
+ *      | VCC_ETH2_MDIO = VCC1833_2   | CN9: 2-3        | JP35: 2-3
+ *      | P17_5 (PHY2 reset, T2H)     | SW6[1,2,3]:     |
+ *      |                             | OFF/ON/OFF      |
+ *      | P03_1 (PHY2 reset, N2H)     |                 | DSW8[1,2]:
+ *      |                             |                 | ON/OFF,
+ *      |                             |                 | DSW12[7,8]:
+ *      |                             |                 | OFF/ON
+ * -----|-----------------------------|-----------------|-----------------
+ * ETH3 | P33_2-P33_7, P34_0-P34_5    | SW2[8]: ON      | DSW5[8]: ON
+ * GMAC1| (RGMII data)                |                 |
+ *      | P34_6 (REFCLK)              | -               | DSW5[8]: ON
+ *      | P26_1/P26_2 (GMAC1 MDC/MDIO)| -               | -
+ *      | P27_2 (IRQ3, T2H)           | -               |
+ *      | P17_3 (IRQ15, N2H)          |                 | -
+ *      | P32_3 (PHY3 reset, T2H)     | -               |
+ *      | P03_2 (PHY3 reset, N2H)     |                 | DSW12[5,6]:
+ *      |                             |                 | OFF/ON
+ *      | VCC1833_3 1.8 V (RGMII)     | CN40: 1-2       | JP9: 1-2
+ *
+ * (1) Tables 7-25/7-26 also list SW6[2,3]: OFF/ON, which joins the PHY2
+ *     reset to P11_0. That is only needed when ETH2 is a switch port;
+ *     otherwise PHY2 uses its own reset (P17_5, SW6[1,2,3]: OFF/ON/OFF).
+ * (2) This also routes P34_4 (ETH3_RXD3) to the BSC1 header (CN42),
+ *     which must be left unused.
+ *
+ * ETH3 is not a switch port; GMAC1 drives it in all switch modes.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
+
+#define ETHSS_SW_PORT0	(ETHSS_MODE == 0 || ETHSS_MODE == 4 || \
+			 ETHSS_MODE == 5 || ETHSS_MODE == 6)
+#define ETHSS_SW_PORT1	(ETHSS_MODE == 0 || ETHSS_MODE == 6)
+#define ETHSS_SW_PORT2	(ETHSS_MODE == 0 || ETHSS_MODE == 2 || ETHSS_MODE == 5)
+
+&{/} {
+	aliases {
+#if ETHSS_SW_PORT0
+		ethernet0 = "/soc/switch@80120000/ethernet-ports/port@0";
+#endif
+#if ETHSS_SW_PORT1
+		ethernet1 = "/soc/switch@80120000/ethernet-ports/port@1";
+#endif
+#if ETHSS_SW_PORT2
+		ethernet2 = "/soc/switch@80120000/ethernet-ports/port@2";
+#endif
+	};
+};
+
+&ethsw {
+	pinctrl-0 = <&ethsw_mdio_pins
+#if ETHSS_SW_PORT0
+		     &gmac0_pins &ethsw0_pins
+#endif
+#if ETHSS_SW_PORT1
+		     &gmac1_eth1_pins &ethsw1_pins
+#endif
+#if ETHSS_SW_PORT2
+		     &gmac2_pins &ethsw2_pins
+#endif
+		     >;
+	pinctrl-names = "default";
+	dsa,member = <0 0>;
+	status = "okay";
+
+	mdio {
+		clock-frequency = <2500000>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pinctrl RZT2H_GPIO(11, 0) GPIO_ACTIVE_LOW>;
+		reset-delay-us = <2000>;
+		reset-post-delay-us = <15000>;
+
+#if ETHSS_SW_PORT0
+		ethsw0phy0: ethernet-phy@0 {
+			compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+			reg = <0>;
+			interrupts-extended = <&icu 27 IRQ_TYPE_EDGE_FALLING>; /* IRQ11 */
+			vsc8531,led-0-mode = <VSC8531_LINK_100_ACTIVITY>;
+			/*
+			 * LED1 also drives ETHSW_PHYLINK0. Keep it on so
+			 * activity does not appear as a link drop.
+			 */
+			vsc8531,led-1-mode = <VSC8531_FORCE_LED_ON>;
+		};
+#endif
+
+#if ETHSS_SW_PORT1
+		ethsw0phy1: ethernet-phy@1 {
+			compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+			reg = <1>;
+			interrupts-extended = <&icu 28 IRQ_TYPE_EDGE_FALLING>; /* IRQ12 */
+			vsc8531,led-0-mode = <VSC8531_LINK_100_ACTIVITY>;
+			/* LED1 also drives ETHSW_PHYLINK1. */
+			vsc8531,led-1-mode = <VSC8531_FORCE_LED_ON>;
+		};
+#endif
+
+#if ETHSS_SW_PORT2
+		ethsw0phy2: ethernet-phy@2 {
+			compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+			reg = <2>;
+			interrupts-extended = <&icu ETHSS_PHY2_IRQ IRQ_TYPE_EDGE_FALLING>;
+			vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+			/* LED1 also drives ETHSW_PHYLINK2. */
+			vsc8531,led-1-mode = <VSC8531_FORCE_LED_ON>;
+		};
+#endif
+	};
+};
+
+&gmac0 {
+	phy-mode = "gmii";
+	status = "okay";
+
+	fixed-link {
+		speed = <1000>;
+		full-duplex;
+	};
+};
+
+&mdio0 {
+	status = "disabled";
+};
+
+&pinctrl {
+	ethsw_mdio_pins: ethsw-mdio-pins {
+		pinmux = <RZT2H_PORT_PINMUX(21, 4, 0x11)>, /* ETHSW_MDC */
+			 <RZT2H_PORT_PINMUX(21, 5, 0x11)>; /* ETHSW_MDIO */
+		drive-strength-microamp = <5000>;
+		slew-rate = <0>;
+		input-schmitt-disable;
+	};
+
+#if ETHSS_SW_PORT0
+	ethsw0_pins: ethsw0-group {
+		phylink-pins {
+			pinmux = <RZT2H_PORT_PINMUX(21, 6, 0x11)>; /* ETHSW_PHYLINK0 */
+		};
+	};
+#endif
+
+#if ETHSS_SW_PORT1
+	ethsw1_pins: ethsw1-group {
+		phylink-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 3, 0x11)>; /* ETHSW_PHYLINK1 */
+		};
+	};
+#endif
+
+#if ETHSS_SW_PORT2
+	ethsw2_pins: ethsw2-group {
+		phylink-pins {
+			pinmux = <RZT2H_PORT_PINMUX(30, 7, 0x11)>; /* ETHSW_PHYLINK2 */
+		};
+	};
+#endif
+};
+
+#if ETHSS_SW_PORT0
+&mii_conv0 {
+	renesas,miic-phy-link-active-low;
+};
+
+&switch_port0 {
+	label = "lan0";
+	phy-mode = "mii";
+	phy-handle = <&ethsw0phy0>;
+	status = "okay";
+};
+#endif
+
+#if ETHSS_SW_PORT1
+&mii_conv1 {
+	renesas,miic-phy-link-active-low;
+};
+
+&switch_port1 {
+	label = "lan1";
+	phy-mode = "mii";
+	phy-handle = <&ethsw0phy1>;
+	status = "okay";
+};
+#endif
+
+#if ETHSS_SW_PORT2
+&mii_conv2 {
+	renesas,miic-phy-link-active-low;
+};
+
+&switch_port2 {
+	label = "lan2";
+	phy-mode = "rgmii-id";
+	phy-handle = <&ethsw0phy2>;
+	status = "okay";
+};
+#endif
+
+&switch_port3 {
+	phy-mode = "gmii";
+	status = "okay";
+};
+
+#undef ETHSS_SW_PORT0
+#undef ETHSS_SW_PORT1
+#undef ETHSS_SW_PORT2
-- 
2.56.1

