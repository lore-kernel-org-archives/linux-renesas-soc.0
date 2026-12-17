Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532781;
	b=hRheiuQE4Icn6Znn/+/jglZo/rUq6yhN2SepXZszEQe6MmblKqtVmgeWEcL3fu418uIw
	 zeOFKsQ+de+BF1Dq0vlHfIQI+kWUO0+1OOxeUvmbuYeuzpLePTl1PPeI+8WsICjWycM6v
	 E94Mw+s2WTHK7hFDiFlfEDnJZ0UF9zOTQ8o1604xClNJRI/ozUjDRxeFGcrCr6pKcdizt
	 htp6neXB5gXxQ7Jp5e4M7Vt1JS6X8j7peI7LN/gBw6wRZUAO76XtS3sFPQAGciNRQ+th+
	 bbWXJubZxzeAKgMltEatHgmzpinhKgyFy0jwVUxW7YeSslIhWSwAvQWx72c836ttbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=b44KTi9OGhCcBeM5/oWl7ynLheTD1acTAzM3GMKIjKs=;
	b=Px0H3u+XO+65XhcnRZadMGZvome6DPs5hevdOKDh5mQYCOsrIYYH3wQFq5hW+bahLkp9
	 dS+XZXiH/dDSB/3lVL3sf36vh0j9aS9/WugiZnKdnvfVkYp8ZRdhUbn0k52f5dL87d2xf
	 IAuA11Od4da/GcHEWmAPvw+YXyGNvpttI96fFbEiOyofJi6Ckx1qKyvM8nnj9V9cExtO2
	 UlpUXVt6HHJF/Ipu8pEeCJwdTc+bbsSW9K0J8dZ8D2DTwrsgzyhT/eakww+LRgQkgWXvn
	 ny0e2YCrial9lMkKo8siWSuMYxt8dtkaYeLIN+dtQhCDQBE/xP8rQgGqI7BK46/POUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dV+ICxM/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5D0606A32C
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 18:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dV+ICxM/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7609035e9.2
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532779; x=1798137579; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b44KTi9OGhCcBeM5/oWl7ynLheTD1acTAzM3GMKIjKs=;
        b=dV+ICxM/ZrLH4AdSJLfeKSZ27JjNCq+Oct/8a4OQ88CRkBBZfHa9YFvvdxCcWFNkNS
         oa74W4aI1zaRgOfulvz6JOfJHt7jC9jnEynQsF04fIvrhOa7USt4tP4C7BPERUja5udd
         dym8ayFHgysMXDoirzOO9BhvgMqytblQXqfExYka+I8YC7QXUuGu3EqsPH8v7OUlBNO0
         rbbzGrB4V0BWIAe9r5bjDMpqGGenmPq6+wpQfuSRBxRxd/8KgaLaz4gAaq7HDTP+9i5m
         g4H0WPCzGFgcbz4qXsHQjrDeINtZVlrLF0EFpzPQiOfLmXo6h/7ACXD4WtLLfBzv6C1e
         KNNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532779; x=1798137579;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b44KTi9OGhCcBeM5/oWl7ynLheTD1acTAzM3GMKIjKs=;
        b=zt8h8+07EBofklTwJUGySyPWzoCJqdrJoYq5RIr3tZqDd2nqGrYx0wwaXBWDKaGBvd
         niVCoN3BKxtuNi0oLqZ9Qy3oA9hYrsljPiucWwMzGeTct45JEuVZyd3zSXmb3YwZgb9z
         M3kkNKw76UK3VWlt1TiP8F8njhwJP8aww5VUFL6e83ZY/2B8xy0If0HCF13sTOlPzpgX
         8ui3x+li2PvhgqeOLsLU4YbA8MFEBfAG5KEcsxVPbWZBF/F8oom/x73DTD1Y1oq+MWfU
         9HgyDj0vNB4SsPGaNK3gUA7cGgPhORLK/JMcRwmEKEr/RUb4tDaJzI4KydkR8NkBxE76
         xi7w==
