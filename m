Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204058;
	b=1SDKjjpzmtdhr0ieL2MmFNpqnC2MnQ+p2EmHie6ptyAN4CHb6IN+32qC7+qd6ndKc6hU
	 e3h33fNPGkJ1lu2ux+3MJKjSlGmCo/j926W0T+7VuEU9Hos82/2Z+h1rqcr2miIOjaN9K
	 vAiUwWuGSBtrKTXZwRIISahSIwIVrU+jNGGMvLN4eLfKy3m46XFaaYhyhgBgt7FOZDBAg
	 oeehh4T4TRUgnAflgb4tvJhHESH6oAIpe5qIVzbhtwwvb3B5QQY2LYjrwtupMCAUC7F1Q
	 d8eFoIS/elBq7yiSgPxgQf+43eq75DWZtRQj3s2LjHssGZUGAD1aLSbYUKjVJXRcw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
	b=jx2n0RE/tzkASfJMizPoUNXAKYt5TPWu/DOLdMslk3F5Hz1r/UZYOBaggxzeCGvsqgNT
	 P7iI9V6Q6iaTJ7siP/4dzs7P45pBvbzXVy3TMbjAVBNuWGtNvhhOYmlr9BvBO2gmDTZs8
	 GASdsyrv6qu2Ll2QjD+iFzw2KlfTr3vrZ20WBI3hk6avDJ7+4eFuIEN7Zf2MiZbgaNe5G
	 bcvyK+/VU65ddngnSGxvyKbWMlgVloZs/8wMwSxFIflOIIItax3Hi+gEedYXSUqN5a84k
	 zk8TkLOmiFJ2IKF98J7hhFvki4ypNowXiiP+EP8omI6VGz9a45zHU8oe5zx0CLlCp0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8dNW5OO;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A26606A681
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A26606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8dNW5OO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2443972f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204057; x=1796808857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
        b=c8dNW5OOqQWxIuR3gwdw1FEOxkFVS8ZwxbvyjVaPGc1RRU03M57NmkHKkKO7TlWp71
         v905bVRU8MkOm8uVsGPtYuiOKmFy6oxXAWU7zSrOa3j9i000IMO1iAdngNfr5W3VNoGh
         Iw0/AvBuf+bqV6tMld2qoZ7kVOaIxoiPDE+sYeNZZxZqXSHnCqxbzQZ/yU+eq80Plgnc
         XNh983B/ymFFRSCdPznMQ9rpcCqXtEQwRCtJcIadvFRnTqLPhS/cVOIF0iaTs4YM8uPD
         SYlqNKMhdWd2MWCaQ3TUfqKcYUNMhSqW/EYTVdI98KuqIU5lHG7ifDpwykgssvg16qZw
         nW1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204057; x=1796808857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROXzNWh21mt+q6Rx3QEwt0z9XSt53zI9+r+gXzcxpTk=;
        b=GeM7RIGJElpHbgvvSb/MDWXehTsF7rBvpaV2atDdl+stdXV0+T63gjSgea1lLZe5KD
         4v8Yw1QxHPjIz1U5IeiY8A/EEkhz7u+d43SRInsaTTn/97kPkwP2F+QPw7D2gn8T+Eei
         2mtU9HbcLgErAaaPtQ1L6Fxqech7yMN0m7tnoG8pNxJruMgfrs1wufaaMIFg7QrXAA7b
         p5/ZsCO04UNRGVDo1XVJVmQXbDHhwf9Wrr9rb55YnYcp3nuUFpGh4bInlZ4ew3dOoRsq
         RrjlRsg5eJSscpC9JlXpU8/mC5EYV3BJoXtWd1887Ltqolbn6df8hOL+PWVKJbYXd6HL
         eLTw==
X-Gm-Message-State: APuU4Z+ILJUe8k498y2DFDB0n3tYWTWIkPsmSLwQfAyWbQleQ5g9Ac17
	jyr5QNTfeSvp9x7HlMKSLJjSw0XsqT+s7HjDiSlObKXtGZF7uI/hG71c
X-Gm-Gg: AZFdTZc3bMGNDIWDWQ71n0NhQFkQe4a35CbInho7bWVGVvOGC3PWWDbtHTmtXSSxecE
	YXO++xYhEnl31vZDgdn4RKI7B5L7dmNE9R6bQR5JhEsm1wurWmom2zYTv0OB0BHiMPz8PiVpyo9
	z47VbqZg6puhp4aAx1uTwmAzUf9QoOkECDI12Ne2sX7Epg9aubIj698iq71wB51zcIpHv7PaCxK
	XNCVoIiuhdYIOgY5zeKRU5uzMvDXrqhH69H50rApJIsfUAwcw0+G3fY35fYDHmhOX/u03XVHa8d
	ERw2AWD88x2iEwTpcvyS8jIzFYiF7yWPTqWUkaFzVveOmIqB+ODBtaVON92WxeH9EPQkwzliJ3/
	dRjthxwcq+BhB8UgxPOx8oqUrJ2wVKsn17xiBehHfyL8xDSzZIR73gfdY1nu6mgZ7+xcmUni4IP
	wFoSgwVlcfhkVqxZcr30VfuadpPdbGNC/oy48iFh4xM4XHsm1h9QDghdpwCH8F1uiWf8DgwI14/
	b5tadhr60XIJSxZQFGcVjgDOejKphW+r0bhKViGqSH+qtLJ2iGe425aA+lrOxrB/aMY1qNbTQam
	0HBd8gX1VmJ/yNJRrJfxpOBWYoX5KiR2IbPomaydgvZ6eiFe3mRDEpuUD7/0V9HyyBK2PhXGlC5
	Q72GUzZ+gGMD8JgOToiEXujzYMbV+BiIL0a46tptwez9rQc3bxHMmE0LLCi4g7Pkt2Bj4bF3wil
	I=
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id ffacd0b85a97d-4aa4e01e2e6mr94201173f8f.2.1796204056523;
        Wed, 02 Dec 2026 01:34:16 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:15 -0800 (PST)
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
Subject: [PATCH net-next v6 09/15] net: dsa: rzn1-a5psw: Add support for optional timestamp clock
Date: Wed,  2 Dec 2026 09:33:50 +0000
Message-ID: <20261202093357.15693-10-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add support for an optional "ts" (timestamp) clock to the RZN1 A5PSW
driver. Some SoC variants provide a dedicated clock source for
timestamping or time synchronization features within the Ethernet
switch IP.

Request and enable this clock during probe if defined in the device tree.
If the clock is not present, the driver continues to operate normally.

This change prepares the driver for Renesas RZ/T2H and RZ/N2H SoCs, where
the Ethernet switch includes a timestamp clock input.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-14-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-9-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v1: https://lore.kernel.org/all/20251121113553.2955854-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 038b6b963761..fef107c9627c 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -1215,6 +1215,7 @@ static int a5psw_probe(struct platform_device *pdev)
 	struct device_node *mdio;
 	struct dsa_switch *ds;
 	struct a5psw *a5psw;
+	struct clk *ts;
 	int ret;
 
 	a5psw = devm_kzalloc_obj(dev, *a5psw);
@@ -1249,6 +1250,13 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	ts = devm_clk_get_optional_enabled(dev, "ts");
+	if (IS_ERR(ts)) {
+		ret = PTR_ERR(ts);
+		dev_err_probe(dev, ret, "failed get ts clock\n");
+		goto free_pcs;
+	}
+
 	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
 	if (IS_ERR(reset)) {
 		ret = PTR_ERR(reset);
-- 
2.56.1

