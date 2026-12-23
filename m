Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031099;
	b=IST4pF/DZl+DKJe3wYG90jrBR1NXGmmh7ZywHy/tahy42dQjBvoIs56LISoQnTHDSv0a
	 wGjS+bEfttvBnzA7kN4CcJlRq2dqrZxXXzwLAoJV1jYJPqwUrQp2w8yQ67V8V98L5sPC1
	 Sv5fKPq7lVA0pYzjfCuQnLmEHvazaqYOT+WIfigr0blZ2UyGn3XBDNXPHf0DbCaDFfQ4o
	 w21NJDEzLQ1Nmt0Snug5AZZqC1xhnWcjcS7FapJa7W7k37XVOFl6nR/cq9uuZp3zKAf7z
	 0VD4s98eOmbvk+UrTvuXgvSIT8C5h7FGfVdmQP8cOPYO2mwZjntaLt9vgGDnbxIvMuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
	b=4ayRn+y7/zshlobmKG6k7lIxhSocNG+UQ4aQNt6xqI76CHb4Je8Ko5JrNrXZKF9Xi1mY
	 WIy0x2TIMZTwPRdmV7tIusPWS5PeJ7O63VUfROHLMiZl4Ok1qYhs2DW9FKrZmuXjPNbGe
	 De/9ARNcoF5YLKCK1mT/K4g8F2gFnjUjWFV019DZwZp4bpnajHgFm6QutfsaVvkJL3OxA
	 W9TtSXj2kn9itCnFiw3HsOK15BjvhujVX6/5ammdxnjAzMPFRaF/OQifr04isE2X21kle
	 gHXKinESAGtoNbmOfSyh4GmlsVwAOtaUiCpCiMq2zkqFYR0J/ElgMY2TcpZsxvskVig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47793606A680
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47793606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1437208f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 05:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=RFDoi1fZQnujNeGUVAxZuwaBGIrvI4SOfeg+aHvHpXNiBpqoUZYGHQWtvoYDlW5XX1
         hzuXEYPNTsofpO/1ZTCp/bAfAumMBJMd7u1lOsgQhOMNvxkdga22vxt+u42mCMvOcXcc
         Mq7U5beTj5FoQ3813wuHmuJWwY+J7wvqSLDxTdvJfuVTqVymFH3KqcMAno5gMihsUVUy
         2VQOe1peS1tC1/v6IlHxdfU3GCN95/9REkdfc+yO0Psg04XWGEP4Qp/0p+x3C6NE/SkB
         a3oRZQL95bMoRQ1oupr3o2MhXPayfFMQltWcV+lnvq5Jml+dsooX/X1V3qI9OiDOVdVI
         K0vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031098; x=1798635898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=Lg0TUbUHkJm4IXAlMTh4V8EXPZAR6H9+8rH8SJNKi/lF639W2e+aC48X434oYmLtly
         IL1Y5FcZu9IH1g0B4q74Vb5bYbHi/OjzYFShh407K+7Xr+SZGbvfA26yMh82xrUtYhvs
         txZtaDQPHF6lIUez5Z7jmbOTl0tVA+WooU9egYQ5fzcYNYaPH/t3rzJS3MFkFL73fcIf
         3EznfNzSlwx+NryFXBq2n+l3+YAtbIOk6xEiWb8I7YD6jzq26TJv+IzqHm94sIe1CyT0
         wG8vX8m6QPc8WLyYESF5ag4irDfpEOTTuu1cKROJWngHYlATOfhJqAbXNUzp4L3bki6p
         tS/g==
X-Forwarded-Encrypted: i=1; AL+hErHiskCZI6AvGA2apgpuGHuAa+lDyqdfpOTyiUiEbrfo6RkhFORrunI/Vgj4yXq1w1yTQ+kR7KqbT9D5BbcK0NB/IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGS2DmUoghviccYTJsKIXzyKEBKZt25YM/BjCcpKHHiYCkFSSBY
	Nc8p5K0uQ0FX16OEWriSweJiDfl3DmOVyZuy7DnGPQE6FNBWyykbgKq8
X-Gm-Gg: AZFdTZcWOxuVXbFnXmfcJOhtxO0xt9f8B+CK2NoTLYA+pGp/3jS+YGUpLbf+ZmxLqoq
	ThfpwgQEYx+Xl45+zcY8T+tiTV55aKdLhbpmpgn0bpw85PgsjjtlqARGkDc7mpOHih39gjFLd8t
	VNjmaZK8cIcFa9sTKtNvsCe0knQzgfP2ehSUbybb7cSFgFGzofuU77MNpRykndCJLxt5Vpgrarx
	vl8l7/SbOjD+1GEQm5kd2c7mdB7JHFQ6PHYdaDNpZu9xKBSEgc9TfABlHm9y6nRGyUrEX9lkF3c
	86FvXLN+mArrry2bde6mSAjoYeFbHR6E/G4dyO8EPDYcCgSMwrRFqX4ZzGTfDkVe/CCoYqYInWD
	mce4ZzV5K35kg+igdHYQ4ftcdtq4lviDab+ohgCAW4gTYCVGV9uWP2mc+3VQadTgsLS69cxE2EL
	lhPYGGciyugLshmfjCsSrTEzCSaGsFMyqbglyQ1z+yzqUvyOtzYs28o4oSIWHanCvPHXeqPG4AK
	Zoc7cxDZNznH45X+eIBfFbV3a+LtEC210QUDQorS0KL1fHeOOKjtnqtk242P1YPN8zVpY0r1xjm
	AZMARZzEc4GyrpDI9fhGInRROB2MpRZa/7JY5Ab8KssuNZmS23BtLLUSuq8u7jPxmKc+SGZdWUt
	1QhHMtaAclCA=
X-Received: by 2002:a5d:588a:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4f00def109bmr9969704f8f.49.1798031097488;
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:22 +0000
Subject: [PATCH v2 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261223-eth_t2n-v2-1-be26813350cd@bp.renesas.com>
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
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1032;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8WCq9XQz3lYiN43K0GLDVNI6DSa70lFY7YElpZz7tFo=;
 b=EcBwQIPNvqkiFddAcMv7NyxXQC6B4RONiUAaPdi/pIGFOATA6udsQ6ANd4XEaQc+bnA4JLhL7
 GIrEHZ+xbmjDQJYBhnZBrt4m6eJ/Bnu+72Xb55gMupdI4Pfca+gAwNb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2:
- Collected tag
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index 047a40641a76..b09be8fe2f33 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

