Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419745;
	b=oncgGaFhTSMGyD7jdSHT8nBEmWd6aU7WV+8rokdtWHYA82pM4FGgrAPa5gErvUaNw3ES
	 mEa5YNBw7Jj61SGQYkL1AVt3Rr3eIVf558bvVi9RhC0nn0Qqru05Zr2wWioPIC6fnMQHH
	 s1wjIMZrOAwW/k9I5tcCZZIvT707Ml8h1iyd6NwT9B9Du2650/MI7Lo+zlZxGFR63/EgY
	 IHsD4WV22TBJ7GekW1U/xpx6iVjH+436lgCLRHu6PpfqXYC/k1lPchD42YyQ+VdXWVK7i
	 Xpjpo/2ShLP3cpS0XCauCLn3msEYiI8gPk0x3UmPNE71Im2HmcyyycI0Bkgoxa7mvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419745;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADYu85N8Q93Y/dnAG+W2oexC9jh2Ifo6V9OEzuC0IZQ=;
	b=hWFmf8GioEQ5uhYCee7bUqc2aDPhhiZlDC+poCJmlAM3YGvQVIwRyxkruKaKcix2kfAQ
	 7IKbFP3nzrROISEW1hhDeonEYkcmcJW+sGGxlxfHKpQiX/KNw/GLAOrQyeV5dgaO23v1U
	 hVklYLFuKjqprySutrYcLvcJllv4gb6cm+k0g5+UH3w4HmbE12vQ1M3K7tb3cRjH27wFB
	 BjC5Uv+LbilJyeNY6U6l4VUK+l776XaGThklIYLj4zz4+G33zePzeru9R9k9/yk5GKBDH
	 cs2rojQCarZZBdoF7v75eCIr0o5jkHV2dsOmL1eauCYMOUIK5/nvld8H8slF/6Svz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="RQqhO/Jv";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1EE606A31D
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=RQqhO/Jv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=ADYu85N8Q93Y/dnAG+W2oexC9jh2Ifo6V9OEzuC0IZQ=; b=RQqhO/
	JvhCgbmroV1LuVyxYQOLX22W9h0QGVQBjHmTDm8t3LcSozbO0nKuzsPIji93q0zm
	FFVE7MMgI86THpF+1dCS2aDLX/csdg/pMOisfTmlu/1UXAkd7dJc1ni4xK3mkwMI
	awgAM09S9ozIFytX/8Qg1pX+r4YGY4td03TzLQEPhCtB7hKj0ArTPazVj8I4gBYr
	VlARngxFkwxpIYjq0jyP2IyCdfTc1kSD2NY5dNLR4vSEPAJpWhosgRws3m+HSer5
	OGPHD7W3cx2vB56J16BOyCRrSnUlhvL/9jYTLYbG7gjm5Oz8L+pJsd1o/x1Pn+2U
	pUdUWskLfaaWn20A==
Received: (qmail 1020390 invoked from network); 16 Dec 2026 12:15:42 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:15:42 +0100
X-UD-Smtp-Session: l3s3148p1@IJI7Zb5iCIsujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 2/2] watchdog: renesas_wdt: Add R-Car Gen5 support
Date: Wed, 16 Dec 2026 12:15:30 +0100
Message-ID: <20261216111528.5204-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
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

Add the compatible string for the R-Car Gen5 family. No further driver
changes are needed.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

No changes since v2.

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

