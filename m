Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204064;
	b=UJaV4B8ptuVE6ExO1iFnwHH+yJZISNgwIQOoPe6fHs6DYFxcIS1h4EFBWyozqWAr8tJA
	 W317TAsDpBhgA0nxzH1wcBU2EIXs3Begzf9MZRrL1ujt0p4TGxj0t/ryYm//ZZAvXcvpi
	 nLsRESGiEkF3+6gkYOv/7tRHlq3jdQ2hC58RSV8t4m6ztlhVTMfk+h0sZDL2NP/BsUp8L
	 9LjBGoowPlHgPytYzFMrTNov3oOlffYfOh1Dc2NT6Eg1uJ8tu+cb5j/efNygVsXy2BF2W
	 5PdrWuNAzSCwe2JSTcPDc2Jb6K+lbNzznKpl+moub1D4/rENX4plGWiEGzbCimrsQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
	b=XeSMDAmULVCXQaB5UvQrIsyfYgFXU+bM2fhgJt5gE7uS/m3UVI/UdMQhFkVkWI8Vvn2/
	 e5Yzpc8kEhSLtvXEgBPTTksndJseC7yug+JJvA4Hv5jC1Zt0K96rmmC1jh1/HR7hQVXff
	 zWvFY039Tt84TzyFTC28gouHvCjeZQO+6ggcmEpwtH3brg1tPX+FxnpN1A//fMy5gGaeV
	 exy1h5+wEBHqyGR3uXmxkYznNoutsvP6/caqW+r5qPw96xBPyxzq2awoAogfk3n3JRyr3
	 4Rafls1WCAjvS+ppqPD7wJqtdfH8ibu3izh0XbJkwLvQoaEQSDy5shePz/OiWUhnY/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViI7+j2+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B90606A69E
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B90606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViI7+j2+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11414114f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204062; x=1796808862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
        b=ViI7+j2+rfHTAkHOrwclp4GK4Q/Nn+bLAU7E65IGEzS7u/J1BZqvM+sSewcLTAFSLw
         xGtMmvUx2xtWLsffyQsun2NA2TTqtJHhaz6hK0OUBB7dJbcyCDtgmuEkObBTqi+wjjok
         Z3kk2mqNmgsRjDl9+f+5wDB1rEyYxHHVTcukxYMW6fUyRaIG6YVGQ0zlKgazR3gdVF5s
         7HHouXWGZGRSAFrtTX/XhbN6ag3gqoYTtcZdPkY/uyR08TNxojuiT0Sbr25b8NfrxkX/
         T3kzo+IgtKP2O5fPElxu3fPsou5Cbc1gmwy2+NaZwABCwjI5kr69QcaWDd0xEqp4xujZ
         yUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204062; x=1796808862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
        b=IRrpVFUdFa9iOSA6j8dmMjNHfW3pLyV+OZqerEgvH7xOpS75iAaX9gnDZgKPUdjF6X
         wxk4E4DjrLxx3FwWWNF31M2JwOvtvdrRor2/ju8K8/DXnp4P9jmoJWsjO/8D7l66iOza
         2WbGUcJi/N+rgaXwTFC/I/AW+x2C0pM+y0LYZ8kUDlxfc8CutwYAZAa0dm3oRje2fAJ0
         jK00xH7JsMux9qM6oyWOclMj3AI+EtUxzmgyeN65c8XSI5Mp8RuXmyvVfuHwd7Gcroo1
         /UFcMOErlBwy4/U5cB+/2cocvewooeuXRlJ5CZs+Tk+O/id+FFEKgeaS9M4pPtECZA/w
         NYdA==
X-Gm-Message-State: APuU4Z+UkuhdYXu536gBon0IhxR1f2a31b24LruIWvYioV0eJhkF1Jy0
	Ii+KVR6NbAJn+DGTnExBmO/KjRauHLVHzAEhx/x+Su9RCqixAyTmt4+j
X-Gm-Gg: AZFdTZeJxvdIv8daXP+B8MvrtYBDjF8pl8+uWCBkMwcJUTKu/15j5TcPJQIdYbeY1tK
	Dly0cx9lsexM1qUTtsZHf4eHmq0LG/KazvYL2kfqmS6cP5JjMV02cLgDXVGrZYvO0QM31S1Ov0U
	LoSA3teRAWCRpJSboX7cb0hMHYmW3TJYU78pwNWrpNSz+aNLBWmLwW+UjwwDD5+FkjwsVVTt+oc
	HvWG9lb8u/VJ97ECHovGJ/VTwp4bTK9JKXG+DngbAgJu8YIf91dNI05t/++YJzV6DtumBI8xhM1
	FB4xdofiV/mUm350gtQ5guciKACzo7k3fUvC6twhxFMlSPGVbfGFVyasnt2RtMCgbYl4bnOz7ug
	SPy56veQPzG0uLlJfOWnleD+3OzjoBs1bVaquX3kOhAPL59JTsLal1Oj2qg8Ik3RcWhWPW8S2YK
	WSsTW3lqrt+ZqxpznZhIgjZXSCkzeZdV2peuzDJlb89GC/GBU2+SlTfjVqAbPan62qBWYMdEOVl
	UzYA0+3Yhc63tLdMAa2xhOiEqHeTkjBoFSaramQVjVR/7JvBEIb1QOudms0GDXxoOnHiy5eaFxI
	NDsO3elOnAZvVhYE4n0M393bo4aIzuqCnSPc3f3x8BCnNkk/PqTJBXxD1CjVGsMOlwprba/WW77
	yLjMrJjJXob66JI97/VpistWL2XdWEbAZofd3nqJrnetuzO9MfhqqoeHmtVhJcMjmxL0lJRNxe+
	c=
