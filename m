Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204060;
	b=1TXOMj7cjw2ptXJYGZ/MBF/+DOK2KSiODZjPW6sVBmE/s0ZkpYnFondbGK6wGGtpS+wl
	 TdCzDMz1dVQu/8/SLaa77ujLUfRPDw970hjRgSUImfYfRJzcDlpHnTdNyl7F3JogPYcXa
	 x72SAz+Se7vNBxT9e3qCaXSuLbszE6OZ9V+jC4A2uqJf1c8czNjhfOkd+uzbtt6LniEVo
	 XV66PDhj5QOkEj8/+n8tE/6Ws9z6pTyXVhPTpmEXALVqVRZ1bvMbrVE4GCck0sQU3MYkW
	 LODTFXkwidNEdlbW2JFhZiMlZpQnYCIDv6cM1uDUJ8aapnglsxgUliIMY98Y45TvVpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5xjcRCBhPRd3F1QyRYBY8mNn0nZ5Cq65/z73t/l9gnA=;
	b=3FXmlhXGD3E3zZ+oI58wTd9Y/91YiqkQvqPgCfoff2ffMXIv9+f1pm58UQ+Kcvmzmc64
	 vRH4HtlNlKdo4vCQCZkFMMnPiR9iS8pq+uvq0rSM7j27J2iRkTUftywXj5l1VjZO8q6fI
	 xlHTGM6T7wCWQ3rmRWk7E1LFLLTd2PjOZFMYXPbRnoFvo8vgAXIko7Kd5JRPQj4z+3jp6
	 bUazMxpcGvuq0D4Gk1rKPBi6IteEDsyOPFB4FuHmaQqA1J1mKz9E8aAI2HB1AfzhfDVBt
	 kYXhzmVa4SG8vOcRVFDx8J7MuEL4bsWmBDLbB09TtYh46nwBkTyEmFS/Fq7oBGthVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WStKQdy0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F10606A69C
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F10606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WStKQdy0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8225352f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204058; x=1796808858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5xjcRCBhPRd3F1QyRYBY8mNn0nZ5Cq65/z73t/l9gnA=;
        b=WStKQdy0owiYlAh1y4dW0Cy5E8xoMuSMZXWuMQuqJhsl38/IqWob/BRgG0plNr09E2
         7mcOJQB03XUOLgJIOITnlD34i7YL8fAhlaRNWAixPrwEVJv9OKDAFNTjVuP/yHqUoKLv
         0cmkJ63fICyVYAe2nH0jagqOTaXBbc5ovvNGVfKwMwQI4l2eGjqm9R1+a/cIO/QMxICe
         e/pJHlg3BJ08m2iLB0LRwziJ56FAORSqirsRysUoIQZ8Zhr0LXxX9UDeShpyxfwYmiZm
         +Mo59tH+psJa1mZqxIQ94lDtuPuSOWsa/ONhm0UERWeonICi/pc/T61pzMKV9NtuhZeu
         +uKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204058; x=1796808858;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xjcRCBhPRd3F1QyRYBY8mNn0nZ5Cq65/z73t/l9gnA=;
        b=ygfebiLB47oudhjCM9RjHri11wyNhVEMKwQb+HGDb5J9AUfGM+XXZx6pjP8+fXq65a
         IT3sOFCKPqVRk8Us20zEABz0HjYMdf0fPoKgHHwWw4nl/159+ZT9aHSwWlo97x4eP4ir
         UAowt49j2J6WO5Wclgk/9Wydn72D1lYCBlWJv24UjJqniOSIrQ/VQutNoyHg6dFsIn93
         jGzENA0C7msdvTJ4vDvxcbO3Q+cYw3r5gQ6GR+sIg9YwLG0GXekglgv94l9oGdSvDLiu
         tF/F6lj1EBmKCeEGmhqJycWhH33Zl0J3mM9lKLA0sBUcFL9tBPq4+7bDf4JhJnSbAStF
         Knbg==
X-Gm-Message-State: APuU4Z+JIHDvMTZdmF6sChbS71ncz78ViwyKETlPLG7W8rnNhGz6iJ1C
	bI+fYCPW+iK8O7u32TMoKEDbIUvN3E9hjIUPJ34w/oqptuKyIOvbE7rm
