Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624504;
	b=Zpv+mxVo6ZyeqNfiPlhH/YgGgIvXZa3qetlk2MavN4bDRXue5WaIrU8KdKxS0p2suQJg
	 vIZB+915WVkyBJLJRY8MNtX5wgjsmdg62C8DDUvVUs5ik0CBiTLrnwD2Ve5hQHuDkc5V/
	 X+D3hNJpdWi2DhxpqNR4NAKH1/1VXPRgj6lN/U1vPDg9bi3IpZSXXjDGhhxosnk2ZtUni
	 ioybHvtzDA/k8Q2DPLaRFQkxc97c5FHi5AnCbX9bEnK8lKrGLTQCBN1yN2RL5XEfYVO+u
	 0SW4oAdDOc+4a7/RsQQslktxGIN5gYT/2b0S6WZxkwn65zn0IdKL38g5BAgmMI+gGwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VrzE8FSPJZX/4zySMm+9HMMzldneEN3BZXgP4cd0cEw=;
	b=co6Ud5idr0VeM8DjrDZ/UVaKcRQixWHXGUt83Y8tjbWgk8+LGPNZVDognLJgiMOzFoGK
	 vNlbMOaXWdUIGP0yq8BuRrNSKmJm4bu9nS42FMuX62HhNSQt1MO0dfReqOPCKIP45K1TX
	 pjp2vBL9yFjxTEFuk/9t2gAFQORXAji+yw4NLj/5zP0Px8lCh/yKf7EK5WKWJm8ZjkZyG
	 uMthLGAqOWFQE34P5DSptKV4bBLoZ5o6wmBWXcnvFtABplnavzKDtzCClh7O9t6MKX3MM
	 3keQMauYWeo+HOJjwbQTcFeAb8MsmV9LRHlPGaZaKCC8J+xAxT416pTEylNYawn8i7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEfWPB3p;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C066060A2620
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 20:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C066060A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEfWPB3p
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so21436555e9.0
        for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 12:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624502; x=1798229302; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrzE8FSPJZX/4zySMm+9HMMzldneEN3BZXgP4cd0cEw=;
        b=yEfWPB3pN3WfWaE+fnlYECI0AVOniM4ZEG8XbuJ45mAxA7IIT3XgrMD4/3aVFDyB+t
         m/s6GU9ZEFw0ZM/8SHZJNqt4F0laiAWOsh9ziTTfFMRsW2q2f46G6+U9pC1iD8kqECc3
         UoB1H+kRvBMwFGeIG1oFiSBzz8w2EzqA5sRKG8chJkysdzF8Nj9uGnhs6cSSOws5K/41
         hNWBecj/PIjDP+kmvP2MOCOCNmeaxE2d9goyP4Ipm7RbbjMDkIu1DpWnkDcuo5mTL3/6
         2TMYSYbvvHihoz637Rf/XS6DUZvCWLqZMSb/a4rS7t3iEzIRVs2sJszsGEyuEADiSRlQ
         STMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624502; x=1798229302;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrzE8FSPJZX/4zySMm+9HMMzldneEN3BZXgP4cd0cEw=;
        b=VLuLDnhsLo1zRH+x3EBnvwOMpVzZjtqLXsXYttOj8jnD2NisDrwEoTYWQqIxSRNPRo
         q+PQtNzBgD5JbjeXvENUxv5cBIn8tFTJbVyEXs1jCNH+ujagDhafNYYh/EtZMum2xGNQ
         3/rngOA5AC+Sb5hSB24fD8AYfnkCKNMfoym8aINxsYV6e0uQgVAJ9Ys6qiQp7CQbunLc
         KGD7I+GNGWdVPFmvLegSrAL2fhnZLD8OvshVFDrmq788rrHtPe6f8LeOtj2fwjIAdmsZ
         1FCtnIDJdQthregtikOPkCR5QDP4oFXdY3pos53ipsosV3HJXr0wxUToxD23lbIJbaHh
         RN+w==
X-Gm-Message-State: AB4q+uF64/SzGDfulGQuhncazctPnhmO0G3cYQL8X2zvKIgaDzjyX6DL
	lLaQXQMpqt8nlMjRWZEh/G9bt1N5T3di8Q3sjxGlk93pIQKULWX58KL5
