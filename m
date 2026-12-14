Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236664;
	b=C4ByWtmHWjfy4mF41JrxToFQRx3z6/DaajhROcEdyYKfP75ppAR3VL6HRLqg4Gy16fXl
	 qzoXVqffHMCSzzvKwoA0qAdyfLqLJcr/l/c0BJgikIQES6U4Ju3jjpipapL1k1rQHlyXh
	 KieJLAi6wUEIATP/JmUJIWxoPmMcByyO1AZpFsXTc362Oahu7i/OE5SxltxYXZyXp2VUo
	 hAmXQMCFRErA6X+brrLsAFR/oOkK9cfebsujF3hQdnNEEodDr5ivK6uQdqsFTvqvBY+YK
	 0BaPnjUGfQUfPqqfSzPUYIS78SffWCIQilL2Dn834WnxYA9nNvBI93gV8e2S4ARgRLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
	b=cMmSvwzNipRiytIduFMNsZSuX4EusbdLU76paWULaFsOr/N4czDmjQje1LosDuuhYAVS
	 TnYLseXkDvaFaNg5KvxUhcWi1sK6pSFiD27syX2Nj2D9EGk47wHfDQ9UY8b8zFE3ZOWWj
	 WdshR7yl1rGDncTDkrc5kGft1sr07f5P9Xl3eEE/PfEUTRK9bKk5Fy33scaLu7Xi78113
	 WsB1ZYz96wnqanfWx02alfIwrvrs92Gg4JtNI2pjBiAnW4OhcciZ82G4ZEhot1bH4UfDg
	 c3EymX+SFVtKmg93omQ4DztjbjCKuw9gfssKMUZtqZvvKe42CTRU0IM7qUk/8dkqulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b="F50ZrjP/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD29606A327
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 08:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD29606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=F50ZrjP/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so37204535e9.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 00:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1797236662; x=1797841462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
        b=F50ZrjP/ca1S2U/0wkVvFQF+VGexHrJ+Xx0Ib6qzFwZmSuX8VbjpZX9VfGUMId2wYv
         c3rIOrVgrbjfMtPVmIhKBGy0ubINnmFJYrTrLAT1SwP1HfljW4DVlU9YLX54VtKstSj8
         qDp8IB+ql4qnD4IXDfSyrQyTsnpwdaZsKK1c0f+SyifGYvjSstPvfBM2n84d91B86B1J
         GQtAXViM8V33mTBUNY/S5OnEWOd7i/q+m05FKvMfxkxv3rP6CQPG+Zthbz2Y5ZPh1qmM
         HTePLcef9iLxfDh2SnhyO1uuaHKWpx2ZXwy9Yw9mBynP/lMXMV2nqnXt1CywNqxMoknd
         93Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236662; x=1797841462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6TOkXvHzMsXR6cKy09z+OkUJIo5liCt4X9YdDCVEBk=;
        b=IiOjlCdO7zU+pphfcFpzqArulQEV+YVxX125l9sSiNA92/vV0RLFJ1j4grpjgx0uTv
         KsQEsMmYWNsiQP3ft2w0dQMY7YFz3IVymaR8RBcpWj169vmb/hDCd4mddltKr72cv/lc
         G14CylBI2zBV/9P9ANWTmT0RRvqmefY+lpa2G+Fa+gJN7NPDK6oNsVLwY9+8gFCJEIId
         leE7y5Y3jHSqp/lq1uD775xwuuzaNAAPJx/t8ra+ew/BhlWtIy3qa6da8IiTCOoYmUBP
         ImKH9eq2wa/2HD0YAB1DRlgNG+Ol5FqINQvKh+stLhsm04LcsTrYXRbbKVdKDNjbed44
         oY2w==
X-Forwarded-Encrypted: i=1; AL+hErF+Vm9BrqUtUscYSTY9Bwnad0Kx2e0rJSpnglKGm21uYV0+aKjAYtOc2Hv3HGhHj1LGKztOUqcLJBhUR96MczJw3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8hJUGFZmnw+xTQQnlxQCRGLtfcHhGCDCV8CHXIshKWo46tYjWP
	v1LH6/vd3nsG+zlNr6tRgXj1UVNFxulcKfha8RyQ4psEtSCGPbon/xrTiMZouQjht9Z9COEhsGm
	8NjTma2mZiQ==
