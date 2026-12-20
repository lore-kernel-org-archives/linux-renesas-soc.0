Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781147;
	b=KippYRDSlE7bfKjCmemX5yJQmLr2uVO12OzHbJip6btK+QlZtJx8aWv0v+CtHnpXk7n6
	 ks0iEPbASZL/9x+xm30G5jyZ/dZT00OlokFme9uoXFbvGwljfSkbDD2og805GNPz1fUTd
	 IT9O0uBBkt4/OYSj3sziZ2+Wmf4hdFraM1uybohs7SoItoxadZu53rZ9jHB4mjuYNorGw
	 QMu3snofejE3Q0TZ7YZqp8UXOlcH8ifUumn9hFmEzvFkCasU90NnyTl5wyO6X+f8eglwH
	 NcEtfnRwnYfiECJ+pD3sWelrzpaSxMv7m/IjvlaqSUFW7qDivTce1qARV5cN/yzTVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
	b=ftvAbGX0v1PjGQ4GJK3VHpSHjh1E+ASkGeANDAmbia5FYb6s6jkUiMLWhzujR4cQlSLp
	 Y8bK53NQ5ZkS7SCx8IW79XULFNQjoopXCXNzDWDl+rWQzDe9NBKf5tvzPIth7YysnQkkF
	 Y0I5mgFzgYNHpW19jqDuEp2StnyWbspTm5waMCtEtP7hgy0VQcl47CpLsiqrdVTzS2MMm
	 32lnrV/66u2m2F5NojlCrpodypusBoipLRuGrXHxjxRhckBGyz9PuB8v8fJTgKHG3gqFa
	 yxa6F7wPCEhzQZOJsPYRrb8KY/WEgNKWCHdngiNBNfYsp3P3H+GRVLQtkW6UGR3kUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0oic+ya0;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E96606A325
	for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 15:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E96606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0oic+ya0
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso821039e0c.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 07:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781146; x=1798385946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
        b=0oic+ya0wP+F/E+3lKpPSvpex+xpuCSoPrLg8QAf77+yAeZ0t5YVphap3BKsH5SBme
         vJWup+d4OW2Bumjn/C0mcHP+XmXGVWPOXtVargPwBXreiRDF4J2B5f0KBqe7oYxF2/hr
         nNwIWQjjkMpRSl479kabHlvHZ8/SvmD3ONVVtbXovK4xR2I8zKPKxXmk6+ohY54BGLqF
         mbfGV1WdSonbPvv/pgxnbXyVLNVs6flH5y46GoIz4VUY4yi3QkS2a0p+4rHUDMRnwU6U
         niJ87cc14XWCVfI0tbSFNOMSaAFV16XJMlV9nk2iN7eby49Zlc8JF5RZY5OQOHkdvM9w
         h+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781146; x=1798385946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKWlZAqHRJKc/il8L/i3I4ljwZLNlnXk7thKUJZZRHs=;
        b=yZqb6ieAkptCXdp+MnBma3iiseP9xgGoqK7jM1DvU3hfhb1dUR9TsLkkdXQNbwMgmM
         7L+64ZRUU9IWnIRd7js8vwe+MeVRdi1X/uWFP/Xmxg9rh8pMS2x3DhJi2L0solOvGoK8
         9hFWbukl5zm0dHxOLpYZ3UU8NToK/3uMNT1JwQy6Y9nb+OtmGRlCIx/rrDNepjYX0ere
         q1y1doGU8IR0FuPFP11GRkSO5GOXyeVW0XY1TRZLSYnN9UfQkK99qDoom1R6x5KK5TFN
         HfXlG3US03NNOPP+gdbwquTMj0IRUWWPdetokOpBdeee6tRoD34s6glcv3ovZHk4E1gr
         2xcQ==
