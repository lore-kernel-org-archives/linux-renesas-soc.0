Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002599;
	b=kk9Z6TQrt9OOTAsNotOAxTaTqjMIRdWnjrs/xCinILHOF3PFzaZN4qEglQnX9nk/n8z3
	 ZjXfFOCIBK6/TLKIAVd2jkanA9HEGbi/W0/cPmWZetrTWRN2DEbOUPXG8VsBH/A7vw8Nf
	 LwKMKP2b4oVsfLoa4DQvAt+XPK/mb9R7T8dZuk1cDfA2ywja51h1dM0FWAkoJZmUqn4sc
	 5nXugwjIzwS/wXRkSfUnH7PTGDPIW0KyhG1PODq47YzzRZCNsvwA7rTE8ZB0UjeGN5IfL
	 EUtUtva9K08eS25s1UyEPB+pGhcPxMr2QpkjK3xeGkz8pSkn0NdScDqHY3omC7nqNjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
	b=usL4VtNeh5+rq8WHNae26yldDmkOfPic/yIJYfejvA8NFisws4oyJuwDYkPDIoKDInbE
	 q8V91wgbRVPO18OcDRVpoPiNXXR7XZEC4D0PROjyUmtn0zdVAOq4Rvg3TOdTPq6X9/EGp
	 nCW3kCAD3F45ieuyX/J8HCPCSrreQjjyEZZmBFD6Darv89qBg6NI5FBoSt63MPpOeTu75
	 NEWwW74uRT8CHrmB9Jk+BxqSBEkozkN6IYMhFEz7P87J2VaBhEhKGZQdtLyIHDz/HaIrd
	 wv0wDUU6ZJzzHSuJbXwneynYhsIORhABFrumVFQ70gx3UIsY5Tyx8nB8SvdHUoNoMfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIaR1Y1x;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A19606A32D
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIaR1Y1x
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8227725e9.3
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 07:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002597; x=1797607397; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
        b=AIaR1Y1xwmEJESsYvsPpMSOLM7rnkaufrekJvHMpuf6UoVwGCsAK89WUNxpTauW0A8
         FMOH/hpUYuPP45Att6ry0uaKi8GH2YJCFFSD4TXQ+qmO/5zQskQfkNHWIH03aqxYgk+9
         DkbND/az8tfl/ZFOpQnpMW9yLe6JUc5gkveGgZiJIxuWB5MLsaWSYTiKBt2bAp4giN73
         tO5fyToNKzsM34bpY3GPT/lB2KnhbiXPdqq9fMA2tYTndXT2nm3MBuznF3B9GFZWdlUk
         du0KPGVOD9mAI7W+DwiSpwCCnE1obiafQXbNCUHDbGlK+dDY2UCBPBmZYri/Ov29x9W1
         ifvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002597; x=1797607397;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
        b=wo5niCyLu9IfuiHYD5gO9kEUWrb/7zi1JXBHJN18UB9wbneoQukyWFKJHQetU0Q9hJ
         YFuIwg3pIQFuJxdX5Ysn0mu5s6Y3OvAQ4KuTk6hakmGPWnnDO7zYYEtk+5DTiIR7K38q
         xlTnyc2Lr2Wc/eBjW3JAosYWzVgF5Z4nhjT4PIzUrKnzCdbESXzXzX4+4+UUd0L0XFyL
         w9Vk1SE6PXAk8C7ym8W4Lf0iHVUh7KCwZRjzRiPYc7vPV0oFFz8nL0jyeDbILo40HdgH
         XlH6r/02EgyX7K+QL+yFKXfy8ObXWUMDS5wMsZVWGtbdeTWrNpUtq5Qpkyb5Mir80+Ml
         2V9w==
X-Forwarded-Encrypted: i=1; AL+hErGqtNVDDdUuDR8OklJA/edqyCZ4SC/D8eLbQRwNtrlYvhTf6cRIds9wc+M0O3OSZAK0YKUNCBskYYfvJ4OSdMYnsA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pqfk9CzyLjchggTjYTMK5iE74hJncm4lTu6WlM8lXVcv0eST+
	WmsbZWAivYbwwjeSYgalATSwSHxx2TiYjfm7ucOUbnWB5/Fbbqd6TqxO
