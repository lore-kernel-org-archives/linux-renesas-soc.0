Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790005;
	b=RNpJRO2PJM5rh5/Ym9pCNwr8kA2C3ifGfGFJbCe5o3tRgVrXeB/GLxgH9HVHJQVA/irP
	 75w7JNFgEGzGYqRP0oET5vpJVK3u/AVm6sNA3CW8Dg/Irfk9qBIAglRr22oi9+go4FXam
	 /8KijaRUmdQ1QQd6cwAUaq+BShVhxQ2kmp7IN1WTz3/C0vTDAztSopsUfVybnbAxf8zv2
	 T9O3qY3uHpw3iMiU+19Nz5SQ4ByJnd+Cx76pB9sLxRz43w5BhibuyafzOi8mzuniJJLYt
	 +INt70yaYTrYA999Z06SOAdbbine60IdClf+FBMBVLf3SHhRj0vvsOyKP1bgKBOnjrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
	b=VsInA5VckCyImQRu6zmUpA8WwT02fH5v8i0DeTZJzHNOR0nPU09qV7jntvf7BZSNWz+1
	 KRZg67rGz67LWfWgEgt3CEMvYVKEowDyIW4WtRgZ1PqK5KXHgpu4yf2s6AbHSRKnQl9IC
	 3h+Y1iGp1aUDlUczPCi/60uHJolrHiLoIXApvLhtcUSpH146PDQurbcT9bXFHSs8EBpFS
	 seV7Lpq3Bvu5DzvG1Mg9SKzoyUge+i3BmkJfwOsBMQklYskEh2+PSwL2UlVkIJvVzjcu4
	 8AbuCVHNZ3s2pjyG9S8aaTZMAL6liY1bAx0hNaso9Y8f79IpgyQpSQhvrtNbkokP9lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB843606A31A
	for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 18:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB843606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24933535e9.3
        for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 10:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790003; x=1798394803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=P0Qateq0aRb4S2enVNYOeuKsLuYROYy6ZHybdjwubDijeHS5Sims8GMNbItMrTfvu7
         cfKoNVwS5OWcRXN1wgBd1B2Win0ZSXkCQZK8o4nOwh0o9UvVk/bbWTGZn6IAFJta0iXM
         lvz5G8ukH45jXiS/5tIlZqDf86Xx4WhXpVhDb6kcFJq8wg/fcHVKtyJs5JOeBUYDBDtQ
         Vl3Dv4QyE4ltAVHRjFvjwhTdAsC+FwaJ8oUIUjOdEAqKLGoSnt00Dv+wGhNqi0AfnSvI
         LWnhWUPWNiOIUJYSSSlNGntFDX5CaOtK8f7Q/HEp4tBuXz40jxXQMK5TENy0dI47ZrBg
         zNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790003; x=1798394803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=KCtN3wnLv79IEx3D6BaIGOhI5dN3buhmxd0Px2u4MGrxONokAEszp8lIoRHAKwPv7A
         RS7wCwO4SByzv59eWPmYxrB9BDsu7qgCyGTq0qYOncxH9DjuYX4s4BEnETVJORU/EvEU
         vyYOHiwT9CsOEzrXUjhcMR0jOFPn9vXLHk2rP+et+BDCD0eH8DRQx7+het7lBvWxj8ng
         t0fHDymuzQvrNWkjcws6uxTZwuu9x1yM5R2Y3Gs79WwtgShCMBMSxiouYzZRqGcifhIl
         0GCEdfirKp8g6ujGOquks9i3Pox24y733fz/gptJor/97d5vMIaCvCEJn0hwWzLzDQqi
         id+w==
X-Gm-Message-State: AB4q+uH86IoC9Q7VGUgVhgeXWk8PUaphu1liigtf2QvDmigs1/aE4icW
	MVWWAKVYIdmKs3+aWPIIstgVzhanVc3U/U+Umeb2UnqG328uyYXsKpgT
X-Gm-Gg: AZFdTZeaC6+ngGMF/VOjUvZlxuWvhbowcr0TcYlcSSCGLv/6lZxr9aTawWMuIhym/EF
	1dondJH8EP4FLEDsIpAt67T/mKZpcq3UvWKtPAHfzyEfl0Fc8QDq9xV6vvEzvVdr0g6w11A3+eo
	hMIvA7S09Yltrv/oAvdobK1mYUcP/fx4Z/F3oZ31wwRji+xDy140MUu93TkGm9yEMcJPT0TP5Ha
	JZ7NMf0qCvg6qo1AnCxyby1YI/hyrRV/Jzy1JXjYeApEodAk1a7DgKCrKj3AcoCcjJ7/2zTMMA5
	yYuuh5DuJo3K2MiV0xLpbfeOskG7IzyE1m4jcjJrl05SqldXcSj5gzgmyiEMoRu0MBrjakDjJcf
	wPqsT87vgiKpGNjlw0QIiNXpETojyTyguNTW3vLK0lqc3rxs8UHUmHZBCrMJQB3yy7DvH40ul7c
	58dvaTsLDj9WLmD2AF1infn3VoM5R/pIvZMztl2mUT8pKPqq+Bc4cFuoN5digjZv2rzsK2O822Y
	RyBF9sm24dJJ4MebM8jwj58V+rRp7d6aPI/1RmyyGomcbctbqzRpH9DbxHB/6syyIySnR8eptSh
	Yau1IKAXa2eV0MG+cPGaJlbYhksXgGPoVAJhbZKsJEDpam+663Et2pMCSB+KhPqTc30/8ddsU40
	WMiHc+bkmzGpT
X-Received: by 2002:a05:600c:6291:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdb28a73a8mr83177565e9.19.1797790003033;
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:37 +0000
Subject: [PATCH v3 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-3-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=1187;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=x1qdRDWdz6lmMTNbh8Uyod6SX6tjKd92YUAtUA4Ib0A=;
 b=JMmokaNN3y3pPhgiJeRAOL8V0ErGg4S8ADcKuujGx92GYIVYxk8ngYE/iRMr4HxjeWXdvRewz
 8Kp63ijW42AC9dog/dtGKXwCM+1Pbv080Weg2zBgsOy6icBTsPcSV+W
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

