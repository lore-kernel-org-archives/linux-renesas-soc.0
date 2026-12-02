Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204057;
	b=tKRiw0LNUGQGXAe6wgWpBVuz95G9JANgNPP4Kvop7o/SvjtKtQbKBag1pwOj7aI8z+sC
	 Owp1GBAOOJd0NkbRXZH2Ilmh18wBBA6dM1OfvU0sqBmZX+zbEHScpuRk+LUcFyInZILwT
	 yZIXmSrJLmysxM5AhXGQTMykhBDzYELqXOVGV/lh/lZkJOum6wHQNkLksm72ej36YObub
	 0GkmFmzRnwTu4BYAx5J/UO71DvMgzkexNTVGZw6Y2wuh0DgJZFaseiMXPgzme5vDhGzlb
	 wHu6FZMckk7BGHMm8LXrGYTq5c8DCIPnOv8o8FSmhYJ2qh5Cb1WYIadI2FsME3k8/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=seAq4YFFklmJ/gQT7ujiR1/6HPEF3nG2atUav5hwxmw=;
	b=sC/x34ACrZDVo6onbKhAfLFIkbBT3QECbVo546TmFNKtOnu/Zl7/4dGg982WyWpxhski
	 cqRnvc/K7jCadRmfW8vTTTlMHNOkwqzxDSmRjBdmcZbT2AxHfpJRCrxgkNTHRtxrMOan0
	 RlL5SDNwVS1eiqt6huyb2tOuCOjYjtUyOmGvB81evPDvWqRpFGlCzPFabFoWEBEPdUm8R
	 1JYwvifQ7H65kHWa4ycNOVQ6XRTO3iO8qwJ1LwWnwO1KLRBvJqLOL+gsNC/aEnGRaAf1S
	 2hoXk2tVOXBYprPcCgkTsWcK+iYgQHsJYuM7d90l2ao7cDtoslZ3u1i3PysO9znAuXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7OJl+ng;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E93606A693
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E93606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7OJl+ng
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8225311f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204055; x=1796808855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seAq4YFFklmJ/gQT7ujiR1/6HPEF3nG2atUav5hwxmw=;
        b=W7OJl+ng1UKcc4T1y+zKi4I/zpgPkdFFg2mo5U4uzXw+5UTqc9BbRIVGIYHY2oVPVd
         FuxuXWbLfLol4iWf1qfi8IR2TcdNU5ovoSLL2f5758kKHCAYDK2k5DVSdVjXFpIgwDtc
         EbioVqZ1QHfcgpTzyRh5S/VDiipsn3yCQiGKEVnyFGe0wiPdsvb0hZM9UncQce4UoZLi
         XJMekc4TT5jIfDH+GlHDM3w2X/xGcnaSA3Q/54xcPPC2t01Lh71GpSMIf6cTLE6rTl1t
         JbDHZdOUMFRmeYYc8kC5w9/t+7zONB97p5nu28wClM8qB8MFfbYePGqTReGlcq0GZu/+
         rkTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204055; x=1796808855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seAq4YFFklmJ/gQT7ujiR1/6HPEF3nG2atUav5hwxmw=;
        b=wYtDqBNULS+hLgy5+Nsjz8/cjryKEYIw8icRbGn0bl4DICVran2cgHFc+T9NM8h7xw
         GrWd7yffNeuocFbfFLT2/ILZ0KT1nK8qcXTnIKcKyC6BtymgOydKTkAC1/Sp1QHBnfxZ
         U8Fwo3ZID6WROALYZSNabbhAEElRmk3O4S9FCLVc5ulOKIW1IJue1//QENKLYNcsLA5u
         WZBjaF48EdJwrKOjSXwSzABFl+mR5q64ZcFlj4KDDnH4gp67/RndxrJJnnqdeqLOEEg3
         TKZUz1FCMLnEOndWOs8Si1u7dexjIvv3UruohgUcJEDJkEXjFAWbPZxLoZYb7mbC2E0B
         Xktw==
