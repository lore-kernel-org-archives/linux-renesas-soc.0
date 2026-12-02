Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204051;
	b=t3D83bgqAINbg0M39JtzD9qoKplJ8cMcbvxwC7paJM3h5AtlH3lxTug/PL7jS8qp+gVT
	 BmCSGXqcpcbjgTyCNbCs+sB9QtnWEehKrKqqSAunBjTg4eh8m19Rfms9l+QWlWZ6uyqqz
	 Ba0QFLFTLiXrMSWUfngCCn+96GH4cwJYeov+9wjW/i6CmYHMfZPMiZiegBduBOtvOCwAd
	 PPiuo7fkEbMZZLcwSv3+1Wfvw0JzJ9wn+QizheTW5T+0rGF/WDxMuDLxvnEgrOtrlFDqE
	 9P246yztcG8C1ykh3OJcZ5zeC07Cv8yhi2t82kuFezmUbXh7H0DLj6lV8q4QzMZSnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
	b=cDdwhAIhgfJPL3ffhxQTg2hB4C3cP3qKruZLaNKvos+rkheHXCPiWMss60tDuOUuTihV
	 o0wr/CEz4NSotqgfaqdbF1yrYTD2yeeyJbUCQJrbg7Ksu9j0RdO8LQJDzOk7u/IzEWYm1
	 XlcgTH1SyGLOMwLYPNekq+lRlcfpwKP68Y7urWjwSwLIc5b7V4UFVd8B0AplUNB0BIGHG
	 ATPJN4HHDnQRlaRSGYEGtd7OlRtdyn7YBjXZgTxe07/1XY/M9e61P1b3oqnzD+ttT9ZLh
	 i7tJZKg1f7B4VcNzz81bzUC1xHodl3BfGeHSWtiM34AJ9j2RdMhXwJ8BuE+pXbzfcAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqsKmXa3;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3409606A32C
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3409606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqsKmXa3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11555045e9.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204049; x=1796808849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
        b=KqsKmXa3OMhwLRreVkQ32hP21BwmtrAibSNcRGhimiQ4qsTCBFxjB6YxdwhyACXXGL
         CB0TXgmgr/VHS4oXV/Y1wvTbivQKPwpCreyitEjk9dIJ2p8EemaGhngEBnz7KXMwu1YX
         LBrvRs5epEmxfGgUjSQ49Mi6oNPxceBkILQYesKnyfwL+7x5eT5G9/rVOyur6DIfHDm9
         Udy7BGHN3AyFAme9hxuGAZqKJtiHCA0c7xgq6YG+uOSJnGtlUi5DEctn+uppf1MoER19
         J6JAE+WE06995yIIKfEQ/Zaz2hPfq7D4QWRywxzkd7oepsxW627je3IrfEfR0eLwJaeJ
         3WCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204049; x=1796808849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
        b=wZ0zdciL75Kqp+Ls+eZeikZhLvuGer/UB4tPvgaFIFacoSPPwm8wBS5p+AB28apvpj
         HzbXv17QnQw9HJxzlM0wFH46k5D8uRwI7RoP8j/eN285z2hDcy8YPqyftz+vTbc+bHt5
         nwi85eMH/frrfRkxO+2FEubFNnrGD9tm3kHAqI9DhlA3qIR+iTpNe0a4jLCj8mDYy/fi
         0vZUFPEANS7xnOVsFzEKQxv4Ft8x8ZiVFWBbpF5I3MPFg3czhppS1iu00qSRiNX9JBuA
         llyXS8IjtkG8SrQuXDaIfcSsTxYR71kYmNj+ewDGv51qaUzxV/3nn35pdro8R5VdQ1b8
         hCtg==
X-Gm-Message-State: APuU4Z9d20ostiS9NN3/NehkENmI8f5Bpa7WvfouJlr03ca16HfvxRQr
	klxAqFsWcqj1iQnMe7bXbCB9OJi9cPqRPnV5Xzi3m/Kek9uOOAgHC0Zo
X-Gm-Gg: AZFdTZdd+zFza6omVWne8jww/7V7jIptwaGpNQ4D3xU/6HUa2VQZVZROO1K+rfbMzSK
	JiM7TVEH0MBb29CT/m05fY7D1uGAZTVYU3n8kNbr3U4R5unvqurqb2Ho9wEtgspAKQtpPuyLPrs
	MtMVWSAiG0dUzqgIMXXGHnb5WXIaU7J/NOp8nxC4ChlY664dy0qbEIf15NEKICiZCqJVPuXr8sv
	3DRj0ZkSO+mZngjVm3GfjE4WHg9JWgd0dsSFDAYQxi/dx2RU/2c2RwhJv902N3ICvKgiyXOQzGu
	uBknQRSvOiJrbOaSpZIYJFK1ozUNdmfzt9tUrN7tnqjRr3D3S+cHYhYr49d/1D3T/D6+Nhite79
	kKQWMzykIRO8EK30Onyw9nB9UxWIyCep8p9KjXzt5yMMB+NP4GBki2fRGzd5wFArk55mvQ5zY7F
	yd5dypMLydMjU26CvJAVbJYaRXhJyoYPL04pzVq8jP1kYbyFSYJET8q3Uoa3GGh0Rp/NcFXaaFC
	2VoCkljc+ZKCkf91uOK4g9cqGDnlsm33kgoJutcA+F3tsy2ZVwUlnkfrM0k1OFBw59R4DbK5NaZ
	TQke4Cysx9qHxg9qMDgBORdy6fX8KppSpyDqk450h6gkPavNa7HCvtrd3YFqYaene7RqJiGE6Ca
	8E7IhA0F8jIxpi4C/sseI0hatJcw6GHAj2aw4GpL2gvaeBc/m6VyoP1MKxZvd5K0TModhU8jsLc
	I=
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr782400355e9.31.1796204049312;
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 01/15] net: dsa: tag_rzn1_a5psw: Drop redundant ETH_P_DSA_A5PSW definition
Date: Wed,  2 Dec 2026 09:33:42 +0000
Message-ID: <20261202093357.15693-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Remove the locally defined ETH_P_DSA_A5PSW protocol value from
tag_rzn1_a5psw.c. The macro is already provided by <linux/if_ether.h>,
which is included by this file, making the local definition redundant.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v1: https://lore.kernel.org/all/20251121113553.2955854-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 net/dsa/tag_rzn1_a5psw.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index 734910156dc3..aab0ec143c77 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -24,7 +24,6 @@
 
 #define A5PSW_NAME			"a5psw"
 
-#define ETH_P_DSA_A5PSW			0xE001
 #define A5PSW_TAG_LEN			8
 #define A5PSW_CTRL_DATA_FORCE_FORWARD	BIT(0)
 /* This is both used for xmit tag and rcv tagging */
-- 
2.56.1

