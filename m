Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569941;
	b=w9kue6pCK2xR8LNdQQKhcRfsv9YEki2gR6xC8BAP6nTMV3+ZMTGkQPVoejgbvkLVG6Np
	 16/K0kMIFxyiiW4VlMkspu874uhULvkp7zai7OJiLSjkyHfKMHg4G3jcRCJRMQfgY8wHq
	 cOUV1gaIwXz7WyOQLkIUyFtnEoVPU71MUTMsQZ5O2iL8trPp/+n37frMK9E5cMIvkKjyB
	 1+fqiWvqpSXllsnHQrNcLS/qoM+cBicKNtl77gAsOHgT31w4T8H7glmTg36XQz8cyOM58
	 kYJEnz4v9rpTCSC9prBOP0DhHzbSIo5uVdABFmKJHBsoOp8G8N8JWYNEC+jFnK/RmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T3SSXgRN4V3IkIBMS/daG86ilP14YfePVngH8jOYBUg=;
	b=bfcekviERwxUTIvnsoqLStx9wGxaVoiZ1rykYixzimrxPweLuV2Uq89JGX07sHuF21Gp
	 XMlPXwIil9rlUDEaEI8kqgclEeXcD3DKdJaka1TaNXxlRzCgR69+TaXFyRL88kepuXXGc
	 5OiYyoTmhQ8FynPmYkcwBU/wL0N/pZuhIcI4vVUUQn3Z3RQD+GfwhC3cSvy/SlcezzwXm
	 LcQNPKOVtASw1a468bt4h6ajy0gGg6kQkpLKKtSXInDjLxP4w3JV6QSfZfCDj4i5znVYv
	 H2RzALAaNuU++RoHroc1ChXCf11eXODDxizt1qBzqObdfqZLZuq9jiWZ9F7hrANBIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKBqOO37;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B31606A31F
	for <linux-renesas-soc@vger.kernel.org>; Sun,  6 Dec 2026 15:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKBqOO37
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so17320465e9.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 06 Dec 2026 07:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569939; x=1797174739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3SSXgRN4V3IkIBMS/daG86ilP14YfePVngH8jOYBUg=;
        b=bKBqOO37X3k0T+UW3G1dyquUReF+AL7Ce+a9mIAE/mIyTQC5t9aZOhpEYoJqPuCzgg
         xxuCWm1VGR+wBzWFqZrH4cz/rfkuVSElLZGLPTHC3ULaGcYV3bh+2KPo+n8vl4a+Kiqn
         UeAlcEYYV29O2tcg3qT9wfWJeyMn8SCyNDA2qkkAakyoejzjd6oQl/q3WBZv2i2eB3JM
         80BSd2+3EfFqE39AD9apn8LcwEkij0+U/Px82sDNicFA2VMsWDEneCQVKMfIUollof7u
         b6MHQ4llUZzSJ+nHtZcJdI8kgBmY+ssqMVXCevYOYJYrg8X610vWAzrvT097qyHBySN0
         0HXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569939; x=1797174739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3SSXgRN4V3IkIBMS/daG86ilP14YfePVngH8jOYBUg=;
        b=EOJNrIlTJcCGI6kaygb1jSUBO0rboeNaoNL542mQtG9hWUYqBsGym5Sc1/xSFH8kQm
         qEAUnitefJi/SNzPTJ1MW3HUXcPVmdlszKypC1y0PaRZNyM2eYvvMpu/fA5J1MOF/Jt0
         OeXaglYoeMJLd88eAwjZnHYXX6s7x/vuBB2R360WN0VEgZmON+Ee+F8Dd0hopLsxL9Qm
         sqDGXqNWa3lFmi0F9ArfMCqfVKAtkA0kM9IdGhfwoxBofIehWEl1mUc2eLdfPDYM+AB2
         CY49PjRtFiFpQLwXvXJgQrOIFKsQ0GCyczCjz4wZsKE6ETjOf1VGUsj86+aJqSFp9nHH
         evyA==
