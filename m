Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152268;
	b=bZcfIPIJ8cCBDg1tqgvpgcokOswru/Vue9txv9VVM7UZgUzRjxDMExlyxSRr3EJby8DE
	 eNnXmLPbgn9DJ30YKm/TOJeBHOYhzWvdiNp7qV/RchBx6dN62s2PwPCNu0QIo3vwZ97yQ
	 bPxX4qABK73V9kEVfnoy0bjvyjjL4t3WdbhuXxt89DANNQ2Alr2ULRuMKAzqWyyVRDEIG
	 xYoC5qtSZ5glmz5tOvj2TDthBUqOE1wrPo+gEtsgQV70m4TaEqtZtrIlGFHvuqYeozbIS
	 WmFQNjWQyKkg8Q1FpTf+IzmbPHZAPX2HVIRRc5KW8Iw8h5OmpwIydtEhQnTYe5JksVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
	b=FD8NhCzZ+HVItB6aCqe/q2i9OxeYerZUg+owdpVFx7DWvHdU4sQOIDWypq0zFFyBsv50
	 AGd8I4cmOuvHl9VLC+LSVxtzyNuYx/s6wSbZWtkfDGXFGfsqaGSZ8x2KxLh+R9IVSxxfb
	 qGlWa8vJI1Ao7WL/59c3r3h5qZiTysboukPFC3tYXgF/TtiA4fsTx7JF5yXQQh2qPTkKS
	 CgMz45NhdhKi9GCLg8NukySG7MNWENQVCxCrAvs6smcwPcFsWJIUV9N5wP70kui10Lhtj
	 H3hV4yD11J44CshW15hpD7ywKVX1dDYR8am8hMqwueQLKo0pWeazDqJIV0uQfSsu5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0F6xklz;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A0F606A329
	for <linux-renesas-soc@vger.kernel.org>; Sun, 13 Dec 2026 08:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A0F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0F6xklz
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05b465cd1so13554775ad.3
        for <linux-renesas-soc@vger.kernel.org>; Sun, 13 Dec 2026 00:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152267; x=1797757067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
        b=I0F6xklz4QtrrHQQSQrVPM8+ptg7dIYBwYTfiRTM2BnlNBkojfpQV6CPwPKr1E5u/a
         1FaGhv2qiOiBW/kFwv1wMPgAXFEc5K9XsXTJCB8hYzPSs7AB6kAsCeSzqL28o7j+T+9p
         QeuOPQjUpSxI41UwXk0tkqxbi2WVDVf1URY57U3Bcvud4E02jukZamib+ht98gkPkc8L
         7byCTDmGmrq0nT6kYMMmOc4jWk029S8DVMdh34tD6CDU6wePyX8Ua4pwpD8G/3rE8269
         5Pn2GHMJ81q3axnerPwva1cg4i+KvrD8sI5n2wESn3MbmbUxloCAWECH/MhepC3tGS27
         tF9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152267; x=1797757067;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
        b=H9aHg8OsyyPr4ZhNMhlDfG2DikIpkh8s8Y9pOqAZgFiT1xG6waP0bRx4QtlElpDolB
         4p0qYx3cPrdNwPht71ZbrMfb+qRk3lQTa2ts6AlF7JWBujwnfrp+T9S7l5PyWIcQjBYv
         mfm1n7CD3JX3Ve00P2uXcCoUp45GOyyplYStfVYtkNRh00CjS3N9VMN8ucuGZ2QAVnmJ
         ooiUmCn624OPIkcCCNqFytJbK+coQku+kepi6i20y8k4FWsbJ+ekD+NLWk1dtxqX7FiF
         DAZw8FkLuXmlEPmL7VjXiaE7yQTYh3j8XcCLCrivmnVWWXuSPFnl3CpYqTE+d2fLKXgI
         +h1A==