X-Gm-Gg: AZFdTZdB4UG/QndTo1oAuZmXkJqTd9SNoRTu9jio9+hz7iUnFNkzOnX8nZV/t4FE19A
	/MkkYO6Q2BaXqYQgG1ab8C1NzbXkc3Ti3jsv//Bix2OUQVnFc1lq/k98b/oJqbBZGGu4sgBXDVK
	u0df3/TbuLNDz95xMHf9WAfgGDXSU6+dSqs195YbR12Ql52QaiXEO3X4a8artgh5gzctbyXOuDk
	axI0ZFi25+Lzy12Jq8RHtt3powLSqvZL2aU4dVNBuIsvzBzUEJetw6DtxdjIVzdc85hlS1c/Jko
	7BxyNAx5X1OO7bNF+V+64y50Z2WifCIg9X/0pZXfu1uFRMk/sYWy8Nse338cYADe4PAczLKYhxY
	Vss4ViWVGCVIVhXJTVfW2RU9zvdVFVMYO+9kSKliX64UAhZLzWD9OKUskMQBf0waghObvTd/5rb
	CYJEmMYkr7pHAxErqcwr6I0mvfoePUVaXBk6xVu4WMeZGVdKEHOwdkmtTM12s/HzW0DmrHTZtwa
	6Bk8wjJA4aAlgHkK/UFZacvDa8i8cUQ4HCaKcJyxARmrY47q1+dqMUxqKGQUynUqMJWk6KYJNM4
	MxE3gvTu4hNsLy0nMWxTxi+0xeKMsBGtqXfTZrOuvheBRPh+z9YnsW++3SuzLGtozFSHopZGXxy
	581EUsSKpgGbYCQ==
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr49764025e9.14.1797236661643;
        Mon, 14 Dec 2026 00:24:21 -0800 (PST)
Received: from localtoast.corp.sigma-star.at ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm181754245e9.2.2026.12.14.00.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:24:21 -0800 (PST)
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
To: paul@pbarker.dev,
	niklas.soderlund@ragnatech.se,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	upstream+netdev@sigma-star.at,
	David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Subject: [PATCH v2] net: ravb: Honor the promiscuous mode state on device re-init
Date: Mon, 14 Dec 2026 09:22:40 +0100
Message-ID: <20261214082240.24812-1-david.oberhollenzer@sigma-star.at>
X-Mailer: git-send-email 2.56.1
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

When the device is initialized via ravb_emac_init, called from
the ndo_open implementation, the ECMR register is initialized
with a configuration that has the promiscuous mode bit cleared.

While this may be desirable for the default case, this device
(re-)initialization is also performed e.g. when changing the MTU
or ring params on a running device. An interface that has been set
into promiscuous mode (e.g because it has been attached to a bridge),
now silently drops out of promiscuous mode, but with the IFF_PROMISC
flag still set (leaving the bridge no longer forwarding frames
correctly).

For ravb_resume(), this has already been fixed by calling
ravb_set_rx_mode() after ravb_open().

By moving that rx-mode call into ravb_emac_init() instead, we can
also fix the configuration change cases.

This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

Fixes: 3d6b24a2ada3 ("ravb: Update ravb_emac_init_gbeth()")
Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
---
Changes in v2:
 - Move the ravb_set_rx_mode() call into ravb_emac_init() instead
   of fixing all register init variants
 - Document where this was discovered/tested
 - Add a Fixes tag
 - Fix typo in the subject

---
 drivers/net/ethernet/renesas/ravb_main.c | 27 ++++++++++++------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 641ad4054df4..bad456fcc8d0 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -597,6 +597,18 @@ static void ravb_emac_init_rcar_gen4(struct net_device *ndev)
 	ravb_emac_init_rcar(ndev);
 }
 
+/* Update promiscuous bit */
+static void ravb_set_rx_mode(struct net_device *ndev)
+{
+	struct ravb_private *priv = netdev_priv(ndev);
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	ravb_modify(ndev, ECMR, ECMR_PRM,
+		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
+	spin_unlock_irqrestore(&priv->lock, flags);
+}
+
 /* E-MAC init function */
 static void ravb_emac_init(struct net_device *ndev)
 {
@@ -604,6 +616,8 @@ static void ravb_emac_init(struct net_device *ndev)
 	const struct ravb_hw_info *info = priv->info;
 
 	info->emac_init(ndev);
+
+	ravb_set_rx_mode(ndev);
 }
 
 static int ravb_dmac_init_gbeth(struct net_device *ndev)
@@ -2322,18 +2336,6 @@ static struct net_device_stats *ravb_get_stats(struct net_device *ndev)
 	return nstats;
 }
 
-/* Update promiscuous bit */
-static void ravb_set_rx_mode(struct net_device *ndev)
-{
-	struct ravb_private *priv = netdev_priv(ndev);
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->lock, flags);
-	ravb_modify(ndev, ECMR, ECMR_PRM,
-		    ndev->flags & IFF_PROMISC ? ECMR_PRM : 0);
-	spin_unlock_irqrestore(&priv->lock, flags);
-}
-
 /* Device close function for Ethernet AVB */
 static int ravb_close(struct net_device *ndev)
 {
@@ -3278,7 +3280,6 @@ static int ravb_resume(struct device *dev)
 	if (ret < 0)
 		goto out_rpm_put;
 
-	ravb_set_rx_mode(ndev);
 	netif_device_attach(ndev);
 
 	return 0;
-- 
2.51.0

