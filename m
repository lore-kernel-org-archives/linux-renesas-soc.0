Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225526;
	b=ksaNgiSnOF5rdE2c6JHJvs7AdeAk0lvNHzmr1VFzgYrxEaJpxJo+k9EFpcC3dBSjGvbJ
	 3U3umfEhqfZCKcT8JG9CsErPtRsYdp4aY7qX+5qZ7rqBZaReyaJBUXLf/ojdebm3q2e7E
	 b48jpvt+QX7cuGLpAsjzZhUpGHDu6CQM42EE/3SvQA41SpQ+RCMuxBjjDoxYAnj5haSSf
	 P1daKCjMCbg2vCpWVgs7W5a/ZgBM9bmZGOxBggTaUh7uGrrJHw68Wix3sz2UDhA+6o8DK
	 n45X1NIm9vZfQiWf69IoWMxxILjwKdwYE4MuWxVDlucL1YaHWDOF/CCTce0j2TIuPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wLlOt5BqAudSBvCLwms4UVeNEtVGtQJzGXsy/KkAsNQ=;
	b=Ulg1z6+bKiZHomx6OuodybXl0MblPhGR2Qyl/smFIc1hsyPwbP8ann64AfhHufvGtcCS
	 TYTFw9DdiLi5CAaXdf0j6/T6Q9zswyNUvj6Z8IWjPuEVtXtduiWSqMKSPmQ1Eq38HLYCU
	 PkWAlWdM8CFxnZL17VR8V9sbxIwYvUatgGmNs9NH6pw/T7zQOQapFDQFVcMFjQLvVJZy0
	 Z/mtA0NqjEU0MeFsNztezv1oEOc59Ud3FJDPq9h7l6qamNo54z9mXq+2zxxOcATngd0MP
	 0Zmbw71P2RH7zhQlEg6MJwci1Fv6WOzVo8OaegZ/2JYpsCN1taby2YebyUz2ouvoZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g+dp/QUl";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11F3606A323
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 15:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11F3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+dp/QUl
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386ab9ab619so19991538eec.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 07:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225525; x=1796830325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wLlOt5BqAudSBvCLwms4UVeNEtVGtQJzGXsy/KkAsNQ=;
        b=g+dp/QUlXYqCGFGm6gPKQ4nVC9oTMYuwIin2lcvQF4EsnyahCHCfXEXsE0Rmx5NiQg
         AY/sMcBjStf6G6N40rHDfRx4PGY6z0IB/OQRBDYLYg5hG6Uk2wnuY2SpbsOG6/Shz4je
         vprBUF4J02+LCe4SUb4vTGTfYitbqZedNbhRVsB/4qSdzcBgIR5zKDPqD+eXH6t2FkcH
         s0kkFIdUK90NvgF5Tn0Oco/nFRKga02KxwPY45KRTzcjlehd9zaPlzLhWcRNtOQFkd6G
         nDerg6cSpYT9VMDm1kdpH7LUjb77kKP+N06vBXI1JEpOK1q85PwxSyuqHCW2p5PshD2A
         YzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225525; x=1796830325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLlOt5BqAudSBvCLwms4UVeNEtVGtQJzGXsy/KkAsNQ=;
        b=tc3a6X0Vn63wnJqvTxUzx0yEqI60j4vxUaEbLCkJOy8FL7qhx5cVhUL+9xNTHKo7ER
         7sLp63VRtjAFpLWWoMP76zudbIFgF3PSL7uqV9d3c8nUDoqBUl0ZjKPlyM9tRka+VBxo
         gOQGfzFP5xnthz0Cz5JsU7DJvx71sGpIUny+oWm7OqlG9xAw9XhcsBvtQQevp6Q9f4Ei
         1MCB9SqJzQaaun2hjbYVinmnDzFQrGs8+p6t6Ehd0V5KAh4TtpUMztAaDOaTK8pPorWd
         1rb3Q+drsV6hLQr1Y33k5UcodsgmDwsLUVlosNw6oinKoAEBJgevq6xTM7S43c7q1hgq
         iTzQ==
X-Forwarded-Encrypted: i=1; AL+hErGIK0RaiIZK6p93UoqLS+LGT3ZIJM4HiTkCG/2Qc/lsnYJAvoPJUewwS/7QzmvCRCnMmA0QO/oKGzbam2KwtFMpaQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/e0DLDYKmcAq/kyMHwklxz5NlwuaR/2X8ULNWkhZvXMJjWiIMj
	k1EP9RsjOX3q03oN0RcUOTz0ISS5tzw9AsEQmEpHnk1Byb+/WwKvK3Q4
