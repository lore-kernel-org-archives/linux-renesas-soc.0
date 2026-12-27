Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396060;
	b=GlqnVs6fy2B2NDOHNltbSlfwOqJSe/0oH5bpcFvXAHs1UeC2/wbteUF9GMraUM+/ONGA
	 65jf0WSiUgMrUiALrLcx0u50nzZIOIbYFlGS59bberSoaBqn/oUpHwvb8yQfCgm6NqfhK
	 XYPpOw9j/seuMwP94g9mo8vSWcyiGJmu+YQNDtRBFOYUcWiHJUJn3zwwdhb2aglDkCmMG
	 0iWSs5Ir6ZzH//S9pv6nGHwm8rrozwc6Dm1hw9SV8LaWXD/alwlYLlYNFFHR/rgE4c5ji
	 NaWkQMF2cqtmIUV8EsH5lAXE+Zc9Dy1qJNEft9TbTDQTlMtnbcXZhu6Gca6xwuZQz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qs3TJITCRcpqfqH3mj9dMdxRhYY9aWopOz+1ufeDAXQ=;
	b=19zjOA3uqIA99+K+YVDGpTzJFrkOGn0N2dkKB/eCSJ4Xgs+zinDDUod9N51X6RpvoS88
	 m5vZ3vSzUfusm1IxgXhaeodCt2+s6+8vmEsgMYq1arDaZBi2xY44di56wzLmL7YHAT0nL
	 vZe0sYH0GCXPMzErsIoYoPQGe43qU9+qm9ypDmZ9TB5OTz61SlPh6cYi0WqM/FI3VF+hF
	 7ISh0awaCGVmkE4VS3Z4cxwQByag3EJ+WwUjt7jUgdGleV1xbxRuCc6NqMd7jhnJdwRsB
	 8cunjaSTlqDKIQAkww0dVMt26hPP3L6usdx6idTwDlldVkwTJQnn6rz40WIjmvdMS+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFJRGizM;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403A0606A689
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 18:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403A0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFJRGizM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1540b4945so968263f8f.1
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396058; x=1799000858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qs3TJITCRcpqfqH3mj9dMdxRhYY9aWopOz+1ufeDAXQ=;
        b=wFJRGizMG0mrqJH55P10XGDZ5Bsu4mJAwEUCysNxgDYDHwLfPZ/OxICYhl2lJrIpjI
         afIvH8PlQBMZkoFfHf7ET3H9NVGZ+u7JgufjWp18a0rN8euJyci1Ai4yoE1Fwv7YZ6/Z
         y9RjVF8U7HwlZDqDaOTzBbsfLxz0xbh/q1+oFHcMr9z8m3E9ks0L6EC74jfipZNw/eCH
         B7NlCEh403rHvFS+OQUSdjVca5qmtHukBKr/mzEF2db4twVbiV3N5H9Su34YjlLrlwD/
         HRy0JGwu9SCCsPvrHm2rZ7X4BkusfMfGAEDZf2fMoNJpLwaTv+vwes/7xpHsDZhfYakq
         IBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396058; x=1799000858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qs3TJITCRcpqfqH3mj9dMdxRhYY9aWopOz+1ufeDAXQ=;
        b=vQP7x8KxG1vr4RbCBSIC/sXwpFLrLXAvyvpUshfCS17CoGPYZu3Ct20Yio1FA1CAm8
         7CVwHNSBgaWy2tPHBsPvgsNFNF3O8XBUvheoTdIweaMjewYaWl7/BDb3VbABkoRYejXV
         N51BYbjh4PaFySvuv2cVCMT/f70BFeg+11/+xm2NCd9PqU/iByESU9GkyewjrCEleMw4
         p8lC7rzEPxu/tJqUcEPLJkCEOZ6rX5ZExv0jEQjb6wQPZWv//u4S81wy36Sx87g1PZIp
         AoDsg6oL3cn7EbJ9IDqq222+tg4x+GE9+dILx2hyjkH/a3Q6NfoSYATK4XqF2liB9CX6
         yayA==
