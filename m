Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489794;
	b=ordwzh4CJitwb0BuVUkJ/wBdtFsdEJqNCsod30ITJW38HmwGPqhrjB5yPMBmEyz4wK2c
	 nIsKnyx6GrdJF3yuswmFCLK+wiJPr4F3j+4nkvhjgLHNVK0eWR+bqpdA6gyQbceemvnm+
	 DLXMY8stSU5re7PVFmyHPejB51UKpwRGVrfwepJ8AK06qRV2i3uKOc6oDwJA6Lu0U0XCd
	 fKz8sj6SZXnnWwFE540A75rBtm2LzGT/KTm7svGXkVTwUwR+rmWMb4eCMHdQlB3w/J0jT
	 jvaR2U2sjlPabwB4ha6zKJT0wJyoFjx5lgFoIfwruq6dDwR/Ib7HQT5EV1Zak7Iv8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
	b=wbK59kUm+R8yjL6GrsWpmcgDnKBiaLd/tfAcLhLouVDk/mU03ioCVI2LmZWostcodzDj
	 nH8gAUkG7rOL7OedgQ3pUvXaB825zn0bhe3P4zsU8hUED5iSt1gEV/qUDNH7RVbcv6Orp
	 6Ay65R0b2FPkWIIyCFCO0uA801pRwhIEhDfmXG6zKIA5J2s+Of0xMVx/SITe8pTlp9y1/
	 hRsgzG0GDx23bf8WFoInYq0MUeyPdI2I8S3Jz/s4eKXm0AZ2imavIm0o46P8w9t/USwbG
	 szlIgxM7uSKTjw2t1neCo9XD2WlHtrCjBWAiKjiTebFj1V6PREkWAQK6nPwzcUlmIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xbFY/Ngj";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F2D606A689
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F2D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbFY/Ngj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so19565785e9.3
        for <linux-renesas-soc@vger.kernel.org>; Sat, 05 Dec 2026 08:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489792; x=1797094592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
        b=xbFY/NgjwbwzXqKYoLK/iOKun/oZx/HvR44Dx8uLK+eKb0aMz+2+4kIlBsChJy5KyY
         F7BCQxcCHcphBEt2Q576IlZRt7SFwQ2laCpYWyZSrM1C5TMlGwZ41FxIbWm0eKNZuhcR
         N++b1PYyNoVso1KzWDYAc8qD2r3MLa6zn/St+FAkyxRL9SrXij/0iN2I4KgVsT/m6hk1
         xszhb6VpKhbb0obPnDCG0YR331Nsa6JNpvMrIDdw+XvYaiQclRKZcbSH2dpf3q1p3RLa
         Xbq5k1cSYrprVTBu1fjD64ZT7TlS/Y6wNM/bXTYw4MPESzMKJikXMVLjhSZFgqA/mpVw
         3+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489792; x=1797094592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGK8XJRXY1XS89w0H6M9WGmr9B9vnt/2xFDBizdB3t4=;
        b=UyxD1YBNawS93VfFDsjMp6CYLwy45QDQl8tB/tv8hsCG/ReSjr5/zVUIj8kLLVT6bT
         IxCH2LDgW7fI483+wOLARV2Rgkt6Mqetwrqv7rYQhDOxPcSZzazBXjQCSrgxVyzI50ca
         9/xfXYXv0UqQpzaEI2ia3bi8DM/DZ61ivBHmB5kYKnvrnnDEMxglctXsDCNbDS1Gazvv
         8zc5J5Wvl8sgb24PyRuFg5aqYS2r9fx1C36uCca3+uUga/VYVPSFjPvqsr9d2kxE7UJg
         DYcH+mklLuSgCxfg90qz4dDQO9WMh7f80VoX1ZyDo80kS2fXU9DM7W11PxBz0RfZMR1M
         Dqjw==
X-Forwarded-Encrypted: i=1; AL+hErHbvawBFyVHg13AS4v2+x0+zJYWJ4XAFjk2lY15KYz8+DD8DwoGqkrYZuc2eoBI4ILozao3z1TW/XRE1OSdsjsohQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z94ZT/lFDcxSBOasco0QFzE9rJ+tLBgIvNO4PI7LiP6240W1EvU
	dMsyPIbhkopDAx/DCDcnS1qwFMjPuVg8I5LtzadKJKf7M7Jrj9UG2fKZ
