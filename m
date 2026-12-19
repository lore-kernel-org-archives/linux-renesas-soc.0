Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706208;
	b=ooiTzgSQ2BwoG4eYfGWnvePZd8JLjdP2kk00xPAzXwwTkNLKU1JTdJkBeVTrfqRdt+Un
	 KvRfFj71nfKy0VL2wxVcHlYlxAw/yF6r/nAxRCAgetKlfWMZYC6HE/9ve88OZjup7dVyt
	 H8XGA4ydnd5VKdBmDmFyJwz5VPXIdkCRAP7NhZOJiin0QQkkj9ChzyGT2gVKjAVvUTxBa
	 V5GTBpox8oYysn8R9iOgWyu96yDvqTZcHIram4mW5qLnp2fI51Vtoy+iOp/dEy3QUHqXK
	 yPHBwREkCdJFDNSndCCpvuo07VbgFQ8GXeSm1gDqiLvFLhen0LhoqE4YDjTpHKvyfyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
	b=uLDsT+sHADLDd6j7BfdVO8HYGEU9lLT6370xKW8eykMAOoSKMtZCt2NpRp5zhatfmB4F
	 3XIIhSh3hFaJ5iBjYA2ky5eWFzQ7XYq2pxaGkz9vgLIeYH9APINP4N5Xj6UXbHpLIEfYy
	 gzqsrm4SNfVBUoAggiI4IghlPshV5x09rbF7RQ56XgTBDov0c6mEcTmVIl3Hv3CTItWuP
	 gayi4R4X8g4I2apQLLspKI487FZ49+LPPtos91C1Cyu52CAKgiKfnNWTComglmGaVMNNH
	 CfWcZhkIdgTpW6L/k17o57lQGqYa3Zb1zydE+pAUER1cfd8XO5YcU299tbXF2MSSpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC91F606A332
	for <linux-renesas-soc@vger.kernel.org>; Sat, 19 Dec 2026 18:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC91F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1595658a91.3
        for <linux-renesas-soc@vger.kernel.org>; Sat, 19 Dec 2026 10:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706207; x=1798311007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=MH4dg1+KRiC/yMgrXg2TOF2ONff9o7BgSjP//hIRB8gB55nizw9g4NsdbDweALPATV
         V3pWPxokv/EjLn+IaNoSwwfTZebJKfLfDZsS1P/cMH/zxH2HhdosUAO/c5W+ltuZZ1By
         u9e9r02lDS73tRX453VFSuUKHs1FN+twqPY/TrOlwl9sFv9FdnxfCmDf13X2/nRuXlhO
         4rS0Yy5u615OR1lIHxRQdvLuH9etZTjHJYTfCEN7scJNfUUM2ZCCOuBrqn5qP1Pfzcve
         ELThy9YwRAieoChFdXoGyW9IF9xGErDcWpPSJKl+ToD6QSSJo8NPNuAa8JoFMOw6qXMF
         sriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706207; x=1798311007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=mdXn0f/cwZAB8HRZercES6Q8I9eJspmz6K8Lq6GT+fNeiCE/R9LgMSgQwVvzynaZr5
         MT0vffcAeTZegimRnYXORenxM5UMSkRnzYyiltxpw+DmQno1oUcaH75cP61/HpJCOVo/
         9HxpRMILyU02NTb0jLC+kATs6LxLFJ2CBAtw0vxc+TZE9RrCtUcH8l9Hn5Qg61wtgXqP
         v20lO8fS4PQH1gapAwl4+tN69Zz44F7X8s4frERmHIvw9exY9mx78ep6avFp+x8leEOd
         478IHyA2QlfOp+A+yIDbZf1aWXiy6XdwLiNSyd4+1z+etVkkuKuejFGxAp0YflLZtc8C
         T1hQ==
X-Forwarded-Encrypted: i=1; AL+hErEBvSTrlnF2kl+8M4ZmAVSiA2G3q6byK2Sayw4f88oUzLIze7nsEcF4uUGnJYQpRKrsg87d7Xeq0IH1oLoc6BbBjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkQFQe1BQzopB2pUUoZ3J4KFTb2MHWkczOl7SEGHpUq8uScLcM
	S9oVoP2XxqlVvy6aDephvZHvkU/CHRi88CdSu9FGuHs1+skh795k+4Tp
