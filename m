Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224675;
	b=3FtLPLPqhmgr8hYpCOEhkN0YyAHKZ2el5dzK93KINb5EjQpO4daJC3pzdyyfqBK6iUfg
	 EQK7snIKSB1w1z9cuXrjceg1pROw1hjXGD5XnzBxZuB97sVueEnFUoMKIrkiJSbVMATAQ
	 BBHySg5aPjRclXBDwsHSWcD7DY9pQNbnTXLZXV4kq/cgxC18DAZ1bOC/3xx4cGZ95J34t
	 edzAtki1izaaIJq79g4v7JAt38OMr3qTjkMPiiTd1AA/3DJY3qxJ/ST/jsfwjYnuRfu2V
	 /gfLJiEr8L6X5ybni7WrhRYfLuSmVtw3KExunoELEPeulLMmGrjwNu5QXSrQBdtMnow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
	b=wWSDSXe+TZhcjh5WDUscqBmFBtDNpllmKPIwuesZVQ/ecE5xt9ybSwtFraUSMU+KWSTS
	 9Hj+l+yQlK7PKZxqe9zDAIUyBY+FYJyvBLynh4n/Cwr3XMql2v2WsoU4i/9mEc3FqKZV0
	 TeICqmB3NJVXwxL0RYOGuQEmVjEISuKWrBVOmq6T3bLTCCHXYU3EMDQdY7dJH6udTwakw
	 BdVh5y8oTWcy28KDL+YkyfUXLVg5X+I71zpYymqbw2opCQGaZU8tv34Fx5+5NKdMdip7E
	 ot961C/q12fvHu4H6yMOfm/qeZbRbSfl2J6OAxey1LnoG0KskND2ji9Nf7pMr/ZrK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED6606A334
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 15:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCED6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso13871386eec.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224674; x=1796829474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=SekmYhy4mexnBquSLGB6Eh7PaJTa9XEffoezU29gG/S8gxHwBKKcOBXzCBhOMC4bp5
         BO/XakO1gWb/fjpREaytN4dTfN/NuHMR6MRDfphwyiU5rTnpgoXmPo1PJ3NyyuyK5jHc
         rWz0VQbEoiIMuc5lakTcENeVPMUwkr3ywCz75yiC8Z+S5OASI/Ckd/z9+odImnLpDmX6
         gEvjgDVyB/1r4sVfk8zcm1/3/uTxMLR0QreT4/BcINqfIDVZngHdguX2f1doSOGUEwn8
         316ZvTHAVxBbkMfAPHY/SCuj+wu6B9NL+sJ1tMuY6K/UjvTrwrrH1NhtDFUejTHTbBzX
         i9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224674; x=1796829474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=DrPRNM52Ww43jhCnhkQz65vX0L5qKbqvMwriv1t+8ENMzo6C0F9f30Frjid5k1rPrw
         nUEL7ItEb/EETXXNEFS3Cn08x/bqfRcb1bkFELJsfd2PZD8fVP1PVlRlyYfkO9eLb4oM
         DgMhpmls77RpDMfY0Ho7yX1SdV9aMoixH+lXq+e4fvvLrdOlbQpG/5C1k+WRuEMVAFI+
         pzJOZJIQacZbBJ7YRblSW3zHOkWDekUC+W78N4s4Okra+e+5aeyqPDFTI762Hl+xevo9
         ge5148mor0gOn+sZfQTKDwp5dGTCsPQ3/wthK/47CyUw1aO/oZxrP1btLOVx44jnhCo2
         0KUA==
X-Forwarded-Encrypted: i=1; AL+hErEfFPIrSfqDC5hAa399ZcvfH+zfuJng9TpbWOeGj8jjOopqJMprdHuIhoGEDz/CQMmdpQLRb4Zbj8fNeM+Nm0YzZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/NRo48GVcQmnNqw6yyJwn9srtOTP7cR1UioAeNO0YU85GBzH7Y
	oBHQfxJ2LAMVNvI2VxN6a5aZ4KFbWdFbMZnZURMX5B2ZGKvG4n5o6BmC
X-Gm-Gg: AZFdTZeu/IbK8DncdIJ5E4k3SP6qZi28UOgeDSGvahtsDr+miMnJDob39Ml9eXbmnLj
	StXrr2MkWV8m1r0NKPEC5f2IDtT2Mn+/BNm4RTOnjlyE8nI9Ww30eKSYmQ41TxRmxAw7W59PwNB
	5PWsdoTCaV8r4BYojzGfDQfELKYz0NGW53VAp1ZVXHASNJGjPavXz8RRpZRn8PaJpGCq0cOCrfO
	Rh42bmYrjXk2eDmMoyiRfMoPoWP86kVKyIVaUkanBYIsF+vUhjCgrxLeNiM8D1gcqze/uxC7IBJ
	jIPENK66PNzMb5GNyjcK3Y1C4l4W23y2TnskwwTXvNavI0bb5wfdFWzHeVLZnYIRXoqfah87QZ2
	2FXJ+xa+mTcGV4dg5Fxj52LVcsbt3Cf8INXSlB6DqTxcGpAX+GggO5Toyljr6Pav4jILmC6tyx7
	2IeMAEf4JYtyZ/0Dn9CWBP/KpgtpWfc1bvxGL1rKgLhm/SZ1LPxQzwxFjLbLDYxEYUaZ96hrlNS
	/re8uFc7GPsVjJl6FKPpFLDBSnBkV5oXnFrMjMoS6GDbOh7MHU+GdBvNU64il9mZ2b/ahh1u/gR
	q+bTZM0uBM9mcAeF6HBQy3I0atqr8ofFOdpjuuHuYqvVOlKAjI/P09NpjrCuYayEbph6qGYLrTe
	Ddxo/kHZPunku5Q==
X-Received: by 2002:a05:7301:4298:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-3873b28275dmr319006eec.9.1796224673976;
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 00:17:18 +0900
Message-Id: <20261202151718.694973-3-hyeonjunhong330@gmail.com>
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

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but the rppx1 block handlers that call it do not check the result
of the write callback. rppx1_params() then returns 0, the remaining
register writes are dropped without notice and the truncated
configuration is queued.

Record the condition in the write descriptor and fail
risp_io_params_buffer_prepare() if it was hit, instead of adding error
handling to every write in the rppx1 block handlers.

Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 5c6018491160..a5f18aeb1f28 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -501,6 +501,7 @@ struct risp_conf_dma_write_desc {
 	u32 *buf;
 	u32 base;
 	unsigned int count;
+	bool overflow;
 };
 
 static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
@@ -508,8 +509,10 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 	struct risp_conf_dma_write_desc *desc = priv;
 
 	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
-	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE) {
+		desc->overflow = true;
 		return -ENOMEM;
+	}
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
@@ -534,6 +537,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	desc.buf = cpu_addr + 2;
 	desc.base = io->core->rppaddr;
 	desc.count = 0;
+	desc.overflow = false;
 
 	/* Fill params body. */
 	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
@@ -541,6 +545,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The block handlers do not check the result of the write callback. */
+	if (desc.overflow)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
-- 
2.34.1