X-Gm-Message-State: APuU4Z80P4jjDfqWS6ih7LQveD3KjQX3/2kEUpBOkcg19MYC3WGjqule
	cwbVH5gLvZTsOM8LAL1RWpQKRfLKDRcYImOBNkntKpBR2cpkOeKUP4yC
X-Gm-Gg: AZFdTZeCzvbAVOTW1/7NPabhNTj7PUOjCrE1qK9fWtz1LySoWyeyp2yL8x/+m7y38pe
	YLbTAYmnJYzM1z98hV0ZXYIJRCs0ciqyBW50yv/7/I9hZuZEGRUBwfz7rRFk3keKW4leeabfX+i
	aF0EFk/nbyx/xztTGVS0kHLV2aRrQ5LxfejNDKZ62r+rs5dKhddzCxToXahDQu8LlMdXca5oznQ
	g6Mt08iPx3FPx9XYM3w+fQHK0nAdwZiF7BwdRHlBErBG1Ahdq+/ECVDAgX/xucUHwY2VYq0oLCr
	E1nQ73PHVt33yqG7mTI05FLBfntxT+axyLijkMKA1Bif5KRqD2UNHmn+yc6r9Ui8rWQmv/Qr9l/
	utOnX8At6GjZZQvLQDsyDQvVtVOeZgpWSJb0J28VPb2SvEnlN2OrAr8scVSIVq9UD9F/Px8pB+l
	DlzBg/epd54WQWRJ7NdN9lGvMadlawcaE5OD1V1YB738tCqpiRAIKTeNdTs+DJrkxj+EInaFGY+
	XkgvY2bR5AKWLBleG+J/5drqm97RCQWnSACwfYv3HzvRfAf3AVy3KIibCCwcYtcAhxGBAe1xoKc
	k9o7cKnK8yh2nvGGrNiKrhiyzJRvt1O+gRuw89wvTa6CpvzCv77tSBTmuQM695W759RlWpplVte
	6zbCWr9BOxUJxTGKA9Urth3S0rZqdN9nWVlLlbs/Efyxg9OA6mYIf/JJaIFzvOCzpqCx818UAE1
	U=
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr813294095e9.13.1796204055233;
        Wed, 02 Dec 2026 01:34:15 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:14 -0800 (PST)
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
Subject: [PATCH net-next v6 08/15] net: dsa: rzn1-a5psw: Add support for optional reset control
Date: Wed,  2 Dec 2026 09:33:49 +0000
Message-ID: <20261202093357.15693-9-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add support for an optional reset control to the RZN1 A5PSW driver.
Obtain the reset line using
devm_reset_control_get_optional_exclusive_deasserted() during probe
to ensure that the Ethernet switch (ETHSW) block is properly released
from reset before initialization.

This change prepares the driver for use on Renesas RZ/T2H and RZ/N2H
SoCs, where the ETHSW IP block is connected to a dedicated reset line
that must be controlled by software.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added RB tags
v1: https://lore.kernel.org/all/20251121113553.2955854-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 4925d24ec2a3..038b6b963761 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -15,6 +15,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_mdio.h>
+#include <linux/reset.h>
 #include <net/dsa.h>
 
 #include "rzn1_a5psw.h"
@@ -1210,6 +1211,7 @@ static int a5psw_pcs_get(struct a5psw *a5psw)
 static int a5psw_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct reset_control *reset;
 	struct device_node *mdio;
 	struct dsa_switch *ds;
 	struct a5psw *a5psw;
@@ -1247,6 +1249,12 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset)) {
+		ret = PTR_ERR(reset);
+		goto free_pcs;
+	}
+
 	mdio = of_get_available_child_by_name(dev->of_node, "mdio");
 	if (mdio) {
 		ret = a5psw_probe_mdio(a5psw, mdio);
-- 
2.56.1

