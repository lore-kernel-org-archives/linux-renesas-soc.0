Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204054;
	b=AcqvxErQO3iFX0vgl17xfOCFb1YatfaUfUQuuXc/IbmKNDYNisVSVSRXC4/hVECu5OqO
	 34QM/1t6MQlfBMoruMAhh8Jm8h8XdIwnH7xpZV9N6XG0Mv6JlYUUVqELv+OnB7AI9hD9J
	 0HafTyV5VXkhG6KQdxy9vzjkIyHVt7oxotJ05YXTaNSP8YS+4HROm69S7peRFiOvhD+HK
	 xsTCcqzPtRn+Uu5w3mELX2V4GJbAdESWcHU8TyWsvrlBlkiwvDpt+vUsh4YkdCTsAGBhx
	 IWlNfVCqh/ilKZGY2hXtViiTggaGMgCPudcERpLShV8p8sJhcY1rSvUO71y1khZ8ciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=muP2985+93ZYYI+bS287JDZMYJXZL+FBMiF9KcpYAVc=;
	b=5oy/qKFOEo2c1LVJEq724pdB6BkznBPkDkT/mYdifNbV9k+cdSUv3tFoXCExZ27PQ6Dv
	 7/Re4rIp3e2QbKecLaHpBSoDvpqDGxXCRHTQuLDPFdC9NiEscrsRmkgpVZ9WkjLFhowYx
	 iaTtTAyS0864Y6vPzCkBeNhAMCTN6kpjCkw0crOoRsqg19JqsHR1Apd2xKIBV5+Pi7s5P
	 lggtQowT3LIwCGe4L4mhhuk/Jt0QgawoUNZ7U/0O06FoWpeOuXRJa+DEPPuSr/alOSF3x
	 hCfTM6NcJhVtzk7CIxgaBwn4qH+fRQUxgQ7aVyIJgWfBuWR7vYjjB2T97zKLv8l5QkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig0+ZK+s;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A728C606A690
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A728C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig0+ZK+s
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso9902836f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204052; x=1796808852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muP2985+93ZYYI+bS287JDZMYJXZL+FBMiF9KcpYAVc=;
        b=ig0+ZK+sa5OEWylTfUlzhsdhRuEJ8/JatHGUMuEJao9ZHNksK2iIm/ePtK9cGPhAl1
         u8f1eGRdd6t3PLTEjDXZsFrqWXVUViCsIFVggaFsmMVTL8GbGFUmADTLXgjPjf3ZFATf
         3iFzQmbRbGNaEFkjJKzBWUJyJYGPdDvBodsbJDdqdlc6KS+cci8CxLF2J9/0VmxVr66f
         Kqjfk19xgry7a+AkH/fSw32RcJZzyTfQYvy/kC4T9YluIyMNqW8BoLEbLvhBUte8jCsn
         UZNxIen7fh/vhc+EL6EFEvH3CD6lWcOQ0kK0HZC4v7ya1lWiBNN8ufm4mRP849mp+cZH
         0z6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204052; x=1796808852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=muP2985+93ZYYI+bS287JDZMYJXZL+FBMiF9KcpYAVc=;
        b=Nxsj/acF8OpRW4PrVO3TxYICtG/e4Mu9bXATyEORwEU28K4w2rKZURl+cMPfqPSzVc
         sSYhj/aYbwaIJIvpQGs+HN7YPjxGVAbhNRrl3BJTGL8xzc3QerECo1eaecXYMCE0QnV3
         tMDb/8pIxvOu9aej0QTUEMdYM6VENpjkMY/uKfJbHxQSWA0dyWz04HHtXi+LFl4N3/Hp
         43ewnLx5Qk7pTN3jIG78azZQKYQwGspKOfdHUrOAW5IS83aXdtP4F3WrX02SM6cWao0t
         ozv9vgpBbwXLpNWZ2LZEPo8Hfq/J7qNYzZRAfOrQmZtyxcV/M4YtL8Z6Rqr//ub5f/mr
         VZVw==
X-Gm-Message-State: APuU4Z8MaL7MjJ7ySXIzBTiuOnEqVCC9zpmRUpaSJdXkXyZvt3KATCFd
	h6khUvPTTFnpvfp+S24YR6XZeXnyNrTG7DPWIs8ODTjTKVUG2i9l1f2Z