X-Gm-Gg: AZFdTZdmBH8cwfgLX5Vd+bdq7xs3lJ4dVZH9PKllvUGB5+xGqy0aKCt8isJjlTqbaYP
	GCqBVdt51DSvZYBnDlqU49ljJ1m2OIL9SEsMXHMUbPPfjchjR7ZMVcM9e+KG3a/1VunXHnTFuaJ
	moHp/dFbU5maXnx5Pvnp5oDA4q5ysoLVQ0H0g3wbCJG2HMYt/tjop8V3mAbKE4/NM1V89jMU8qd
	q5dXFNt6YKch7Z9nuql1/8QD9cozYfVKwSFpJYXCEut3i5/cCTLX5wVuDe2o8XXFVEnNZUZGwtU
	NbiIgQqCIrMprxyO0I9iwEYQDSegGPbfbVMXFMiBHFyvAAzzWC3hxUJoCq0lRAxQ64bm/CAW8Hl
	40SUvcGYg5N+2j+WYi7y9yzMNQ13sFLkBUnXw4zNHoQ2cFktglewxEAWljGNFDQT0FmNZIWUwqt
	7/G1c9miP15XTaGyGUFkC9YjLdjh+x50pKh70SFPc9aXZOJns1qIuDcvsjlemej/iMfkRQX7lwb
	NChlfnFkSnZqXPYlzx0DrFqUa8gASOqsiztiiycwo3XCK0rU9/wY//sUBZyzQ8pEIgZ7GwS+LGh
	XqVGQclhtWTc+wZbadMtm8rsnNo+VaAYPLQTPx1lH7Za/sOXoPA7k4+TXE9tQAFpr99GsnSLV9b
	yrMpElZTRE3uZ5zh4Xg9CWlU/pysLgQ==
X-Received: by 2002:a17:90b:4d0f:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b9b6900146mr1716989a91.10.1797706207169;
        Sat, 19 Dec 2026 10:50:07 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:06 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Sun, 20 Dec 2026 03:49:48 +0900
Message-Id: <20261219184950.913310-2-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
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

risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
address/value pairs starting 8 bytes into the buffer, the first 8 bytes
being reserved for the header. The bounds check in
risp_conf_dma_prepare() compares the size of the pairs alone against
RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
last accepted pair is written to bytes 16384..16391 of the 16384 byte
buffer.

The number of pairs is controlled by the parameters buffer queued by
userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
the same type and a header-only block still results in register writes.
For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
produce more than the 2047 pairs that fit.

Add defines for the header size and for the number of pairs that fit
after it, and use the latter in the check. Also correct the comment
that says the buffer holds 2048 pairs.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c   |  4 ++--
 drivers/media/platform/renesas/rcar-isp/risp-core.h | 12 ++++++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..611dfbea52ad 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check */
+	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
 		return -ENOMEM;
 
 	(*desc->buf++) = desc->base | offset;
diff --git a/drivers/media/platform/renesas/rcar-isp/risp-core.h b/drivers/media/platform/renesas/rcar-isp/risp-core.h
index 627a762d6b19..5f9364297393 100644
--- a/drivers/media/platform/renesas/rcar-isp/risp-core.h
+++ b/drivers/media/platform/renesas/rcar-isp/risp-core.h
@@ -23,8 +23,16 @@
 #include <media/rppx1.h>
 #include <media/vsp1.h>
 
-/* Max 2048 address + value pairs in one VSPX buffer, increase if needed. */
-#define RISP_IO_PARAMS_BUF_SIZE	16384
+/*
+ * One VSPX buffer holds an 8 byte header followed by address + value pairs
+ * of 8 bytes each, max 2047 pairs. Increase the buffer size if needed.
+ */
+#define RISP_IO_PARAMS_BUF_SIZE		16384
+#define RISP_IO_PARAMS_HEADER_SIZE	8
+#define RISP_IO_PARAMS_PAIR_SIZE	8
+#define RISP_IO_PARAMS_MAX_PAIRS \
+	((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / \
+	 RISP_IO_PARAMS_PAIR_SIZE)
 
 struct rcar_isp_core;
 
-- 
2.34.1

