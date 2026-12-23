Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060247;
	b=N6pTFdILkPUvXRYTPfOoQP3xu5MGLBDgEIvz49mLI8+C+nRceOces5fh8VzSXKtWmHet
	 7zygC0fTMGV1Gt23UkEre0thMaiCzKjJQ2zkrdXMhzB7CzXTfJ3PvG8vPFvBsqlGZsokY
	 Iwt5X5vw7jcg3ws23x26ZXiKkVp+02JEO2FsMLNcfM76TjZnGERdOUnIkXR+oqED5DgZo
	 Ua41ezE0D7l4AH8i72I7IWB0biE7+qS3faGsA0o1Z+y42+kXx3heMko4Ky3ePbn0dFuMv
	 AC4Iax8XoMgREO0uGYoRBa1e+I29twfgQtpjh0oLftWw8uU3ale6APaNys0XQVFqcVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I3Ny4D5VKEp7dtCpQerYk3C4GF2JiLCjVjMRyumbrXg=;
	b=jDk0uB7JfFjEGwUzYa4qhZJSoWU6pEIDaP26A434vlh2UaC3DHXjXX24fSXAxJEfGUyU
	 sgHjJbxR2CtOnxZA7m+sS4lvzI4R4Dng0fQwPhHk+pqeoNIUbOX7FdVrCXhLJv/x/0Pnc
	 HGLZD+VPlHVOtqfNUc8HuW3nVWkNkpixY9O/Nl/M7Cxav0X8V4FXALkeAg1GdHLLVPw03
	 RRd/hfyy+Jx+FjwyoSTvEKPWsqmJJNfjmG3EQGyvJCa4kLAT22NP7XicDT5ECRQdt3Xbe
	 dEh7HiNgQwl8xCb0AuuhO3NiUV+IUfu0eOdpm3z0G9TMBvjazsxs0LOaqg8KkuPMF4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b="O/GEhpIh";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0048606A33B
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 21:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0048606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=O/GEhpIh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18649765e9.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060244; x=1798665044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3Ny4D5VKEp7dtCpQerYk3C4GF2JiLCjVjMRyumbrXg=;
        b=O/GEhpIhgKJJpYB9BL/wEWOR9RoQtDxRtH7+6oqBn1Z5UOq92p9Na3OK74Jrh+UscX
         ZANcZx9LL4XAuqf3kW1dR/jMegPUu6l6vQnyE6d93IUhp7JpbqaTprhcd6rDU6ESY+ER
         0vwwWxWt6m+E3MlSEp1sucLi9EIXp66OPvZxDFz1Bvuou6iggkoL4SGyFLmV56L57FNO
         D4mQE5el6eJXB2SFKucPyS36fuZorSMQ5FpeJjNSqqsFbhJ1aR9VAt2ijow2FlWcJkCH
         kgxWETtGKbD6zblcsTzW78E7byxhZllRq1aH7K6/viy19jQkZ4Br44pAnHxMIjhq7udj
         erxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060244; x=1798665044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3Ny4D5VKEp7dtCpQerYk3C4GF2JiLCjVjMRyumbrXg=;
        b=w8Sgn/kXzlSP1iaGQYom/N1X1TXRq/mD9K6BbPSD6tPcTTAi+OARD1Qo6i9M33lP2T
         vn2EawL4p1/nvCwMmX0/bYqDIP5oOwIA0HdeQhpiiX844n23EPpC/ZihXd7BGVb1zD7X
         63fsu/tVSIdtH6sEY3t/fNYB+/wlUufF8dLrvJhmvw7EOD7a2TR61pyQBbyRypquyP+i
         //iCxrVCmzlQSyV7iLfitcQXGCrnj1V0cbeYy83Eg9fPO12mr5qlzvwg0bGnzTkPfjIr
         x08lgj4J1/UEQAoYYzxNvnsic1vJvYp8x2i9u2/cp7s7CFi1erByAbTcjYGlhk0LXhKQ
         ivsw==
