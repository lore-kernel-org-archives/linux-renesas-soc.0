Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023756;
	b=NTMkojhdGMmWq1MyJS8SG5UgoU9HvUVmxmkEc0d8gimL19cE9Xrod3jpdkLRRwWyyIfh
	 t3KvWnqwPwHfDbzQeCDSKTAOZBgtS9R9BWSn//PiUGHdINCv/lSL+MB8udgFAN5Q2nCfJ
	 5C5fSeaI3zYXZ5WQqnjJxhU95Ax0N0PcjWgTcPZTEShOs3E8C6cNxjrdvpqQ88GWowte2
	 FO8bYWvSaFfoIJm6PijJ1vcXhmK2kMpgyGk39AJjKpo9kiaoJylZtKF1wACyy4RuP7XDI
	 +zpgetmwCxXHxIJcPmJcnboUFRzMqjtM3L88JKCZC5WoUSO2LJTldZSmJRgpC5e5fYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
	b=kIFVBKBzarGqSmqpbFNbv1OcPxAqeV3kjvzlSOEa1yXy737L0h/nmMXloTfu6EfWho92
	 6TyYVKwohAiOsbnFFcVIslRsfNKUeyRvjEuUek34DadEGYSJUIFKlbOPlfBI5E1TBKFj+
	 Ci/XwqGteL8iSaqdpVt78sBxIv+BLvPKSPF7P/s7Op1Sa1dwh/Fq6WGEm1t79IQU5mRFW
	 4q8SgFLAUsbcYBkbKhQnGW02WqCzmTHGh6LRLOUzLQ3oLtchcNmSAyEtdkm+X1NxCruiM
	 1iBG1+wwKuU340F4DAivpdH3m5m+YcvrmD0lQdlVuWu2kc2+4YhPDqxUelnaG5vT9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=m1o82adc;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954B4606A320
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=m1o82adc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so82572465e9.3
        for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 23:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796023754; x=1796628554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
        b=m1o82adcf05tz23B6PYBFGGi1eSt/jCHPepL5DaKRO7hetvSBCI3gAzAN90dVCvI90
         PkCYpIXbs2nnZKJ9NPr2aJ/JRE0Uk2qDwqaVfwaffdTPmQlBQnSH2z6qLWF3C1oU4l6C
         2J5ax75RuXBlDyB5dTinbdU9uY0nplzHCftcgEdGZ7cvj8WXEgkufqpazxySQCEg6hRD
         7B6zTeUNVKw/o0AM34ihKWNY0W152maHVm+PR+ocQ+0IAAaes/qZAg1/PwZtNPBhSZNH
         iigXQ/wXJm9PhVlqk1lDQFeKTs3mlNnzlC+AE+mgweM+LpccAaVrdmapik54xo4FbF3j
         Sd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023754; x=1796628554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
        b=smLN0MRXazjdUwZXi94uGn9kIhfOish4Vt/a/aiVrQBjI0SQJmbXqf415fO0HM6ZUZ
         llGXoq1ErHPYZrnFauaSWQhyZ1IVr1jI0BAMVziV0VnTGBfvgZmWm58d+IjFQ59/0vet
         MuIWFm97S9zCYpA4QdZONdqhXKWOf0iYIMoVNhLZxwHYwBvmypE7/TRLSIKekTT1aEzk
         Fp/g1n1FADJEeUsBwHJ1MD/2HTpM1NeTMaBkRYRJjJ1nkPk7QMV3QFMk2TeN7pN4kgbe
         Hi/8cm2I/ccLXrEP7PMlzOlcWuddWeMShP4iQjRi1zoHjdO1HX3smCuadejTWA0WBPi0
         xoyA==
X-Forwarded-Encrypted: i=1; AL+hErEJYUix7FYyF23tLx9R36eS/o+gWK6uBzSHFg7JrJ1uxjsADtOLWCDfcnWbygWw2d/Phj7nVeVzHLFCq5JlUoyYFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tTgoIaPxcaQ2cWTvZCDYlnxIXQYE4Eb4wPjJTzvDTVHfPgDba
	lMHgToFbznZEB5islE2tgKDJpChonlhxTmKYG7QgljSvvv4k78mqxzsoKzybkMyPx3g=
