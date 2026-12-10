Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886745;
	b=cwGSvP+TTntCEVU3mUtb01V44z3Sr1IwYExScZSYui6MqhzYcv9mph/Jmd0smsOilnYD
	 o0UBxCryiY3ROlC3/nk2S14y4Pdzk55QqFKSL/DLncJqlYDonjPMccWFY/nzcdeFk6zL6
	 Q6PZ7yYVJO3Wu7Y99yoBkM9LP2J2B3jLzF3ym9mJ6KYv3UzJs8PwxnHpZa8tpRr9BpWHA
	 yF/EMN3jp0Q9DFJoBPyVx9LclPpnOA1zLzOjUm7lHjWplpJOfHhLlvIF6rk2ygzRE7EmE
	 RSl65WdjgPDSOg+9o4kg4vgHXbcWo8fgCbb7YmuKaZ4QsRkEpM8YDBLOfB+bguvcyNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yTnwYNt3Iv8rFtD8RCsZnu56J7dNBRcShFGisgbiJjA=;
	b=L6d8/jULjPUU3Y/JbfUvCGXEa3QLm5iqtoWv7KnUReKCNb2O7nSk9CkYMt64ukdTVeMi
	 Wb49tOucCXAFFOoc1bWfOjDsQUqr60iQXumaqr68f1UetxETSVp+oHTYfBbFu4iZPY1po
	 SCC6fYyqlGxWpfkGXiv8mIjUENNQhXgGn7gbU2ZcWx/9AFwfiMw257TfbdhCIGxfCfObg
	 Mkj/Stf4v6Qk/vk6+lgmIqpQvU8NU1xil9S2Y7DN3qLzhMfWQe0/Ue46g3epY82f/rHkK
	 OQcta7UP402y0g/ytMwL8z1Wf2vMxsCfEV9jEtTcMPq29qamIyh3X4jOuRbvxaE1QsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXaNiWNj;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59696606A32E
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 07:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59696606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXaNiWNj
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so1693425e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 23:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886744; x=1797491544; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTnwYNt3Iv8rFtD8RCsZnu56J7dNBRcShFGisgbiJjA=;
        b=xXaNiWNjvuSOSikb6DKS2DpEFpyv1sVAxatu9VDSNmKpExdG59gFC7QOeKSiZkxrsg
         0nIRHCYyNOutixVQoFtY7B9RmWaxAq/9cbw+8p3ChJM7i6IU+UermNUrlAkxB9LgySCC
         4w9DLoVvqTm+2EC2UJ2jDfWIvY36ku2QQibfcoXxPjcWxubtScfJYBQkqGo94vBYgQE/
         W8KORew2RMx2g9PaoMq/XCRC3RN4cfU+ZsAQGaVBZYBgdO5Jrs+E2jY3e1vQ1yk2uCeP
         /AOYBMFBQEdZzdB+kDMRfXkqp2bAogQGcsFv3HmniUg+RdifKy92unBiZk3F/xmx4Bsf
         EN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886744; x=1797491544;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTnwYNt3Iv8rFtD8RCsZnu56J7dNBRcShFGisgbiJjA=;
        b=gQojnA7yneQWwqUbgHeIdYjfOp4BowJ9om/y1BghhIdsNXC8tmBTt1ArSd0YKieBhS
         xbHXbsVj3MY+E1mVej43wfy6JKwVWgo6JYHPW6qn0CR93DTKjd4bIHKxRlDWry9NMaLD
         04f4NfnaB80LfpdVVETtl+U0t5l0skdVPUeuV2JGzTGbJ/39TtfYTmG8Jf9A/Cjf+XZ9
         sVolVzxr54mGIVgJDIfIN9eWEfz9GDB632EaFUVTG5fqvTwdsFvbgcXN1L5cYHPC7Has
         MUWFLdKoruxZBnw9uhwAYTrAinFugM+wTLaiiFda1IStxc6sEZUzVkgEyvWDAqQTWFkX
         7VqQ==