X-Gm-Gg: AZFdTZfuQ940FIY3DO9KUXFv/wTI292blPVQpJRYsyFiUDgWD6ZSwiHM/xhDhvB49N9
	9BCwRjtgmXU4fDmvBfO/9kNne5eUH3dVYT6VQmJOS4ossLoTPPAO5Atc6cDSpjHqbQ9SjwHVKzz
	c0+6qyy/xvwSUhwzWqUCo3H2X0rkbr/bkBkbGEk9MVquR/+w559FzpwAdr+hSJuhjbnvuLAdb0p
	6pXMgDCm+BdASfEyaquNN21EfKp8ZIXOzp1wyY22ZzPFidfFv6DGjrzh+pvb4ff7JR8ijTGekHN
	XSMVk0qjnnp/7Ol/Urh7oglQ91uLJD8V/zZt2yV4glM8iL7y0+VnFwSNJDhggtZsFdlIf+sWT4D
	gOp8NrkjPARsNMtusbgE+EpFFm5UJkhniFT2rFD4jcVwIz/yDmKBPxDxNM4TrLSp0Nv3i247V7Z
	99jPhSjbXlQW7LneWebubrh2Is/c3nBnAr+awkbuQGocbJwD+xCKuk/WsW7ykeYirUkJQbfwFlb
	HTdSHe7nBfy94TCVN5/0P1wHdcr0N9DJmsXg8TwUyZIpEYlhJ3TrzL3ajKMd3kHgzkIEtJAm1Lc
	FtNuGLNdGy/y4iIgpJprLx4pHeknrdZC44DTfzAK6WtLXdiaF0GSRbiiIwNtmTqAzT+uaDxWdRi
	tWePKK1tnH+M=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr128842815e9.9.1797624502063;
        Fri, 18 Dec 2026 12:08:22 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:21 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:18 +0000
Subject: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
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
Message-Id: <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=2323;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=+xR4+Imo6w2Mxl70uU5OTyQ6Cs4r4pVBPLxh5bfIzto=;
 b=m61Vm68+TIVBRqAZWRwzfZf6xyql9peu7RPMCpt6mX+vabqZtTJXOZSpc0ksUmDllvIy9Tu+s
 3BpTwBfTE9lCOp1kRtC8eQqaO+VEqVyv2GfAiYuKO82vV8uFmmEFhQw
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial device tree for the RZ/T2N evaluation board.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Collected tag
- Replaced extal->extal_clk
---
 arch/arm64/boot/dts/renesas/Makefile               |  2 ++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    | 42 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 12efd427aa96..844ac8e96022 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -261,6 +261,8 @@ dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 r9a07g054l2-smarc-cru-csi-ov5645-dtbs := r9a07g054l2-smarc.dtb r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb
 
+dtb-$(CONFIG_ARCH_R9A07G076) += r9a07g076m48-rzt2n-evk.dtb
+
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtbo
 r9a08g045s33-smarc-pmod1-type-3a-dtbs := r9a08g045s33-smarc.dtb r9a08g045s33-smarc-pmod1-type-3a.dtbo
diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
new file mode 100644
index 000000000000..387de5034b4b
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N EVK board
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+
+#include "r9a07g076.dtsi"
+
+/ {
+	model = "Renesas RZ/T2N EVK Board based on r9a07g076m48";
+	compatible = "renesas,rzt2n-evk", "renesas,r9a07g076m48", "renesas,r9a07g076";
+
+	aliases {
+		serial0 = &sci1;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@c8000000 {
+		device_type = "memory";
+		/* First 128MiB is reserved for secure area. */
+		reg = <0x0 0xc8000000 0x0 0x38000000>;
+	};
+
+	memory@240000000 {
+		device_type = "memory";
+		reg = <0x2 0x40000000 0x0 0x40000000>;
+	};
+};
+
+&extal_clk {
+	clock-frequency = <25000000>;
+};
+
+&sci1 {
+	status = "okay";
+};

-- 
2.43.0

