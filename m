Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031100;
	b=T//264rxfiSw+/JMiB4FMFrYrzSxpw5jFP6oKYLc0A4Iq6+1+Zn/qGbW4RldxxXDhfL9
	 04+5yQn2trmW8GoOuRJ3EkVVNMhyaAa0YqVpOkrgQPm1k+ZG0PtcWZACbYbfKxg/2mQq0
	 qgy6sIgtEVma5nvnX5YW1fNRKgTn4TMpnjPJLcfnMxjjSa6r03PxtBiQFGQpQyeMgOUE4
	 BDtjnlnuxer8WbyH0c9MQdGZBdyH3Ao0TH+zthzSlwLki1jkuIWr1AjhPswaJRYbT2E9D
	 O3iYWcryi21vhUbudPCD+LF5riopCANsP5LAui2xiR6tgNvDqy/rqylDeb5sISElkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
	b=BcZfJqzwneMyuXowxEOg8NK9Rc005pIQIViyWVBF/cu7qbqSVNIzmHOwFYPWvfsjaWv6
	 6mHHR8yPWzbr6gG1mXTkgF3qj8+LKZINqXyYEx1Ssn9ANDTfdhIfKqElzP1MvkxfzoJb9
	 oFh072+UfzqRT5KRqMV8skILrsf6BYjXFsu8wBfQog+ISUwIGSMiQ03teQeXXw8rpcfiC
	 WFPxpA0YmHJ60HzGFDdTC8x6AK3vQ4CU+6mLoBrdzwB6QRNAds5byaAL+Rr3DtPQjPQGi
	 BGlaG9Mz4hhdsUIuMmFN0zQCRDAXVjMOk5GpcvuRMHBfZJlLw2oYnz/G8Bi5Mw1Ikbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i5o5yo/h";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12253606A339
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12253606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5o5yo/h
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1156154f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 05:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
        b=i5o5yo/hHM4OiSkf2rhAhQ6Kf9wsWAo7D8FB77HZHFkfIkEYzOWtC5TQtSx/IBMwiV
         kb2LLPVLTyvooaUDHFA/nVfejw288pqAtAeemi4/n8R39DBQjsd+V8gLT6J75m646eQ4
         0bBxBuQw65hgsXWb9udbjecxSNSCJo/qW2BZ6Q1q8EdYXium2h5M7rteBBt3zGqbTWW2
         qWdlnIDToKWQ3zrNkh6SWH3bQ0kFDCfqyjbwuKeXjiyKJzWjBKdm6Yg/tUCPxlQh34PD
         sxPQbbjHFu+HbTNJTlkbxrNPM7Bcgc3VQnwBlEVPEZB8Ru678z2un7ZcSf70d6B/t8dx
         ZiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031099; x=1798635899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
        b=QYo/RoZGvsCnD/JQq/Aeib4/I5zpQ1wWNnQBhT0jNX9uuhP7iprL1DD8LNpM6deRPH
         cS3ZWGVpJngGmI34Woaj4ex0EpH5crWxVgNXDmXg7r3pRlpl3meEZPVKOapXOO/NTB4m
         XGoNf7e04AGMJU6wEj7MD9Elw55JomYoe9LrxxeiRx56FEwImsYtN5TQMdWJjO+INwVP
         DN+4Xp/Kwgtb2PNgiYIi42PzJhjJjFIogslspnx3dwsy3syTEquGsjkpL865u/YETaWM
         hEcHp/Q8i/YPUhvzyx78nMMX0XIDABTfljy90huHDCLjnNR9EPrjjBB/YPqgMDRuSQWv
         VCVQ==
X-Forwarded-Encrypted: i=1; AL+hErGXq2mNnz0EHXyw/zaRbfBbYEnfXIf766wgpw4vKdB7Up4cbEqepZsS4/BQWY8NWkX/4EyDXkn44bHWAsF4sxzrzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHR+xHf0MXxzT9575OdE233zRWI327Icm99kjoMCRzdW6g+S5rr
	tRdBaKjHQD9QDskMxv4JxXedgdKV0Qc7WIIdl682ZmDJ6TE4BM4N7aLl