X-Received: by 2002:a05:6000:2b92:b0:493:8847:841b with SMTP id ffacd0b85a97d-4abb400bc12mr48536532f8f.19.1796204062305;
        Wed, 02 Dec 2026 01:34:22 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:22 -0800 (PST)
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
Subject: [PATCH net-next v6 15/15] net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
Date: Wed,  2 Dec 2026 09:33:56 +0000
Message-ID: <20261202093357.15693-16-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add OF match data for the Ethernet switch (ETHSW) found on the Renesas
RZ/T2H SoC. The ETHSW is based on the same A5PSW IP as the RZ/N1, but
has a different port configuration and register layout.

Configure the driver for the RZ/T2H variant with:
- 4 ports (3 external and 1 management), with the management port
  at port 3.
- DSA_TAG_PROTO_RZT2H_ETHSW tagging protocol.
- A fixed management port frame length of 0x3fff.
- Pattern matcher register offsets of 0x3f00 and 0x3f40.
- VLAN_RES fields using VLANID[15:4] and PORTMASK[3:0].
- 4096 lookup table entries.
- Keep MAC TX enabled, gating transmission through PORT_ENA.TXENA.

Add the renesas,r9a09g077-ethsw compatible string to the OF match
table. The RZ/N2H SoC uses this compatible as a fallback.

Update the Kconfig prompt and help text to reflect support for the
RZ/T2H and RZ/N2H ETHSW variants.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed patches #21 and #24 to limit the number of patches in the series
  - Updated commit message
v5: https://lore.kernel.org/all/20261120002549.1908299-24-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-25-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-22-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-14-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v1: https://lore.kernel.org/all/20251121113553.2955854-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/Kconfig      |  9 +++++----
 drivers/net/dsa/rzn1_a5psw.c | 20 ++++++++++++++++++--
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..5af8bc1a4dce 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -103,13 +103,14 @@ source "drivers/net/dsa/xrs700x/Kconfig"
 source "drivers/net/dsa/realtek/Kconfig"
 
 config NET_DSA_RZN1_A5PSW
-	tristate "Renesas RZ/N1 A5PSW Ethernet switch support"
-	depends on OF && (ARCH_RZN1 || COMPILE_TEST)
+	tristate "Renesas RZ/N1 A5PSW and RZ/{T2H,N2H} ETHSW Ethernet switch support"
+	depends on OF && (ARCH_RENESAS || COMPILE_TEST)
 	select NET_DSA_TAG_RZN1_A5PSW
 	select PCS_RZN1_MIIC
 	help
-	  This driver supports the A5PSW switch, which is embedded in Renesas
-	  RZ/N1 SoC.
+	  This driver supports the Advanced 5-Port Switch (A5PSW) found on
+	  Renesas RZ/N1 SoCs, and the Ethernet Switch (ETHSW) found on
+	  Renesas RZ/T2H and RZ/N2H SoCs.
 
 config NET_DSA_KS8995
 	tristate "Micrel KS8995 family 5-ports 10/100 Ethernet switches"
diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index e4fd4425f52e..3114268e009c 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -272,8 +272,9 @@ static void a5psw_phylink_get_caps(struct dsa_switch *ds, int port,
 	config->mac_capabilities = MAC_1000FD;
 
 	if (dsa_is_cpu_port(ds, port)) {
-		/* GMII is used internally and GMAC2 is connected to the switch
-		 * using 1000Mbps Full-Duplex mode only (cf ethernet manual)
+		/* GMII is used internally and the conduit GMAC (GMAC2 on RZ/N1,
+		 * GMAC0 on RZ/T2H and RZ/N2H) is connected to the switch using
+		 * 1000Mbps Full-Duplex mode only (cf ethernet manual)
 		 */
 		__set_bit(PHY_INTERFACE_MODE_GMII, intf);
 	} else {
@@ -1410,6 +1411,20 @@ static void a5psw_shutdown(struct platform_device *pdev)
 	platform_set_drvdata(pdev, NULL);
 }
 
+static const struct a5psw_of_data rzt2h_of_data = {
+	.nports = 4,
+	.npcs = 3,
+	.cpu_port = 3,
+	.tag_proto = DSA_TAG_PROTO_RZT2H_ETHSW,
+	.management_port_fixed_frame_len = 0x3fff,
+	.rxmatch_config_base = 0x3f00,
+	.pattern_ctrl_base = 0x3f40,
+	.vlan_res_vlanid = GENMASK(15, 4),
+	.vlan_res_portmask = GENMASK(3, 0),
+	.lk_table_entries = 4096,
+	.keep_mac_tx_enabled = true,
+};
+
 static const struct a5psw_of_data rzn1_of_data = {
 	.nports = 5,
 	.npcs = 4,
@@ -1423,6 +1438,7 @@ static const struct a5psw_of_data rzn1_of_data = {
 };
 
 static const struct of_device_id a5psw_of_mtable[] = {
+	{ .compatible = "renesas,r9a09g077-ethsw", .data = &rzt2h_of_data },
 	{ .compatible = "renesas,rzn1-a5psw", .data = &rzn1_of_data },
 	{ /* sentinel */ }
 };
-- 
2.56.1

