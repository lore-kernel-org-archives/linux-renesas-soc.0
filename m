Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117488;
	b=FUzEYWDqkWTO157f+0vvACN0NsX7MLtBctpJnAVP2HSS2kovMR3ViPLn5+tToaFYi/Uf
	 V0Ba5SGn+d2rmuB4oCGRSwyd56O0YbWzpLskpgtRMGdGLBjXSXSntqhhJH8OYslgVPwRz
	 5qTsQiyW0/qPW7BfLNFk/vBI+Fz4b0oat2XSKBDEEZ34v42ZwVzplQCBT6ZMACCefwhcW
	 Sa4N4/nWOXIO/kgicI1FMF9v8nPQNfA8Lv5K1NkllFP21cPhsY72gpN3L4Tqxf0N/4FWE
	 7tJVCL0VQbiyvWZfGhaAy+oFiUNQHB6lpoyEg0W8ngVjzPMNxjSIVkQ+8gNJnS/hKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
	b=kFMsFAA2s+eKG/4de18ePgTPltCK8R3ktkY4JNI+t6L1qvs5ow244W3GBdUFJ2tNKRSE
	 vrO/FBjYnv0IqxooGAb0Fat0ziROlYf/vJfKvBp9ToEw2yDBm1TtseulTn8umNQDuiwza
	 +l+UUd0tZNH+R8K2I7gImQfkBSgeUv1k5iFMKbRop0PEvMELJPO3TnjY4jM+82bFA125J
	 WU16ftK5QF+bRIi/2qFBPZAXKzdmLjL0UU+edbOSlU76zuVIqt0U8DjlQUETAzC79CaZw
	 bwo0rd7+q4quZBoqU6zI4OCRkgXLUOxG32PTS7FW4HvvFKr9lvREKwWjMDQtzrsKI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ZulrXe4e;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C435606A324
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C435606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ZulrXe4e
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f154008758so131506f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117485; x=1798722285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
        b=ZulrXe4e/O/k4IZrT3o+/RU1//mTK5n/I892r9vPK6hxlWS9G/RphBYpmlQHy/oTiA
         AGoyDg8GToKCGSeotxyiIh8NtkaHOjOYJy8/Ka+vaAyuiYjvkHMBuLLVzuQaOfHOku1E
         j+cKRA0uuD9YuS3U435d//Jvw8deA4E4mnONsYP/nYC5JGHE5rTByki4dQP5mju9NNkN
         3Imrgn1dv7bH9ItOEzuBR6p5oG+Iz7eQJIv2G3D3gshcMKg7dWPCC+uOiIJs7X01fMxd
         wRg2WurWSGSAa7tk4+1BwH4cdBEMPZIkMdKVV+Y4ruprvqrsS7NlfmUgAXfNd9QBHXoB
         qy0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117485; x=1798722285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
        b=PgLyUQzIfnF3Qnn3em3MN1S5suw/kCJXlaGBWRQGm/+FEGAr9w/OJ6/6nqEutAxDBx
         jSjG0jBdwe3/IW9cx5wcHcH+EYGcEe/YNEV0S+VzBIroyGGzQEpO7npT/tqOACCpf7uC
         COqSqsRJ7ETNI9TQdVu9k7A2/K85zLV5AOcurOSpE2YCuCy2fin4bULMgBlUBdDmlgJQ
         eIWo6CTtJ486soHWQgJUvlg/dYW+gAHg45PcGav/sZXK2Bx5sBgq0vrKvMXwslDN8oZO
         QTiBQFG0C88RXKCHQ5BkGQqJT7YNnlhDgATRSTg5w+iyS56PuW7GzMOZWtW6rsuoJZBt
         fODQ==
X-Forwarded-Encrypted: i=1; AL+hErHO/UYAXLDjFFUFYmAqL0m7SJM9K/VzHezRN3pi2EmdN7215LH03nHYk3iq9e6MBFPGeXiOZWjnGwspsExxJ+hlgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvYOKxaDwBbLnIRoagAVq0Is+VNTS5mPE53Kno9uggXl+0VfjP
	KN0WybeQQ/lDmyNIQ923Mm8S9RlDecWtdtHAOl1PfK/lGpOa0mX1AKoE5uG+a8C1/5Y=
X-Gm-Gg: AZFdTZdsocojeQCbP1Ca/P6mYR3+Z7eiS4/+DwuZeplwth/8Rat9RoeqnkDLmZcfyVl
	fbNwUoYb0vmZLUj6hVPeuJ4aQz0voSoWSKnfs35pDhpiI1JgB/JyBBIg/j0pJ0/ZQNI7GT8+HFp
	+UxBQYZP/3SG+KDchscZDwU46FjVhl6qVjM7GnbnRq7kMIzTO4ehCEqwR5cEBp5gnvGgKiYPi3+
	2VXjg1Bou62UwetwfQLHOaGAUuDnCjLvcaupzNqTTJpdf4C8+MIFtdhx3iPB5Xt7Ow7Jak1SgvW
	pOMXtZFmfLEFlfEVuXIylAXI2tFHWIAsRuV+ohVQxqa+X6IqRyX6RV3SRtq+/vJIeiO3jcZjHQO
	OgJEpcnaTJg4HnQwfKhSBfhL/HtHdBeDR3dbCQ04AoxPGKptQcmzF5PMCR/sUYcJ9GPelDr2CXO
	0m/0Qt0Tvepht51ub+dYu3WDE6xns1MkyIaJtExZnQNdJ1h5GBlfZgXMWuTdDJteKHKZXjW5Ui7
	ZQGWimcKc1eD12eXSOnBP2MPu4iAKvfVaruZhIzW4DDmWKLO0LmUhVniw8C6iCCqBejh5DzMBkJ
	+5CGktGJ6W/uqq0FH24ZQruwxT/z2uwDv/hg3BO+ZMNYmxaqMsxbXcqwbJRygjii/Jwk8rLEfRM
	B+dZrY75v5oTNozBzoHNcT4kFwwc=
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9911096f8f.18.1798117485444;
        Thu, 24 Dec 2026 05:04:45 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:45 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 6/6] riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:22 +0200
Message-ID: <20261224130422.481754-7-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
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

Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
standby state control of the CAN transceivers on the RZ/Five SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
index 2aa8515451d3..123f6e3fafad 100644
--- a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
+++ b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
@@ -17,6 +17,20 @@
 #define SW_SW0_DEV_SEL	1
 #define SW_ET0_EN_N	1
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 0:
+ *  - Set DIP-Switch SW7 to OFF position
+ *  - Set GPIO8_CAN0_STB to 0
+ */
+#define GPIO8_CAN0_STB	0
+
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g043f.dtsi"
 #include "rzfive-smarc-som.dtsi"
 #include "rzfive-smarc.dtsi"
-- 
2.43.0