X-Gm-Gg: AZFdTZeBwWHspp+/8jW4kSvSG4uXVr935UTNuWpWnl3jXrLSTSz1665QKvme+mYe2r0
	klVP7Dq9C7PLJrXjOZVuWNdaZ4BMf8OXXhNj3KAuERDAH/+TeFTqCC/0PR3uFU6HCASKFyxWhwc
	S770IARYPLMWijKp/WbREH/McRKZekcHWTCyP57onLfh8utD3ylU+xCixnxbn+KtgOUENurrHQM
	ql3eEm+eGn7G29bzpAhIPURkDjUwqFRC3x6x4tMtNMbptX6ih+I5lIH04r+v+gew3hzQQc4BntV
	DApKgbcVM6h3Q6RlQkwNf96JxByuGuhQiTYAF50ohUMA0pm8C9Nid2SQP8Wy+ElFBtjAMR/LE6K
	tEuDcfeZYhShNqNX6G2YxNH39Je81qQcUE8xMXVtbNjCmDtUiBaSeWmONrpKbrBS6LSQ+4aA1N3
	LRqc9WxVxHurUK5UuVj5JDBxY3l2Mq1KF2xGxLmF7ZqrExdYs2jGSCROvlUNjV0572qdP1Mwv15
	n56FSuyfkAa2vqHoxgx5lN8sw2Wout83sfNO5IZPataF03MkgeowZC6Z4nK66spipYkSWfqp3eH
	+ocGZ0J/kVdo1Y0howwIpX8eS4xkGUzZFgInueYI0JMgKI16/MQmAcPwTyFQpmSgCA==
X-Received: by 2002:a05:600c:1384:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bbeb8cfb40mr118601485e9.16.1796489792365;
        Sat, 05 Dec 2026 08:56:32 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:32 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:30 +0000
Subject: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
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
Message-Id: <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1922;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=aOHUoD/43MUuOOKarnTzXUytTSjFO5M8PXhBpJwP49I=;
 b=RZmZNKs2Az7MsrS4jExGMg60V5ad4ADa1csCwK9MCVneJtaPJkyRyLPWck7w1UputYOey83/9
 ljyI4c6UXX2DguPsZDMPe3ni3kbt89sgytzc5FxGnpEVBbH/6ul2cBh
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RSCI IP on the RZ/T2N (R9A07G076) SoC is similar to that on the
RZ/T2H (R9A09G077) SoC, but its serial clock is connected to a CPG mux
that selects between the PLL1/PLL4 dividers and an external clock input.
The driver can determine from the clock frequency it obtains whether the
external clock is in use, so no extra DT property is needed to describe
that.

Because of this difference, a separate compatible is required. Add the
OF match entry and earlycon declaration for RZ/T2N, reusing the RZ/T2H
RSCI data.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/tty/serial/rsci.c   | 1 +
 drivers/tty/serial/sh-sci.c | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/drivers/tty/serial/rsci.c b/drivers/tty/serial/rsci.c
index 0391111db8ae..07921da8df17 100644
--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -727,6 +727,7 @@ static int __init rsci_rzt2h_early_console_setup(struct earlycon_device *device,
 	return scix_early_console_setup(device, &of_rsci_rzt2h_data);
 }
 
+OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", rsci_rzt2h_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", rsci_rzg3l_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", rsci_rzg3e_early_console_setup);
 OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", rsci_rzt2h_early_console_setup);
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 73639b974c27..3056955ade59 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3692,6 +3692,10 @@ static const struct of_device_id of_sci_match[] __maybe_unused = {
 		.data = &of_sci_scif_rzv2h,
 	},
 #ifdef CONFIG_SERIAL_RSCI
+	{
+		.compatible = "renesas,r9a07g076-rsci",
+		.data = &of_rsci_rzt2h_data,
+	},
 	{
 		.compatible = "renesas,r9a08g046-rsci",
 		.data = &of_rsci_rzg3l_data,

-- 
2.43.0