X-Forwarded-Encrypted: i=1; AL+hErHH8qktqhiWY8CsHs74BkkXFvoLDcO0DQvYdFOgF7pcFjS+wLSZPsl3Z50q8IuOw9ZKL5AbLgFYVgoKKUgiODfAxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFx1UprhemgeK8LsPPq5Q+38fq/HuIHVPVLU8r6BCBq7L+4vOfu
	ltBgwF0kMi4wbIVMAKK0+iQYAACBMedv1Yf8YPukMmdY1Ov7cFIrdDxGjt8HBg==
X-Gm-Gg: AZFdTZctxTrAJ+4NJ/tlfzYhU4S88+sCqGRZBYrkyPvlzvYnaByhovAux7L6bX0UAJw
	BkZtp2+P5X3AW08oIf3ksr4Njvpv2hiMY6aqaNoimvRcxdI4OJ88BbYtpnNCPdfuHSvOBCOIcbn
	5S+BQ3BgKD38Zfgw5nzhdi0Z0uAXaixn5zyucz/ttwbl6uZog5a7HhPloSPDvkuV9QnZCPjBQA0
	NnUuR2+xCmMkGBUwJ0nTOsZ0nbZWh6nF20s6v2Xa723Pa+KS/3e3aNhw5AXAnOtwI4n2lbrIRl/
	V+4NWRABr+v/49GGoRIXGhgL0ctPjM40zJSR4wlHHl/alJiViNbgnFdRmi42KbhqqcCBILlYojI
	H+tvoDTdATIu8wQTe9ug77VnV72ObND/HbSpp/mnWoyCYDoZl2LhvQnlbKfds4RGApZuSuycPu7
	xoNWhrXN5LAi8s8wKLeQ9f5+21Uvfd9NwyOCc6NwYdgiHgjCcmIgHFw9hYXN57+xTIf6W8kP+cn
	+P3dcwNd4HYgLDe861x5jj/hNfMrzqbyC9IXwqXT6pBapjDVOs5U2kt79OPlu+pLxsiSYAtO9WT
	HI+YhF9Ck9XcJrXZvZ0SslzUdbuwlx3mj7+r/kfIAY1YGYi49lAcHLp0ozZ0IV/rZmbjLRx8hPC
	Grlxf8mIZB7Zp
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd9e0fde4emr51300765e9.17.1797532778473;
        Thu, 17 Dec 2026 10:39:38 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:38 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v7 0/3] Add RZ/G3L HS400 support
Date: Thu, 17 Dec 2026 18:39:35 +0000
Message-Id: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAGcsJGsC/3XNy2rDMBCF4VcJWldBo7u66nuUUnQZ1VrUDlIxC
 cHvXjlQalN3eQa+f+6kYS3YyPPpTirOpZVp7MM8nUgc/PiBtKS+CWdcA4CgLQ3lfWiSMaoys6i
 4MNwB6eBSMZfrI/b61vdQ2tdUb4/2DOv1J6O3mRkoo1EFTEkAl8y+hMu54ojNt3OcPsnamvn/n
 nefUEI23mQh2KEXW292XnQfpFYOrEtBu0MvN57LnZfr/ywVjzG5EP2hV7+eA+y8Wr21yieQIWV
 96PXW7//r7pmIFqM24Fz445dl+QYbsa0N6QEAAA==
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=3976;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=A9mjZWMDx1TpCt/T9qa+ciFTB3cNUd8R3w1CS4h7JmY=;
 b=i5NLpiTr2RFVBfefYVQmv6ICr3H4wQ3rtTiEOp/33T6oD597xxhutYsJV5tb+mv5tprPqWY+B
 WHHQEDG8nyIDlKbaNQOebg+3e5H9tA+bAwWE2BAJW+te0x1IBMD3lal
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
series aims to add support for HS400 mode. HS400 ES mode
support will be added later.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v7:
- Patch 3: always reselect the parent rate in renesas_sdhi_clk_update()
  during tuning for HS400MODE2 controllers, including during retune.
