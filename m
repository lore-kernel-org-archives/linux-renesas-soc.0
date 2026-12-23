Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060241;
	b=wRPdpj3V2c3psyi5V+ey8Oyp2+J1zsSnVfs/3S6GGfmta1CD5e9fX3sGDTAGj1kKlt25
	 hBh281CSaVZvnljI9XSBjpHGS2lMlyzS+HW6ykf5HZCYwBHTKHw/r/s7+2b1d7uB69zJG
	 wjCU2dkdFhzpY2IwQlqr5MghNNvxsOkDRT7THoZBJb1vylmSHV6ZTQ5HIi/Vvxj3NS2xT
	 nMQg7MjJ4MQpYteEBFtVkUoU8H0ARlsH6YYXR0Hwe+SVkSbXHLlmgIKO4Z/S2z6r9RTC2
	 266xjXWzuA4nkpnLSRgIU06WaNi8EZCUW1Y0DrxIdRpaiFod0O4J9XW7iT1M4jhTSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Em3Psu3vzOyo1HApQFMbudomwwcXKdK1SFJJQx9sbi0=;
	b=Eg0wy8fjFXJtPJV1kfT0mBa/N4afe1hhBb9g/MtsWxcIyx66MRinniqrBFZDHpqVyId4
	 KwUnU5iCpjgCBoaPjmZpDiNgvEVPe/CoS3w2xYa0Z5qakG+RYR/I/oDLU5pNAqaXy38np
	 I9RYI8efwY9oj0BVOqhNc0pPCY0/xzc3KP2pVkG5Hp/gHuWYh+7laUYDYjvpVmurMSVfa
	 kFyI7NOcc28an6BlfeveCRblbc9K5I3xGovElyNjs4NUZjFJa+SrbIOJ+tX1wGQSwa6Qc
	 SezxkwLVXh9s/ZZ0KXERmZXehC2g1YSmTWHAvHoJZitEQwvbdMvXrem5RnmW2gCmfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=egw6wc75;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4895606A333
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 21:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4895606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=egw6wc75
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so42845f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060239; x=1798665039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Em3Psu3vzOyo1HApQFMbudomwwcXKdK1SFJJQx9sbi0=;
        b=egw6wc75jZ3h0qZtLWCTmoq/HGTUD3IieFTQIegWMaESd6z+bUxgLCjT/sJPOIss0t
         dIuF75+8O3v+CuDwiqyEW+U9SFfSp0GHRdf7LAoXVt2YKlN7TRd3FMVunEIvqkN0WJyA
         3ThrQoDedZM+NMeZU5W9yXMaGU8XHbWSQRnSX01dnPzjq3f74wrux3GIM8MSkKNBlmsi
         MfPEkKqQOicdWjZYZ8Ywi0gUtCVdYtOQ0p+kxa9kZcxPuUjVX8iqIB0lUVYKhdAC+B4K
         XMyE9kGRCYyp6tokobb3YsOJZzJkhFNaNN3XB3mnhFVPBVQ+0ceq5l063N0eYXbVDV6L
         6+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060239; x=1798665039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Em3Psu3vzOyo1HApQFMbudomwwcXKdK1SFJJQx9sbi0=;
        b=JxXecuy4ZwHNWwh1iCtbBrRhfcAfEfsHdqwBbRpAOIiMOwqW178MtVM+12REfEBJPW
         WlVQgyeONWHGZz6iUrU1RQSOAav/Ko8xg23GjHaazE92mA2jmD2S9WEC/Z0ARN33RSV/
         xerv6H2N4rzDZAO0W3Fc40sKIKmGNq1WX4Ds2hP4EbStqq/6IVLI+QTB2GBvp+x1xAfa
         ANqbqt3cIvpf8PEwPW4hmCRYwGKsm47Ydu3xLvcT7h9naSiJdr099WeJt8VX8zoznydj
         iksB27w4pzRqF/bpSZ+IYG00aOAyGBzLKDOMpX415Om9oVINmQacfPdgnBFaEBesLtaO
         Rglw==
