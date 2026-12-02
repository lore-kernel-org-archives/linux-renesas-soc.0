Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204053;
	b=i4LUbXcn8BzLSUecqX3tp39KoxKMhyU3B8ZnY2eQXkl7nwV9pHQO87sUsiVNn+9yCSYa
	 8xDKBKCyaGzous/xtjqZcDvegkjNkFdlg8h0eLDz1VBMYNS3kycIUhGBJFKQ8kPsObfHh
	 bsDV7HwB7aLC/rP8YouXLp7myLriWdJ/4d69f58G0e5qef+03XZCKbfsdFALltcghtdDh
	 F0vA18gFtlkhwX4456Jf4XRfOnBmVfZiND6hXNHn+i8MTyGOnk+4aEp+XJwLG2cVihHEx
	 RiGX5asS6POyb8gx1k5Vg9LKw5y5rEaH3hIghEbbdTzYA1/w7P7Lo7xmKyD6l49Yukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
	b=5bBM4ymIQSq4JkWJMhEHtvmpeSxOtO9mGKFYiC/8ZG83fatQQegGrXTx/OpXQ9xuIIIR
	 f7L6oXpfqvm0+7FrZHAxbwAwGnp6u61gmwfWuB/glIKNjTO18Dwsx8kxcQ3kffVHGFR+q
	 dKEzUwxS0tZEkTNKFDLTcY8OWlh2SZLzH3CYT64/8YhyUOkvZ/9K2EtSTUfhd0Cz9G86B
	 cXcKIPBJMOgBI+VVtS7k5DRTkPV9hrQ4DuATDgWDaBz52Lnq24IJMo5qocgOHaSxFkdQf
	 jBExRmPDQnmAblhahdOf2eZTBu6kz4657jWIAT8VnftOdgKek3VBsYUoCLaIM62W0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrVZNVpF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DFA606A329
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DFA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrVZNVpF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6974725f8f.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204051; x=1796808851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
        b=zrVZNVpFRT64S96kZREJHA88Clh9tC6fgl2sFUJYXsO1vxUBpG6bMTdfFB1yL15tRI
         J6Nof1ZYahaOP+tDqjeTmuzSnuSyIyPM71oqrLGA1+vZJlTIKJLivuDC76xbHHb+yvWt
         8myGa3bexJMS8oN4zMh1ytAcfSN/SG0jR3eTnoatPQR/w1aC2UV0Zyg96miS+zN3R/ho
         uOdbKBOPaiAfcptgAly4rmPAjbfz9m3CiEIjdMPBf0rQNKryOvPEJC6Tq6zgrqQ5rYre
         WidQZEbH71QyfvAn+L+Jp7JBe4KjePSwUN5dkwkJvOS4qT62zlQbXW3dpEzcokDCDyLE
         3DNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204051; x=1796808851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
        b=awAWvglMeDxnNf/oYOeTKvKkUkk01Fp61LZtVTwB4mvihdC1lZkTzcn7oYGlb3zPyh
         W6hPM/Y7rm0iGRKj6Y1P+pLGN2TWOXLhH8kW6I/zG37bGinqnSSBQO+v7j4SWVHqOeKF
         mbF9ne4AFZxHYDFu4bRmbByw+sh2YoimA3qKTTomVGeTgYA/B8IRQHx2EjFsaEJqY+UF
         /RrYb2yGJAD6hoPWNhTVJaYTLDt+kqAw/Ls7tf7vsGqPIz+zmnN9yie3O4xyaLtWa5Bn
         boHZycvFsdyptxIgbbowCCw+QvJ06KvhwF9rE6TqBgFc1L5JeNmDEESpSAbqHZFZELYf
         7fiA==
X-Gm-Message-State: APuU4Z/xn5iJgfragDhlRnKRNojFGCHjggMl9ka5QDJtOY2CvGhu57pf
	qeGBHp8n3dp2rWgswZHM3av9fi2cNuQBmB6QPRyDpn0PRLYhndQImR3z
