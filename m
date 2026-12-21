Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876048;
	b=yIwuG1wyApdN9bSnQVGFMIp8mM3ki/YYX+dBTapjvrbNaxVOlbxp9Y8NchQF5cM6qdlH
	 KMSyIFG1wD1nCun7fY2fWjnbHE9WDq0hWmm3GZaEk2DR5VmMPMrANBqSSmcVBwGuzJumg
	 SvjpE57HbRgqI6AkQv6lTGzqwWdqohqgS9BDHn2pGnUCNA3xJEmeK+z08kZ88gXTU7hxv
	 WtUf+/WOqUTgrQ/ZJCDQ3OskF/qEnvMhaDqQD/3xhZ4pz/oDgwJ7OC3B+fpvcqb5vlXfk
	 EW/tyfoPY7H//cwyMyPPzoOpF7Olhq118BFJ7/Y4dlUKoXq2kIEk0kGtqBn250LHzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
	b=uhmGkq6h8WuIF2eJrXS70aK+OJeHAl2xVTAP3nYNetFhiU7CQ7/vQjdwvHxyHekZWeOP
	 SEkG5jg7LQ7/bKxmFh9JVt7kuKamAoEa44m3A3mpqDzXyCphmn7zJsRA5C9WDQ1mMLwNT
	 qwZYOVqbmDPJIh7JqwLeqR1tinZ6dYxkvkfcd8FS8buw50RP4A37yJ6r+6lk/biZu3sYr
	 rSOJl2F64ph93BUGidZdX6ObY4CyTLzm2rGX5mp7Lv0Da5ql1sSSXpl+B59qujbc3QhDk
	 I5d6UESV8/gjWmu9solqzGcL7+qNSuvK7FQD8F9DJgXKi93mLHZGJ0gD/YY/JzeAbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EniZBUlm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6365607958D
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6365607958D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EniZBUlm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so449093f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876046; x=1798480846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
        b=EniZBUlmhY39lNg9cBpHaNrbPNoLZ8ka5bh38CCS6WeTfudw3ogwFBktKAL1S8P/80
         G8WkqTpKi23tV7+ZHbGlRAH9xAJyt139R3kgHZDBPDA6ZREfLI/0tl9E5ijNG2co2z91
         woHfcC5+GAvUoilVLItfBmXc+qy/f/9hLJUA2y5lfRm3x1T/J+9UMsSWG1zHlyA7QXaT
         Kc+32ZFHb3AL3uNX/NqcmJeLGt45XBnqtewCf45NXPOSK1r9/BzN+rpkuEr9DVOX7cjr
         t3UnEfb1MnZqinwhFGL1csTLptdpQ2PmjKu0koHAYa6mcJfp9pMVdmzL15tYaeNvvgR+
         EcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876046; x=1798480846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
        b=fNB+PFUCtVzHgZVi/htWKQMgxDjNs5WRyAdPOI85yQJ/WZ9Xq6BS2Ky9ydeDiH+nrt
         NmZHSwNphiNseaUR55R02dCwcowWaQ+OWFXzzHagMzKTe2Guu+RRymPN16byZGBsQUtn
         gPNkUgFm1yn0D+Z7veR2QknMgLzZ1uSFGOdZNtmTkg/UMZ2zP8L35yjUJKi4U2kObPS8
         cEib3TPwY0ABZKlVsX48E2XCFFD1FnEnqxz1BKG0N0PgKFUlUvzKCLtQtlVN5NCDbhrG
         /3RyVJUb7ae0DfrhJpUKW68IiW6Q2p2+57I4eYOyWrWjM3z4pWDChjbJAVz00SxFwd95
         BQlQ==
X-Forwarded-Encrypted: i=1; AL+hErE0uLareS3lG24MhYjIq+wDM/yF70+5ZhBP9/r+LiV92B8nWIEca+5jUPoJQIEdThI7/qbFXJZKO090oTobL9UzLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/6vHh6Nwy57ZKltRHbnQthkGYsnY6mAQka93/6kLIQbVNVizP
	/MS8mQhexOk22a+wa8E2ehFRjRBqD2iQb/KJSHUKccTkYOq9Tz1mlIKp
X-Gm-Gg: AZFdTZfAGkRpBGB3tntj5l+U8rfTE9H6UytMqD2v1CajXfstTrbhWsJbrjF/sPUqr/k
	8hr3I4wWTrZU15DENCOlwSQI1czfCwS0KosNEO4SickHv6vdr8EMPngPkd2Ra3pBZWh7YkTeclT
	4H7WAfc+j84MAmGz80mrTGtatIXUKUT2MfM6m+uMSu2kaYrxPUmL6LS10lKuEYymnMm5y/xx1tt
	Vcf9GQ4JkWwLg0T2qReNqYj5EIQG524ioJjgp6piNR3iqpIQ9m9vfkhm1OCxMf0w94yYo8pBgeJ
	oxLDZXuZ6GSvwKfDovvG9oQzeP+Tv8NDw0LtECUBmg3dL+Xm+uof48GM/zNW0+57y4/vG3KvMly
	kHef7N5uSxDRF33vtQuAxBsjoTODyvJcjY+dCJOSzed18ScbLAAAIgV7M11tftjsDhtCWw/tKxf
	Fe8y3oRXOWUqhnzAMZTibnVJJUkY3IS5p0YRMbkx9ule79lZcGepGQhqPpImF9sXbYtv7RzXBTs
	l2dCaMO9xYwHhyXD1guvlxkSvSMwWqfLsV5jB4zdO2B6SbHvE7joiF6QpNUDvIB9jQumrdg25XN
	LLnU1C3rsEA4f4kl+MV2M4FVFX1DnIOJAd/ZWNpEKnF/FZpbV2s2xD/Vx3jIvunQhopCs2Cfz9G
	0so2Z
X-Received: by 2002:a05:6000:22c4:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4eee4bf615amr11780586f8f.53.1797876045703;
        Mon, 21 Dec 2026 10:00:45 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:677:2b29:4c6:515b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm14704110f8f.19.2026.12.21.10.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:00:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	dri-devel@lists.freedesktop.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Biju Das <biju.das.au@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm: renesas: rz-du: rzg3l_lvds: Fix next_bridge refcount imbalance
Date: Mon, 21 Dec 2026 18:00:40 +0000
Message-ID: <20261221180042.1026724-1-biju.das.au@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Biju Das <biju.das.jz@bp.renesas.com>

The bridge core drops the reference held on bridge->next_bridge when
the bridge is freed. devm_drm_of_get_bridge() only provides a reference
owned by devres, so storing its result directly in next_bridge leads to
a reference imbalance and a possible use-after-free on unbind. Also,
devm_drm_of_get_bridge() is deprecated.

Switch to of_drm_get_bridge_by_endpoint(), which returns a bridge with
a reference held, to be released by the bridge core on free. Drop the
now unused <drm/drm_of.h> include.

Fixes: 7c4bda20eb0f ("drm: renesas: rz-du: Add support for RZ/G3L LVDS encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
index 99ad6445d359..9cfc753be62a 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
@@ -20,7 +20,6 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
 
 #include "rzg3l_lvds_regs.h"
@@ -223,7 +222,7 @@ static int rzg3l_lvds_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable Runtime PM\n");
 
-	lvds->bridge.next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
+	lvds->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
 	if (IS_ERR(lvds->bridge.next_bridge))
 		return dev_err_probe(dev, PTR_ERR(lvds->bridge.next_bridge),
 				     "Failed to get next bridge\n");
-- 
2.43.0