X-Gm-Gg: AZFdTZdu5wvgH3F2OIjjkuKwJuQe42TE/63/hUxlyOC2LYxkAO75Fqt0qNUGs6pid9O
	OK1b5aGCB0vDDHOzTvB/iCCEfNpBpa43hJj4dNinv3Tgzfgk+7/NCMfQ6kzHpxYej933JZUl8HJ
	UJAiWu8R2Stowc9a6upV6BcnXpsY27I9pWf7NFTxvrV6WsXlJC/d23bv/WzqyQfclJtklXSRVZa
	BdO6LlmnBGyHInDPk6stojQ5UCCiW7ckty/SBxTysAUradFgujFaahv0TgWZpY/r6Wn4xaNqhFw
	z6DqA5tZx0TBIy5pyNrzbUJWwfTqRtYlKqSmuK1yyQWbuiFO8mw85b19mh4zcxnyPmLsuGRl2kU
	tK/TgKImuFNzboXrJpICCQbrZz46WSKCIWPn9TTrSgqHA8RXKNtEK9Ik5bwrvtV1WIUAIioywSa
	tdtmxzdu8h0cw52qgWFpWfYv0Zwkwj/nGGThLcuH1gDBBZOOpwwAP3ex0au5Hp7cHdQ5rtixWXI
	PBEyBAXIdTJxJqpek+EY72JT3qcohGOG3agsKPrUsEtKokJXWWM7HtPPmGJ1yt30lgKuLqsrPsi
	Bp4t5tTjraqDpwdgS19mUMYbjNdb31Xenlitakaq9gYWFsYI2G89xNSMcCalehW2rQ==
X-Received: by 2002:a05:600c:a20d:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bc279a1c15mr39029935e9.1.1797002597007;
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:16 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v5 0/3] Add RZ/G3L HS400 support
Date: Fri, 11 Dec 2026 15:23:12 +0000
Message-Id: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAGAVHGsC/3XNQQrCMBCF4atI1kYyk6RtXHkPEWmSic3CVhIpi
 vTupoJQUZdv4PvnwTKlSJltVw+WaIw5Dn0Zer1irmv7E/Hoy2YosAIAybPv4rHLSgiug2hIo6z
 RACvgkijE2yu2P5TdxXwd0v3VHmG+vjPVMjMCF9xpS95LQCWanb1sEvWU27xxw5nNrRH/eyzek
 4JQt3WQUvz0cunrDy+Lt6rSBhrjbWV+erXwqD68mv8HpdE5b6xrv/w0TU8/pwJAaQEAAA==
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=2978;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FR0WlNB2mv5z9J9bI/2c+oAJA5J9vR8odSVWXCqYoTg=;
 b=EtFJmGWKpvOy+U4cWL+A+WiHo7iCUFF8Kpr5SO4YIuiteBanjxMlvWG+3dgoma3uEYOTry2YQ
 px0BEz63TFED0SCCYRgJzlpMB4xf3aax4nd9D8zDk4uTmAlTPwv8FAF
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
series aims to add support for HS400 mode. HS400 ES mode
support will be added later.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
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
      mmc: renesas_sdhi: Add macros for RZ/G3L TMPPORT2 TMPOUT values
      mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
      mmc: renesas_sdhi: Add RZ/G3L HS400 support

 drivers/mmc/host/renesas_sdhi.h               |   5 ++
 drivers/mmc/host/renesas_sdhi_core.c          | 113 ++++++++++++++++++++++----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   8 +-
 include/linux/platform_data/tmio.h            |   4 +
 4 files changed, 111 insertions(+), 19 deletions(-)
---
base-commit: 9210a89a36da80b86847e0bc55a094d05cf57a25
change-id: 20261113-sdhi_hs400-5f08e5237291

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