X-Forwarded-Encrypted: i=1; AL+hErEkTkapFCOMFpV088hH4UDtYGybljqMmm5oATMmljqcdfVtiZS2jSgHz9LduyGEXd1+Je/o34sWCP1219P+B310og==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPRhM/K/WlKjD99wK2QWFwr3Fb2zPkR3i/lAUOVauPk4fWaHIE
	nPZgvPuxxkqkIklXxgLG4foYfRtZxgQuJl5odEcNgKkNCLejsFv1lfwtReCWRIukOQ4=
X-Gm-Gg: AZFdTZeW8YdVOl2uKcIQ1b3xMkcnr72bZWHdALFDq4Qh9ADJfSsSAGgBYE3n8OiHjpY
	uFzlTbZx5RTKTaBsy6a70C4bQG8PkfZ3rqNbGDYuCwECONiptT2TqBx31eGivyUbM2jT7kDnTT3
	XdiV4kqsA6MgV/KcyHNJhq8qN83mnFcjp6NXEV6rPitp14SKIIou12s34LYwNXm7yKrD96LvctG
	oB3hYQ4PQIcUQdMFrfmcQsw71mVxvFjD8pBoobRh2Fe1xZvmUzJMSWJNNsMGfjiCj3xqnu8xUt0
	/SQiqg+Okic+f3iUD7ijD0cp0wWqnyzKyNJmBdQR42dk3OcGPD0qmJwIH/y7KxU/ywMT72HbVjs
	2DnpWbT1ax+rMrw2SE3gombc5SqGBuYypK6LrgBChiXV7JRdoprjiF0CebHaPe2GLXNZcc/qwV7
	SrwEChyoGEBPi6TS/lVUMMBJMglO4XQl2KczvfQKRCvpdBLvzJKMn5VqpzQeBINTAHnRVcPjmfa
	sdkeqpPoriB/FRo7dGlq1MO706c3CeihxjFyecbTCLeCcS4K4OvUl7t4cWb8IYIjIV+l3PGq8U0
	l9Vhq9Za/+Hmr88Xyt6p/u2xvfuShldRQTi1rcJyfPSZJygsXzb77CZ/THgeWYdNlDdfyWh+FsU
	z/UtultmNO+xTMm98CsCIJ9KX1+16l5bTHCBDBem1
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr7015169f8f.42.1798060239196;
        Wed, 23 Dec 2026 13:10:39 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:37 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 2/4] can: rcar_canfd: Enable interrupts only while the controller is in use
Date: Wed, 23 Dec 2026 23:10:26 +0200
Message-ID: <20261223211028.286504-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223211028.286504-1-claudiu.beznea@kernel.org>
References: <20261223211028.286504-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The channel and global interrupts are requested in probe with
devm_request_irq(), so they are enabled for the whole lifetime of the
driver. This causes two problems.

First, the global interrupt handlers access resources that are allocated in
the channel probe (e.g. the per-channel net devices and private data in
gpriv->ch[]). The global interrupts are requested before the channels are
probed, so there is a window in probe where the handlers can run while
these resources are not yet allocated.

The request_threaded_irq() documentation (which devm_request_irq() is based
on) states that from the point the request is made the handler may be
invoked, and that the driver must initialise its hardware and resources
before setting up the interrupt handler. This is not the case here.

Second, upcoming runtime PM support will power down the controller (clocks,
resets, global deinit) while IRQs are requested and enabled. An interrupt
firing in the runtime suspending/resumming state would make the handlers
access registers of an IP in a transient state.

To fix this and to prepare for runtime PM, request all the interrupts with
IRQF_NO_AUTOEN and keep track of them in flexible arrays in struct
rcar_canfd_global and struct rcar_canfd_channel, filled in at probe time:
- the per-channel error and Tx interrupts (on SoCs with multi_channel_irqs)
  are enabled in .ndo_open() and disabled in .ndo_stop() and on the
  .ndo_open() error path;
- the global interrupts are enabled at the end of probe, after the
  controller and all the channels were initialized, and disabled in remove
  before the channels are torn down.

