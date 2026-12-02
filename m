Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204059;
	b=WLKGsj061seF03s2P5ICV7QGhCeOW866LrGDK7G0MO8JFE1tCAKgACDYAWYhi2K/3nMf
	 V9lvHMo0Z4yI8u6b4tbG04jcIJkfbNb38loMFFY0bd5zyM+Taoj6Oq4AbJqNuSxJQ/sdX
	 zHIANhcM7r903rXWPgebkKut/rFtIPacSpPjYUVLIWhJrU6K/DcyoqE5zjDA0eWOWvqzB
	 vFSsoYCxZ799KYPmdU9Q4W2t9kFUm/Fxypxah6aEuRc5jIREe0G1XTkdOzZOvPSUw5F2l
	 zmYiJhEoo3TihiHYrlwpxoHYnD5AiXXbtFyOCUGswlLs7B96ct51fZL/ooyBrUcuCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
	b=5ogWX2YgkK/S/VH9dyQpr2ZnpcByDIAL1KbxBLRtYIHkYjBd4CvktIQRr2axwONDlyHc
	 b0nh/i+unEmuxZB5iQxxhNcpyqQDQfGGG68Qd7YERXxVkkMY5clMTsgyhgj+Irm2RwPLf
	 lg66puCISszWPr/46xJcM+BREJuHh4JJkWCOyQMJnZZKCsFl056KUjw7acU9pbLLQm8Sn
	 vrukgzbuN2y1E2BY8Ep27Se5DQoF/JWjjO/P7A2DsdGa7qnsbbNi6xcCvKI9RXlIfzVFe
	 a5U0TAVOILaK156e+VIjq3dZNY/h/oOSJyp4Ht/nRyj2ezuANKC8OOvcZ4VZH5pJEgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueTwZEzo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148D3606A688
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148D3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueTwZEzo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso66345285e9.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204057; x=1796808857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
        b=ueTwZEzo9e6auTPUB3VYCU8iY1/mRWMzbxefVTcSump/zd6tk4Kiszg+K43OKFdvIm
         o5XKrO3fLKsrNfeR3cC9x8bflFNT28RIT84EKiIFjE3efa/9UDlxOqXXiQXuTWRYmYGe
         n3avqwES8bnhpomvc7L3sYF5HzSjz12n2SsCazspq1snhDleGyKJSQWhGYe0qHgHkF8V
         rj5qbY6bg0sK6+TmKIzCqN9rpPafpr20L/oiZwBp6pYKpOIk2Q73UfATWLCa3yll2buM
         PP9ULkCO/6Hb048yip1i43d9w2Lp3wrBRKi8u1s4yteH+F9J9Ij9oXmjv+OVKSajbsQX
         qIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204057; x=1796808857;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JekV0SfUx3WXE2uFoy3pjOt1pZVRbTjtKrzjKH7pfoo=;
        b=c/84PIzUF0QeAWgHWrEiEXJ/VPTBRwS5l2N0z2wZWqTwvQk89tbusp8J6JzS4PztCB
         5FEijbnfwqBEW5hNZbH/Y9Aj6wdgCa6kjU9gpvoroIAMYDOI9g9+RoESqnnq6jlRi/Ru
         NdoLEhTV3ZYpiTAQoIIIU5MO8hcQXY3AaNe5bjhZ8uK+T2p9xawXlQJQ7XnTg5KHzNUE
         4j0VfICVQ6AUxZPdfsFWA1h/9O/5HaGfWcq/d16iRXWrMbj0xdKDi1RP5CxhIEHSfuZj
         txNsdCxaHtynytOJU6lkQmF0+fQqgdo1lgZhGBhSQr37WQxNHawewtGUxHuXT+1BNKuX
         eUzA==
X-Gm-Message-State: APuU4Z8USI176kM6q/Q/CgNrY3LJzEzBoRRkRnjwe47iiSiBt+efpZ2e
	Z4Amd6LFk1OWv56N9zQINVq+TFDu3kFkEkJEQfXnZyEx1UXABG2QVTZ3
X-Gm-Gg: AZFdTZfKXFVP286vTmlD2KyqRQ7kvOCf0FAlTyUbQdYyY1R6oY0W9MJAGDotoqp0iFv
	gWPXkRq/aU5tWLmnVbC+MR3gAvmLO64HHq9/fehnTCWLQfWh7iU75EMWoA8O1XKdiViZZFQjAWW
	4Srif0Y7ESj094yacS9jiHmhm3S5Y2Vkz2hTq7/Q93g8LMksPoxL+r80L0FrcLOby/D7/rxxd60
	lXFTL0ayRFOTeFHThQhxHbpa0lz42b2m6S+9R2UMIPnD8HPuOnXMe6ySp/clhPpTXgy0ALvByhP
	rl8kiNoYd3WBwXA8mxnPseIFLj4aLomLwMub9XLtKG1JeUR+igHNAmAZoooTfTQdAqT1r/7IgPA
	o7t4bmiQ2iarmMKvzpw39Wj01bEOoZCMqot6zN2gASemC39eaQitWH3Jyp3dcQm7C/gd7wEy9CY
	zzz4ta7Dwqc7vkmXw702M7JokSHjBh8WquifXINj3JTP1Tm79yEsQQ/uIexPUAHSpVCYxovLFif
	iRXhtbWTY6Qf6CO+dX1dVJGStpChhXebkI1MgZ9wp53YSWFDCKFavJupsBUD2G0mKRUxTWsI7A3
	GQZWwK2BGqshzZK+0PPWjuVKZlh42ikvmg8SdyD6kW/IPOm/v8wgFO9v/mnCH4PVV32v9jowKt3
	eMd4jUJ5+zJ2K4wtSW7sPdHGwwApswEc2P8ycWFdOTgOdJVeEqV/McSJLsGR8Vq97EM5yYdq8DA
	Q=
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bb8880789dmr894563515e9.13.1796204057483;
        Wed, 02 Dec 2026 01:34:17 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:17 -0800 (PST)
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
Subject: [PATCH net-next v6 10/15] net: dsa: rzn1-a5psw: Make use dev_err_probe()
Date: Wed,  2 Dec 2026 09:33:51 +0000
Message-ID: <20261202093357.15693-11-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Replace dev_err() with dev_err_probe() when reporting failures from
devm_clk_get_enabled(). Clock retrieval may legitimately return
-EPROBE_DEFER, and the current use of dev_err() incorrectly reports
such cases as hard errors.

Suggested-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Clément Léger <clement.leger@linux.dev>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-15-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v4: https://lore.kernel.org/all/20261104182105.1102555-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-9-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 drivers/net/dsa/rzn1_a5psw.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index fef107c9627c..679242c1a8be 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -1238,15 +1238,15 @@ static int a5psw_probe(struct platform_device *pdev)
 
 	a5psw->hclk = devm_clk_get_enabled(dev, "hclk");
 	if (IS_ERR(a5psw->hclk)) {
-		dev_err(dev, "failed get hclk clock\n");
 		ret = PTR_ERR(a5psw->hclk);
+		dev_err_probe(dev, ret, "failed get hclk clock\n");
 		goto free_pcs;
 	}
 
 	a5psw->clk = devm_clk_get_enabled(dev, "clk");
 	if (IS_ERR(a5psw->clk)) {
-		dev_err(dev, "failed get clk_switch clock\n");
 		ret = PTR_ERR(a5psw->clk);
+		dev_err_probe(dev, ret, "failed get clk_switch clock\n");
 		goto free_pcs;
 	}
 
-- 
2.56.1