X-Gm-Gg: AZFdTZebKbYfxWieugiXM+bw9+ZzS17bhx57mjOUxnOFeJf9Zewvgj/avll7czh8K/9
	x6dJWpYBthE6lu7PtFpDK2ZFBvG0gK4RuShU8jZy9NQiBIusJFHy69Z6AOkJUDj0kViGAb3f+rm
	Kbj0JHbEsKCkQ7JdSasqWyyQZ/LC1uBienqAAdwMCTUEXtd4a0rjrV4wzhK3qvvXibigLO1nk6z
	SH/A5bN4qmeDocwQu1EF3jxIJIy71gcQOdQlEHH00wG/eAISeq5u43DC7X5zBJ23q0Rq1xDjjcN
	9pxUE4JkMYNW1cAbo7ikgTKKdQuIs+CvcUx4qTEbBlZCQAICHq8+2c7fURrwzndBHG4eqa1Frof
	j7YKilmXMe7qGOqQqtW+DGVKMqB/Q63m73FEcDi3ckAHrSiQFG/fNx1CyQP2p6PCvdmYnpNG+41
	FgImeFSD9Nn9zDIE9/975SItRtK89XPFanFuNyhX+OQvdO+/cDbgrWm00eHvCmtMj2ZlsJf6aJu
	eMIAHurEg9Sb75G3mODw+2CPU/ldvVUphGyf3J0fxA6orWnbd1qa/kZEnZ7oHgfUQcgTzI5DCmP
	PTJsglZIHcI6igesepyb2gUcLRjoQSoChFPBT5qUkRCRVkHu45wGrQKXx8d7Oq3XDnrLkGOGVbv
	eWjEQkDffhOZ+k3bel2WURrEbS6eTkrpUWK+gRCr6OMduc609pVfAxZt0jqYW+fYjl2H2owIN3B
	M=
X-Received: by 2002:a05:6000:26cb:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4ac0f596109mr86965061f8f.18.1796204051893;
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 04/15] net: pcs: rzn1-miic: Select ETHSW port speed through SWCTRL
Date: Wed,  2 Dec 2026 09:33:45 +0000
Message-ID: <20261202093357.15693-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

On RZ/T2H and RZ/N2H, the ETHSW MAC speed is not fully controlled
through the switch registers. COMMAND_CONFIG_Pn.ENA_10 has no effect
on the actual MAC speed, and 10 Mbps and 1000 Mbps operation must
instead be selected through SWCTRL.SET10 and SWCTRL.SET1000,
respectively.

Without updating SWCTRL when the link speed changes, ETHSW ports
cannot operate correctly at 10 Mbps.

Select the ETHSW port speed through SWCTRL when bringing up the link
to ensure the MAC operates at the negotiated speed. Limit this
behaviour to the converters routed to ETHSW ports so that RZ/N1
remains unaffected.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Updated the comment to clarify the SWCTRL port speed selection mechanism
v5: https://lore.kernel.org/all/20261120002549.1908299-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/pcs/pcs-rzn1-miic.c | 46 ++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1-miic.c
index 682a73cf5a87..47ca29084910 100644
--- a/drivers/net/pcs/pcs-rzn1-miic.c
+++ b/drivers/net/pcs/pcs-rzn1-miic.c
@@ -11,6 +11,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/device/devres.h>
+#include <linux/ethtool.h>
 #include <linux/mdio.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
@@ -52,6 +53,10 @@
 #define MIIC_CONVRST_PHYIF_RST_MASK	GENMASK(4, 0)
 
 #define MIIC_SWCTRL			0x304
+#define MIIC_SWCTRL_SET_SPEED_10(x)	(BIT(0) << (x))
+#define MIIC_SWCTRL_SET_SPEED_1000(x)	(BIT(4) << (x))
+#define MIIC_SWCTRL_SET_SPEED_MASK(x)	((BIT(0) | BIT(4)) << (x))
+
 #define MIIC_SWDUPC			0x308
 
 #define MIIC_MODCTRL_CONF_CONV_MAX	6