X-Forwarded-Encrypted: i=1; AL+hErF5CwmIBb4lRTVP6IRna1DwORcfxJxa6BOcpt5L2CxP874MFYV5oC0O8agup8iOGzoDi3GxEus4wLuLKa456m7sUw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2OS4iENLpck9nyAyfqM+gdSKWe8jMz1fONkRwWUkhG1SXRU4u
	FTOi4tWbopxGfhT2iP8SIk81jTReZl0vjwhL378N71RWF0aBP+vvXnlu63RWIBn8
X-Gm-Gg: AZFdTZdn9iPN1DwS+YCciBgvkfMbgb4+bKfkTFtv0Sdnb3IjclB3OJpKWIl+4cwqI8E
	vjYXJF4X6UFa5CgYb7dG9EZT/xh5xRFRdCiP5SDX98ma+UZYpMU3S66Hp2NjhganNM0z7TeI65u
	yUu1n9r0f1dtlHFVGX50xUCzghPL+gmq5XU0srJN+UN4zH5lkj+JRvKrgtOJ/eLmRe/rC7emIsD
	bhpF0ri2EQ9nPY3k/LU4kkjHCGVAyyWRmCDj8pwhitlY5ZgCMlP8UdcSCGShjaSC6cNHcjagTIe
	+wNtbk0HI/F4s6Lrjp2kZogbK8wKncYnXPp+xoFPYL3pJ8ERlUyNcAQlDLiJgst9M4Id+ThCM1z
	MqZrZLuKUjlVqeLH/oF5dsVvdkhe6RpEJOnMNmkQ/hSgKRGT8Avx+yWlAcq1wZ2tP8dhWokf2w8
	eP0JMOpoge6oAFsstCg3nFiBuc3771Z2jXIos/WYaPQNWsoaaQiz2grIEjG8+jGFTFxQnSE06q9
	IqOGLTZgFtWd76rPiwJV5hTff0ms06iQuqTWdTFUDH1qMAWMMh5+55TjR6RV51YvZdh1Qy3bCtH
	MQQspEA9RcxiNtFky5D+D5FmyelzblzsqNeIBb5HILULuTlIDbp8ZIqgbZUXivdNr0Uz1c799WG
	rzTKcNZNX6kgttAKna0gjlOEnOHN9lwBivWOyWGFW8WzatxxHx0rSpGYIMjwK1NEWMF4OcrRcAA
	==
X-Received: by 2002:a05:600c:b90:b0:4bb:e287:f4ca with SMTP id 5b1f17b1804b1-4bbeb8eba6amr158189495e9.19.1796569939490;
        Sun, 06 Dec 2026 07:12:19 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:d25b:9f7b:26c2:f4bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm191695285e9.0.2026.12.06.07.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:12:19 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH] media: rcar-fcp: Request the shared reset control
Date: Sun,  6 Dec 2026 15:12:10 +0000
Message-ID: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

Several RZ SoCs have an FCP and VSP that share a reset line. FCP
requests it exclusively, while VSP requests it shared. On RZ/V2N,
this causes VSP probe to fail with -EBUSY:

  vsp1 16480000.vsp: error -EBUSY: failed to get reset control

Request the FCP reset as shared so both drivers can acquire it and
the reset remains deasserted while either consumer needs it.

Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/media/platform/renesas/rcar-fcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
index 157d4d697571..ab5d792372ad 100644
--- a/drivers/media/platform/renesas/rcar-fcp.c
+++ b/drivers/media/platform/renesas/rcar-fcp.c
@@ -172,7 +172,7 @@ static int rcar_fcp_probe(struct platform_device *pdev)
 
 	dma_set_max_seg_size(fcp->dev, UINT_MAX);
 
-	fcp->rstc = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
+	fcp->rstc = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
 	if (IS_ERR(fcp->rstc))
 		return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
 				     "failed to get reset control\n");
-- 
2.56.1

