Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838946;
	b=cGQ55/MzNRUFqNryd1wPkkdXYAeWiBQm47AwZ/LAaWCUhjJYsC24ZSiEOMCZas44L6FH
	 FQghZtQdCnwWpuacVQ2IsynEGrsk5iiKfaAyj9BEgykIz4SWUQFPfEQquXPF7AaVuOgIa
	 yP5LS3sU5iO525KjIqsibFVU+2nkjMv4fxUJ9KKhexz8h0er6hyKwgHwGm3V5H1cZkRlO
	 XkNI5dynuJcDIZkyseLNkp3UZ1Ef08yzAPTcsR7JTZO2qWiEzdkB6tGRW5G8bMoWhdsVn
	 e6hXqmvZwk2vp66akXUbXYacEi4FxOV+qD+dLPN0cavwKKCk7GDHHHx9Enp3hnOoIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
	b=VR98jByVA6n2mPb5lu7euvDskQoykPXMwM/BaqdzEaawGVDgkpdsgj0bEwZPTmGzxyrf
	 vY4LOcmEVdJ6YJtNMErI6Ffx5GyXSWkyYIS1De1vMMGvvat7k9cbha50E6/jaFwFqL4xs
	 CBJMDcAVqN+pqaoXU5qMXwXvUxcZu2k1CmTQ+85Kh/87g9Lui6XmYrVVfj/dxxGxbQhYI
	 qHXdAJR3JsVdVCkdShtIFhT/5wdcro6UawdA7/hiuKHx5lyHBrXnhewEB8MdxFqvRILX3
	 JfetJdiRk6071xg2jLqpqdisssqAJ37tFqDMyiFx6FiaIbezdcbUaEDgOCLSDO+VTKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOPnZLNw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3600606A330
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 17:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3600606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOPnZLNw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so1704842eec.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 09:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838945; x=1797443745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
        b=TOPnZLNwjjYL6P06gpdpAC4K0SVYBxhs1VVvCwMo+fnS2gr+QqLmG65TZWdVI7BsKq
         eZsHi1SheGQ9wIC4Kk85gSbPU1rl+8k/X4hBnhhH5xBNZOgIl3hyN7HH0qicF8K3vwFh
         pWFWUFx5t4vPq19uHF3RpckCXvUP04Zi9qRkcQxglVbwpGYQQsYnqK4GuE7PXxvXlOb8
         G1r7KOaUAtK3AmEbNWsVsU9HGU9UFXK/5NKJjuJli7B9G9jhh4JzxwhhnO9qST6IOGFL
         Z/OWnH/Hpo+pUbCpsFJUNoyV0PiVkDqDVbTTEljRGC0KSjxYSAPaV4KCOtX1irxim0ww
         NupQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838945; x=1797443745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1faiFmjqQcD4/tQHxDFisBY34/QtqmZO6tDkexbsxEs=;
        b=TeWNyPMY0NOWVIb6Cp+CnYUmwehNDPncNV73IpmnZqHOnS1qpQYJvR5uoppuR0So3D
         earU/CZgFPcBjaymeUwGSYfMr1xaT4Bxr53kyd8WkhPLTFJGGOH1hBNL8jTFxx/PJlAH
         +rbKvHFpmavTr9k6EbTpKunh0QVrELWGDX53ZdXZToLek98vOZ+Twd6Q5bNes7/JMUnO
         SQFqnp6b9UaQct3TwRxip0+ZosgLbgBnZrMvmQWBDJF+sjtOQW+lLzRci6rVqGE1jdVw
         xZHBMSDAC4/9mwwcq+xfMkjo+mWUGh+6inx4XsElA8vrT3ea4+q49BwchKek8sQg8+ym
         n52Q==