X-Gm-Message-State: AB4q+uGkdRyHw8AAONN3YmrA4BOkHzZ0+lMJWvAAuOA+ynToq3U9cac+
	svbmzVUe2VEsmjiAJKgutiSsyBX8XLuMcm7Cj+/3CDu5aq9SRDDv2BGA
X-Gm-Gg: AZFdTZdxKwn3GgY6xJSTToowT3OMPOCaK5IzXDR9MCjh4f0riAu3BV1qB0sMV8uQaz0
	YFer1ok7Ao+oGlOSbDFS/hNSVxV6InoF0Ea7PnENk0i381Ys1RIE53si0Gz2al3wszi88fQVkt2
	n3w4DiAvMnpRi7d75Qs0QrZoingHqYtogqbZEQfplj/QsvFJJSZigYSgVNS3EpqOyK0wtaIWxm9
	X8zLZWIzox3NThKyCp2EXdDX38GwFLgI2R+KrhU2xMhQULne1KoL9eZPDA3hhdHRVnJ0selybgX
	zdXC3/UBtAnxNJPXHEA0KEN3hNmwB04NaEXCkRHmsycvErfwNroduz2c1IAa+ztNRVdyTQOKZg3
	APCqF43J/84vXm9cMA5gwapL/F4b8N6df18FB5Ot3VSGzW339RzvX6ROAZGCExQjMdSg7KzdNsv
	UWWN5CKQviOVnMwFGC0Ns9BRHtFxPPcLplLNWYcdbYf8dIJjTrbVcvIOC3qBUXBp/L0B6gPc4uQ
	4CGZlMv0hvVRmPB93b8LFudBLQ/1gytLRSmkzzSC5HrZ+RmrUNlTK/OECdpvbMWdyEr1ZrIbE0l
	Tnz9NLty/Ot0l68B7hYnGoaJTWRwxhgg/iuNWhk4AsLASRK7g19s6CmKK1iWe+pz9Bn2PA66cme
	LN/sTB5Zx9xG2kAbzNm7h7euPHDGaClMaW9B134v6wLmNAlVcAeGqEca34o84UiDaXWoD6+xf9+
	tgwc8d3XNWmr4qdzxCa5w=
X-Received: by 2002:a05:6000:2c06:b0:4f1:4c59:10e1 with SMTP id ffacd0b85a97d-4f14c591263mr18184545f8f.13.1798396057593;
        Sun, 27 Dec 2026 10:27:37 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:37 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 4/7] arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
Date: Sun, 27 Dec 2026 18:26:41 +0000
Message-ID: <20261227182644.3573308-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add shared DTS configuration and per-EVK overlays for ETHSS modes
0 through 5, and register the resulting DTBs. Describe the MIIC
routing needed to select each mode, while deferring ETHSW and ESC
endpoint support.

Enable the direct GMAC connections provided by each mode. Document
the DIP switch and jumper settings for those connections on both
EVKs so the required wiring is clear for each mode.