X-Forwarded-Encrypted: i=1; AL+hErE41Yxa/6RkAgch/+R2l99tCUXHM3wPDjVlvZz8Ze5jxTK/UJBGPT4GRavE1wy0aPWif5oQVltafMUGzF8R7kxQdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGApl3CJoBRUoaI5XLibPRl87NemxSR9yt1fBjpaGOoGLBYutt0
	05NAVH1FroW4G1kfVIm1inWbL/quuRjutdQg5pD027Vs2sMy2JmSjECYUaTrtyhTLSA=
X-Gm-Gg: AZFdTZdIjSPN8dqAHmiZZRRmRlAV+dj4KTI/uBHQTvLwznCrkOzUi7U2hQSjgTJoQpH
	3iDVzsAtILQ7ia90LY/cx70S8iGMm3vNY4KJxJAnrxhoj5AhcVKDXmXBZRz567vX0uluUvUNvW1
	M9e0krnKXtoJTFYbY1Yvenb7PNcJDwkYg3mXQQfa59o18fa8sAIoUZo+1QQ1IiG5dRbnwMeLVzh
	Rxm4gunCcGfQsN1xCLclDSMO3huKKprvc4CfLgAw5ipYJl0P0njQLMXqZISD1BZqTxCoD7nocon
	AMRG2aIcHWvcQKot+EqDTmvlJZ7W14EUHQGRLUqK+BKqE2saEmfyk4PaLM02cMDWHe4L8ALCl7l
	64956TJQOMoYtn2sxgUaoQIH215mydjY3O9S7ctuKr79CgXmjaG7HShKibuFSozPHtcMDVqYLEC
	ZwpszdP+JZpswXbHJPONN0bO7N3Tk8qW/B3MB8WdNfUtkfmss9yUeC+Q1EiHzqQSS5Jq+9nbcX3
	VpfhMEaAa+FPcjKv9VAQplESUQLmI+Hxi5c1vdKK68ND1JT6eoQlv3EFbkptyVD9pX5El/Pl/b1
	ocMiE89F71K0WhPHTJ34OD7WqkxR+pfdxferXDdJf/d4R2a06XmBf63GfdETvGT6NOLw7DkkFnd
	VSAj81jChMOfk5L4TK+pp
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr98002825e9.22.1798060244269;
        Wed, 23 Dec 2026 13:10:44 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:43 -0800 (PST)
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
Subject: [PATCH 4/4] can: rcar_canfd: Add runtime PM support
Date: Wed, 23 Dec 2026 23:10:28 +0200
Message-ID: <20261223211028.286504-5-claudiu.beznea@kernel.org>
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

The controller is currently brought up in probe and kept running for the
lifetime of the driver: the RAM clock is enabled, the resets are deasserted
and the controller is put in global operational mode, even when no CAN
interface is up. Only the CAN clock is enabled on demand, in .ndo_open().

Add runtime PM support so that the controller is powered only while at
least one channel is in use:
- move the RAM and CAN clocks, the resets and the global controller
  (de)initialization to the runtime PM callbacks;
- call pm_runtime_resume_and_get() in .ndo_open() and pm_runtime_put_sync()
  in .ndo_stop(), so the controller is resumed when the first channel is
  opened and suspended when the last one is closed;
- as the interrupts are requested at probe time (with IRQF_NO_AUTOEN),
  enable the global interrupts in the runtime resume callback, after the
  controller was initialized, and disable them in the runtime suspend
  callback, so that the handlers never access the registers while the
  controller is in transient suspending/resuming states. The channel
  interrupts are already enabled only while the channel is open;
- take a runtime PM reference in .get_berr_counter and .do_get_auto_tdcv,
  as they may be called when the interface is down and the controller is
  suspended;
- use pm_runtime_force_suspend()/pm_runtime_force_resume() in the system
  sleep callbacks, and switch .pm to pm_ptr() as the PM ops now also
  contain runtime PM callbacks.
- while at it, adjusted the failure messages in
  rcar_canfd_runtime_resume() to follow the same pattern