X-Gm-Gg: AZFdTZdJ4FXfeIkYpNOKFmXjgtTFGWG82GvgwEmDjsN0w1T/mBlbLcL+wB+J9ZWgzd2
	EnyaHcaa+Ufg+r5GjPjWwpFXagrAEocBbbk6LMO+Ui+NzuhzGRo16t7cFrM+O45k/ORoPNcYVFW
	7mE/KQGcwSyHBmUyZMAXnE6PEJ77eOuKohrKbazox0pvAjFFlltK43mGoFGDWYW89xyyyii9MpA
	LVvZRGjxwQLjpT3ImS31BtPXigwLO5t2DVkeD/BAH4UqbmRuRtt6GRzbfazOkvjzKPw+ZxzUdQa
	U8pGdEL2Chw4cn1EBJt0IBMoSi48mI0+EH541NNkKdpt9atkSlwV+BV5P+nqYOMwOzT7YhBRISC
	bBZzJSjJNNnQd9VFvm3kL62uQfWv322hn3QhHLa+MMq6dIGxmA+LGXKsG/QaKTvDHiHZIAAzTKh
	QsQPwMb01gZMr1s5StJ5CBdeykMJrLWJjMS9NovigWtsvDTXuEyaAhbkMQ3KshwKHGkTI6Cg961
	zyxVqYlavkWT6XU1D1+F8P7Es4HYdlKP7SlrWPEkr1wzWvnOv4QL/kStqMyRKiEH88apx9yidVw
	w6eQcpoTdXrcS4IVgiZqEWrXA1Qdk2hVKGpmAPtxJQLnrzs+AoTZW8Uphv0gK+V4uN7ZtbUXHzk
	+e5LJ6FZikbjMb9jEHFf9CKoAdhIIrmCxf+n37jJLXVz5VBMboVZCFYTLR3DUTtKx2u6N1+yw7Q
	8=
X-Received: by 2002:a05:6000:2c13:b0:48e:bf0:352 with SMTP id ffacd0b85a97d-4abad6a42e7mr72110380f8f.5.1796204058364;
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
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
Subject: [PATCH net-next v6 11/15] net: dsa: rzn1-a5psw: Get switch configuration from OF data
Date: Wed,  2 Dec 2026 09:33:52 +0000
Message-ID: <20261202093357.15693-12-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The driver hardcodes the switch port topology and uses a fixed DSA tag
protocol. Store the number of ports, number of PCS instances, CPU port
and tag protocol in per-SoC OF match data, and use those values in the
driver.

This allows variants with different port layouts or tag protocols to
use the driver while preserving the existing RZ/N1 configuration.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Clément Léger <clement.leger@linux.dev>
---
v6:
  - Squashed patch #15 and #16 from v5 to limit the number of patches
  - Updated the commit message
  - Added reviewed-by tag