@@ -197,6 +202,7 @@ struct miic_phy_link_cfg {
  * @rsts: Reset controls for the MII converter
  * @of_data: Pointer to OF data
  * @link_cfg: MIIC PHY_LINK configuration
+ * @conv_conf: Matched MODCTRL configuration of the ethernet port muxes
  */
 struct miic {
 	void __iomem *base;
@@ -205,6 +211,7 @@ struct miic {
 	struct reset_control_bulk_data rsts[MIIC_MAX_NUM_RSTS];
 	const struct miic_of_data *of_data;
 	struct miic_phy_link_cfg link_cfg;
+	const u8 *conv_conf;
 };
 
 enum miic_type {
@@ -230,6 +237,10 @@ enum miic_type {
  *  before access.
  * @miic_write: Function pointer to write a value to a MIIC register
  * @type: Type of MIIC
+ * @swctrl_conf_start: First configuration value of the switch ports whose
+ *  speed has to be selected through SWCTRL
+ * @swctrl_conf_count: Number of switch ports whose speed has to be selected
+ *  through SWCTRL, 0 if not needed
  */
 struct miic_of_data {
 	struct modctrl_match *match_table;
@@ -247,6 +258,8 @@ struct miic_of_data {
 	bool init_unlock_lock_regs;
 	void (*miic_write)(struct miic *miic, int offset, u32 value);
 	enum miic_type type;
+	u8 swctrl_conf_start;
+	u8 swctrl_conf_count;
 };
 
 /**
@@ -383,6 +396,27 @@ static int miic_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	return 0;
 }
 
+static void miic_swctrl_set_speed(struct miic *miic, int port, int speed)
+{
+	const struct miic_of_data *of_data = miic->of_data;
+	u8 conf = miic->conv_conf[port + 1];
+	u32 val = 0;
+	int sw_port;
+
+	if (conf < of_data->swctrl_conf_start ||
+	    conf >= of_data->swctrl_conf_start + of_data->swctrl_conf_count)
+		return;
+
+	sw_port = conf - of_data->swctrl_conf_start;
+
+	if (speed == SPEED_1000)
+		val = MIIC_SWCTRL_SET_SPEED_1000(sw_port);
+	else if (speed == SPEED_10)
+		val = MIIC_SWCTRL_SET_SPEED_10(sw_port);
+
+	miic_reg_rmw(miic, MIIC_SWCTRL, MIIC_SWCTRL_SET_SPEED_MASK(sw_port), val);
+}
+
 static void miic_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 			 phy_interface_t interface, int speed, int duplex)
 {
@@ -415,6 +449,8 @@ static void miic_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 
 	miic_reg_rmw(miic, MIIC_CONVCTRL(port),
 		     (MIIC_CONVCTRL_CONV_SPEED | MIIC_CONVCTRL_FULLD), val);
+
+	miic_swctrl_set_speed(miic, port, speed);
 }
 
 static int miic_pre_init(struct phylink_pcs *pcs)
@@ -544,9 +580,10 @@ static int miic_init_hw(struct miic *miic, u32 cfg_mode)
 
 	for (port = 0; port < num_ports; port++) {
 		miic_converter_enable(miic, port, 0);
-		/* Disable speed/duplex control from these registers, datasheet
-		 * says switch registers should be used to setup switch port
-		 * speed and duplex.
+		/* RZ/N1 port speed and duplex are configured through the
+		 * switch registers. On RZ/T2H, SWCTRL selects port speed and
+		 * is updated at link-up. Keep SWDUPC at 0 so duplex is
+		 * controlled through COMMAND_CONFIG_Pn.HD_ENA.
 		 */
 		miic_reg_writel(miic, MIIC_SWCTRL, 0x0);
 		miic_reg_writel(miic, MIIC_SWDUPC, 0x0);
@@ -599,6 +636,7 @@ static int miic_match_dt_conf(struct miic *miic, s8 *dt_val, u32 *mode_cfg)
 		if (miic_modctrl_match(table_entry->conv, dt_val,
 				       miic->of_data->conf_conv_count)) {
 			*mode_cfg = table_entry->mode_cfg;
+			miic->conv_conf = table_entry->conv;
 			return 0;
 		}
 	}
@@ -875,6 +913,8 @@ static struct miic_of_data rzt2h_miic_of_data = {
 	.reset_count = ARRAY_SIZE(rzt2h_reset_ids),
 	.miic_write = miic_reg_writel_locked,
 	.type = MIIC_TYPE_RZT2H,
+	.swctrl_conf_start = ETHSS_ETHSW_PORT0,
+	.swctrl_conf_count = 3,
 };
 
 static const struct of_device_id miic_of_mtable[] = {
-- 
2.56.1