As the hardware is no longer initialized in probe, set the driver data
earlier, so it is available to the runtime PM callbacks, and adjust the
probe message accordingly. As the controller is now suspended when the
driver is removed, drop the explicit global deinit and interrupt handling
from remove.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 171 +++++++++++++++++-------------
 1 file changed, 97 insertions(+), 74 deletions(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index 0b7e6ec00937..07227d75b393 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -1609,6 +1609,7 @@ static int rcar_canfd_open(struct net_device *ndev)
 {
 	struct rcar_canfd_channel *priv = netdev_priv(ndev);
 	struct rcar_canfd_global *gpriv = priv->gpriv;
+	struct device *dev = &gpriv->pdev->dev;
 	int err;
 
 	err = phy_power_on(priv->transceiver);
@@ -1617,10 +1618,10 @@ static int rcar_canfd_open(struct net_device *ndev)
 		return err;
 	}
 
-	/* Peripheral clock is already enabled in probe */
-	err = clk_prepare_enable(gpriv->can_clk);
+	err = pm_runtime_resume_and_get(dev);
 	if (err) {
-		netdev_err(ndev, "failed to enable CAN clock: %pe\n", ERR_PTR(err));
+		netdev_err(ndev, "pm_runtime_resume_and_get() failed: %pe\n",
+			   ERR_PTR(err));
 		goto out_phy;
 	}
 
@@ -1645,7 +1646,7 @@ static int rcar_canfd_open(struct net_device *ndev)
 out_irqs:
 	for (int i = 0; i < priv->num_irqs; i++)
 		disable_irq(priv->irqs[i]);
-	clk_disable_unprepare(gpriv->can_clk);
+	pm_runtime_put_sync(dev);
 out_phy:
 	phy_power_off(priv->transceiver);
 	return err;
@@ -1701,7 +1702,7 @@ static int rcar_canfd_close(struct net_device *ndev)
 	close_candev(ndev);
 	for (int i = 0; i < priv->num_irqs; i++)
 		disable_irq(priv->irqs[i]);
-	clk_disable_unprepare(gpriv->can_clk);
+	pm_runtime_put_sync(&gpriv->pdev->dev);
 	phy_power_off(priv->transceiver);
 	return 0;
 }