X-Forwarded-Encrypted: i=1; AL+hErG0YlYRB8jP+VXOP5LDgwrDXBAv6W6lBIkvHPQTSC3U8lWUbR8ETT7seJvhvqIuheOl9Kkmj+SRlIf40Yt0g+UVOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0jZdJ5mj8MUNxaOnEaePE8r7Wkh3MFkXqnHVBl3+p6QIEe/Lc
	YbKZ/xNntUbN3RUAqELehhD2wulfb3jfEwnAZ+9twOCK8gwU8pydtDw=
X-Gm-Gg: AZFdTZddMXoXIQW3N2eiNhzVZC9kaIf8Er1YkQn9GEb3w7avojMM6FwygsFERUEuOJs
	XSwIw7K8BasZ7rvjj6AQYt/kNXufRv53BMaqMAndPUNwsRGlsUV478U/NHvPqsUp4SbOPn0OlwK
	Qmo5FZ/EXRmPD8HFFPylJKnwxdLz683ZmSBF0j8DoDJLwaIZsX8KW3wz0ObAjWfpYf0nhPp7LhM
	OiLTygaPv3Y3iITfr/3RhD2CrJdWgGnXqDYqWTSdyPjG6H5QoL3UA0CC5HbWdXvmd7tSRoYTJqC
	gBopaCQupnHIvEQ8z1QrQuUt+7VnZh0rwt74oQF/yhl9qh8h+oxNLWMjWspJXNTr1mpQTC77eHO
	+9wMsrdN1f3fKL08QJPjewEzoNc2O2S6iJQbEtevmTuvbYMu6lKsuViI4/mZ/ymf+mwg+TxpAzu
	XEwnmlfFkyTeMK7qnOgJWLmQnsOeYAzTZJnDUf16Z1ewmzZEUsu5x2bz/Eda04veO+ygziB4513
	p1A7BYSDhqIoWSLfcQFE5btxRGsN1JqxyP9AzBm1eIbw/8HdMxGWZ22qe4DYe0K73OoGdFIE6jX
	5o2eek4Yv506U1tIMMmKX4X3a7SO5TyufuGrTVIPhlMkEftqYOtK4NKR6RT+DBF/VqPH+GrfA+J
	fYmCCWyF9NrTS8w==
X-Received: by 2002:a05:693c:6399:20b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389bc372704mr3232968eec.22.1796838944681;
        Wed, 09 Dec 2026 09:55:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:349b:8648:5d3a:33e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm10493186eec.6.2026.12.09.09.55.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 09:55:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Date: Thu, 10 Dec 2026 01:55:38 +0800
Message-ID: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
today. Only a Host Notify setup failure reaches that label. The driver
disables Host Notify on Gen3 and later controllers, and earlier
controllers do not support DMA.

As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
the adapter. The call does nothing on the current path. If a future
caller reaches out_del_device with DMA channels allocated, the same
cleanup will release them.

Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
v2: Clarify the rationale; no code changes.
v1: https://lore.kernel.org/all/rc-b1-20261110-vc-182-eee62ef398fd@gmail.com/

Based on linux-next next-20261109 (630059a5a632).
The code is unchanged from v1, which was compile-tested on arm64 with
GCC 14.2.0, W=1, CONFIG_I2C_RCAR=m and CONFIG_COMPILE_TEST=y (object only;
no new warnings). No new build or runtime test was performed for this
description-only revision.

 drivers/i2c/busses/i2c-rcar.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rcar.c b/drivers/i2c/busses/i2c-rcar.c
index fcb15be59cb5..b5c964c367e7 100644
--- a/drivers/i2c/busses/i2c-rcar.c
+++ b/drivers/i2c/busses/i2c-rcar.c
@@ -1241,6 +1241,7 @@ static int rcar_i2c_probe(struct platform_device *pdev)
 
  out_del_device:
 	i2c_del_adapter(&priv->adap);
+	rcar_i2c_release_dma(priv);
  out_pm_put:
 	if (priv->flags & ID_P_PM_BLOCKED)
 		pm_runtime_put(dev);

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
