Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451168;
	b=nlGRFpLWD5M7PCZaAZa6xngmQAKD0N4pwB5XpVAXWEu+w6wtd42sPmkjaR9OnDO7+Tgq
	 5zJNpPoVii8BkSr1UPrRRs8drIRin+wr5wyMiVKKfMK/MD+I7e2gHj6kcgWSVwbvenZcp
	 mTnnmDuGT5A4jmMdlfaW04v2JAvbhragW32HHqbrWkTpmpe3hPmuSnYCgN0M1u83s3PBn
	 0XywjppB12m/aByZFwdK3sKjTe0O85InyDcIIy0xRj1x1QzC1FyuMjrhWQ5Vx4eFEXI6P
	 7eNYeNGW0Mt5QWZmh0l846kjGGmiX5MYDSnxvMg/YUtvEUu5DBhpRXssQdYjpfbkCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fS85IC76HKyhR3D+NlXxj9h5fvluRQ3JXHA0GunW6Cs=;
	b=ClRBeNftTKqIrhg4tQT8ATkfptS4K1zPlGSsNwpYuLhLlnb1eyJ/y7HGU1Ist+nHjVKZ
	 CFsOG6SZ9jx9C/qUbe1u/ptanKItiug6q7+ZrSYI0j3N3JQIiUXUYNCiD0WQmX9k6sckL
	 kWCTCVeWgOABzttREdTv3sZZ+bEdmXqN09czalFlDFxcNm5mFbvQfMb9D2XqKeeKS8RIS
	 xsuGZ7fZq7bIgh3prxdv/LmnYhNk4XdWM6tJBKUGVy7FFxD2Wx7n2dp/WXRZKKBDRXN6/
	 HFDAhEbRvwRS7rurYWhuSbnw90vsi14bPc7XSNN4KCBtReNg1f4zvkPOPtmf96fTObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPTtkL2;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BD9606A322
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 19:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPTtkL2
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so420025e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451166; x=1798055966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fS85IC76HKyhR3D+NlXxj9h5fvluRQ3JXHA0GunW6Cs=;
        b=zpPTtkL2F1iozuyq6m8CvDnZkhVmGQgxDcfNn9otGw6gMCGnon2tPxyCOwUazBxN9P
         FjL0jOysbzYzFGOiDpBs84Nj1I1J3Q/XNeUDU1pph5KKdHXp78skH/3HFiEfUtFx254y
         tNZuecPfYKVW9KgYbGQlZmBAo7+BxX0tiYFEz2W+mJkK8nE8+VA2UDjxQ8O57iqQNBhe
         CQLQctmMHrM1LdxXWRZMbZCcPFC3YuVR8HW4L4hCS63AlzCFTphriE2SSbLexYEhZyIj
         +Unh+hDpcVbfrUqS1ABinyUgzqJPC3FygdC/qC6SzaP1ADOTvrYMqd2RYAlPQh1rzm/I
         wz9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451166; x=1798055966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fS85IC76HKyhR3D+NlXxj9h5fvluRQ3JXHA0GunW6Cs=;
        b=v0e8/3QGK34SBf2O4aUI07VuCTf28UHBYwRXuiEnYT57SqYjbhM0/JGEzgUpAtqT2w
         lCWKfzmrzA4QDyCq9b/YBgYqotQsNdqk6t9YMqyL0g80EZon4+CIvnYRU/QyUQV1v0Wa
         zaJsO6+sN9Z7ZuCgdCxml90OH3jY57O2cCJ/BoaOyb+FaDRaVisNHj2ufTAyy8TutFaC
         zghSTvzpPECobsPJ469ujCnGWuoNDMbqhF5IPwGHLujP0BxOGLfH1Wtrs8Ek1YF0WBan
         s28gmoQydTUMYU1FdY+evsThrhgLsygjxd5V3TCas/jTfaeB+BLiisp6hnBJXJbE6sCU
         3O5Q==
X-Gm-Message-State: AB4q+uEi524NLU9tVlTolMwlzkX3s4wmSApNjn0jQFcaZvhuvcnaFm+J
	mdsGh1zugOp0AqzHQYQtccUtxropygJRBAMQy3QKuT5mssLJcyiExTVu