@@ -1905,8 +1906,15 @@ static unsigned int rcar_canfd_get_tdcr(struct rcar_canfd_global *gpriv,
 static int rcar_canfd_get_auto_tdcv(const struct net_device *ndev, u32 *tdcv)
 {
 	struct rcar_canfd_channel *priv = netdev_priv(ndev);
+	struct device *dev = &priv->gpriv->pdev->dev;
 	u32 tdco = priv->can.fd.tdc.tdco;
 	u32 tdcr;
+	int ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
 
 	/* Transceiver Delay Compensation Result */
 	tdcr = rcar_canfd_get_tdcr(priv->gpriv, priv->channel) + 1;
@@ -1936,9 +1944,15 @@ static int rcar_canfd_get_berr_counter(const struct net_device *ndev,
 				       struct can_berr_counter *bec)
 {
 	struct rcar_canfd_channel *priv = netdev_priv(ndev);
+	struct device *dev = &priv->gpriv->pdev->dev;
 	u32 val, ch = priv->channel;
+	int ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
 
-	/* Peripheral clock is already enabled in probe */
 	val = rcar_canfd_read(priv->base, RCANFD_CSTS(ch));
 	bec->txerr = RCANFD_CSTS_TECCNT(val);
 	bec->rxerr = RCANFD_CSTS_RECCNT(val);
@@ -2105,34 +2119,10 @@ static int rcar_canfd_global_init(struct rcar_canfd_global *gpriv)
 	u32 ch, sts;
 	int err;
 
-	/* Enable peripheral clock for register access */
-	err = pm_runtime_resume_and_get(dev);
-	if (err) {
-		dev_err(dev, "pm_runtime_resume_and_get() failed: %pe\n",
-			ERR_PTR(err));
-		return err;
-	}
-
-	/* Enable RAM clock */
-	err = clk_prepare_enable(gpriv->clk_ram);
-	if (err) {
-		dev_err(dev,
-			"failed to enable RAM clock, error %d\n", err);
-		goto fail_rpm;
-	}
-
-	err = reset_control_reset(gpriv->rstc1);
-	if (err)
-		goto fail_ram_clk;
-
-	err = reset_control_reset(gpriv->rstc2);
-	if (err)
-		goto fail_reset1;
-
 	err = rcar_canfd_reset_controller(gpriv);
 	if (err) {
 		dev_err(dev, "reset controller failed: %pe\n", ERR_PTR(err));
-		goto fail_reset2;
+		return err;
 	}
 
 	/* Controller in Global reset & Channel reset mode */
@@ -2170,32 +2160,17 @@ static int rcar_canfd_global_init(struct rcar_canfd_global *gpriv)
 
 fail_mode:
 	rcar_canfd_disable_global_interrupts(gpriv);
-fail_reset2:
-	reset_control_assert(gpriv->rstc2);
-fail_reset1:
-	reset_control_assert(gpriv->rstc1);
-fail_ram_clk:
-	clk_disable_unprepare(gpriv->clk_ram);
-fail_rpm:
-	pm_runtime_put(dev);
 	return err;
 }
 
-static void rcar_canfd_global_deinit(struct rcar_canfd_global *gpriv, bool full)
+static void rcar_canfd_global_deinit(struct rcar_canfd_global *gpriv)
 {
 	rcar_canfd_disable_global_interrupts(gpriv);
 
-	if (full) {
-		rcar_canfd_reset_controller(gpriv);
-
-		/* Enter global sleep mode */
-		rcar_canfd_set_bit(gpriv->base, RCANFD_GCTR, RCANFD_GCTR_GSLPR);
-	}
+	rcar_canfd_reset_controller(gpriv);
 
-	reset_control_assert(gpriv->rstc2);
-	reset_control_assert(gpriv->rstc1);
-	clk_disable_unprepare(gpriv->clk_ram);
-	pm_runtime_put(&gpriv->pdev->dev);
+	/* Enter global sleep mode */
+	rcar_canfd_set_bit(gpriv->base, RCANFD_GCTR, RCANFD_GCTR_GSLPR);
 }
 
 static int rcar_canfd_probe(struct platform_device *pdev)
@@ -2266,6 +2241,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	gpriv->pdev = pdev;
+	platform_set_drvdata(pdev, gpriv);
 	gpriv->channels_mask = channels_mask;
 	gpriv->fdmode = fdmode;
 	gpriv->info = info;
@@ -2377,10 +2353,6 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	if (err)
 		goto fail_dev;
 
-	err = rcar_canfd_global_init(gpriv);
-	if (err)
-		goto fail_mode;
-
 	for_each_set_bit(ch, &gpriv->channels_mask, info->max_channels) {
 		err = rcar_canfd_channel_probe(gpriv, ch, fcan_freq,
 					       transceivers[ch]);
@@ -2388,11 +2360,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 			goto fail_channel;
 	}
 
-	for (int i = 0; i < gpriv->num_irqs; i++)
-		enable_irq(gpriv->irqs[i]);
-
-	platform_set_drvdata(pdev, gpriv);
-	dev_info(dev, "global operational state (%s clk, %s mode)\n",
+	dev_info(dev, "probed (%s clk, %s mode)\n",
 		 gpriv->extclk ? "can_clk" : (info->fcan_pclk ? "fck" : "canfd"),
 		 gpriv->fdmode ? (gpriv->fd_only_mode ? "fd-only" : "fd") : "classical");
 	return 0;
@@ -2400,8 +2368,6 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 fail_channel:
 	for_each_set_bit(ch, &gpriv->channels_mask, info->max_channels)
 		rcar_canfd_channel_remove(gpriv, ch);
-fail_mode:
-	rcar_canfd_global_deinit(gpriv, false);
 fail_dev:
 	return err;
 }
@@ -2411,15 +2377,71 @@ static void rcar_canfd_remove(struct platform_device *pdev)
 	struct rcar_canfd_global *gpriv = platform_get_drvdata(pdev);
 	u32 ch;
 
+	for_each_set_bit(ch, &gpriv->channels_mask, gpriv->info->max_channels)
+		rcar_canfd_channel_remove(gpriv, ch);
+}
+
+static int rcar_canfd_runtime_suspend(struct device *dev)
+{
+	struct rcar_canfd_global *gpriv = dev_get_drvdata(dev);
+
 	for (int i = 0; i < gpriv->num_irqs; i++)
 		disable_irq(gpriv->irqs[i]);
 
-	for_each_set_bit(ch, &gpriv->channels_mask, gpriv->info->max_channels) {
-		rcar_canfd_disable_channel_interrupts(gpriv->ch[ch]);
-		rcar_canfd_channel_remove(gpriv, ch);
+	clk_disable_unprepare(gpriv->can_clk);
+	rcar_canfd_global_deinit(gpriv);
+	reset_control_assert(gpriv->rstc2);
+	reset_control_assert(gpriv->rstc1);
+	clk_disable_unprepare(gpriv->clk_ram);
+
+	return 0;
+}
+
+static int rcar_canfd_runtime_resume(struct device *dev)
+{
+	struct rcar_canfd_global *gpriv = dev_get_drvdata(dev);
+	int err;
+
+	err = clk_prepare_enable(gpriv->clk_ram);
+	if (err) {
+		dev_err(dev, "RAM clock enable failed: %pe\n", ERR_PTR(err));
+		return err;
 	}
 
-	rcar_canfd_global_deinit(gpriv, true);
+	err = reset_control_reset(gpriv->rstc1);
+	if (err)
+		goto disable_ram_clk;
+
+	err = reset_control_reset(gpriv->rstc2);
+	if (err)
+		goto fail_reset1;
+
+	err = rcar_canfd_global_init(gpriv);
+	if (err) {
+		dev_err(dev, "rcar_canfd_global_init() failed: %pe\n", ERR_PTR(err));
+		goto fail_reset2;
+	}
+
+	err = clk_prepare_enable(gpriv->can_clk);
+	if (err) {
+		dev_err(dev, "CAN clock enable failed: %pe\n", ERR_PTR(err));
+		goto global_deinit;
+	}
+
+	for (int i = 0; i < gpriv->num_irqs; i++)
+		enable_irq(gpriv->irqs[i]);
+
+	return 0;
+
+global_deinit:
+	rcar_canfd_global_deinit(gpriv);
+fail_reset2:
+	reset_control_assert(gpriv->rstc2);
+fail_reset1:
+	reset_control_assert(gpriv->rstc1);
+disable_ram_clk:
+	clk_disable_unprepare(gpriv->clk_ram);
+	return err;
 }
 
 static int rcar_canfd_suspend(struct device *dev)
@@ -2448,10 +2470,7 @@ static int rcar_canfd_suspend(struct device *dev)
 		priv->can.state = CAN_STATE_SLEEPING;
 	}
 
-	/* TODO Skip if wake-up (which is not yet supported) is enabled */
-	rcar_canfd_global_deinit(gpriv, false);
-
-	return 0;
+	return pm_runtime_force_suspend(dev);
 }
 
 static int rcar_canfd_resume(struct device *dev)
