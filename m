Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224672;
	b=GTwJyrF6M0UMTRsxXrF4rwQoagqY4mVVy21MuG9F03rxTqsLsrSL6d+VbH0bTQnoeKJP
	 nDe61SI0gGHW4MtCrZsJxDqa+YQ/tKdNPWHPvfOnQsMxf3VsqVBzGgrNeM3T0m7kZbQSM
	 bNjODw+qk6aDYsFxdW5PsiFZQ96ihb/INsDzKanFBPQsX1DK3QccqDUIxLnPGtUA68eIF
	 AM3TzVlQNIrnl4TPKkhMx6z3EkUwgb7aaSUexmLuP35T8E6Zm1nxzpCMlfwTo3lWMz2R+
	 U256MMDskR2y941QORcI+whCGgG0YAyjogliFUlSdXR6Qu/R8rw/d/uVeXRk4hJ7Rog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VE19CAWZjuy7XcwIc7/D3s2P+coMRJi6Y3yIX70U4qw=;
	b=dUUSy8xMkXzqskr3RmdlD4v5sEt+AMGZ3+GI/cRBcpHN2CD5+rITfmFdA870GVxAFWdq
	 01fqRDArs2Iwz705FAP+5EsJDdB9DhBWVtxB38WOSmqsaNfg2ixy7yDWQeslrnBsYTwPP
	 tmae4vXzV/emaZPH+yNa3aGVIXzA1fmY9Nkt2h+qrIppjPCjncSpZTbCUnlbrkwXbsqDh
	 EUvSCNDuQKvNfdoQoSEDS+YXBusLzS7Fa3N+cIQySxc1FYFJHBduVnAWf6Ogd3rF66fg7
	 BFMsI8MIkA1Gyap7uQTcswtKUjWw3IU/gsxsxrhT/A1l7wF6KDuDoVEFECwKXI5qvtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvREu8rt;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EED606A330
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 15:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvREu8rt
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38692f62b22so3105782eec.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 07:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224671; x=1796829471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VE19CAWZjuy7XcwIc7/D3s2P+coMRJi6Y3yIX70U4qw=;
        b=ZvREu8rtf9MiRflmmMadwdWLzvNxzj5RBIhBv4dIIqmiAHUvuyEfeBpRdLM66iR+Dc
         eATwsYUiVJn21fVyx/iAdDF7nJhdAG9S4opCzny1VnD2VVPDOyhla4UqjJrxQRm7a9XD
         KxneCMnM7cC1uXd+RoIcyphZj9h2CyaNIPJ+PM15CEYPbSpTQSwyreQQvlAV8BCsnMbC
         VCcVMsks5hjlw2pIjU6ROwMqVNxYHToIKYPdajXD8Q6125bWxlxN7h+CE48xFRkSbERy
         M46RE0jQgAtVOWpc5lAnfRSrcSVdavR2hTypExn6y52HB4QkfptSznpwBTKEl58G7Kp8
         xH9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224671; x=1796829471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VE19CAWZjuy7XcwIc7/D3s2P+coMRJi6Y3yIX70U4qw=;
        b=AQ7wbHEaAKRHReffMF5JW5f6qObZiAIBZBwdfg6UiQKdekjl6iAyIV46mUDJqPa3HH
         6RrLghfMnQ29LUt1qa1mqlFKrAkZxQ+9CJPyglsJ4TXm0E06DQdQYv8t1LJxzmyem5gE
         D0gdoFFLf8YFjoU/rCXSOwRkmsPHV96tf6VwSA3ZicXkeaY9uW2KBpFXfZ/Swexymi9R
         n+iZ4M0oZclqNAVoarGRHAJaErUqNcc6QE3XbqWM3HxHEpj6FXSo00HhugtoIBXcolaX
         R+F00GH8XXfEwQhuPzUGHmCWg/BQrqKQ2v/QoITH4aCi0SxCa63iCcWgGVHnxmRvc9QV
         ijew==
X-Forwarded-Encrypted: i=1; AL+hErFc8smfwu71IkDxuZzTXeMK3+LFYrfR1U5PUz9HB/NNtbnePfHmrQIYa7BSg/tZyUhjdXP7801/8C+/Je1FBzjNTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Kjh1ekppk1cQ88zYCqXuvjx9NKw2z+r0rpiea6CT5gaCKckAS
	IgdNKqdeWxKwNTyNgHVlIuwFhGE0NzT7izq58/BSg8EVJhQu2oW+Ou5f
X-Gm-Gg: AZFdTZeWk+K91Vf67XyecunV30ZA4Xcqhf7L0KlnfuEeFIpZoII31W4C1l3SYhLTtFy
	5PX/I8t0kneUiDHacJLEZN6cZ+WqwGcTbZwoXn8pySvL3Z05xelZj3+4HkzdKfv4E7qgDOkFttr
	5NxfHukrJqOyAWOpB1mAiHJlBynQ5wFp1iA2Grzt9XCqVvylKK4xQx3FK8BAvs7F6OeRDTeoJ4R
	YbioH2pfcaKt6fkJtDu8kLTVEF7GQPpEDC2CtS3X/U1Zjwte+aBWSK/7pm4AZM+Dgr51XEROzeO
	YdZp/0gl38DO7RFzFw6osUYSLNefQyB8q6f4y8dO6VY1EyWaXE8t1fCE6sM6rcnB+LZ0JuQmf+C
	uq2kL+d5gjebNeSdWMYCKRV7+ZmwR6rE6znyQkjU/lmFsUdy9pRLUTyGGbwoDrt2E/6dvideJUh
	jRyOhFK3SzNjS5T6zYaohmX1flSwKshWmdy2V3XZFRyHyDFYp1E2vgskCPxZUfsSh/scqkFqqrr
	Eo2DxdzQe1KtJTsHQASu/wSfNIk8o/nJlWz/GMDWumlQDO+S3d+4ZMWS3d4HKU12tPKG1/z4EoC
	7bBT/sJ+UQ9s5W6dwaiUURK5L012r1pp/J7xxwk91Cs+oztVup3tMylZQwkd+gSopKF/R08PE5F
	b+uJzb/q5vGoljzF2uPSdMdzd+8qkGlBjHOY=
X-Received: by 2002:a05:7300:fe4c:b0:386:9b1e:dcd2 with SMTP id 5a478bee46e88-3869b1edd57mr38231067eec.20.1796224670956;
        Wed, 02 Dec 2026 07:17:50 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:50 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 00:17:17 +0900
Message-Id: <20261202151718.694973-2-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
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

Include the header in the check.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..5c6018491160 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
+	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
 		return -ENOMEM;
 
 	(*desc->buf++) = desc->base | offset;
-- 
2.34.1