The interrupts are still requested with devm_request_irq(), so there is no
change in the resource management.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 60 +++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 15 deletions(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index 9878b8e26831..d1e5222486d4 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -461,6 +461,8 @@ struct rcar_canfd_channel {
 	u32 tx_tail;				/* Incremented on xmit done */
 	u32 channel;				/* Channel number */
 	spinlock_t tx_lock;			/* To protect tx path */
+	int num_irqs;
+	int irqs[] __counted_by(num_irqs);
 };
 
 /* Global priv data */
@@ -478,6 +480,8 @@ struct rcar_canfd_global {
 	struct reset_control *rstc1;
 	struct reset_control *rstc2;
 	const struct rcar_canfd_hw_info *info;
+	int num_irqs;
+	int irqs[] __counted_by(num_irqs);
 };
 
 /* CAN FD mode nominal rate constants */
@@ -1620,10 +1624,13 @@ static int rcar_canfd_open(struct net_device *ndev)
 		goto out_phy;
 	}
 
+	for (int i = 0; i < priv->num_irqs; i++)
+		enable_irq(priv->irqs[i]);
+
 	err = open_candev(ndev);
 	if (err) {
 		netdev_err(ndev, "open_candev() failed: %pe\n", ERR_PTR(err));
-		goto out_can_clock;
+		goto out_irqs;
 	}
 
 	napi_enable(&priv->napi);
@@ -1635,7 +1642,9 @@ static int rcar_canfd_open(struct net_device *ndev)
 out_close:
 	napi_disable(&priv->napi);
 	close_candev(ndev);
-out_can_clock:
+out_irqs:
+	for (int i = 0; i < priv->num_irqs; i++)
+		disable_irq(priv->irqs[i]);
 	clk_disable_unprepare(gpriv->can_clk);
 out_phy:
 	phy_power_off(priv->transceiver);
@@ -1690,6 +1699,8 @@ static int rcar_canfd_close(struct net_device *ndev)
 	rcar_canfd_stop(ndev);
 	napi_disable(&priv->napi);
 	close_candev(ndev);
+	for (int i = 0; i < priv->num_irqs; i++)
+		disable_irq(priv->irqs[i]);
 	clk_disable_unprepare(gpriv->can_clk);
 	phy_power_off(priv->transceiver);
 	return 0;
@@ -1948,13 +1959,16 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 				    u32 fcan_freq, struct phy *transceiver)
 {
 	const struct rcar_canfd_hw_info *info = gpriv->info;
+	unsigned int num_irqs_per_ch = info->multi_channel_irqs ? 2 : 0, irq = 0;
 	struct platform_device *pdev = gpriv->pdev;
 	struct device *dev = &pdev->dev;
 	struct rcar_canfd_channel *priv;
 	struct net_device *ndev;
 	int err = -ENODEV;
+	size_t size;
 
-	ndev = alloc_candev(sizeof(*priv), RCANFD_FIFO_DEPTH);
+	size = struct_size_t(struct rcar_canfd_channel, irqs, num_irqs_per_ch);
+	ndev = alloc_candev(size, RCANFD_FIFO_DEPTH);
 	if (!ndev)
 		return -ENOMEM;
 
@@ -1968,6 +1982,7 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 	priv->transceiver = transceiver;
 	priv->channel = ch;
 	priv->gpriv = gpriv;
+	priv->num_irqs = num_irqs_per_ch;
 	if (transceiver)
 		priv->can.bitrate_max = transceiver->attrs.max_link_rate;
 	priv->can.clock.freq = fcan_freq;
@@ -2000,13 +2015,15 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 			goto fail;
 		}
 		err = devm_request_irq(dev, err_irq,
-				       rcar_canfd_channel_err_interrupt, 0,
-				       irq_name, priv);
+				       rcar_canfd_channel_err_interrupt,
+				       IRQF_NO_AUTOEN, irq_name, priv);
 		if (err) {
 			dev_err(dev, "devm_request_irq CH Err %d failed: %pe\n",
 				err_irq, ERR_PTR(err));
 			goto fail;
 		}