X-Gm-Gg: AZFdTZdxfk1r1P5pdNJBaQ6gNmqQ/wAZeFjmj7bXHRWFtZBRmUPvnXH9g+cVRoJg5LA
	X1mNW9/GHcz16llEY5qko6ScPFbJyU8+qCU5N0i+Wna7Sz0e5z6qWx3QTdQ81LD18yC0tTtknrG
	mwcvGzv6YpNvs4GcPXKnE7Vf0YiNsrz52zlgrD/NIWT7nz2+1WumQZQCM52QC3rjQsqRC2aImhq
	G5bqBz9rc40PxTe+yWiO+K8Mlbac3jRWLT/ykK9Tkzf2ShxU4rz+Sn0rqQh5UEkugXu1th5zWeC
	jqgPJBoQk0Zni2mdw2SCmYgWKYQYSNOggIX5YeXLI5d0rh9gpHRrFH+BqAf6NCEWmQSe7d+4FSJ
	wpn1EvEOFDPbRfS/lg+eW1jFxchSuk2B2lhgZZbyNc/hzDNxc343NnDboyRXXFRMK9lqLBKW3CW
	OoK4oJ+08wX9tZMbu6PJZaFj606q7RQfUp11L+Giqq/s0EjVmtg5iBkjPN5cEfyjc8YAOis/zGP
	0P4FI5ItEflwcsp2VoUH17a0SzZNiC5lpts5KhC9vhLmGInn74u32NCAoNgnuHPhc8ooAAdNDbx
	MOH/ykqAixtiT/qrnMwjtUhM7ZS5x2tC3oCyHfoYaCYlcRf0c1xHADbxGx3hN/kXdWtaB4QLGdY
	bmnnmoS36FuLQf57cl4d1VoW64FpV4Epyl1iU3PWY34NOeg61msxktUeT7y6uaZCfl7ACjPqSap
	0=
X-Received: by 2002:a05:6000:4704:b0:4a9:760f:183a with SMTP id ffacd0b85a97d-4abb400aef0mr79615398f8f.32.1796204051042;
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:10 -0800 (PST)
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
Subject: [PATCH net-next v6 03/15] net: dsa: tag_rzn1_a5psw: Add RZ/T2H ETHSW tag protocol support
Date: Wed,  2 Dec 2026 09:33:44 +0000
Message-ID: <20261202093357.15693-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add a distinct DSA tag protocol for the RZ/T2H ETHSW to separate its
semantics from the RZ/N1 A5PSW, even though both use the same tagged
frame structure. The on wire layout is identical, but the ControlData
bit assignments differ between the two switch families.

The common tagged frame format is:

  +----------------------+-------------------------------+
  | Field                | Size (octets)                 |
  +----------------------+-------------------------------+
  | Preamble             | 7                             |
  | SFD                  | 1                             |
  | Destination Address  | 6                             |
  | Source Address       | 6                             |
  | ControlTag (0xE001)  | 2                             |
  | ControlData          | 2                             |
  | ControlData2         | 4 (timestamp, portmask)       |
  | Type/Length          | 2                             |
  | Payload              | 0..1500 / 0..9000             |
  | Pad                  | 0..42                         |
  | FCS                  | 4                             |
  +----------------------+-------------------------------+

The differences arise in the ControlData interpretation:

  ControlData field (bits):
    +---------+-----------------------------+
    | SoC     | Meaning                     |
    +---------+-----------------------------+
    | RZ/N1   | [0-3]: ingress port         |
    |         | [4-15]: reserved            |
    +---------+-----------------------------+
    | RZ/T2H  | [0-3]: ingress port         |
    |         | [4]: timestamp timer select |
    |         | [5]: reserved               |
    |         | [6]: RED period indicator   |
    |         | [7-15]: reserved            |
    +---------+-----------------------------+

Because these semantics diverge, register a new
DSA_TAG_PROTO_RZT2H_ETHSW protocol and corresponding tag driver.
Update the Kconfig help and module description to reflect the additional
switch support.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed the kconfig changes into this patch
  - Updated commit message to reflect the Kconfig changes
v5: https://lore.kernel.org/all/20261120002549.1908299-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
v4: https://lore.kernel.org/all/20261104182105.1102555-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Updated commit message
v1: https://lore.kernel.org/all/20251121113553.2955854-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 include/net/dsa.h             |  2 ++
 include/uapi/linux/if_ether.h |  2 +-
 net/dsa/Kconfig               |  9 +++++----
 net/dsa/tag_rzn1_a5psw.c      | 23 ++++++++++++++++++++---
 4 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/include/net/dsa.h b/include/net/dsa.h
