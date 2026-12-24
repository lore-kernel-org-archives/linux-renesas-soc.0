Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096715;
	b=JsfPqmCLu9HcrGQ8SQ+mKU7h9NW7hXiXvLB1QLnOp5pxrNb5KmEvBDnFZ9FCCjjHR1Np
	 p/zhgokfAUKkCWAby1WBfUL3d81C/Aq8VibQrLc1gHXjZerscRn4mgaom/QiSqsgA/tLn
	 LJxrcd98yFEJtgawmL5WwagP4no74Lb/ewkhHuKbjPMjdkFN57NqvAkjkgeBcE/6goON6
	 LOFLJTkwUedXldy4OTaf3pkH5ZznAjKNX7qdDZ3gPamKT2WV5Uqg7mC7C4iN102YbqT8Q
	 NfCPrdDrNZlmzoQdY3MMOF9vbU9OKQSsjffRKlqA3tr50HfTjZa0/8zhNHDkTSJcFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6gCrABJtYQJCuDHT9GJbljjJYdQs1bEw+qyJ3h1KHck=;
	b=OF00CnYez8rKT/f1wElKlHvQd+e82Sq4lS6aftl7o63BF1L1v1z5tar77Hc9usH7wV5d
	 43ywi5NdnhS65amcyBfFoI8C5H/ybuy8cu4McctyG3VgP6ghC8yEPOVK7OJdu6f/3sSjG
	 Ol5M/9jl19F7NeWPuqmm6rMEK8L2pafSeFj6CZroVdl5eh4UHnPwj9nMKyJ+vUA+3KRBC
	 ttFz6/7sZI6r4HjpXS4F5ceXd2qH8PjBX5571jjTqnznHEbNHGEzeEkyzYD0sW8NG1QRt
	 dhyTytOXFXpAl4etVMxk2ZSFmdRzxgLCzmQr6erLAuIn/+9IaAksEVTb/c2hW8PBgJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=M0+bYL8o;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5153E606A31F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 07:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5153E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=M0+bYL8o
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so18772655e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 23:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798096712; x=1798701512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6gCrABJtYQJCuDHT9GJbljjJYdQs1bEw+qyJ3h1KHck=;
        b=M0+bYL8oMxn0fv2FnXe36g8k/6cAERRuEvHhsqx7EcjSwXBqLB8MgTZ9uPlNudm/+Z
         kzvR2DkRAUTWqu4ISDyXprJtxlcrz+5H3QJR3vqchzTKLNaaj5fMtYkKghWYTtoVxers
         HNHyN+7ukJIEgAZW76p/xF6GLTcQWCviDwiBKbWkW50LBVq+iNesz6quooIAF7mdkEc+
         fkcna2RMpOaqHfWOUk2l6lGfPnVwHvQJJcoFam3Z8XBe0kQOxToeBTb2QILb+clwu75Q
         hMeGIE4qCsQ3vo4ayt8OWPaBA2Qr4B6EulGfMuGKOXHxhV4yTKnYwLcFTV1ZOFQBo0BH
         q3mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096712; x=1798701512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gCrABJtYQJCuDHT9GJbljjJYdQs1bEw+qyJ3h1KHck=;
        b=bzww7MvDekW20bJaass0AEycaNeyyM4WkD6unuWIXS5aL7qNDxPcdr2NpFgV0zKnrt
         z1KSIAHwtUredYyyyUJ7DFTe82DZ+D6fBXzkZlQ5U2sCBAyGdlWLMe5FIjOda95PhnsP
         JpwHVuECmUvY0qMsQaL7qU1eSXYKXcWOQ3WaKL63AWD1FiaALrl9UGDqHVERe6Z1CDCa
         Efg3GWArV84DwGu/QG9mX5+zm7K1SRzSZPP0zl5XsnmLvP06u9vuYtpldnKt3U5aTyaX
         X8xYs5HIqbbMVZom1kwKS7IdnWyFj9CtZbeYQi9QjMNrioTxkdk0NxGZPj28extRnM0D
         YaHg==
