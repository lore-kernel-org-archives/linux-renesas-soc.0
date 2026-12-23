Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031103;
	b=Cj5pXY90v/QeUC9IBLHLzSOkFw5Q7fKzadhvSXattxXTGzBOBxjb0qlcnbpe/Be5SocY
	 qPbMb///3wRuizExCaHGTYyTrU74/WYsYyhQddokusXyO7y+npidchzBgMIIuyZVqD4mj
	 8bV3b7cApWVRS/Q/WOfJ1EOPUVKDFViewKji3uAKLJFIDyxNTQwauSPdQFNVinuPqCJLC
	 yWrdi0xaTj9M+W98aubnSok3CUy15aclW1H60DIqBPgG61g1xwPSNi9WfmQ2xnXmM59J9
	 KbkjuQWhE9OjsTNxNsRunw3/w0sPStjSm+oXxrQpiKzr3WXlIUP3phpZfg8gRI5vnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
	b=shLPv4izLTPAk871pxLF0TOP9glvB/jyB6XZVdx5x2aO5IJpF8gpJ73cTlPuE462Vpb6
	 cTn++ICgR/uYXedQxV62DgHZnErdQMj6K8xVKCql7kxsznpjov0OOEVQIF6/jhP9JhCkv
	 StIbLtf5v9vzSYNwmSlCuh5GWX+b4ESMlQ+eedSV1gJ/mHp88zKoWQc13NH9eBNO+ZeNV
	 Rj+Ql3EEsEPPeK8f2bTIonhrAhfImi2XrQcO8YM1WSM8ZJNRbm75PXvB89GQtDALiER5B
	 gSfmqJvFfu5opw7C+X1RCnhYoo9B6bPshdeTOiCrFoJ12TGpkJD0NIuql9xOhrMpyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA3B606A68E
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA3B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso869752f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 05:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031101; x=1798635901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=za9Euj8ZM5A4x44cQbBqaeQqgfct7/KbJCP/U3MMXaDgz77SI8Ve/333TpxwZEhFeQ
         5fA2uTdm5bIV93PZ7k+ZgefzD71Ryjk22IxKTdPrrenTFS+tbhUqTqIq4wt+cjYR9SW7
         atlUau18ThEtK9s4OK3PqoEsKK4le21lOJjNw1HTyRHL5G5FtjzKSHy92GviysmbwBVm
         mcgODEq59mghYZkbpED7HImHSu8rsBcAe8JIopzbXv5/1vFMOQNluyoBdwBSfEGDNldw
         sj/ro12gI5hjJpde8EirkAA4a/dZjVh6GuAutwIQKpHYQ8dPbPM6Ns82aNQ750aoYgWx
         ITEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031101; x=1798635901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=cptK2RR9GLY9ue8GdFvsv/jWlwJkm9OEripdJxKuxeH/ETLm5pikJ3xMIQaE2RJR6n
         9UEsNJCnIURFkxUQtdW+FNmsvilqoShMnq/TSKfag+ci4Ig7kYV7T6aVEH0K7lk9E/3t
         eLxJzkQP3vkzw1hAO0NApDguTkgDrJtMME4BZjgdfzqeG60FPXSWOBRoZqke2adQTXD0
         xK8P0NXuQO90FKvuxFQS5ReHS+1cWKk3o0ebIc1etNLcfIy+KWCIEL2UuipfwisbWgmE
         rDqhdfjB9AD25u68d0XzSAqI+qJaVy1EaOdpTrYrN3uKRlpSKQIg6ZtGjgT2arV59Th0
         QVZg==
X-Forwarded-Encrypted: i=1; AL+hErGikEGpK/jr7ddlkOV9agFQIFA5IaaDwZMZxDX9+V7LezOtOeVWVuMLJr1ql0X8VMakfE/kBGlCpWYfvYWgfPwR/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjgjxtJo8PBFyEXNOVXKqxUmbicw9+ZzTehfNgS68J9CktRBDf
	Q904qMAO9SL0vAv2hrfGgUedQb7cJSYIvsaa+sMEY/FgG/kgq33kKn0Q
X-Gm-Gg: AZFdTZdH1ZJJFwFjDjUGk8OB4xdn0dCCrWegt32VzmoRCo8dRr52I/+9FSPhEmZ5Lxt
	u26F6lAaNiSbnCfr7wrX6YPyYTfX0xvS1K83kzk3PTn8k3mTczWZaINugeQeKvU51osyy7s2aRU
	8nF4WhNMM/EBIA43kir5i3ppUChFJUIoorXAFfOBI2jIoozDTXAmWpLkFwygz/5rGsroU+TrDlV
	DM3u97AF2VgPm+lBKrTYXUPzWgt5QuO0knaF5QmZ1s/pV+2I7Ea7hj3xAVAiFZqocoA8/v1V0RE
	nRZJLqJjrO2NVMAEpkZVcvmfxMO5Gw9ITvgCZWLHoNJycfyD8TbppgHbCXR+PRdwd1Ey4AM9VH7
	MRldAI7kEjl7v0IeNSQzvklL5bl4ldAQx5QApGxvDwNDrZQnb7tuzVzzGaXSWNJnEQYi1C3LBRr
	Cm8thjDP1YdnJn8U34y8SDQLEkgnf5qaJM/SBi/A5hMnqsLyiIKDX7OMsbl97xhJ/f3XfFsFc8Z
	hV2ooqDv3HKOu/6Vuf4HklFEohLS1VPahl6zgnUIypXK+wHLkgLco0ex/gwuycPZfep+2wb8Fmu
	hb7VH/YMm528YyDQXOTy6o+EdiWeU8ilLBxdd+FmHiKVihm49QOnfEDsRVEsZWw2lUfJNQ3OnnU
	tOdh/MQrbe1E=
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id ffacd0b85a97d-4f14b0ca57emr1447100f8f.24.1798031101182;
        Wed, 23 Dec 2026 05:05:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:25 +0000
Subject: [PATCH v2 4/4] arm64: dts: renesas: rzt2n-evk: Enable GMAC1
 Ethernet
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
Message-Id: <20261223-eth_t2n-v2-4-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1158;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=mfHH5jImr+MM94LA12aVh/w05REvKhnZVaynvqu4PpY=;
 b=l6BJsvfS9urrw0ADy+sp4AuAGFYavoW2nBHdGelQNUMLwHKL3t8uH3wl62Q4aOL+CPBjG+jCS
 e3TeS+7WNGFD8ddYBL8UVV+twQvPD5n02mwAuD8NRCOq49AlkPce3PH
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (phy-mode "rgmii-id"), using the bootloader pin control settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- No change
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index 387de5034b4b..15017d800aef 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal_clk {
 	clock-frequency = <25000000>;
 };
 
+&gmac1 {
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	status = "okay";
+};
+
+&mdio1 {
+	status = "okay";
+	mdio1_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &sci1 {
 	status = "okay";
 };

-- 
2.43.0