- Patch 3: update max_busy_timeout in renesas_sdhi_hs400_complete() as
  set_ios() is bypassed there.
- Link to v6: https://lore.kernel.org/r/20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com

Changes in v6:
- Patch 1: updated the commit header to mention SCC_HS400MODE1.
- Patch 2: moved the TMPPORT2 HS400EN/HS400OSEL macros to renesas_sdhi.h
  so the per-SoC of_data can use them.
- Patch 3: dropped the hs400_clk variable and use hs400_active only.
- Patch 3: leave HS400 in renesas_sdhi_set_clock() based on
  ios.timing != MMC_TIMING_MMC_HS400 instead of the clock rate.
- Patch 3: allow clock reselection in renesas_sdhi_clk_update() during
  hs400_complete() for RZ/G3L, even though the core is flagged as tuning.
- Link to v5: https://lore.kernel.org/r/20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com

Changes in v5:
- Dropped the patch Save and restore IOVS across suspend/resume.
- Added new patch 1 to replace the TMPPORT2 magic values with
  RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_{3_3V,1_8V} macros.
- Patch 2: made the TMPPORT2 HS400 bits configurable per SoC via
  of_data->tmpport2 instead of an OSEL-only flag; restored the OSEL
  macro with a comment.
- Patch 3: added renesas_sdhi_set_tmpport2() to preserve upper
  TMPPORT2 bits on RZ/G3L and set tmpport2 to HS400EN only.
- Link to v4: https://lore.kernel.org/r/20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com

Changes in v4:
- Fixed ios.timing check in renesas_sdhi_set_clock() halves clock.
- Fixed premature SCLKEN enable in renesas_sdhi_hs400_complete().
- Fixed overclock in renesas_sdhi_clk_update() for HS400MODE2.
- Link to v3: https://lore.kernel.org/r/20261117-sdhi_hs400-v3-0-b4659189db69@bp.renesas.com

Changes in v3:
- Clear hs400_active/hs400_clk in renesas_sdhi_reset() after a HW reset.
- Disable SCLKEN before leaving HS400 in renesas_sdhi_set_clock() to
  avoid transiently enabling the clock with stale divider settings.
- Drop the ios.timing check, which bypassed the divider before HS400
  was enabled in hardware and halved the clock; hs400_clk now follows
  hs400_active and the clock is reprogrammed in hs400_complete().
- Link to v2: https://lore.kernel.org/r/20261116-sdhi_hs400-v2-0-de41f7a7f330@bp.renesas.com

Changes in v2:
- Added fixes tag for patch 1
- Using ios.timing to decide whether the HS400 divider restriction applies
  is wrong: mmc_hs400_to_hs200() lowers the clock while ios.timing is still
  HS400 and then walks through DDR52/HS/HS200 before prepare_hs400_tuning()
  clears the HS400 bits, so the divider could stay at 200 MHz or prohibited
  non-zero dividers could be programmed while HS400 is still enabled. So
  tracking HS400 hardware state for RZ/G3L clock programming using 2
  variables hs400_active and hs400_clk in struct renesas_sdhi.
- Link to v1: https://lore.kernel.org/r/20261116-sdhi_hs400-v1-0-c5bedd312408@bp.renesas.com

---
Biju Das (3):
      mmc: renesas_sdhi: Add macros for RZ/G3L SCC_HS400MODE1 TMPOUT values
      mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
      mmc: renesas_sdhi: Add RZ/G3L HS400 support

 drivers/mmc/host/renesas_sdhi.h               |   4 +
 drivers/mmc/host/renesas_sdhi_core.c          | 119 +++++++++++++++++++++-----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   8 +-
 include/linux/platform_data/tmio.h            |   4 +
 4 files changed, 114 insertions(+), 21 deletions(-)
---
base-commit: 41936eb23fea56fb85ef7632e26b89294c18e2a8
change-id: 20261113-sdhi_hs400-5f08e5237291

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