X-Forwarded-Encrypted: i=1; AL+hErFvNrtBmlaT/Tt6XkxleLqvXwgrDqW5paZRgvLhM/uLCVB1xsUK886orJHAX+m5UqH3wsZn1CsLtfieys7guUWNvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ/7swdGCCdoSW6TFfqhUEUYc1EP4PIyDp6OWP3a3715026oh6
	i+CWva+MaIJDY3SVLuLOnnkoTBtJx2kO91QKx/F0ZFYX/zzCxJ8aUXGjQj8ISVHnkEk=
X-Gm-Gg: AZFdTZfqess4Sny9mhTTof7Dz4/1HyH8kCfQaTFbXrzgjC1e72kitHyAwa3WCgyOzRQ
	IvMTpV4vxO16SOIxdFdH9Un0F1LtWUcj28tNJ+ZIuGlPKsxKAt5VTxa+8QjML6G5KCUZ17sGDPE
	F3SKV+ahOmohRxr/PSb/L5L3tyjeWEazMpEOkTZ/jU4WZiomAfb5OEHDIf8r8d4PIzPvaJ3+aSZ
	BSpxRJSc3tU2LgaToDZsaudTewFrCJC3LJb5VJxcXiLhfyTMHpUCqVg3v+MEiNrOsUL2dyV3we+
	uJLJzvgXLEEO0/Aek2igu1GzJtg5wQhunuCtacM+0tMAzgViwVAAqid5alWFQIRlyUAMIC1xIRI
	OMI6zzlkfqMYqrG07i+JQU+WQ9NIlBaq+2+NEGQfbG+gjl0kxM+1Si5NprQt6kkSemTP8M+Sqkd
	03neW+z987fHPcChAO29+GTYQJBo0QJi24VikrJegB1whHHDdWQ1GYbfPU2WpkvxPMiK6LS2Eh4
	tKQLjGUtlLJTaOUMA8Pc+yAZk1hjYBmWtjQj1L/9+EmZrvG7xncJDv2J2kdEFw/7EMFz2zyqdeq
	B8+Crlc/g23g+HIZUr4mk5AZcmPUs1oowLOyBBu6ZWq2+qDW0BEv5zFvFZqtDh/z8yRgjZoOcex
	WCRNQxne2yPH7athxxaFGJpjEdFEIr0iQaK1OOwC1b2tBQ0gjWK9jaYUBzHRX6GQ8xtzlETVH1R
	UrbhpMeGEl88qBGmcGMiaEq60=
X-Received: by 2002:ac5:ccdb:0:b0:5f0:4284:c9f2 with SMTP id 71dfb90a1353d-5f1d4bdf310mr911946e0c.20.1797781145956;
        Sun, 20 Dec 2026 07:39:05 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm1179612e0c.6.2026.12.20.07.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:39:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 1/2] ARM: shmobile: rcar-gen2: check ioremap() return value for RST
Date: Sun, 20 Dec 2026 15:38:53 +0000
Message-ID: <20261220153856.26124-1-davemadmaxxx@gmail.com>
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

In rcar_gen2_pm_init(), the first ioremap() for smp-sram is checked for
NULL, but the second ioremap(RST, 0x63) is not checked before
writel_relaxed() dereferences it.

Return early if ioremap() fails, matching the earlier mapping check.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-shmobile/pm-rcar-gen2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-shmobile/pm-rcar-gen2.c b/arch/arm/mach-shmobile/pm-rcar-gen2.c
index 46654d196..616cd3ca8 100644
--- a/arch/arm/mach-shmobile/pm-rcar-gen2.c
+++ b/arch/arm/mach-shmobile/pm-rcar-gen2.c
@@ -105,6 +105,8 @@ void __init rcar_gen2_pm_init(void)
 
 	/* setup reset vectors */
 	p = ioremap(RST, 0x63);
+	if (!p)
+		return;
 	bar = phys_to_sbar(res.start);
 	if (has_a15) {
 		writel_relaxed(bar, p + CA15BAR);
-- 
2.43.0