X-Gm-Gg: AZFdTZdLXJKEo/qyEaWeYw5qLfI66odP6anBMHZS0qjF/clfZ17CteMDXGpaWwGLBOd
	38dfF5J7ZO9VLdvtEX4yMxw7sRB2TwNZtZRZWsT6Vombe0xKSaG31V43gBK9iYjo5uTZTcRQmnK
	ieKgq8+uiHT9i5/BsnNYJsm8sVmaFt8XZUx6Yqijmg6/ySnNE1RHRf/RL7n0IbMmNs6dzQXAw2B
	66Y6aTLMs1BLt40Hpad7x5pf1QQ/byHqlL8MRKwyEGYDHSCrHSAxCaI8HCLoRvbFQpisDVMjvQN
	Sy/QuYevubdNj5TALCPfPUTNCvkDb60w8PejIAMmsxtiRsTpfYp3QM4WTiP3IXh7agRcsVDDsvx
	HuEBA7RpgPHb21ajBQ8mdaPmkOeIVDTtThNJO1BOUpR8COnw8e9Bjb8UcLIMskmCxaJQWrt6itf
	EkqIZdg14y5ohFbmESUE4o51LqPb+vchF4rpKymlKgy0fWkpa7VQJyBSeWPhWOWvQcYZAJHQg8f
	Bhra4nuqyKxG6Dm4dChhPM5u/q7CBmqq8nYNLmY3WDFnipeO3WgL5PxpMdhk1UfW6HAQL1ogLpr
	+Maw6dPmCRuWD8OS9YITIpgAJ5h9JV6NmA01eNlsm6MTe0jZ99l0i+/9AHu64OQ9zP+OwSl1zGg
	vjyG6IxEnRWA=
X-Received: by 2002:a05:6000:250e:b0:4ef:d2bd:724b with SMTP id ffacd0b85a97d-4effbcc6ffemr9825521f8f.30.1798031098581;
        Wed, 23 Dec 2026 05:04:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:23 +0000
Subject: [PATCH v2 2/4] clk: renesas: r9a07g076: Add GMAC1 core and module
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
Message-Id: <20261223-eth_t2n-v2-2-be26813350cd@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1661;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=bGq9WYs8oUwE4P4N9RdDZYKOjdkj3mzyaEcOFwUN1TI=;
 b=aI7yacZi9EGRhR6ePvnSjdeO6ZhNVtjomXrLmcEKdeN6rRH0lxBLFqLb+GY7kSUGZdY4zhbsH
 3FJNZRua78XAeuVIGVWjwnr/P49/NpOlg/GdDUyl8xxQNtEGFUVUXbp
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the ETCLKB core clock and the GMAC1 module clock (MSTP 416) used by
the Ethernet MAC (GMAC1) on the RZ/T2N (R9A07G076) SoC. ETCLKB is derived
from PLL3 divided by 8, and the GMAC1 module clock is parented to PCLKAM.

Extend LAST_DT_CORE_CLK to R9A07G076_ETCLKE so that the newly exported
Ethernet core clock IDs are covered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Rebase based on [1]
[1] https://lore.kernel.org/all/20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com/
---
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
index ec2d8a11404b..c70414c464fe 100644
--- a/drivers/clk/renesas/r9a07g076-cgc-clma.c
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -28,7 +28,7 @@
 
 enum clk_ids {
 	/* Core Clock Outputs exported to DT */
-	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+	LAST_DT_CORE_CLK = R9A07G076_ETCLKE,
 
 	/* External Input Clocks */
 	CLK_EXTAL,
@@ -111,10 +111,13 @@ static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
 	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
 	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
 	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+
+	DEF_FIXED("ETCLKB", R9A07G076_ETCLKB, CLK_SEL_CLK_PLL3, 8, 1),
 };
 
 static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
 	DEF_MOD("pclksci1", 9, CLK_SCI1ASYNC),
+	DEF_MOD("gmac1", 416, R9A07G076_CLK_PCLKAM),
 };
 
 static struct clk * __init

-- 
2.43.0