+		priv->irqs[irq++] = err_irq;
+
 		irq_name = devm_kasprintf(dev, GFP_KERNEL, "canfd.ch%d_trx",
 					  ch);
 		if (!irq_name) {
@@ -2014,13 +2031,14 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 			goto fail;
 		}
 		err = devm_request_irq(dev, tx_irq,
-				       rcar_canfd_channel_tx_interrupt, 0,
-				       irq_name, priv);
+				       rcar_canfd_channel_tx_interrupt,
+				       IRQF_NO_AUTOEN, irq_name, priv);
 		if (err) {
 			dev_err(dev, "devm_request_irq Tx %d failed: %pe\n",
 				tx_irq, ERR_PTR(err));
 			goto fail;
 		}
+		priv->irqs[irq++] = tx_irq;
 	}
 
 	if (gpriv->fdmode) {
@@ -2184,6 +2202,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 {
 	struct phy *transceivers[RCANFD_NUM_CHANNELS] = { NULL, };
 	const struct rcar_canfd_hw_info *info;
+	int num_global_irqs = 2, irq = 0;
 	struct device *dev = &pdev->dev;
 	void __iomem *addr;
 	struct rcar_canfd_global *gpriv;
@@ -2242,7 +2261,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	}
 
 	/* Global controller context */
-	gpriv = devm_kzalloc_obj(dev, *gpriv);
+	gpriv = devm_kzalloc_flex(dev, *gpriv, irqs, num_global_irqs);
 	if (!gpriv)
 		return -ENOMEM;
 
@@ -2250,6 +2269,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	gpriv->channels_mask = channels_mask;
 	gpriv->fdmode = fdmode;
 	gpriv->info = info;
+	gpriv->num_irqs = num_global_irqs;
 
 	if (of_property_read_bool(dev->of_node, "renesas,fd-only"))
 		gpriv->fd_only_mode = true; /* FD-Only mode for CAN-FD */
@@ -2313,40 +2333,44 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	/* Request IRQ that's common for both channels */
 	if (info->shared_global_irqs) {
 		err = devm_request_irq(dev, ch_irq,
-				       rcar_canfd_channel_interrupt, 0,
-				       "canfd.ch_int", gpriv);
+				       rcar_canfd_channel_interrupt,
+				       IRQF_NO_AUTOEN, "canfd.ch_int", gpriv);
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				ch_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = ch_irq;
 
 		err = devm_request_irq(dev, g_irq, rcar_canfd_global_interrupt,
-				       0, "canfd.g_int", gpriv);
+				       IRQF_NO_AUTOEN, "canfd.g_int", gpriv);
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				g_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = g_irq;
 	} else {
 		err = devm_request_irq(dev, g_recc_irq,
-				       rcar_canfd_global_receive_fifo_interrupt, 0,
-				       "canfd.g_recc", gpriv);
+				       rcar_canfd_global_receive_fifo_interrupt,
+				       IRQF_NO_AUTOEN, "canfd.g_recc", gpriv);
 
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				g_recc_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = g_recc_irq;
 
 		err = devm_request_irq(dev, g_err_irq,
-				       rcar_canfd_global_err_interrupt, 0,
-				       "canfd.g_err", gpriv);
+				       rcar_canfd_global_err_interrupt,
+				       IRQF_NO_AUTOEN, "canfd.g_err", gpriv);
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				g_err_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = g_err_irq;
 	}
 
 	err = devm_pm_runtime_enable(dev);
@@ -2364,6 +2388,9 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 			goto fail_channel;
 	}
 
+	for (int i = 0; i < gpriv->num_irqs; i++)
+		enable_irq(gpriv->irqs[i]);
+
 	platform_set_drvdata(pdev, gpriv);
 	dev_info(dev, "global operational state (%s clk, %s mode)\n",
 		 gpriv->extclk ? "can_clk" : (info->fcan_pclk ? "fck" : "canfd"),
@@ -2384,6 +2411,9 @@ static void rcar_canfd_remove(struct platform_device *pdev)
 	struct rcar_canfd_global *gpriv = platform_get_drvdata(pdev);
 	u32 ch;
 
+	for (int i = 0; i < gpriv->num_irqs; i++)
+		disable_irq(gpriv->irqs[i]);
+
 	for_each_set_bit(ch, &gpriv->channels_mask, gpriv->info->max_channels) {
 		rcar_canfd_disable_channel_interrupts(gpriv->ch[ch]);
 		rcar_canfd_channel_remove(gpriv, ch);
-- 
2.43.0