X-Gm-Gg: AZFdTZeoNJ0PMnLv0hk8+M/Uw43Bx5he3G0j1lK6VRPk+pHbkf3bDBDLMSFZx8/VtBn
	mXro6scbgh6wUyOUlqfLStYNNHttnsiM8H8qtRVmT8r0XlapfgwGTiLBIAAi1yLq+whNHeX6IMy
	JCebBbJm0k2oJ6pOWzlAKAVGZ/uFZ/ba9x3d5T9n/9WxRimHeNzlcsHWP1A3KXDfGCALZhRphn7
	KOGZQfRn0VTuQt3LK2YcUNoIGQCCOhjdRwdkJwh+O9BqVbwKxrDKQKNF5gzTOsoyYjzHPNjSS28
	eYU9i97knq7tXAiLGwpFh0oHCei01vdIt5j/OFwU4Ceu6sTDa5yPRfZuh3P4CRAs+j0Uhz/+yaS
	r2jfgaYnilnbKRP2sff0RwXBGPjazJ8WDgKusdd0LE8Gyw3nGuuOucQbsNb1K6upEGaGhizlV2H
	fKpVWy7EFxGbT0gPNIZDTtryoDfHhdIJ91pK/KCDHuuHyYS/cNQDjjI9Q8uuO9JbYKU1IPJPYot
	gRG3vLA4noSQZFY4sQGj/z3frpi9/63EAsO8rknKFYdQuyETGt/BuXAEPG8Oovvbfs9QFW7x+Em
	LGF0We35+P3H31QgJEvCHgecLtxX/+Afij0SeGbuJ4U0IeiJ8XMGX/Ibxp4rxa12QZTa
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bb8893014dmr653756435e9.23.1796023753753;
        Sun, 29 Nov 2026 23:29:13 -0800 (PST)
Received: from localtoast.corp.sigma-star.at ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm931224215e9.8.2026.11.29.23.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:29:13 -0800 (PST)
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
Subject: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
Date: Mon, 30 Nov 2026 08:28:55 +0100
Message-ID: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
X-Mailer: git-send-email 2.56.0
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

While this may be desireable for the default case, this device
(re-)initialization is also performed e.g. when changing the MTU
on a running device. An interface that has been set into
promiscuous mode (e.g because it has previously been attached to a
bridge), now silently drops out of promiscuous mode, but with the
IFF_PROMISC flag still set (leaving the bridge to no longer forward
frames correctly).

Make sure we honor the state of the IFF_PROMISC flag from the netdev
when initializing the ECMR.

Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
---
 drivers/net/ethernet/renesas/ravb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 641ad4054df4..d57230492e04 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -533,6 +533,7 @@ static void ravb_emac_init_gbeth(struct net_device *ndev)
 
 	/* EMAC Mode: PAUSE prohibition; Duplex; TX; RX; CRC Pass Through */
 	ravb_write(ndev, ECMR_ZPF | ((priv->duplex > 0) ? ECMR_DM : 0) |
+			 (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
 			 ECMR_TE | ECMR_RE | ECMR_RCPT |
 			 ECMR_TXF | ECMR_RXF, ECMR);
 
@@ -569,6 +570,7 @@ static void ravb_emac_init_rcar(struct net_device *ndev)
 	/* EMAC Mode: PAUSE prohibition; Duplex; RX Checksum; TX; RX */
 	ravb_write(ndev, ECMR_ZPF | ECMR_DM |
 		   (ndev->features & NETIF_F_RXCSUM ? ECMR_RCSC : 0) |
+		   (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
 		   ECMR_TE | ECMR_RE, ECMR);
 
 	ravb_set_rate_rcar(ndev);
-- 
2.51.0

