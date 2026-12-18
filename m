Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624497;
	b=A1y/L1KtwjqDjmkofMBwo31hOCeVnkg1+0mgsLTqt4spN9No30NmsqtQ7Cqe0AloYZwB
	 QCW0dhadPS2igYUfPzzgZXrWmtzCDQQDHpsxclMAwYFTzT86MciazibkeOYouPqhZspZQ
	 8do3ytJtDen9L9dcOh9fs7kmTtF0RH8X6BmhNK11vtSI0PzIjzsMT56OVY/Qd7dqf6Mog
	 Ka7xfl3FWw+4YF/tZSGiXNAFAL5gEIgGOPAiflxVdlDc/WxZoyiEQGyrS/tftGDO3xz2m
	 MtpP0yKR1GQ7Yzh46gh8eJD8wAoEaB4/4nUsHCopBnOy8R0dqzCWF4LfrDCakl3oi6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
	b=0RRTwOAyBFFQL/y2ZIsvetozFR9egBitTSLk2dUS/JX1JFiBLmfRcxglBMSJoOWjam2F
	 O5gAEBN6XA8mb4PAAsy1FMxWZ17HoncRmkWfmtoSAbgC1OqQK2wx4dAORjYGfg14te8z5
	 Eua/gka74Lhgt4/qSE9wZLTOIiJ8eFO3MUX6sOSb8pkCDvckizOJ2WsN4+UTCyZoUOJ0Z
	 A4tNMhmFOTpvZVUlGNRUJpcFEu4O/2SyunNw13DwFkiUrvdWmwUp8rYJs3pxWotKdkId9
	 q0dUawVPYCsH5wzPdxo9KvJZaI+3p9oRFz8Mfd4BPl2w4Tc7b9wWUZx4+QfV04DStNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wb/xkYrW";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726B3606A698
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 20:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726B3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb/xkYrW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1659630f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 12:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624496; x=1798229296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=Wb/xkYrWqFvzPXkcZuemGUTil7fgChdfK17DEKMNwFlskhhB+w0NXyHrSMGEcxPssj
         DOZJNCcx26nK7YTzTo608VNJEhfcjSjJE5YqmkrR+aZeXTx1tuawOKiwCXTVaIqG9anG
         A4c4tqIbuz+sjJO7zNXDDPlfv2fgy08p1FdYfujTceN5gJlFkxYUf35Sdr48vkQRA3YM
         NUQTvtfvLpBggG1v/i1MSfw+dNwQVXvSRZO1LbRmy9nBdIx9M4TeDQiCIyXXkJGifUDu
         sdN6F9Tm3PD+6vE0Tn90OcyWPLL+djhT/ZuGESZjmWTyixhJRZMQ0TBuIuToDxlkaKnk
         ymrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624496; x=1798229296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=T/RNs8qcnsbUIrnahTLmSsIF+atmGQgN2vzm7nX3r1+kZNIxIStcjSHG2GvEcnQqSL
         kyKyT0ssaDJsHumXRnlSECyc9BhDo3za1BkbdBv7y2Y06ic4yAdCEy4VH42vo+lNs6iH
         0NYKoTT0gkcjhPT8+Gevtcc72MlrCjc0eVUfl66G35LUodPtJIgNQ5Lorw8TWWXDgYCC
         tbUdsUxCjqpVqqd4ok9cmkWqvfxsb3MpEDtj7z0XYKFHXNESBOrIJmMdqJThrQfFcTfw
         m8iP9jm0QyJQ6ooWoHILM0++xW7DSZwqpmcaaOHb+/aXTf6QOnAcMhg1sA0g4t+KbJcR
         Fr4Q==
X-Gm-Message-State: AB4q+uGXMav5scRGgNxYRmVo7mK46IxP8erW67vTCxuoBGtVsNYxaXS2
	ybtIhuTFfRGYfy3swS8Ly4cR84/+zKvln3KJRfPqY3h8iwYtKYGqoehf
X-Gm-Gg: AZFdTZeRtOnGFfTOPcKGhiwAphwnPkDf1T2ayyF1CmQ/rphT0g1/bmNwXhdF9FFdBcE
	HQjndXhAzRzqmIjCfSg0iBuzo8I+9uhCiSxV/oiMdsEejl0YiPUsVUGlHDT7tGzvTkMZlLBicNv
	6jsKtuDRd+cEKmgDHsWEyqYk1+JvXkDx8JzMm5fSkSQKb6O7k2ahu23E0qnuj9FxbLoX9oZGGp9
	apmS3wSQtGObyueUe+9foCFpBNPD6NCgsAXpgk2qjOHrWqdf7xyq/g45+UvJHFbceKMeQWkNovi
	sh7o0QH+FJ34/hUWzkyrlXoEci5o5djhpcHn4UeN9okdGovmPZtzkw6CcDxVGUMRJMkce/cN4gB
	224t/cY2MJWNxjY1cIDYReOUhVIzFZfaMuSWiVNJc31hkaAdRc88tAxmjsxOMc06/cOrTMsJC1a
	QrnJtQ58Z/9Bv3NxqPqDNjaUDTCvGxBIvPibuEMIZ9RCMnwytM59sIUBKKh/Rq7rG8JeEYM0bHX
	ZsJT8BfLJmUxnOAkVLJl7pcHaLLmooJ4ahdGOFcCXv81UejZKrJbtKrUNDGhn7WwgAAANfit9e6
	dp9K6uG6qsFPC8vPSZuT47EquHa+ddd1H2FEhca8bss85wzfZdcOAFyzBK+lr+BFTYJv5zm66I+
	mmPM3gLKMidPv2nhpYscq+aylnraeBSuQ5w==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10087272f8f.23.1797624495809;
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:12 +0000
Subject: [PATCH v2 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-t2n_bringup-v2-3-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1170;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=1vbOyH66u8I4BCw6AIyL1wLvrLldJAIeVo4IvZgGCkY=;
 b=1o6vRXuJTZG0UbyPuexDLJVKG19/+RjODeyG2lChISIs8346jXKKCE+h/3X53bIgZqxvvsGJs
 183OSvvapOqBXVjs0biVX2gW2Q7p4V9dRjJYYzN+z1C5idTNImdJTQi
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

