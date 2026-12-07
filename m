Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631638;
	b=CNKPdnbbeOTH5ZEW/Gsi6ruwuHLJ/bqsGSVfL8/DGttZhzTUOuifLBxRjBixwJzbLzyB
	 Ko6xZD0MKHcw8zkqw4jYSYX2K/1EC00VqpUFj/dvMYjrhJObk8wSlqfA0e95+9O3UprS4
	 4AeyjXM0YCKBhOokCw0VWlIDJumKCGyMt87gPLERC7OxZom3rIl+DsjgjosoZRUYqEZ0M
	 43puqqpDWkYjdR27Sf14xa5g9JJsRCviNP16p3An34+I1R4bAoqP6SgLol7Vi244lXJMi
	 BpHMsf0YlnmGhb+yb9M+zRHFD1tEIxzzuTAe2uSShaHvXlrLF6yVPGV1RFpyXxmJ1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
	b=iILjswuomXUvmmy+6OVAh+QZ8VpZHo9RHZehEK9GtqtmbUqNSg/aqa3C1eMI5u8bB7EJ
	 2RQNzue4hw/EN9JTQp2oO0MfLS0yNoLZGXac5ABJQ35EfmZU5uRLhQcnGc2dxmPfzca6U
	 5QCmOiXv689WDdNww2o2JbXW5OxYId4U81gPlUnltd48/X2GdeGgraufEGo+r5dXtNxbH
	 JsyZdl7O/kCfAD52POZSGdBUuBMumbZzMPGWFPbNDUjPDnbD7+ujR8PLwjCho4D3nnvjE
	 SxrD74ZhWaZMwo6//ddDFpDHC1q6SKO+D31XbmeMlEQN/B1rGR5gfDkrKWhaQ5FpbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkteQkj;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA30606A31D
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkteQkj
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2e9ae391a05so19722265ad.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 00:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631637; x=1797236437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
        b=qlkteQkj39ZDOBPuMLyJmU3HrQ0uzsDNwN3wh8auCoD/oAJohG/WdxSiRGWZOVdsYv
         2jzM74ATCasc1iwugPvmv7BFJVpmPtPRJQjN9f7wiS/QQWFy5PtF0+60S9Mey+yN/eIn
         OoUdaXbmPK7Vfrz1auZkFSlYQalarguE7N97qeI2uNL8NNo09rdTiVy7zhN333Q6LNhr
         9T0AihdVy7rrZ220cP2dEh/XDlTzjONw6lCxFliqQlB5kS6OKfnAvrBuBCsJP11TuuGP
         PzA16/LwZUsbkZzJqaZXW7uryNJYysSgPuLVrDXpMowRebzxKZaNlllzzcovw04or3Yq
         GhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631637; x=1797236437;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
        b=k8IVutUKIFP9VgYGEyYFCH+rIC3d6NFxStD1WVbENVD/yFYAd6O1/1nmWpoWeWeyJX
         6ecCg4OJ+yHggmzPESDwtFvzC3gxYxUwohVaYIYsuIZGciLDDEwhPIH3KySZvMF3o8XL
         p1T9rk78D63e7CQBGhP5jBAKJY2mnUrDE+LOWY5G8+VcdnTNThIp0AxhRXXe4hnfqr3U
         4zSD0WakCqjSHLcAiAhpZvIgCYnHo2wOWzOLUv2cVpdmudOvTyQ168ni9aBUPu5+p6TQ
         Zu7ZNgv95fKUmYUaKe2k+VLWNi57VeMSqmGx1TCR6yURSKYGsTY7qmTgmtLGZ3HelFbS
         KqTA==
X-Forwarded-Encrypted: i=1; AL+hErESu49Ne5Ak6jl9M5xU9GiR0F8Ta3GLygReHcoRack73j6Bj8Wef1tLGnc+9RXB0VPghM/7PbZbpTJjA5Hk1BbYQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ZeFEz0FzxMYKq7IcyyUBR+F8HGBWo/J+xmEztbmYlL63dZk4
	L7LlS3R+U6wniVOWYc88nVpnfuEPD44K7uSjpsMt5lBVYxRyUNPiVwxj424Zbw==
X-Gm-Gg: AZFdTZdrzQem4PwsB3kn+X4D+jbQZApgwC/jSAYPT/1V47WjXzWZ5JxG3LaVIUk1BC+
	5MtSuj+4XLhVe0qxHA+nKV2IZ4us2xgsVdh9Z9mtbi1d/norHycW7atZadHL0bmL5LS57dhSqLG
	9wpMpRCZh8sF7eGxnhDYt+A8yknvkVb9Tk0+1eOQKjsm1tL2VxuJhqtk6AHttmbzLz1jZqKQxWK
	fM6vtLVmAtiX6vkT3CnRAN26p8RdbfN/I5joUyCF0JwWStZ4/p2MuRAa8xmCoPmCmGpUxFIReap
	0iQIupC1G2ZsJo0/aMmvOOAI6rdrztHhlg9SNHAktoPOWWhTpqqmuY3iuGaZZPDyXIV+DkCrIe8
	Q64lvX7AMTK96hJCjDHHO5UgHEk0zIfYI8wxQ3VrZ7U820SA5vaPpcLmBljqaXdZe2o8yvZ0N3n
	21S2fLqqqCKe2XJdVSKOwwngSFwvP2FQcrZ1ilaak09I1hcs1CZtch8jBXmc7YbZ2ZBVDWCXyc6
	EEDRnUgUGubt1k7HoozHC8Wwk42kV25oQH6AppeM9XnCTYqxKRDInCjX9f8gkYPqwLIAR6zn0ep
	7rekYyWDEo/arNkNqEim6pc6sWCC7kB30B8P+A==
X-Received: by 2002:a17:902:e80d:b0:2e2:d3ef:125 with SMTP id d9443c01a7336-2f1ba05c5cbmr68484005ad.5.1796631636894;
        Mon, 07 Dec 2026 00:20:36 -0800 (PST)
Received: from rcar_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm46004395ad.48.2026.12.07.00.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:20:36 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
Date: Mon, 07 Dec 2026 16:20:27 +0800
Message-ID: <179663162752.24100.13035726939700918674@gmail.com>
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

 drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..d0695325703f 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -517,7 +517,13 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 	if (common->base && enr_bits)
 		rcar_thermal_common_write(common, ENR, enr_bits);

-	dev_info(dev, "%d sensor probed\n", i);
+	if (list_empty(&common->head)) {
+		dev_err(dev, "no thermal sensor probed\n");
+		ret = -ENODEV;
+		goto error_unregister;
+	}
+
+	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));

 	return 0;
