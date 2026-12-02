Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204062;
	b=EGz114pN+xaqfpvDUWE/7C2gL72BlQy5tYCTtzLd4UXH9cUGC38/Ej9BSnQK3ybV6JWX
	 NOWP+nAuZmmFDZRsSnapRnzdV9M93qMiIhUEmX0n37wruBDKcvu1YdPAJARPThEmuDxlU
	 OTT0r5yGSMuFMc9k60ejJEYCmAzVeORbt7JvXlfGzGWym4l9mXR043AjWdbCJIjHrYNX2
	 fPA36TqWFwr+nl3lxOTf3ftmehRgz+u1qWFE59BVVO2yMMH0YkyEK73hlVnZpY2IM+gWC
	 lkqw0QXxY+d7adX2MXJracmx0ln0k0ZKANo103eEUBy0/b3Ibns6mZbivJl1k+n1Hnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
	b=hRk9pyPDtAcfdS3KMhW6s9xSwC3DRQzsaHzYCER6mp1JW2EC1dC3FvZqPZ+8eqjwI3IU
	 qU4UFh+aGMFpzgHu8uuxnVNelNWRzbddYgBaWtGX7Yb/e4IKZXcuWYmOeme7jqepBLakY
	 ZvDcRVdnQ1Na7zKPxSqGJU8VYzJ0yZ6A8PUxGBUD8+iu9yx3qa51VEmHh9uRxqfxf5GDj
	 EM+b25dGMrsbgC2caMtZXm4k6c8cWTjwnr8WZVpiG3Q7uWFMFkE1aeVftq5isfngb0YLS
	 N6jAdb3XoJ/gPpA0jDJxuHeMxYgfz3WqGcMP0VSqJn3+r5bruOsR27B0FfuFc9nnbqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nljyplSN;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F41A606A337
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F41A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nljyplSN
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so8608073f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204060; x=1796808860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
        b=nljyplSNihP2tLEY8rpJpueaHt5jfAgosiROtpEPyF9QvrjitmgXto73FOq4OrdU8N
         ZIY3tX2O7KAFtxP0QFdwoWUuEuZv80MBVQugfoiiye7OpuUohPuN8nb62vovob8lDowj
         h+VEE2BjpzxdvA2U+16jRfxQQccE9HciB7jrzIB09S9rUUfSUj+oXOHs1tI+0XWdzO/Q
         xZv0yNxHxAvow1cCsrcWy4YITipkqNtvYVEgLwNqpux/lAEmiMoBycjEB0vCYMBoL2gv
         SgSzrAotqxGJKB3vdrpxlgQF8GkdGsCG7LqzbDvi9avWJUu8rVqCgvnuh4RS3OkYMXDo
         BMGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204060; x=1796808860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
        b=EoPnWL8Yr0kgeUxobhvJONdkXXaf/ky3ZKRtZ30UHp4TgpKAVTvbEU57nBM2ACKrxN
         XdPUB2SFly1/sfNe4Tw8ZS+REW/bpW3W7QIleqw3LNnortClVqeDZ1V5ziPQR5ckNm+c
         gKiC3/0zwnE3Cu3HN10nZiv/3acxjfn6453Jlykaonqi5nx08grDdqfl5s1pkpS5KemA
         Odu+7KxAeSWNlH8Ny3Bm3g92tsVWHd9RPTxx3vFkHBv2Z4uFiIhSdQNXWt3wOm9vPOf3
         QTXflkui+u709OGzBHVcOeG6qTVZQL8x7o3GCLB33e8NzPImJtWLd5wtHnDG3FFhCs72
         SgwA==
X-Gm-Message-State: APuU4Z9Y4u2ZnKGw06vU2wew6FP1wcg7zJXrIzdN+YQ19omgDP4pbLCh
	qnZy1vY5wyJPYxyt2fy3QdWtedevIYz6eJmGSbC+FgNLC8w1M2GStXin
