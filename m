Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554974;
	b=P0NmfzHckFHNdv8GjVTNsXZWokcJI6Em853mPbOrGNq5I84cEgM+h8OYs3Z2ky1ZlnN/
	 F9lsVUA0/6HwLH7vxg8JqssUkRbmReFf72PTQssjMartdvgnnvQkgQgr+B06VMQJSbMgU
	 5R1/DsbyswPnrSLMnSoUziW13DSsKXszZMl7hpt64BKGp21DypexMvVObzTaotg0MtS7l
	 Sc6RHYRiJv0o8bwuXyGNJrhLj5GnKauPZ3tqKPM0eH4HmgH9CpHnnnOOO/8VDvWJ/t+uU
	 endJM7QzSsCkCwLqBMTtssrAFQSPT8cZEXUBRe0ubHD3gfEQLJ7TIL3N5OcXAUOzL+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
	b=16tNOWc7svDhTXx0WNui9tArBTNaNfdK/jI0hjplW4rfrj741Gfbb8103irlzHhZCpMl
	 oeCnRcme/2biLo9a2fmJi34hLVw5D7Fx0Ke3LWPRc//HqTVbIIh24WXCB0q7/Xq6dM4Mn
	 2xdOyhg3GkseH3F6Kneu/ZOYojDVlTm8wyu7XOAConytyPH0NJiNxK1d+bSDH5Su9r57T
	 IvPHYS5FIO7hlaWY5QDVTxfhIEmkEq+RFp+GhnfQfthhlZfqHr7NiLejfG9YzQuxQhFIP
	 a6Z6Wd2TFZPGV47oNYoakhxx4v9NH3FYcnIXpRgP2lO+8kbmPBPGWCfMgBBpUsVMi5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iwRck/Xg";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A3606A329
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 00:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwRck/Xg
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1908227eec.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554972; x=1798159772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=iwRck/Xg/zurox+uzhOyY5T5U+Ecvo56WjAxntmJYg+lSTcaqLFgn8H0Yp1hZxsCMT
         FNCeOd9761oIMK+9Hk4DYtx0YYg6ugEBmwNvxIK7zHxCUaJcB1RnELFiIWNMqi7FPQMM
         dfx7z0vgWz0WZuGr8UZuJtmX6+TVKO2qsZJdv11TIz9NFk7h/IwHjbGVY+BMPXA4sgaL
         kIQDLD6KHGEHjOqS6bjhxk/ju3anFdLyDf/bt3DdFCGg2OV+GGVKsA5xSC4bgAeI30cd
         H28sBwzVr1zG3ZiMGjsPZG+PtbRpAClLo7bcmLLZHs0BWPJomab/tKA0UyjBftAvzT1o
         clGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554972; x=1798159772;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=Er/uA+auCyItmSyxXEb5ldbHLpnhwCWKs7MkGEpoo+cbqH6waZxn6ibR8ui6Ppmq1z
         ArB3OTLdnZpg+9A3gqXS0uUF1Aa990NzEf4ZyuJW/Uq0gE52BDcbsBKWugaSjKV3YN2+
         hFseDd8o+ZlDzLkiuu/9WHa0byhupzNFQ/f+0OYsabxZ5J3vJ/kd3Jurqo21H/JLXfZX
         K0+qMtQAjG3WB6Z15yed1BFJdDER+/m3492V9Hr7sUwqHahKKRaEH6PggB6uc+QPgJMb
         F9IsS2qQxZSIzwBE1GVKZFOJH/5NNfQ0digtSRqVmRcvmhyW8QGrOCE890yH3/uBW2wH
         ANSA==
X-Forwarded-Encrypted: i=1; AL+hErH1RrRMsvpXjAtZa0dlHEE7raBpNDkdXUDSQpQoZjUy5RM6y909JhjwKf1fWALZU9XLtNFzrKeo6YypvnJQ02AJew==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrrhAiL3rOKAmzNcraOikQ9rkDM5U2V0365ySjRECW4FYzqqmT
	keNm6DZjXbL2Q4xxRhl0lkbVsx5VLhXe0bCEcIXcu39P6DPZMYP64sb/
