Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555048;
	b=QZuAvqHfedl650X9QhMBry06nIYzUcIt43zETuQUWWISQYiZwMgifzy8PlF7UHUY8qnj
	 gyjM81GuDpBPdPfl8rnca6bn5UKIRhHafZYcvGX8LKJMrgz9hfOfDJLUU5eEpqnzVE/yb
	 WzL05DrmgUESepPDEueHf+aK4uJR//Icwre0t6MrwmhP3TmZctpCtlOoaF84bfxiCkH27
	 QgUUEeDEZeo1hUrVrYcyGfpX/NqzgndJ6T+UdnYWW9yQaNtTQdbpNtOmg3zRgxcapgnhf
	 d4Bb1/e5dYglxzANhwfOTLL+oBXQfphJQcwnfxdx87bOo8oAy4X7t7oRMDQeOgIPbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
	b=x5gYZi7gVkWbaatdwaIwh5bc2qX2LGBCZZD0zlr8QjHn+t75povKFybAwf9Q/m78BLpZ
	 J1I2oxc9Y7VXAfz4jP90mxop9iWz38Va+61cPm7msx7WFSCnVBKsGZ77jWgM7is8wkA6F
	 eSPgRN5wbW3JVdjMWt3gRxw/Uf+9QYTaXN6MrVJep7FFEUoR8EBjARPaMrmPnV+n1PYhL
	 7qUWdR3i/LnfGscMMBHm7RKyRsyxvU4bf4u6iS8q6O0id6fjnBDaStZV+b7wg/DQIwYas
	 spPeNTe3TvRLWAmRtDYIsEbdnlUOylu8mH08pes50Yfj/Th5nAfZOcM7fA4wqGsPFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140BE606A331
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 00:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140BE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so806785c88.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555047; x=1798159847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=D6Qv0ZtWJMR2DmJBiUs3SyEvMeXM5YWJJoJpAAj/teCXJFTTLPm14ioueI042NxQX0
         suVSIWQC4CDZxxK/5mR2X8epu3x1YdOU3o/erNTBZ+SRdesAJjnij4Q1FOguvjjFi4BX
         5l/b7PUcd9nzF+kt+hk0VShChO8UnIvPyq5kqVJAQ/YN1UzxgI4+TA1XDoEtbaTISyTc
         X6xnxSWmOqGFwVr1bPvlJMCgHXRxUhuFAyaZE5/MsMATf0McHfysY+gRcuo97lKYg41e
         RuJnGAvqxqD7B0E8RoqlxoaRxH/SkU6HR6roo1NHG5P5do73COzLBC0CgOrr1Z5SiF7+
         YKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555047; x=1798159847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=caDTQICD50T7yAlZui5dxDDhWs1VPOSrbRznLkd4+DnF8XwRxDV/CwkY3LNkNa1cUK
         I4pGeF6tOM0NJT82KPhi/8E6OrD26PyybV9URjXLBwWoq+bv6GyZVNQwGgX4ELEY9jSs
         F5/Gmb/mXxT4MGhi/14Z3D15fppeRAJ52Lg2Q4jZRV0Qu23vSdko0jdbdPTxQDXT4HCt
         CaHtX61GZjTRP4UpvP85N64rGok6Plpc/OiEdYyMGyvP7KmYxj9w5vII4fWTZo968upt
         zn/t0uSi/fDKSSch1EOQJc6e1odJFil/O2mwb+IMIXgEI/78vtiZV1qW5M7F2rZ1QM1P
         NTrw==
X-Forwarded-Encrypted: i=1; AL+hErGFFjMLcbFu8FiJZWWV0LXLUmEhvwe1hMNb6Gc0O8bVHr0xcZFbbuAkiXtuJ/OaAKbfFcuAToUAKAc4SR2zJj27Cw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFc7JUZqCSHTHZhSJG6pNX15hIn1VWTmCfPvIAlyH0qFeWyDP/U
	lNQvziQ/5ejYyVUqx9uXwnyva3wbZxhwBaGIgPpVj1HdDr/QHyV44fnDoiwBPA==
X-Gm-Gg: AZFdTZc9AivHqwH0vxkPbyjpfIe2iZwLjxM0+LDHbLz53E22JNkBHkDFNZIw8X8Eg9y
	+ylsMw82JsNmImWRLyt0AGkoSogWRSdTlPazI79uAwp60zl7YbbMPejP46Ncgcp4rSE1RTe28A2
	BPWnZ+aS57nqkLys7NNY4F8S9DMyzQLwgKmIP8E9FxbHZ+seZJssgVylNOeLMWgRWdRmv27mhVv
	740t3z1eSBXvhO8IsFUbGTYO/sVtBLTGOEDd74MM0sL/0dMPeNIbQ04yNjE/srIUCFzmR8vOd/u
	CkC6DZ2GzM2KUbxIyUQ3n11u2QOkKZTd3uq6G0roSSXkmDqVir6DWzAxwxkYYMqkwuqrV4i5CKF
	oFKDCp4M5/Tyi2LFZrC14s+cAQVvsi+K0bQ9FCk0YKAbbWF4ZmX5UGBiQYgiX9NUXc/PiCWdQeI
	zVG49GqAE2++LDqAbuwoVuKZNVIT7gNCcitjLVZKH+z9KTafEf368hItt97EQ1D2RpL3XLCmTyF
	qadY2jdLszjF6JXwAtMczorwSqtEXino+UYZOod65EaDXASKUMSn8Mnlut1gCPP2tbHiEgP1lM1
	7wESHhNl5qXapFqoUU+6836RtexrWhgdYkGefG4pym1VDJwVe2oG+ZYfbPZaDM1YOMFP5fc2pEQ
	/4OYcBJ6QBR8Fw2rWi5i5ENc0HzYqA66nWrBO
X-Received: by 2002:a05:701a:cbd2:10b0:1b5:1005:682b with SMTP id a92af1059eb24-1be9793839fmr371009c88.7.1797555046948;
        Thu, 17 Dec 2026 16:50:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:45 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Fri, 18 Dec 2026 09:49:13 +0900
Message-Id: <20261218004914.72493-3-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..d62bbbdd8847 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
 			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
 			u32 pairs = params_buf[0];
 
-			/*
-			 * Check config pairs not larger then buffer.
-			 *
-			 * Remove 8 byte header and each pair is 16 bytes.
-			 */
-			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
+			/* Check config pairs not larger then buffer. */
+			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
 				ret = -EINVAL;
 				goto error_return_buffers;
 			}
-- 
2.34.1