X-Forwarded-Encrypted: i=1; AL+hErHVjRBN+iu9omxADj43lavvS+5kANScM/UrtAJrbGoSc/9V4VxHmemrLZP9LIbAWyJ8n3EgBGu5dkJa9fHMtytsRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNMoHq+N+MTMpGXKJae7+T1uIX2N7DuD2Mmoj1Jgae/yruSQE2
	Wwp4f4X7qGcMdWflorMbIyj/U8U8W8wqwfmzzF/ZOSSHAdMLywexlH1I
X-Gm-Gg: AZFdTZe6Htzo2CnNkzgSx3SIBD879Skks+dLMcmA2TJz9yAHURqHDe41Av3Z0X3vMWQ
	Fv/DkmeC+EzEbPkDO8zYP63GTtF+Czv6vBFwLVxhQRiwRj5UrTYjhRyo3mEZjM9PXlc2CGQnoDd
	eH8NssSPsI0TlvOgjm+rWlmv/elK7/l+sRpeWUCiInq7ls1ht61cnKrB0YAc5u8mp2nAsage3du
	qkLaT1wGV0ll2ApUrT9e5CoFK1WSKIcvuwx5cd8f9vWoJtjFHEJxvNW1ebieWRtVQT0DpRCBFG0
	jJolsSqBd2IY6WApKsVkO1ua1LVU5Fx8TNZMJpqWgTw4sxHodohIbpwCJx0T7HVX0QfnPUV5lb7
	itRQbDP+t1SvC/tAPEypg7y9iZ1RDFroyFU+Rk0x1QYpDiiZyaLnBU8FQdo//3jVyYaRmEe2cBd
	l+amB67p2EXePahN9CAle/QAtwv2qkNwEq0uHyvPSkw/kg+PPhmUe2REHNbvd0NE5kAvJYu8iwD
	nODfO4nsuRR61lEqKVqRweilGfz6GgroNmSwnTyDkRCSPVSRxuCy0F41JCbc6MSHCMiDwa76WQi
	Yp4yrWMgyH5NWiVVorfn604NMZflCwjZfQgJ3as=
X-Received: by 2002:a17:90b:33ca:b0:3b8:a67d:914f with SMTP id 98e67ed59e1d1-3b8e06e5662mr2751828a91.43.1797152267063;
        Sun, 13 Dec 2026 00:57:47 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm10932676a91.7.2026.12.13.00.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:57:46 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, haoranwangsec@gmail.com
Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
Date: Sun, 13 Dec 2026 16:57:43 +0800
Message-ID: <179715226392.23336.3706446720418829392@gmail.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Wang Haoran <haoranwangsec@gmail.com>
Date: Sun, 13 Dec 2026 16:50:31 +0800
Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed

rcar_thermal_probe() returns success even when no sensor was probed,
leaving common->head empty. suspend and resume then call
list_first_entry() on the empty list, which returns a wild pointer into
struct rcar_thermal_common rather than NULL and crashes on every
suspend/resume cycle for a malformed DT node with no MEM resource.

Fail probe with -ENODEV when common->head is empty, and count the
sensors with list_count_nodes() instead of the loop variable.

This was found by static analysis and is compile-tested only.

Fixes: 1969d9dc2079e ("thermal: rcar_thermal: add r8a77995 support")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115018.3227372-1-lixicaicai@gmail.com
v2: completely rework the fix per Niklas Söderlund's review: fail probe
with -ENODEV when no sensors are probed instead of guarding
suspend/resume.
v3: check common->head with list_empty() and count the sensors with
list_count_nodes() instead of the loop variable.
v4: move the list_empty() check before the ENR register write, so the
registers are not poked when there are no sensors (Lukasz Luba).

 drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..23d3d96c87eb 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -514,10 +514,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 			enr_bits |= 3 << (i * 8);
 	}
 
+	if (list_empty(&common->head)) {
+		dev_err(dev, "no thermal sensor probed\n");
+		ret = -ENODEV;
+		goto error_unregister;
+	}
+
 	if (common->base && enr_bits)
 		rcar_thermal_common_write(common, ENR, enr_bits);
 
-	dev_info(dev, "%d sensor probed\n", i);
+	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));
 
 	return 0;
 