v5: https://lore.kernel.org/all/20261120002549.1908299-16-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-17-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 36 ++++++++++++++++++++++++++----------
 drivers/net/dsa/rzn1_a5psw.h | 22 +++++++++++++++++++---
 2 files changed, 45 insertions(+), 13 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 679242c1a8be..a768b0545e02 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -99,7 +99,9 @@ static enum dsa_tag_protocol a5psw_get_tag_protocol(struct dsa_switch *ds,
 						    int port,
 						    enum dsa_tag_protocol mp)
 {
-	return DSA_TAG_PROTO_RZN1_A5PSW;
+	struct a5psw *a5psw = ds->priv;
+
+	return a5psw->of_data->tag_proto;
 }
 
 static void a5psw_port_pattern_set(struct a5psw *a5psw, int port, int pattern,
@@ -390,13 +392,14 @@ static void a5psw_port_bridge_leave(struct dsa_switch *ds, int port,
 				    struct dsa_bridge bridge)
 {
 	struct a5psw *a5psw = ds->priv;
+	unsigned int cpu_port = a5psw->of_data->cpu_port;
 
 	a5psw->bridged_ports &= ~BIT(port);
 
 	a5psw_port_set_standalone(a5psw, port, true);
 
 	/* No more ports bridged */
-	if (a5psw->bridged_ports == BIT(A5PSW_CPU_PORT))
+	if (a5psw->bridged_ports == BIT(cpu_port))
 		a5psw->br_dev = NULL;
 }
 
@@ -928,20 +931,21 @@ static void a5psw_vlan_setup(struct a5psw *a5psw, int port)
 static int a5psw_setup(struct dsa_switch *ds)
 {
 	struct a5psw *a5psw = ds->priv;
+	unsigned int cpu_port = a5psw->of_data->cpu_port;
 	int port, vlan, ret;
 	struct dsa_port *dp;
 	u32 reg;
 
-	/* Validate that there is only 1 CPU port with index A5PSW_CPU_PORT */
+	/* Validate that there is only 1 CPU port with index matching cpu_port */
 	dsa_switch_for_each_cpu_port(dp, ds) {
-		if (dp->index != A5PSW_CPU_PORT) {
+		if (dp->index != cpu_port) {
 			dev_err(a5psw->dev, "Invalid CPU port\n");
 			return -EINVAL;
 		}
 	}
 
 	/* Configure management port */
-	reg = A5PSW_CPU_PORT | A5PSW_MGMT_CFG_ENABLE;
+	reg = cpu_port | A5PSW_MGMT_CFG_ENABLE;
 	a5psw_reg_writel(a5psw, A5PSW_MGMT_CFG, reg);
 
 	/* Set pattern 0 to forward all frame to mgmt port */
@@ -1152,7 +1156,7 @@ static void a5psw_pcs_free(struct a5psw *a5psw)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(a5psw->pcs); i++) {
+	for (i = 0; i < a5psw->of_data->npcs; i++) {
 		if (a5psw->pcs[i])
 			miic_destroy(a5psw->pcs[i]);
 	}
@@ -1179,7 +1183,7 @@ static int a5psw_pcs_get(struct a5psw *a5psw)
 			goto free_pcs;
 		}
 
-		if (reg >= ARRAY_SIZE(a5psw->pcs)) {
+		if (reg >= a5psw->of_data->npcs) {
 			ret = -ENODEV;
 			goto free_pcs;
 		}
@@ -1226,11 +1230,16 @@ static int a5psw_probe(struct platform_device *pdev)
 	a5psw->dev = dev;
 	mutex_init(&a5psw->lk_lock);
 	spin_lock_init(&a5psw->reg_lock);
+
+	a5psw->of_data = of_device_get_match_data(dev);
+	if (!a5psw->of_data)
+		return -ENODEV;
+
 	a5psw->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(a5psw->base))
 		return PTR_ERR(a5psw->base);
 
-	a5psw->bridged_ports = BIT(A5PSW_CPU_PORT);
+	a5psw->bridged_ports = BIT(a5psw->of_data->cpu_port);
 
 	ret = a5psw_pcs_get(a5psw);
 	if (ret)
@@ -1275,7 +1284,7 @@ static int a5psw_probe(struct platform_device *pdev)
 
 	ds = &a5psw->ds;
 	ds->dev = dev;
-	ds->num_ports = A5PSW_PORTS_NUM;
+	ds->num_ports = a5psw->of_data->nports;
 	ds->ops = &a5psw_switch_ops;
 	ds->phylink_mac_ops = &a5psw_phylink_mac_ops;
 	ds->priv = a5psw;
@@ -1317,8 +1326,15 @@ static void a5psw_shutdown(struct platform_device *pdev)
 	platform_set_drvdata(pdev, NULL);
 }
 
+static const struct a5psw_of_data rzn1_of_data = {
+	.nports = 5,
+	.npcs = 4,
+	.cpu_port = 4,
+	.tag_proto = DSA_TAG_PROTO_RZN1_A5PSW,
+};
+
 static const struct of_device_id a5psw_of_mtable[] = {
-	{ .compatible = "renesas,rzn1-a5psw", },
+	{ .compatible = "renesas,rzn1-a5psw", .data = &rzn1_of_data },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, a5psw_of_mtable);
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index 9693f8503b0b..58690f5f3887 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -195,8 +195,8 @@
 #define A5PSW_aCarrierSenseErrors		0x924
 
 #define A5PSW_VLAN_TAG(prio, id)	(((prio) << 12) | (id))
-#define A5PSW_PORTS_NUM			5
-#define A5PSW_CPU_PORT			(A5PSW_PORTS_NUM - 1)
+/* Maximum number of PCS instances (excludes CPU port) */
+#define A5PSW_MAX_NUM_PCS			4
 #define A5PSW_MDIO_DEF_FREQ		2500000
 #define A5PSW_MDIO_TIMEOUT		100
 #define A5PSW_JUMBO_LEN			(10 * SZ_1K)
@@ -231,12 +231,27 @@ union lk_data {
 	struct fdb_entry entry;
 };
 
+/**
+ * struct a5psw_of_data - OF data structure
+ * @nports: Number of ports in the switch
+ * @npcs: Number of PCS connected to the switch
+ * @cpu_port: CPU port number
+ * @tag_proto: DSA tag protocol used by the switch
+ */
+struct a5psw_of_data {
+	unsigned int nports;
+	unsigned int npcs;
+	unsigned int cpu_port;
+	enum dsa_tag_protocol tag_proto;
+};
+
 /**
  * struct a5psw - switch struct
  * @base: Base address of the switch
  * @hclk: hclk_switch clock
  * @clk: clk_switch clock
  * @dev: Device associated to the switch
+ * @of_data: Pointer to OF data
  * @mii_bus: MDIO bus struct
  * @mdio_freq: MDIO bus frequency requested
  * @pcs: Array of PCS connected to the switch ports (not for the CPU)
@@ -252,8 +267,9 @@ struct a5psw {
 	struct clk *hclk;
 	struct clk *clk;
 	struct device *dev;
+	const struct a5psw_of_data *of_data;
 	struct mii_bus	*mii_bus;
-	struct phylink_pcs *pcs[A5PSW_PORTS_NUM - 1];
+	struct phylink_pcs *pcs[A5PSW_MAX_NUM_PCS];
 	struct dsa_switch ds;
 	struct mutex lk_lock;
 	spinlock_t reg_lock;
-- 
2.56.1