@@ -2460,9 +2479,10 @@ static int rcar_canfd_resume(struct device *dev)
 	int err, errors = 0;
 	u32 ch;
 
-	err = rcar_canfd_global_init(gpriv);
+	err = pm_runtime_force_resume(dev);
 	if (err) {
-		dev_err(dev, "rcar_canfd_global_init() failed %pe\n", ERR_PTR(err));
+		dev_err(dev, "pm_runtime_force_resume() failed %pe\n",
+			ERR_PTR(err));
 		return err;
 	}
 
@@ -2487,8 +2507,11 @@ static int rcar_canfd_resume(struct device *dev)
 	return errors;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(rcar_canfd_pm_ops, rcar_canfd_suspend,
-				rcar_canfd_resume);
+static const struct dev_pm_ops rcar_canfd_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(rcar_canfd_suspend, rcar_canfd_resume)
+	RUNTIME_PM_OPS(rcar_canfd_runtime_suspend, rcar_canfd_runtime_resume,
+		       NULL)
+};
 
 static const __maybe_unused struct of_device_id rcar_canfd_of_table[] = {
 	{ .compatible = "renesas,r8a779a0-canfd", .data = &rcar_gen4_hw_info },
@@ -2509,7 +2532,7 @@ static struct platform_driver rcar_canfd_driver = {
 	.driver = {
 		.name = RCANFD_DRV_NAME,
 		.of_match_table = of_match_ptr(rcar_canfd_of_table),
-		.pm = pm_sleep_ptr(&rcar_canfd_pm_ops),
+		.pm = pm_ptr(&rcar_canfd_pm_ops),
 	},
 	.probe = rcar_canfd_probe,
 	.remove = rcar_canfd_remove,
-- 
2.43.0