X-Gm-Gg: AZFdTZev2XzdbPorOkbH/jaj2m0yUWEndifTXAg5f6sLSvrj/zEZSzQxPtlV1zhJJr0
	NzFdNWHgvSPo9Ww4oZDPnE/BbutD0pUjHbmew/4OJ8VT9gUBtPvTRZH+UyWu14TmMBZZEP9TQdU
	pInXlMG48uZQYg/1GuCvYYFl201VyiQ7y7WY+G02j81cg7a6gwCuxwXyw7fjCxIFKG3nS6LlkpY
	sU7ld9dpPAhUOb383SZHkwp9A37LNxYO8qn8IS0B90oWpH9vea+CFGYSxq4bon3VCpz4GoMdzi2
	mGJ1BLSawRmBKaGl7NFkkfrde0RtRuc+pnv5DrBVezFjaVbcc6l+6HQ6XTx0/B41/KJxljyggrE
	urV4KVuW+2huXhe6jenUgwtmTVsqJ95tsz7messj6YtlMMmi/nNL5UnPRmksryqlJnMAnqU4bdK
	Hlunb7uA/jKKXrCslOMOqoy6ZEc+a10A0lsWCg4nfyloLYIipm1spHUPTsS0Do4jkWHbTOfprVZ
	H/9PGmlimW58PvuZyUpU8QQGjjUlOR2MxTfSNDQzX12MaRnRGkLJKrfHTb5zgQh4CqI6kmmUJny
	2FCTzLurpaZ4Fxm2k7Ny13wKIyj4TiCVeVTca3AsKpRikbHgwxD2XGQmFgacDijPnjO4tzngvD2
	ksAsq6DIRkjP2sWGl3LtH++19li+4mqjtI5iceFfX4rdyf0eLHSCMYnZaL5O3igjim8WOEBdLkc
	M=
X-Received: by 2002:a05:6000:4a14:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4abb6a26cfbmr73502177f8f.42.1796204059162;
        Wed, 02 Dec 2026 01:34:19 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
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
Subject: [PATCH net-next v6 12/15] net: dsa: rzn1-a5psw: Add fixed frame length workaround for management port
Date: Wed,  2 Dec 2026 09:33:53 +0000
Message-ID: <20261202093357.15693-13-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The ETHSW IP used in SoCs such as RZ/T2H and RZ/N2H has a hardware issue
where the internal mgmt_tag_vld signal is asserted as a level instead of
a single-cycle pulse. This causes the frame length counter on the
management (CPU) port to over-increment, so valid frames are falsely
detected as oversized and dropped.

The recommended workaround is to program the maximum frame length
register (FRM_LENGTH) of the management port with a fixed, large value.

Add a management_port_fixed_frame_len member to struct a5psw_of_data to
hold the SoC-specific value. When it is set, program A5PSW_FRM_LENGTH
for the CPU port with this value in a5psw_setup(), and skip updating
FRM_LENGTH for the CPU port in a5psw_port_change_mtu() so that MTU
changes do not override the workaround.

No functional change for existing SoCs, which leave the value unset.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-18-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Marked of_data as const pointer to avoid build warning
v2: https://lore.kernel.org/all/20261001154326.754314-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added info about the IP issue and the workaround.
  - Updated commit message
v1: https://lore.kernel.org/all/20251121113553.2955854-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 17 ++++++++++++++++-
 drivers/net/dsa/rzn1_a5psw.h |  3 +++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index a768b0545e02..05753538c5ed 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -217,6 +217,10 @@ static int a5psw_port_enable(struct dsa_switch *ds, int port,
 static int a5psw_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 {
 	struct a5psw *a5psw = ds->priv;
+	const struct a5psw_of_data *of_data = a5psw->of_data;
+
+	if (dsa_is_cpu_port(ds, port) && of_data->management_port_fixed_frame_len)
+		return 0;
 
 	new_mtu += ETH_HLEN + A5PSW_EXTRA_MTU_LEN + ETH_FCS_LEN;
 	a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port), new_mtu);
@@ -993,8 +997,19 @@ static int a5psw_setup(struct dsa_switch *ds)
 		if (dsa_port_is_unused(dp))
 			continue;
 
-		/* Enable egress flooding and learning for CPU port */
 		if (dsa_port_is_cpu(dp)) {
+			/*
+			 * Workaround for ETHSW IP issue, mgmt_tag_vld is asserted as a level
+			 * instead of a single-cycle pulse, causing the frame length counter
+			 * to over-increment and trigger false oversize frame drops.
+			 * The recommended workaround is to set the maximum frame
+			 * length on the management port.
+			 */
+			if (a5psw->of_data->management_port_fixed_frame_len)
+				a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port),
+						 a5psw->of_data->management_port_fixed_frame_len);
+
+			/* Enable egress flooding and learning for CPU port */
 			a5psw_flooding_set_resolution(a5psw, port, true);
 			a5psw_port_learning_set(a5psw, port, true);
 		}
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index 58690f5f3887..942931cbc402 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -237,12 +237,15 @@ union lk_data {
  * @npcs: Number of PCS connected to the switch
  * @cpu_port: CPU port number
  * @tag_proto: DSA tag protocol used by the switch
+ * @management_port_fixed_frame_len: Fixed frame length for the management
+ *   port to account for the HW issue.
  */
 struct a5psw_of_data {
 	unsigned int nports;
 	unsigned int npcs;
 	unsigned int cpu_port;
 	enum dsa_tag_protocol tag_proto;
+	unsigned int management_port_fixed_frame_len;
 };
 
 /**
-- 
2.56.1

