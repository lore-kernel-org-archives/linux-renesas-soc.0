Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555044;
	b=T6lB99hCKyF5+rN1w6QUGu69/zH/HLINX/e2k+dBlHZntGHq8ZUi/ciyV5rq1IeVg93f
	 551POxA4pmfc2clBYZie+ZchJeIjRyI46CPRQq/NPxod28Z1QTSspj7d+SLak6VhI1hXL
	 ZIgWGSU0UFUiU0cwGKKFwZzpgGe90lqFSk3QZl3yUm54cVIf9cGFJLw5YJoc2t7QiRuq8
	 RpTOIEeTn+oh/HUpzvIDQYrBROA+Zr3fOIl6ulVg8h+scdKOlqMjZDbz7CpJ4pk9FKiLo
	 BpxZaAjDqZaLPX9W/YW8+8axjDq4bA/lQhpP4zLdGgN9inI5dzayaGoojcxrMB4vimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
	b=FxpMuNPm3QgVxtjyV777kB6GzyPwPv/8O6al76xkupevkz/sKg4kJNw7zfSmCI4mFhaz
	 niOtTTiHpF52FfmRjEJchJudQvpjkKUhVZW7Uyc+NpXwJkR3r6kmOXweqPYrUAGEj28CH
	 K26bKUOK6XrY7R4k6S50XkfBp16yJMaeSrWeQ6GLOqdam7fmQ+aB/SPSfLL8ICjvNM7ay
	 d2Tov9JaTSsiA0JCWqAgb82x9B+O99A9dD1KYWEmqNmGfSiGevv+xgj0bwPmqJ9kNsDEg
	 kVtr7VX5APE6iMoSHeRMtCy0MKiOtpAVCaYt9CVv1fkekiJC4sq3R47GkA35kYI2bXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58B9606A323
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 00:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58B9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so1881188c88.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555043; x=1798159843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=oHFdMwsUukJ7Bq0x9pnlELfGpM0VylEXEJIZbdSMRNPvP51gsX6yXnPKJRfdH6/V6l
         bIB2eCOd2/UUkgP6nOCKyddkN8hsacPbkY+yGmIq/0BBfi6gIRVWLgf96j+BqR5kyxBe
         dpmF5gC9YbQLjwZyeyOOR7D3mDZNrD1Got9Ujg5zsiJNRjo9V2aLZeyLnAHTnPtvKSkZ
         lBiVrS6mFx15D9aPfQFou0mBgBv6l87CsnlL2qZ5eL5jDl7vhkjLB0yMD5/B439LRqhd
         kh3c1TCK74SWqURE3+LgLnAQKZD/1Wzafl2PDPKPte9S//h4u0KiXRCb+ZE0EWnO+LhZ
         3Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555043; x=1798159843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=ofkbDY1rJtP8VwPsNO5AtQ8lqjHA3U3JaM9uJcoxeG7ANgclgFCUATojCzNNcqvaSq
         898qzZxl6nuxadRX1PY5ljMo0EaJyIgMbZBpojWBb6fBNNgQfOpXLf9qBWun9bNvqyEA
         ZIYdQ0T6Z2snChWlfGr+3FvijOIJC0DAnCHFhNKssOXiKx2H/l/LtY/OxjFJdTM+xunZ
         NfVeIEMXwvuQFATWtiPEwiSikgRgClEUIobI3NH51JuWo2NuCBc2rYH5uBGyDNpbAqtF
         JzLOVI/WszPQvpKY5MXLont2EdMrv2NSIjK/a8RfLSTyx3SHkT4CUvwHAuLKH+aSemDx
         vnuQ==
X-Forwarded-Encrypted: i=1; AL+hErG5hHl587z76f+WJ8Fc14yY2NudiTtqSGP8xKA3qRXiXWWrutKKquQ2LsYYPUuJ1vn8X99K8SZCI/lpI83D9VBlZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGelN3UbzcMoS2wgD6fhoKlfPqsQ2/QT5Ingk0luWTcgXGaZF84
	2Irg+JcA9AUMD4KKP/JhxPZ482eOa2BlGCVOHYJbMBJQE492zSY+H1Y/
X-Gm-Gg: AZFdTZeApMdiCqvBkyrjO0wK04S2KlTQvgoj6tVMCgxsA0eCudbwZajTjdtKZGc//RZ
	cpbREPL0fF+Buf09dmRT0BFPR857ZkBYj9siY1l+yit1D8Xm3yNi6wmlNvgiMq7lpxVcPZNnJey
	JVWXB40okxcnqpzozWIkl0Wr9NsMpjatTgw13NFcns1fbEJQuaO1wEtKr87Z7Ats9ko+dZQo0oK
	9jaAQbnmwx4Qa2Hf9R3BkH1Ipg/UGvbwSJ/AUEIs5D0oWGDdIQs40SyQqRpA7sb9JfJmXUHXh8A
	5JdUesLRHmne54IQ/NqYHCj4mj+5KYcTvbs3YRNSYqEIcfv4BSgxGE9HfnmkXsX4bgFFExR0Ml4
	+B5u4+CttKKfuIoLHDS2pNCd29+G9lh3zm0EUHv3ZVDm4vFLPy7xISmJ8OFTCLnHKKG4RP7mNYy
	gUOjAONpG46E0TeWJohFoeU6askwDaEOTyGAucuRlVVhesz4mgcI1kCntpeEOFHE648i3atDWvz
	kli7JV5neNL8fV59iLOSXLHUBCXCChpxGKtLHJoJG/L+v9ssQoN8xMqnEBtgBKw68SfmMvDk/ok
	f1zHRxIOGy3DLDxKdqr2oSHFhke9yUydPYez4qjr0efoRpKGLHMAn5Km+4BbQulRhJ8LOfaOWfn
	+02Xrxfyj5+G08VArPxOlajnLmFW/8Eqvp2gI
X-Received: by 2002:a05:701a:8145:20b0:166:b307:5855 with SMTP id a92af1059eb24-1bbffe3335emr3691447c88.0.1797555042937;
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Fri, 18 Dec 2026 09:49:12 +0900
Message-Id: <20261218004914.72493-2-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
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
index b60b91f43d42..db741d27b844 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check, the pairs follow the header in the buffer. */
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