X-Forwarded-Encrypted: i=1; AL+hErGeXLMvcgi+lYjQ+gHOZQhl3bQO+O2lGV4svk3QPFHHuwvbN2uu4KsnYfZxa1lcf5xZZTXfrkl/4LyIlaK1mTjTfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oBx5SFyMt5MpzzR7Ei6ySJkW4TfQYuEoDVlHVUIwlwL4x3aNp
	rWZAJiT6iZff4zFbhv0IcHLqva0P/DTk7MWxCrZYoUqlqv6B20uLF41w
X-Gm-Gg: AZFdTZdrOi3uha6w9puCVfv8ZtSPgAy6lB0HacqVp8EaDdXXnBk832+Q9602Vub58xG
	bffX0tf2uDaLcAukip4bMAvVXY4iumtEwe0Nyl4GSlEYk7+yxxa3vdLR8ePpJbvlZjeLAISTYhy
	WbuXJjx9DroxCh++183XjJCc7mCkfnyrL6t/+2ogntJbuc96m2Y9a6HOH/3zEhDIo3ZX1618vc4
	TnWzULici3PwgoFrARLCC6MPWWq/qvwA5QhAOlUiWxYQFOK/IqqqDWMhEWuUXjsSFzcaltJ8Oxv
	heLUdMCKcrz7wIctOAsV95/oZK7hWMexCzDdONgxN7+gUHTv/oL4PMGSb48cHfKVnWg3KWpbBmk
	jx5qXjKzONKPibur5zDQ9UsfSMkZ5vNxbL/pOFEioWF6sfvQ2AsHC68a98aBwDePOv9Rl4Rt05x
	WsupatX8mTmvjf/iZ82zpZV4muwgOTepgiJb2VNhPTIzy1tWkurmdr2xb+wmhUdMJ/9WLpqcNd/
	JnBSJ51BH0fcKLHXRzwnHCjj98FPR2uRdWdG3XZXvUBuJo915/Io3C5JCjMPAJ5fLQRJ+KLWmAP
	2fjqwZhe667e5AXrk9jxLWtW0XMMF3OMH70/cKwYy5k3VUkwdJEsz9+fadXWKj13
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr92857295e9.34.1796886743742;
        Wed, 09 Dec 2026 23:12:23 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:23 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:21 +0000
Subject: [PATCH 2/4] clk: renesas: r9a07g076: Add GMAC1 core and module
 clocks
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
Message-Id: <20261210-eth_t2n-v1-2-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=1490;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=dCEBglHpmJMjhHXAhGDRgycmE1CaT47hu9SjTNw7Jfs=;
 b=ZXNEDp+14N2u6AuuCmiAw6t755Xoq0CG+Bbhd4JqK2hdNqNr3kkmhPlL4odbqpUZe4Q+oi5fM
 hrlYtSyLfuKDdEMhHTonBZdQVRI6FmnyT1xI8CAEqfglTDzfpM7bny3
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the ETCLKB core clock and the GMAC1 module clock (MSTP 416) used by
the Ethernet MAC (GMAC1) on the RZ/T2N (R9A07G076) SoC. ETCLKB is derived
from PLL3 divided by 8.

Extend LAST_DT_CORE_CLK to R9A07G076_ETCLKE so that the newly exported
Ethernet core clock IDs are covered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
index 5ca732b19903..13ee6925fcf7 100644
--- a/drivers/clk/renesas/r9a07g076-cgc-clma.c
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -28,7 +28,7 @@
 
 enum clk_ids {
 	/* Core Clock Outputs exported to DT */
-	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+	LAST_DT_CORE_CLK = R9A07G076_ETCLKE,
 
 	/* External Input Clocks */
 	CLK_EXTAL,
@@ -109,10 +109,13 @@ static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
 	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
 	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
 	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+
+	DEF_FIXED("ETCLKB", R9A07G076_ETCLKB, CLK_SEL_CLK_PLL3, 8, 1),
 };
 
 static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
 	DEF_MOD("sci1fck", 9, CLK_SCI1ASYNC),
+	DEF_MOD("gmac1", 416, R9A07G076_CLK_PCLKAM),
 };
 
 static struct clk * __init

-- 
2.43.0