X-Gm-Gg: AZFdTZcjaHNKgWo0FpjmhfCDPA0WK0IUgng7ZE/uWKistPilFOHIA1Sa/HZ07FOkZEF
	78bT+DsJQYum+ztzM/xDMa57hMpKyEJjZuJVeMsJ0N/a8pKdeyjRdZPpyjzlQhJrx9iFV38NhE2
	Kfrk8nzkX/xpu4VX5rWFDuttEaTY6/DkAlXz2sv/TBOPC+vr11fknBgCFkN7Rp5NysD+Z2bH/S+
	SD/ah+GKax2lR6vNZLtiP1C2QBO7iE5R26eB0VXirWL0prajgcrNiYrU9b9HCVjwvCUzpR+xBoO
	YJJ3Nx7O5Dk7Onbgc+C2E0xEZldgmN2Kd5D8FJl3Fru20zt/EBc1q1gOlrJ1q71n2UGh4onDUcj
	wm1sq5KZ8NtXaSSl3VRa6sUey4LSR9+dL9Zh+3SXfKj7QoovSiZqhNJ0xz27/I3AifjZCPEaaN3
	U+2Rf//8D98y+bVUirZ9RP8Wy7htPJBLkQjzHTDJy9H7Ng1/hj81Err81cnx3ZLMU7N5BFOdqHI
	8qmEhc4aka+R6Xlg4JYk3GbWTGbs9U//KI7cMCVb6oTK7gkUXnEapxajHVY3aZr1NHVxJSJValf
	YIAZKEqk0eZ8QQ/ZjKNgPiuGqxRHalV4So7ait13VLmkiXqHBtdILUblMyIHkzbs9KDRsNlPf/i
	VKCah9u0+/4R+fg==
X-Received: by 2002:a05:693c:60d4:b0:369:fe81:a575 with SMTP id 5a478bee46e88-3857111f203mr49152198eec.35.1796225524324;
        Wed, 02 Dec 2026 07:32:04 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm106507398eec.8.2026.12.02.07.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:32:03 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Thu,  3 Dec 2026 00:31:37 +0900
Message-Id: <20261202153137.701735-1-hyeonjunhong330@gmail.com>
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

rppx1_params() validates the parameters buffer in place and then walks
it again to process the blocks. The buffer comes from a vb2 queue that
supports VB2_MMAP and VB2_DMABUF, so userspace can keep a mapping and
modify the content while the driver is using it.

Everything that was validated can therefore change before it is used.
The loop in rppx1_params() reads data_size again on each iteration and
advances by a header.size that it reads again, so a larger data_size
makes the driver read past the end of the buffer, and a header.size of
0 in a block that is not handled keeps the loop from advancing.
v4l2_isp_params_validate_buffer() itself reads data_size more than once.

The other users of the v4l2-isp helpers, rkisp1, mali-c55 and c3-isp,
copy the buffer first and only use the copy. Do the same here.

Fixes: b562e72bdb98 ("media: rppx1: Add framework to support Dreamchip RPPX1 ISP")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
How this was found and tested:

- Found by comparing the callers of the v4l2-isp helpers, with the help
  of an LLM (Claude). Same review pass as
  https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/
  but independent of that series.
- I do not have R-Car hardware. Tested only in a userspace model that
  compiles the unmodified function bodies of rppx1_params() and the
  v4l2-isp validation helpers with AddressSanitizer, while a second
  thread flips data_size in the shared buffer.
  Before: heap-buffer-overflow READ of size 2 right after the buffer,
  in v4l2_isp_params_validate_buffer(), within the first second. I
  could only reproduce it at -O0; at -O1 the compiler merges the reads.
  I have not checked how many reads the arm64 kernel build ends up
  with.
  After: 400 million iterations without a report.
- Compile tested for arm64 with W=1.
- Not tested on hardware.

This conflicts with "[PATCH 0/7] Introduce v4l2-isp reset buffers",
which changes the same function. I can rebase on top of it if that
series goes in first.

The copy is allocated per call to keep the fix local to rppx1_params().
The other drivers allocate it once in buf_init; that would need a
change in how rcar-isp and rppx1 share the buffer, which I can do in a
follow-up if preferred.

 .../platform/dreamchip/rppx1/rpp_params.c     | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
index 44b0c2e673b7..241b92366a9d 100644
--- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
+++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
@@ -5,6 +5,8 @@
  * Copyright (C) 2026 Ragnatech AB
  */
 
+#include <linux/slab.h>
+
 #include <media/v4l2-isp.h>
 #include <media/videobuf2-v4l2.h>
 
@@ -49,13 +51,20 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 	if (ret)
 		return ret;
 
-	cfg = vb2_plane_vaddr(&vbuf->vb2_buf, 0);
+	/*
+	 * The buffer is shared with userspace, which can modify its content
+	 * at any time. Validate and process a copy.
+	 */
+	cfg = kmemdup(vb2_plane_vaddr(&vbuf->vb2_buf, 0),
+		      vb2_get_plane_payload(vb, 0), GFP_KERNEL);
+	if (!cfg)
+		return -ENOMEM;
 
 	ret = v4l2_isp_params_validate_buffer(rpp->dev, vb, cfg,
 					      rppx1_ext_params_blocks_info,
 					      ARRAY_SIZE(rppx1_ext_params_blocks_info));
 	if (ret)
-		return ret;
+		goto out_free;
 
 	/* Walk the list of parameter blocks and process them. */
 	block_offset = 0;
@@ -63,7 +72,6 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		const union rppx1_params_block *block =
 			(const union rppx1_params_block *)&cfg->data[block_offset];
 		struct rpp_module *module;
-		int ret;
 
 		block_offset += block->header.size;
 
@@ -107,13 +115,16 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 			dev_err(rpp->dev,
 				"Error processing RPPX1 block type: 0x%04x\n",
 				block->header.type);
-			return ret;
+			goto out_free;
 		}
 	}
 
 	/* Trigger update of shadowed registers after frame is done. */
 	write(priv, RPPX1_RPP_HDR_UPD_REG, RPPX1_RPP_HDR_UPD_REGS_GEN_CFG_UPD);
 
-	return 0;
+out_free:
+	kfree(cfg);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(rppx1_params);

base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

