Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372410;
	b=FoYbIxiHZmfsxcT3L0PXF3TCl0ntNGK3tjO74S8B4XC9k2E/hm+1R/j9irzojpT+Zv31
	 0Cf6cm5e1wgMMESn49j9xE1v9wRE7pM6HXaZZTcbFS6ZOSum/JkNlaVPAtwVGg6cwzhR0
	 0Vf5UpLLoelODpxNdDsUrUDx8hDat+lQBxQyfYX6zG5FNX/Mohf+gVOkmQAZnZIp6QoaD
	 3/7VQCBubAUpTL9kvPRxM/G67422DwOXKA8TCgXlfDnKVVb9oJLu3lqG2cqgF3HEjxmsE
	 FxuxhX+DJobxtmrEqV5QEHRaTUf0+UgBFWg1mICguMGwYjf9AoCGKniZjEMT8dDeASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372410;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QCOczIPA4JOGFhThlaW7wYEXjgff0F5PCXcV9joo2Qc=;
	b=4hzGbLO4QwYBG/KiWGFftI2cmEOF4Fvh1kNf4cBDf9nXdrNqMq9leLwxe6UE/07ekaNT
	 wh0SepnPkNmeeCIbHP4X+Xg1BmUlwcvc6+RbbJg9D3huPqr3i5PCYrahNEdXBxxMLZoVS
	 /9NwpIr/SOib++6laahONCnbfoDaEO0lQrOYdn98R3T6OQs5ywIhmnqUMB0VsJI2CI28W
	 M6VMfvr3Gj1exWfLbDM4cCesxRqc3D0fqBfDfHMiPg3Sik31DkHRQ6m19wFI7v8D+nlhm
	 vdZ+mqhNRwqra3UNpiNiW/UcnQ9bVxM4VGqiEcokE0hm5pm4hIduE9XfHxwYVis5lFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LC3Cli2O;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0017606A333
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 08:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0017606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LC3Cli2O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=QCOczIPA4JOGFhThlaW7wYEXjgff0F5PCXcV9joo2Qc=; b=LC3Cli
	2OVf5KIxqTx5pKN6yqLzEJx/j0Vu01jVrAyhFIGVwMPpX5G6PaD0wTgP9yseNOLZ
	K129W6k0pAt6lXxi1k9wtQIfrxpFmb2ptTBrPP7m4PrCruldk0HXQgZNGCvQ0gCs
	kR5q1OLgjHrmlBkqucog6t0mKK2k2hVIqX//5vMXvsJZ2031JnIhLgxNKDS9SBWA
	uTTVieWGeHhL2DeomvPxUfIPf68ISskfsjPzoesK2KbZFgcUVsUaAWDdqjcu+KjW
	nceonikVXKi0N11FgQcsv7cKthVQqmiKD3DZ2NITPO3UVeWrjWOgG9fHfpWjeIQK
	4lWfU1po1jSSjJmA==
Received: (qmail 622782 invoked from network); 4 Dec 2026 09:20:06 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 4 Dec 2026 09:20:06 +0100
X-UD-Smtp-Session: l3s3148p1@FWwii8phrrIujnsU
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 2/2] watchdog: renesas: add support for R-Car Gen5 SoCs
Date: Fri,  4 Dec 2026 09:19:51 +0100
Message-ID: <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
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

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
 drivers/watchdog/renesas_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/renesas_wdt.c b/drivers/watchdog/renesas_wdt.c
index d9760f2a3b23..d88ffdeda0c7 100644
--- a/drivers/watchdog/renesas_wdt.c
+++ b/drivers/watchdog/renesas_wdt.c
@@ -327,6 +327,7 @@ static const struct of_device_id rwdt_ids[] = {
 	{ .compatible = "renesas,rcar-gen2-wdt", },
 	{ .compatible = "renesas,rcar-gen3-wdt", },
 	{ .compatible = "renesas,rcar-gen4-wdt", },
+	{ .compatible = "renesas,rcar-gen5-wdt", },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, rwdt_ids);
-- 
2.53.0

