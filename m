Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224669;
	b=A1LzD82l2URFYlzaQbxH5Uhq8chj/VQndtx6RFpqHBWCe/RK9rtO5X4iHCqAX7NJxJDb
	 VYKN97MPNZkfHwvLxiD+imCEEkSw3rXqdVXrIzRjvRMuw3HQgpmpbQjJCF9arCQkCc6aZ
	 bNScIcfQplk1L5+r/Krbr/luHhpQ9LTHaAMJVCrVp2th2yeyIuIPjdCG9nJTXTlEOxMMB
	 rjwjKXi86uzoT3fsagHlpJ1noYV8hthH2vyAW0mml9d9z5WoxtH1vZ3UAZKCd4pIzJdJC
	 x4k5su0rM0moHf1IqJxifg2Cgd0EEa/jvZXF7ulcqmb2+b7U5IhL3SatEe6QRSPgZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J0y+IPajZ34hiyeVK4mleoV1jvPymbuA1+/Llv2zs+M=;
	b=TAeXk0CLMaj97xeXpwELimYdkHzjXWxnujoFjyVXh8Ya7t27S4/4TKt7WOqfd1tAGz/i
	 2Hc11jS4mk5MPwyhctYh43/0ZXz26lKSd4weA/sPXUfsCMq/pgKVgYerN/gsZPx+wT0er
	 uiotXW5Mz5v1Qg6Mz3f5H/cIlOSp41RThOPst3W5/W7XstvXm0RPdA35HoRLus+7XfkZ7
	 r9is02XnCtz2WKjJYrJh4J/eL3TmYKw4KSMzT3AX5LmBFL5trnfFMvRijotvOXqHcVcL5
	 Ol8py35Jdz8sHdhjeQlDlj905PomY7/P1wvMRjp0EHEuxTRboGP6/rxXFghe2R4zYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iomG58JE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBECD606A325
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 15:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBECD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iomG58JE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386cf1041cdso14253633eec.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 07:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224668; x=1796829468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y+IPajZ34hiyeVK4mleoV1jvPymbuA1+/Llv2zs+M=;
        b=iomG58JEgoLcht6KMn91/k7FvDJKJc8dL8M/tD+HrSMkFoX/urq/QoH3x46v+zNApa
         7XUWiDqBkuxyOPMHFWtsEJbdJy8aeTDyTZb0ntfaxBIHwi6pfE5IAA+jOHsKPvW1CpYI
         2bXx0qH7SB4YwXGRn9Euc4+RFi4hDYlRZyAn5Zz987H3JqPgER21ElVD+3qLnpphPk88
         poHR0HzRZTq3YuTDwU9oCk56JOt4l18PcRjSEQBXK7unnFk+jltyOpzt9oCQZN18kJiq
         U1ZdX7lGH6SmxhOdMgdHpmFkuqXjL6GuZZuFRjvrknS2V/rqjIDYkdVPv7PGM5Yi8eye
         giQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224668; x=1796829468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y+IPajZ34hiyeVK4mleoV1jvPymbuA1+/Llv2zs+M=;
        b=NV2VmK6rw7pB2pl53rgASnwyxfuF7O7rxX4i8BhpMiWloWp4BZ6e8vcLGVIOp0NLB1
         uu0pAEHCJ8I5kLRqrr67PWTZclpD8Ql+eOQbqJ8yQg7YkFgRmTvzZip1SSfRHa3YsQtC
         dwRntz6JLRVUdQvJdT09br5p2qsB5GP1XIurgVnQv+Sedo39kvnI1WBbgg2KQMgBCnPF
         AA2pX++zGZe75+N/Y3Uq8HBiAe7ZsDKD1PohBT5UufAj9SM/x1s19IiEJXvM4EYHKaxQ
         +4b0Xa8vjFt/0zgJasUFpfNuCH4+ewA0c/UTr3ZZhOIlxRN78x0taGTSkvBIiB3dRIZ5
         VZlg==
X-Forwarded-Encrypted: i=1; AL+hErHSESnd/Ix8bU9gRO2cXrXeF77m4OTAcize2u8qo8x3dmaXekqfpgsIqQK6xrCsNqIikb2z6ES8ZGo5gBziePB4pw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zyxVo5ViTFXoKnWvk9XA96rqkX8kSvjHijw9pjBCxw7c947tL
	ISihPxog5w7f6yIMOpEFAq55TxhubSLdc75v9TT4gjDDMpYI6KCIiZaO
X-Gm-Gg: AZFdTZdqsygg8ARMg7cOKD7Yrm5Qm1UniI2s9Qj5NJI7dBE/foIbBHv8S3Z9fmrSMuI
	HGw9HVIUrhivPujQpUzpEQPJNXiV/p0F+gJhRqwT76JqGhUZ2PZKQ7zYUTyhjaF5mc8u2bZktfD
	RRLB1L/NiQF6DZ/jd1wNbM22RM4qORZMqvVWIJEin3iQrhefnx4OjSjy/B7EzPBHaL05Ke3Q6nO
	pbI66BRsakwP5fzysSVUK/P6xpKyTJimWHCDLHY+IW8LdEU9fTg7wWWOWd55v1FkbJuVmW0ytdd
	DBQy5+r/hQN6AAt58ukXbumhaR8FKCTLxbQ8axK6n7iyUCszZvStwf6nC3LL8YY0GCXyXjyCwVv
	dqMtEQQPK8kp+0JRC+i68rj31+ty09gls452dczrpApeMkyGhCRtN38OljCbwpFR5jzEfmZd7pG
	MBw7TvJokMIPMWUbymdvHOXCxBoAtlXmeJXrnfdo0Ospiskapu1EzVXCWCEcqCYuBAiAAq/B5pZ
	JFC2/BOT7CEbYhR/t6LLIJ2oNwkLcbryqi3nRaiSWFgIX/MR6G9CEQmHWgvcNr4dTMltS//RTxG
	8SS6U8TZa8A/RkKbu/DV4q6e/vpgqZm6tjDAZVEnlMdHN3qVBPrb8ELTq5U8eoIc4tkJy63EcVk
	Wt6OM/n7VZBX/0w==
X-Received: by 2002:a05:7300:da13:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-386d0f061famr22729204eec.6.1796224667442;
        Wed, 02 Dec 2026 07:17:47 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:46 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Thu,  3 Dec 2026 00:17:16 +0900
Message-Id: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi,

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/2 fixes the check. Patch 2/2 makes buffer preparation fail when
the buffer is full, as the result of the write callback is not checked
by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude).
- I do not have R-Car hardware. The overflow was reproduced only in a
  userspace model that compiles the unmodified function bodies of
  risp_conf_dma_prepare(), rppx1_params(), the CCOR block handler and
  the v4l2-isp validation helpers, built with AddressSanitizer.
  170 header-only, disabled CCOR_POST blocks: 2041 pairs, no report.
  171 blocks: heap-buffer-overflow, WRITE of size 4, 0 bytes after the
  16384 byte region, in risp_conf_dma_prepare().
  With the series applied: stops at 2047 pairs (16384 bytes used) and
  returns -ENOMEM.
- Compile tested for arm64 with W=1.
- Not tested on hardware.

One thing I could not resolve from the code: risp_core_job_prepare() in
core.c limits the pair count to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16,
i.e. 16 bytes per pair, while core-io.c and vsp1_vspx.c count 8 bytes
per pair. With this series a buffer holding 1024..2047 pairs passes
buf_prepare and is then rejected when the job is prepared. I left that
check alone as I do not know which limit is the intended one.

Hyeonjun Hong (2):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 drivers/media/platform/renesas/rcar-isp/core-io.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

