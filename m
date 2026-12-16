Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451168;
	b=CzLgDN/6JykuKiWdvugq53ghHHtY20jE0A7dla8FY3zQGxc/Kjle9xupw9BU8EQZ4Q05
	 LlGdrCT2FLlFTU2EUITXABfjr6keiBvox1WZOQtBzHPW3+RNBgdk+qofFlgUAFCWxs3Cn
	 QHCGiAMH2V3kzIZVubT6Ds4C2T4K15Pody/Yzz0LqYNrW/lRAMucPN0mOPaTN1QOtLiq7
	 /gt6fGlr9V86qzpc6xNbzJUfbMVw5dlzJMOhUVwWUBIxd3pU2n9nI1feHR8Tu3SAEN1cC
	 CqnHdvrfcXJmlIm573Jx1AZQcWcPUZnjbU1d8HD2QI/xe3XG7HxWiE2v8jfR36Q0zpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=enOH5QCYWv9MDdl/GPn7+NVn3rGIkDfT06W9StAJ7gM=;
	b=F7w5R14RlhgCNuVBvSXuKv8BJZhRRdYC/4jvXzAVGODG0nLyUUKohBg5GbtuyCMWdzZk
	 CHVzV4uQL/knz9CHlsmd+W0fQBkNFDMPBNBR1TxasMeupVI2BQFp4X7RNBq0VB6sS/9q5
	 TeO7XKRv8Qj0qQyUYzxmYR8k23gYMJE5aPjnJuC6y9OSDIwz8yhs+4XUYPRkTFgzYC2OC
	 KhMoj3h7A4YZIhNoyQRWaSi7Ury9B6hfS3bBmWSdegkx04N3xo4IM0HZBnxY/5gE1mfx0
	 sROCyPeDVxcMx2qkGCWtPzTNDg6ymegk1miH1axMdmYRgjrU4VFVnoThfFSwoobCtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d0R30u/+";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D80B606A322
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 19:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D80B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0R30u/+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso198215e9.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451167; x=1798055967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enOH5QCYWv9MDdl/GPn7+NVn3rGIkDfT06W9StAJ7gM=;
        b=d0R30u/+x8a5s7JD2YlhFOp7pjdBk9ZDWHWNLGlqcAHq7XIPZS2MmzZpGCVVJqs5at
         xnzZ8ly058M3C1rb21pT4sUvohb3MttOPRw4h0M+kmQJWPc6jI90tBBC7MicjFD34CKm
         qnsxT6K+xRYrPWojTT8Z8IENGZH6lWQjYi3T8Nmpp4fCmLKqCVPxOka4VRTSEtjbVUlg
         n7RtDJuw9vwvuUic5jOCARUHuhXx/2Sl87YCNROYxfzYVAcZfFn3AANW9o4ec6sRObvO
         oX29wFbaQt8tGyHG//Z4kO+sknnMLa76zSp7wSo3A/8bwRuQgBqDbDcP9cNj2E2GwBaP
         MnEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451167; x=1798055967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=enOH5QCYWv9MDdl/GPn7+NVn3rGIkDfT06W9StAJ7gM=;
        b=AAEkTW4zeTHUQ/Rn8WeAC91yWj0iFdzmPVDJGgDnJbC93Cq7qAUfafGWFxR/JDgMSC
         +yO4vcrUX/HgO8MHvzOE1BFVBdbNv8VSkeAlRrOhvZWIJ8Y+JyL3jwJUvOfMu0hhPAEm
         eWfIO16Kq8Kt3xGvJoTVJFixzvTSw6UyL9K+cXWZ351EVVytvsre55Sow+jscusXplbF
         B8gMF//hJso5pLOssrsO1RZ+A97s10LYgdLqyBCgBAZJosCof0wL+F7YkAsHDT6xsrRw
         r73MSK0qrhZmifj6xRuww/DlzI/xsxVFk+IkkFKW/5kQMFnt9GJoFqSavrBKWGjZdk4p
         b8Rg==
X-Gm-Message-State: AB4q+uGeRSkWonDEs/0Pc+dEfiEjOrYzl2k/Z9yfWDHKqldN/CLEChKS
	MqrB4j+F8JM4vor+h5AXu4LouTxQWpGpS4s00TIq9IFNFUgnvlpXJ3hl
X-Gm-Gg: AZFdTZduzr3yaqWz6cO8OQeVThhEzuTcaIU7ai0iq/MHMIk2lbN8nbkE0sZ5nTcMKPw
	hx82iLFoyciDSbYBcqWVIzX4T4YQzt38HyW/YOyOSpofXn+R8PVHCUW9Dq6SRt14qvhzC2TfXl0
	smxQ/c3Adh/XGlp/m41v93UGntMPBBZFBv38jXEJWy/Pl3t6Y6zd8IsZHQo5RpP5rtpdPIgMAVQ
	XMpeNtLfqy/2S7AaIi2/cVphKuhRzVB/o2sHmSXFyfqiLazZBsS14o74hYzuZD1gYy9SE2CQrnv
	sMIn5SNbSlEewWVltVxaCqQY6mNjOUgFXje4fHGnEAP6luVpexBqc1eEnX2+auW7IglJZ/dQTHX
	AiCtqCqlpXMTQDCBMr4hxkai82vYXFampWwiHUFHZ3N7ZDsWavMcG8lfxOSrDxAsPj16D1tR6Y0
	doV7OYvFXGesrzhxcWiQaQ2ulyKFRL/tAzBtTaZzeWRRpwLv09CVQNSGBOVUPWBwiHcamKxdYPw
	TvWnODW0uzY1Q5d+V2VzFPDihAaJMKzz+Z7gRWflgM1gN2pWNoiACUcu4MtHyIcHWPV9GfQNSBc
	p6e0zHXo5ck7Ey/9tZx7hWAftjZUCATMIQBlxWHJK/szKu4SXJldBgM4l2A6vT1yKRaSwi98oTx
	k+caVTohrEbwC0tcWAcsR/n9l4NYMxGdeyFAW7+E8g3BGqfkGAc7Q75KB+/Owa+NUH9oSij2lyA
	Bu25s9je33AUctS2gMG/ArLblr/7M=
X-Received: by 2002:a05:600c:5020:b0:4bd:867b:6940 with SMTP id 5b1f17b1804b1-4bd92d08f74mr69355835e9.12.1797451166702;
        Wed, 16 Dec 2026 11:59:26 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec0fsm32242835e9.3.2026.12.16.11.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:59:26 -0800 (PST)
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
Subject: [PATCH 2/2] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Add ISP and IVC nodes
Date: Wed, 16 Dec 2026 19:59:10 +0000
Message-ID: <20261216195910.3028043-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Enable the device nodes for the ISP and IVC that are found on the
RZ/V2N SoC.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
index 5daad7f37e3d..b7c8bed73a70 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
@@ -277,6 +277,14 @@ raa215300: pmic@12 {
 	};
 };
 
+&isp {
+	status = "okay";
+};
+
+&ivc {
+	status = "okay";
+};
+
 &mdio0 {
 	phy0: ethernet-phy@0 {
 		compatible = "ethernet-phy-id0022.1640";
-- 
2.56.1