X-Gm-Gg: AZFdTZd8QiZUEBXAAZGXkD2sHbwtHZhOFqAuK39lidA/MErazOpuy0y63bQ6Au1enpY
	dXGKrP5Pgu/vNDb6prSVDFt9+R3Kwxy9elpXFmFduUBHrdxRtDGkmLzdNnlF6AzBFX5K2fYxl+S
	+gnx/BUb/KQehN24hWx9jfa5U0XVYFErEeDoAhyxTGzFR6cN5Y3BRwx1q7zRfeg5Ps8+cURM68Q
	3OfbZpEA/EmsjQRb/3bNoyaSdCOpF3BHOcwIEP069cNDi1vW1pGnlu7dSxHhOYvgVRc25z5zhpC
	2xgw7JVdjJmCd99bw+tfZl5Um8Ggv/9mq7O9XJ+e7SKYU2UOguB1nmUIYeOTepM7Qp7H+Az6+MZ
	iw8ZIh2xRoBcmAgakP75Nv5pGL9rmL6cvenTMEjCLxX3JyIIveqBQSJw0ax7tA9cVri4lXWrQI3
	7X4Ff4ddKQPPzGjI7WqsajZD6Fo90o885Gt1s9URkq0v43iikTtZCdHIXHCyUKiHxUjJYxouPT7
	GgXwH9nfllvQOX5WzR5j6KRYcnweLKE2ceJmCInCrS08cwy+24n0I5WQxjWquJ7UYeK9gZqY/zL
	vjY8+DsU3lv01jyoWogfKs7324zasjuPSflO0YQBBZCPlzHpqBtRK/UKy+9zLUToKlMaNOjdS97
	e0byMdQZID47E7zGoGQJYtMrhSuULk6tl5AZhUVOYNrUyo+fs02ngyQ+BrBUbdvlniW+nDSkAWJ
	TJL49BSmoN1pi+bergC5esib1RnCM=
X-Received: by 2002:a05:600c:8b85:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd993d3ab7mr21857655e9.9.1797451166016;
        Wed, 16 Dec 2026 11:59:26 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec0fsm32242835e9.3.2026.12.16.11.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:59:25 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
Date: Wed, 16 Dec 2026 19:59:09 +0000
Message-ID: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add the Input Video Control Block and Arm Mali-C55 ISP to the device
tree file for the RZ/V2N SoC.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
index 36164c5b28eb..70deba642e6d 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
@@ -1859,6 +1859,53 @@ queue3 {
 			};
 		};
 
+		ivc: isp-input@16040000 {
+			compatible = "renesas,r9a09g056-ivc", "renesas,r9a09g057-ivc";
+			reg = <0 0x16040000 0 0x10000>;
+			clocks = <&cpg CPG_MOD 0xe3>, <&cpg CPG_MOD 0xe4>,
+				 <&cpg CPG_MOD 0xe5>;
+			clock-names = "reg", "axi", "isp";
+			interrupts = <GIC_SPI 861 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 860 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 864 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "isp_vvalid_ifp", "isp_vvalid_irp",
+					  "isp_int_fstop";
+			power-domains = <&cpg>;
+			resets = <&cpg 0xd4>, <&cpg 0xd1>, <&cpg 0xd3>;
+			reset-names = "reg", "axi", "isp";
+			status = "disabled";
+
+			port {
+				ivc_out: endpoint {
+					remote-endpoint = <&isp_in>;
+				};
+			};
+		};
+
+		isp: isp@16080000 {
+			compatible = "arm,mali-c55";
+			reg = <0 0x16080000 0 0x80000>;
+			clocks = <&cpg CPG_MOD 0xe5>, <&cpg CPG_MOD 0xe4>,
+				 <&cpg CPG_MOD 0xe2>;
+			clock-names = "vclk", "aclk", "hclk";
+			interrupts = <GIC_SPI 859 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 865 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 866 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "combined_interrupt",
+					  "fr_dma_writer_linetick_out",
+					  "fr_uv_dma_writer_linetick_out";
+			power-domains = <&cpg>;
+			resets = <&cpg 0xd3>, <&cpg 0xd1>, <&cpg 0xd2>;
+			reset-names = "vresetn", "aresetn", "hresetn";
+			status = "disabled";
+
+			port {
+				isp_in: endpoint {
+					remote-endpoint = <&ivc_out>;
+				};
+			};
+		};
+
 		dsi: dsi@16430000 {
 			compatible = "renesas,r9a09g056-mipi-dsi", "renesas,r9a09g057-mipi-dsi";
 			reg = <0 0x16430000 0 0x20000>;
-- 
2.56.1