index 09f3043d57f0..a81fe7ae4d18 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -63,6 +63,7 @@ struct tc_action;
 #define DSA_TAG_PROTO_MT7628_VALUE		35
 #define DSA_TAG_PROTO_KS8995_VALUE		36
 #define DSA_TAG_PROTO_LAN9645X_VALUE		37
+#define DSA_TAG_PROTO_RZT2H_ETHSW_VALUE		38
 
 enum dsa_tag_protocol {
 	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
@@ -103,6 +104,7 @@ enum dsa_tag_protocol {
 	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
 	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
 	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
+	DSA_TAG_PROTO_RZT2H_ETHSW	= DSA_TAG_PROTO_RZT2H_ETHSW_VALUE,
 };
 
 struct dsa_switch;
diff --git a/include/uapi/linux/if_ether.h b/include/uapi/linux/if_ether.h
index 1ffac52c39df..9fd25c5d96c9 100644
--- a/include/uapi/linux/if_ether.h
+++ b/include/uapi/linux/if_ether.h
@@ -121,7 +121,7 @@
 #define ETH_P_YT921X	0x9988		/* Motorcomm YT921x DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_EDSA	0xDADA		/* Ethertype DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_DSA_8021Q	0xDADB		/* Fake VLAN Header for DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
-#define ETH_P_DSA_A5PSW	0xE001		/* A5PSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ] */
+#define ETH_P_DSA_A5PSW	0xE001		/* A5PSW/ETHSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_IFE	0xED3E		/* ForCES inter-FE LFB type */
 #define ETH_P_AF_IUCV   0xFBFB		/* IBM af_iucv [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_NXP_NETC  0xFD3A		/* NXP NETC DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index bdeb60af764b..3c18314aee95 100644
--- a/net/dsa/Kconfig
+++ b/net/dsa/Kconfig
@@ -199,11 +199,12 @@ config NET_DSA_TAG_RTL8_4
 	  switches with 8 byte protocol 4 tags, such as the Realtek RTL8365MB-VC.
 
 config NET_DSA_TAG_RZN1_A5PSW
-	tristate "Tag driver for Renesas RZ/N1 A5PSW switch"
+	tristate "Tag driver for Renesas RZ/N1 A5PSW and RZ/T2H, RZ/N2H ETHSW"
 	help
-	  Say Y or M if you want to enable support for tagging frames for
-	  Renesas RZ/N1 embedded switch that uses an 8 byte tag located after
-	  destination MAC address.
+	  Say Y or M if you want to enable frame tagging support for embedded
+	  switches found on Renesas RZ/N1 (A5PSW) and RZ/T2H, RZ/N2H (ETHSW)
+	  SoCs. These switches use an 8-byte tag located after the destination
+	  MAC address.
 
 config NET_DSA_TAG_LAN9303
 	tristate "Tag driver for SMSC/Microchip LAN9303 family of switches"
diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index 957663c7c101..fc84f9f109f0 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -23,6 +23,7 @@
  */
 
 #define A5PSW_NAME			"a5psw"
+#define ETHSW_NAME			"ethsw"
 
 #define A5PSW_TAG_LEN			8
 #define A5PSW_CTRL_DATA_FORCE_FORWARD	BIT(0)
@@ -111,8 +112,24 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
 	.rcv	= a5psw_tag_rcv,
 	.needed_headroom = A5PSW_TAG_LEN,
 };
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
+DSA_TAG_DRIVER(a5psw_netdev_ops);
 
-MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
+static const struct dsa_device_ops ethsw_netdev_ops = {
+	.name	= ETHSW_NAME,
+	.proto	= DSA_TAG_PROTO_RZT2H_ETHSW,
+	.xmit	= a5psw_tag_xmit,
+	.rcv	= a5psw_tag_rcv,
+	.needed_headroom = A5PSW_TAG_LEN,
+};
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZT2H_ETHSW, ETHSW_NAME);
+DSA_TAG_DRIVER(ethsw_netdev_ops);
+
+static struct dsa_tag_driver *dsa_tag_driver_array[] = {
+	&DSA_TAG_DRIVER_NAME(a5psw_netdev_ops),
+	&DSA_TAG_DRIVER_NAME(ethsw_netdev_ops),
+};
+module_dsa_tag_drivers(dsa_tag_driver_array);
+
+MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW and RZ/T2H ETHSW switches");
 MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
-module_dsa_tag_driver(a5psw_netdev_ops);
-- 
2.56.1