Reuse the shared direct GMAC2 setup for mode 1. Keep the PHY2
interrupt definition available to the switch configurations.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/Makefile          |  36 ++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 157 ++++++++++++++++++
 14 files changed, 301 insertions(+)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 3efbeb109924..2e7d3d16dd36 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -306,6 +306,24 @@ dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-cn15-lcdc.dtbo
 r9a09g077m44-rzt2h-evk-cn15-lcdc-dtbs := r9a09g077m44-rzt2h-evk.dtb r9a09g077m44-evk-cn15-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-cn15-lcdc.dtb
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode0.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode0-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode0.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode0.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode1.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode1-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode1.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode1.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode2.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode2-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode2.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode2.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode3.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode3-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode3.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode3.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode4.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode4-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode4.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode4.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode5.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode5-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode5.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode5.dtb
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode7.dtbo
 r9a09g077m44-rzt2h-evk-ethss-mode7-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode7.dtbo
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode7.dtb
@@ -315,6 +333,24 @@ dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-cn20-lcdc.dtbo
 r9a09g087m44-rzn2h-evk-cn20-lcdc-dtbs := r9a09g087m44-rzn2h-evk.dtb r9a09g087m44-evk-cn20-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-cn20-lcdc.dtb
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode0.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode0-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode0.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode0.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode1.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode1-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode1.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode1.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode2.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode2-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode2.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode2.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode3.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode3-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode3.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode3.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode4.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode4-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode4.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode4.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode5.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode5-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode5.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode5.dtb
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode7.dtbo
 r9a09g087m44-rzn2h-evk-ethss-mode7-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode7.dtbo
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode7.dtb
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
new file mode 100644
index 000000000000..9f6751c53ec4
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 0 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	0
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
new file mode 100644
index 000000000000..7418249e07cc
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 1 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	1
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
new file mode 100644
index 000000000000..ede55d7689a7
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 2 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	2
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
new file mode 100644
index 000000000000..3e50055424e5
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 3 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	3
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
new file mode 100644
index 000000000000..c0f44507b17f
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 4 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	4
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
new file mode 100644
index 000000000000..77dbf4a1dea1
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/T2H EVK ETHSS mode 5 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#define ETHSS_MODE	5
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
new file mode 100644
index 000000000000..b505ab110651
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 0 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	0
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
new file mode 100644
index 000000000000..0232361aea83
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 1 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	1
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
new file mode 100644
index 000000000000..9ff480c0ee26
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 2 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	2
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
new file mode 100644
index 000000000000..4b81408625bd
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 3 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	3
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
new file mode 100644
index 000000000000..9001f8cac5c0
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 4 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	4
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
new file mode 100644
index 000000000000..1209c68f3a16
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/* RZ/N2H EVK ETHSS mode 5 */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#define ETHSS_MODE	5
+#include "rzt2h-n2h-evk-ethss-mode0-5.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
new file mode 100644
index 000000000000..7a4932490470
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
@@ -0,0 +1,157 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * RZ/T2H and RZ/N2H EVK ETHSS modes 0-5.
+ *
+ * Apply the overlays to r9a09g077m44-rzt2h-evk-ethss-base.dtb or
+ * r9a09g087m44-rzn2h-evk-ethss-base.dtb, respectively.
+ *
+ * Ethernet port routing:
+ *
+ * Mode | ETH0    | ETH1    | ETH2    | ETH3
+ * -----|---------|---------|---------|-------
+ * 0    | Switch  | Switch  | Switch  | GMAC1
+ * 1    | ESC     | ESC     | GMAC2   | GMAC1
+ * 2    | ESC     | ESC     | Switch  | GMAC1
+ * 3    | ESC     | ESC     | ESC     | GMAC1
+ * 4    | Switch  | ESC     | ESC     | GMAC1
+ * 5    | Switch  | ESC     | Switch  | GMAC1
+ *
+ * The tables below cover the enabled Linux Ethernet ports. Switch and ESC
+ * (EtherCAT) ports are not enabled by these overlays.
+ *
+ * ETH2/3 use 1.8 V (RGMII). CN9 (T2H) and JP35 (N2H) select the ETH2 MDIO
+ * supply and must match the ETH2 MDIO routing switch.
+ *
+ * RZ/T2H EVK:
+ *
+ * Setting     | Mode 0  | Mode 1  | Mode 2  | Mode 3  | Mode 4  | Mode 5
+ * ------------|---------|---------|---------|---------|---------|--------
+ * SW2[6]      | -       | OFF     | -       | -       | -       | -
+ * SW2[7]      | -       | ON      | -       | -       | -       | -
+ * SW2[8]      | ON      | ON      | ON      | ON      | ON      | ON
+ * SW6[1]      | -       | OFF     | -       | -       | -       | -
+ * SW6[2,3]    | -       | ON/OFF  | -       | -       | -       | -
+ * CN9         | -       | 2-3     | -       | -       | -       | -
+ * CN39        | -       | 1-2     | -       | -       | -       | -
+ * CN40        | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
+ *
+ * RZ/N2H EVK:
+ *
+ * Setting        | Mode 0  | Mode 1  | Mode 2  | Mode 3  | Mode 4  | Mode 5
+ * ---------------|---------|---------|---------|---------|---------|--------
+ * DSW5[6]        | -       | OFF     | -       | -       | -       | -
+ * DSW5[7]        | -       | ON      | -       | -       | -       | -
+ * DSW5[8]        | ON      | ON      | ON      | ON      | ON      | ON
+ * DSW8[1,2]      | -       | ON/OFF  | -       | -       | -       | -
+ * DSW12[5,6]     | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON  | OFF/ON
+ * DSW12[7,8]     | -       | OFF/ON  | -       | -       | -       | -
+ * DSW13[7,8]     | -       | OFF/ON  | -       | -       | -       | -
+ * JP8            | -       | 1-2     | -       | -       | -       | -
+ * JP9            | 1-2     | 1-2     | 1-2     | 1-2     | 1-2     | 1-2
+ * JP35           | -       | 2-3     | -       | -       | -       | -
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
+
+#include "rzt2h-n2h-evk-ethss-phy2.dtsi"
+
+#if defined(ETHSS_EVK_RZT2H)
+#define ETHSS_PHY3_IRQ		19
+#define ETHSS_PHY3_RESET	RZT2H_GPIO(32, 3)
+#elif defined(ETHSS_EVK_RZN2H)
+#define ETHSS_PHY3_IRQ		31
+#define ETHSS_PHY3_RESET	RZT2H_GPIO(3, 2)
+#else
+#error "Select an ETHSS EVK"
+#endif
+
+#if !defined(ETHSS_MODE) || ETHSS_MODE < 0 || ETHSS_MODE > 5
+#error "Select an ETHSS mode from 0 to 5"
+#endif
+
+&{/aliases} {
+	ethernet3 = "/soc/ethernet@92000000";
+#if ETHSS_MODE == 1
+	ethernet2 = "/soc/ethernet@92010000";
+#endif
+};
+
+&ethss {
+#if ETHSS_MODE == 0 || ETHSS_MODE == 2 || ETHSS_MODE == 4 || ETHSS_MODE == 5
+	renesas,miic-switch-portin = <ETHSS_GMAC0_PORT>;
+#endif
+	status = "okay";
+};
+
+&gmac1 {
+	pinctrl-0 = <&gmac1_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth3_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv3>;
+	status = "okay";
+};
+
+&mdio1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	eth3_phy: ethernet-phy@3 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <3>;
+		interrupts-extended = <&icu ETHSS_PHY3_IRQ IRQ_TYPE_EDGE_FALLING>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-gpios = <&pinctrl ETHSS_PHY3_RESET GPIO_ACTIVE_LOW>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
+
+#if ETHSS_MODE == 1
+#include "rzt2h-n2h-evk-ethss-gmac2.dtsi"
+#endif
+
+/*
+ * The converter inputs select the ETHSS mode even when their switch or
+ * EtherCAT endpoints are not yet supported.
+ */
+&mii_conv0 {
+#if ETHSS_MODE == 0 || ETHSS_MODE == 4 || ETHSS_MODE == 5
+	renesas,miic-input = <ETHSS_ETHSW_PORT0>;
+#else
+	renesas,miic-input = <ETHSS_ESC_PORT0>;
+#endif
+	status = "okay";
+};
+
+&mii_conv1 {
+#if ETHSS_MODE == 0
+	renesas,miic-input = <ETHSS_ETHSW_PORT1>;
+#else
+	renesas,miic-input = <ETHSS_ESC_PORT1>;
+#endif
+	status = "okay";
+};
+
+&mii_conv2 {
+#if ETHSS_MODE == 0 || ETHSS_MODE == 2 || ETHSS_MODE == 5
+	renesas,miic-input = <ETHSS_ETHSW_PORT2>;
+#elif ETHSS_MODE == 1
+	renesas,miic-input = <ETHSS_GMAC2_PORT>;
+#else
+	renesas,miic-input = <ETHSS_ESC_PORT2>;
+#endif
+	status = "okay";
+};
+
+&mii_conv3 {
+	renesas,miic-input = <ETHSS_GMAC1_PORT>;
+	status = "okay";
+};
-- 
2.56.1