X-Forwarded-Encrypted: i=1; AL+hErFhd3TKqzj8wiBBsHxhzHZLhs9lFUzOFQCkNj2gBvO/6ZRWWvP1ukGur+IFASMsYEXcNFjO2XLZWCMmdpc7inT/hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH90JDqFUYfTcjHdp+eAeOa4A3MoXjyUjssiE9WZv7qZcj1Uy0s
	eCCZzi8cJrGJ4E3MzfZ+yE+RggB1innmXyk47vckauiFd29nGHBlXTrgtMIqzhjMtuo=
X-Gm-Gg: AZFdTZeVFwbGrlseK+1ebfLPGaASFSWu1P19Yc0K8hAHAUe1J+1W+Qrli7AeeXJ0oao
	Re0/Q8hTgQ2gX0xz/lgUodPBeS1jcI9QcmwMMM0lySaX79Vne+xQFx5ivfx94xnXrNx6PtujLCv
	+9UDUG4k7vepqAcDgEHbXML5aE9tFoXUpGyf3UXkolPGb+WxrJKmEa/1NsrPKUVtIGjCWNw0PA5
	Sne/9NTUhnik24bMYVucL9cbzTHiwAQrCDh/5YzlmRdM+oCDuHNruE6VEAdWAnkj7E8Lg5e1Dme
	BvooUOIMMWK1uSYzt6Q7vdFGIjpEYKvK7iHX7iDuwiFY8uo1A++34kFOBQDeyAiasyr7OTldml5
	GJW3PRlDXSYD+Utqx4pcHIhRstW+urBOlkKjfOHnOhuG6E1jo1jBKLSgXDYEmWwJPaV3c7YwxvN
	tx6g7sa20leJH+oYHVbZro9oWtMF+e/dPbU9g8BFPhbuxbbjkVRD6r76kCBnfjERTDk4zbPaaoj
	VWEPYSrvtVcWzgKpLa0D0YyURZ3I62bLhn9Y1UG2x7i0ARlxU6esFBTk4m8LmO5lhrTjtZr5naG
	ZM4v3b8Ydl7eJN9ajQiahVhbyPXHu/iE6j7tD0ZS329xY7T57f9ThfRDJeSsIK6rAfK340UIwYp
	0Z0ElUIIF95+Uv8akLVKf94W7
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr145250895e9.24.1798096712504;
        Wed, 23 Dec 2026 23:18:32 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:d26e:b19:d05f:d8de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm302108925e9.3.2026.12.23.23.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:18:32 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	biju.das.jz@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH] arm64: dts: renesas: rzg3{l,s}-smarc: Drop clocks property from codec DAI
Date: Thu, 24 Dec 2026 09:18:24 +0200
Message-ID: <20261224071824.468359-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The RZ/G3{L,S} SMARC boards use a DA7212 audio codec. Its driver manages
its own master clock (MCLK): in da7213_set_component_sysclk() it rounds the
requested rate, and on power up (through da7213_set_auto_pll()) it selects
the PLL clock mode accordingly (table 33, "PLL clock modes", of the DA7212
datasheet).

According to table 33, each PLL clock mode has different requirements
regarding the MCLK rate.

When the clocks property is also present in the simple-audio-card codec DAI
node, the sound card also sets the DA7212 MCLK rate. But it does this by
calling clk_set_rate() directly, without taking into account the PLL clock
mode that the DA7212 will select later.

Drop the clocks property from the codec DAI node and let the codec driver
manage its MCLK.

Fixes: 24bfc042ba3d ("arm64: dts: renesas: rzg3s-smarc: Add sound card")
Fixes: 0d4ed954061e ("arm64: dts: renesas: r9a08g046l48-smarc: Enable audio")
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 1 -
 arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi       | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index 21fd0b3a47b1..3e81ffba20df 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -80,7 +80,6 @@ cpu_dai: cpu {
 
 			codec_dai: codec {
 				sound-dai = <&da7212>;
-				clocks = <&versa3 1>;
 			};
 		};
 	};
diff --git a/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi b/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi
index 272b6c3e6f22..ac8145168159 100644
--- a/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi
@@ -81,7 +81,6 @@ cpu_dai: simple-audio-card,cpu {
 
 		codec_dai: simple-audio-card,codec {
 			sound-dai = <&da7212>;
-			clocks = <&versa3 1>;
 		};
 	};
 
-- 
2.43.0