X-Gm-Gg: AZFdTZeow9M48gNWMDqgbvO21KTTBOAAyKrb32fEFq1IFqGHg8cFh3Nzj2Li0WVq41Y
	Qq3813nOMPvQ7wejjFNdzsoQ2Q+y+iOWCuVxM4aJD0KFtFvDa0HNH79BJ27rKADzHKmJ5MA4Sj3
	iG+GRgoGkgMxo+9FWi1CF5U4oEUDF53b25x3CwkCvoBbhv9Q9puvraQ9D/yefsYHSvjdtRlf1k0
	sszPD06PrLDj9w6LQuNQpkTjebFzgGalbH2Y44ZqUJVRplP4IHDVM3ReLAX96KfStlQD6xd5Hoo
	RIOwIpErBsVJFhvjyUMb+vKsDPf4QH6bziJYq3rTZiia/We55rnYXeqjMDXHBVphN9qo2aQWNdk
	fcunB4r8aS/BDlJsU68Xsu/6tFtVz65RvWaQmOsgyuYToCBxraFhCalk9xVRwrsqduunrCXilSw
	qi4t629YmUk3JcvWWdYnGaUuUFeE1oD+vTpEz7l2oYIYPQAo1IDrLeLk8Jv47ouSFmYXXYmypqP
	iLg79PTT3IorpmN1oSptaVOhaHy+bVnAZQ11jZ8qcMltMdv1/d0WVZpDu+xg8sZJd0fEaXqoQW/
	/ZFsQMHBwDxlnQ5kIIssrrDwT2ZAwHF3tfjRDKzEeS1KHdHc6g1gas4C355zXR+s4Dss547PIEg
	O4p735wz5YSto532fQRn1bew+C1RSPd/jBKFd
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr4085572eec.30.1797554972376;
        Thu, 17 Dec 2026 16:49:32 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:49:31 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Fri, 18 Dec 2026 09:49:11 +0900
Message-Id: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/3 fixes the check. Patch 2/3 makes the check in
risp_core_job_prepare() use the same pair size. Patch 3/3 makes buffer
preparation fail when the buffer is full, as the result of the write
callback is not checked by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude). The v2 changes were also prepared
  with its help.
- I do not have R-Car hardware. Checked only in a userspace model that
  compiles the function bodies of risp_conf_dma_prepare(),
  rppx1_params(), the CCOR block handler and the v4l2-isp validation
  helpers, built with AddressSanitizer. The new check in
  risp_io_params_buffer_prepare() is mirrored by hand in the model.
  Without the series, 171 header-only, disabled CCOR_POST blocks:
  heap-buffer-overflow in risp_conf_dma_prepare().
  With 1/3 only: 2047 pairs stored, rppx1_params() returns 0.
  With the series: 170 blocks (2041 pairs) return 0; 171 blocks (2053
  pairs counted) and 756 blocks (9073 pairs counted) return -ENOMEM,
  no report. Calling the writer directly 2047, 2048 and 100000 times
  stores 2047 pairs each time.
- Compile tested for arm64 with W=1 (rppx1 and rcar-isp).
- Not tested on hardware.

Changes in v2:
- 1/3: Use named defines for the header size, the pair size and the
  number of pairs that fit (Niklas).
- 2/3: New. Use the same define in risp_core_job_prepare(); a pair is
  8 bytes, not 16.
- 3/3: Drop the overflow flag. Keep counting in the writer, check the
  count in risp_io_params_buffer_prepare() and change rppx1_reg_write
  to return void (Niklas).

v1: https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/

Hyeonjun Hong (3):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 .../media/platform/renesas/rcar-isp/core.c    |  8 ++------
 .../platform/renesas/rcar-isp/risp-core.h     | 12 ++++++++++--
 include/media/rppx1.h                         |  2 +-
 4 files changed, 24 insertions(+), 17 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

