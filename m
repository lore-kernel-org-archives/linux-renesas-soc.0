Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668324;
	b=zLveh9gsM0ZmozGxkiLu0uXJ9ZV42L+xpMBWwogGjgVKHIkuujENGqiotgV0xu7v5BKa
	 sMu2jOPR0esEeaq9wXGOwdfUoVFL/ep5oCP9p3NvSDmZmVoHd9m3XxkL0fnfKeBtNnfVy
	 Q0H84cJt5pwgKQD4/hLNUumbm2kQwqORkRrliSuNN0vH4sPXF2wwrz57n0zrwU88i8Vb0
	 8DZ0IYerrkmwieg80JgyQpUWYSNH9eOaOAsfpsFfqBIYJjgj4E41auNY5ZqyJ9fzUBEFR
	 jwzx6AuGAjUXdqsqXWzsGQ5Q9VWnp9FAAogL1Q8xmMhUvaxmj2FsgpoCGG6hUvf79vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=i/FyoFMNfFZkSfYDTKSW+fZWCXaLbXOj+3sL0dSQ9Ow=;
	b=a4egLP56Se0AlRCCryXLqaW7UuWL5v94bAynwVjWRebZKTrR54VT9wcPv6Rqv89AagH5
	 YHqHfj9Wn64ih8gAojuO1eBCFxwxXBKNsM1i8eoPywMdZ3RgKGeoeHLVQXYZpjt8wb3Im
	 0X6vekWxfkcAU1h5KIbI8MtvGO4s5IhNZizIaNRpyn2OWiL6aupOnWmzXCdP8vsRE1gY0
	 GdE3siB5i8+Zh4ro3c9MBcJ1NhfDDkB+Yi53Xope7ZDPCXcfgCKbrtNkRqtFQX3fEKW/b
	 o8+koZBGC2WqzHzpMXR+qfoVosGJZf/Sm4iuD/aUboyaFu0Le11OKMo8jEKTk3S4TeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deDHIHze;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455ED60A2612
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455ED60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deDHIHze
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3049165f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668323; x=1797273123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/FyoFMNfFZkSfYDTKSW+fZWCXaLbXOj+3sL0dSQ9Ow=;
        b=deDHIHzeUdpuZ68xP6GPzCEk4Og4DIISxqhojjb3figSmNUOw/LBwmrD4QVsrUVkxi
         3KtWF+zpbcQ5ZAk6jwDH+M0EzuKkjBIHyB2KIPYCwzIqu632woT4ZT8g6MGwEsEMmrA+
         wZTiNBBHdeTTtlBKVRJDlIXnl9apfxpctvg/6FG+7gDc0xAoiPFeLGGRmWh9Of/Whpzi
         y1CVNANSyKTAGfwA/CQmMxfXO74uEnD2vbedTT+YFRmYi4fWCoxf0kwgG934P7Rk5T65
         BjHKah462zbFQnY57FjpQjqPz80r3ttGlXGBU1nlhP2GcCwktWE/oSJh63CX2ubC33uj
         WXTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668323; x=1797273123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/FyoFMNfFZkSfYDTKSW+fZWCXaLbXOj+3sL0dSQ9Ow=;
        b=RA2+jpxbvOrJlZCYT5xk/jgerz9N4SEVoMfRvUIU8Ov8JnGyx1ZNUkC3Wz9nxKy0t8
         mK6LZo1uLFIPr6xwEakmbnUPP6yJibb7KqHFMcJfZjeEtkd9fiQRpTYxeF/FcTO856mK
         gsO7jVin2MytK79fDrX7JB65BDn6Un5YgSoq2kPjQBDW2JFld5MKGuHFvpQ1flLOLeph
         C2VImRlr9MqIOvrFsKzHSwFyf89NGlTYl7CC7qzMDWqqzSa5QW+Y6Y05cMjJI4c2vqfW
         itHNui6G1lcLoj8okL3HR06eJzzTCsLZdQcfrV5OFKmZqud/3JgkNLmTdeKop4egrLuW
         M/qw==
X-Gm-Message-State: APuU4Z+8uyxj+Fw3FdrsnlBxGazGq3Z73T3pVn0lINIntC/pMxn5SA4d
	xOcBh2FLdVgUmW1/iY6DC2qQTwsinBT2/3VjdQl2zxAuWQLrdlaeWPA5
X-Gm-Gg: AZFdTZeGUy0gW4lAnKuZ08HhuSgFR5I38KFOnOxSKlgmZCgz9vZKwb3xQL0x4nNAo1t
	Dg6j+2K/YCAC+3YWQ7qogGrITzH5koApugz/S6V+5McfiEFSE8dpUrhLeKqt5JOlXYxQdZCpGVW
	pvPiH7hu2AF7h3EXeCXIYXaS6JxweW5PhSCgve31js8GXrMIdFQhdXZff7zR7lzullvHtc3xvnK
	ytqsQUCgOYmKuExjOLWpuwDvxMZkVdLh6LrGevJS4/oL2hkHVaznfc8BNSM4vZdqKUWILy5Zsh6
	wn4zdj8NXjw6udO0K3wAfJBXDGwUCB6STC4tIC4J5JoUid6Vj5IjewG07S3pNzIEfjaiIsrnFcf
	s3rNEoY9eY3ZSXwhDQVhXAzY8dTEGDj5v8kV0ylrK91KNwzDzcvW+zjTiURGP1BXqPhbw5NdP8z
	7LoBoWTutymEWg/v7mZn7NCwtWg5KP9rrKCm7WD7zCP+FupWMeH5f+mT2p+YTOtVxStfLl8V8zS
	QqbQ0W5K07JqmCTUxAskFImEMu1wUj6EQGtCvVtJAKQQFLsN2ipjOCD7BSQFslNytGW78XbICo5
	+B5mPF7zs5/nXpLFRE/epdTEjSzuHHMuWjVmmT1ubViNogiaZloJAhDo5wSBBCpVoA==
X-Received: by 2002:a05:600c:3b91:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bbeb8c93fbmr252348035e9.34.1796668322625;
        Mon, 07 Dec 2026 10:32:02 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:02 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:32:00 +0000
Subject: [PATCH 5/8] clk: renesas: rzt2h: Move common CGC/CLMA code to a
 shared file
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
Message-Id: <20261207-t2n_bringup-v1-5-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=12569;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=10IPmoQOFuWwE12S4XySeY/+tKicOOP02QTBLN++p74=;
 b=CakqELQKMK2BV+/Hxk2WFuilHyqcLTqGkv4EdogqzyA7fyKLa3oSmU2gPzsVABm5j/33X2kFG
 ouPxVYIGgw+CoxwZyfYAWKhs+WdNLChH14r2UDdjm0HEDuvnAEp3VE7
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H CPG driver (r9a09g077-cpg.c) contains the register
configuration encoding macros (RZT2H_REG_CONF(), CONF_PACK(), etc.) and
the divider/mux clock registration helpers. The same code is needed by
the RZ/T2N clock driver, which uses the same CGC/CLMA register scheme.

Move these into a new rzt2h-cgc-clma.{c,h}, built under the new
CLK_RZT2H family symbol, and rename the helpers to
rzt2h_div_clk_register() and rzt2h_mux_clk_register(). Select CLK_RZT2H
from the RZ/T2H and RZ/N2H clock configs.

This is a preparatory change for RZ/T2N support, with no functional
change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/Kconfig          |   5 ++
 drivers/clk/renesas/Makefile         |   1 +
 drivers/clk/renesas/r9a09g077-cpg.c  | 105 +----------------------------------
 drivers/clk/renesas/rzt2h-cgc-clma.c |  78 ++++++++++++++++++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h |  69 +++++++++++++++++++++++
 5 files changed, 156 insertions(+), 102 deletions(-)

diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
index a02ca6b096c0..5004bfb07e6c 100644
--- a/drivers/clk/renesas/Kconfig
+++ b/drivers/clk/renesas/Kconfig
@@ -227,12 +227,14 @@ config CLK_R9A09G057
 config CLK_R9A09G077
 	bool "RZ/T2H clock support" if COMPILE_TEST
 	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
 	select CLK_RZV2H_CPG_LIB
 	select MFD_SYSCON
 
 config CLK_R9A09G087
 	bool "RZ/N2H clock support" if COMPILE_TEST
 	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
 	select CLK_RZV2H_CPG_LIB
 	select MFD_SYSCON
 
@@ -271,6 +273,9 @@ config CLK_RZG2L
 	bool "RZ/{G2{L,UL},G3{S,L},V2L} family clock support" if COMPILE_TEST
 	select RESET_CONTROLLER
 
+config CLK_RZT2H
+	bool "RZ/T2H family clock support" if COMPILE_TEST
+
 config CLK_RZV2H
 	bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
 	select CLK_RZV2H_CPG_LIB
diff --git a/drivers/clk/renesas/Makefile b/drivers/clk/renesas/Makefile
index 5c1b798118db..f76ae538d712 100644
--- a/drivers/clk/renesas/Makefile
+++ b/drivers/clk/renesas/Makefile
@@ -54,6 +54,7 @@ obj-$(CONFIG_CLK_RCAR_GEN3_CPG)		+= rcar-gen3-cpg.o
 obj-$(CONFIG_CLK_RCAR_GEN4_CPG)		+= rcar-gen4-cpg.o
 obj-$(CONFIG_CLK_RCAR_USB2_CLOCK_SEL)	+= rcar-usb2-clock-sel.o
 obj-$(CONFIG_CLK_RZG2L)			+= rzg2l-cpg.o
+obj-$(CONFIG_CLK_RZT2H)			+= rzt2h-cgc-clma.o
 obj-$(CONFIG_CLK_RZV2H_CPG_LIB)		+= rzv2h-cpg-lib.o
 obj-$(CONFIG_CLK_RZV2H)			+= rzv2h-cpg.o
 
diff --git a/drivers/clk/renesas/r9a09g077-cpg.c b/drivers/clk/renesas/r9a09g077-cpg.c
index 7dd1f44b26e3..394c7cd5e96a 100644
--- a/drivers/clk/renesas/r9a09g077-cpg.c
+++ b/drivers/clk/renesas/r9a09g077-cpg.c
@@ -28,34 +28,10 @@
 #include <dt-bindings/clock/renesas,r9a09g077-cpg-mssr.h>
 #include <dt-bindings/clock/renesas,r9a09g087-cpg-mssr.h>
 #include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
 
 MODULE_IMPORT_NS("RZV2H_CPG");
 
-#define RZT2H_REG_BLOCK_SHIFT	11
-#define RZT2H_REG_OFFSET_MASK	GENMASK(10, 0)
-#define RZT2H_REG_CONF(block, offset)	(((block) << RZT2H_REG_BLOCK_SHIFT) | \
-					((offset) & RZT2H_REG_OFFSET_MASK))
-
-#define RZT2H_REG_BLOCK(x)		((x) >> RZT2H_REG_BLOCK_SHIFT)
-#define RZT2H_REG_OFFSET(x)		((x) & RZT2H_REG_OFFSET_MASK)
-
-#define SCKCR		RZT2H_REG_CONF(0, 0x00)
-#define SCKCR2		RZT2H_REG_CONF(1, 0x04)
-#define SCKCR3		RZT2H_REG_CONF(0, 0x08)
-
-#define OFFSET_MASK	GENMASK(31, 20)
-#define SHIFT_MASK	GENMASK(19, 12)
-#define WIDTH_MASK	GENMASK(11, 8)
-
-#define CONF_PACK(offset, shift, width)  \
-	(FIELD_PREP_CONST(OFFSET_MASK, (offset)) | \
-	FIELD_PREP_CONST(SHIFT_MASK, (shift)) | \
-	FIELD_PREP_CONST(WIDTH_MASK, (width)))
-
-#define GET_SHIFT(val)         FIELD_GET(SHIFT_MASK, val)
-#define GET_WIDTH(val)         FIELD_GET(WIDTH_MASK, val)
-#define GET_REG_OFFSET(val)    FIELD_GET(OFFSET_MASK, val)
-
 #define FSELXSPI0	CONF_PACK(SCKCR, 0, 3)
 #define FSELXSPI1	CONF_PACK(SCKCR, 8, 3)
 #define DIVSEL_XSPI0	CONF_PACK(SCKCR, 6, 1)
@@ -107,21 +83,6 @@ struct r9a09g077_sysc_reg {
 	void __iomem *base[2];
 };
 
-enum rzt2h_clk_types {
-	CLK_TYPE_RZT2H_DIV = CLK_TYPE_CUSTOM,	/* Clock with divider */
-	CLK_TYPE_RZT2H_MUX,			/* Clock with clock source selector */
-	CLK_TYPE_RZT2H_FSELXSPI,		/* Clock with FSELXSPIn source selector */
-	CLK_TYPE_RZT2H_PLL3,			/* PLL3 Clock */
-	CLK_TYPE_RZT2H_LCDCDIV,			/* LCDC divider clock */
-};
-
-#define DEF_DIV(_name, _id, _parent, _conf, _dtable) \
-	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_DIV, .conf = _conf, \
-		 .parent = _parent, .dtable = _dtable, .flag = 0)
-#define DEF_MUX(_name, _id, _conf, _parent_names, _num_parents, _mux_flags) \
-	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_MUX, .conf = _conf, \
-		 .parent_names = _parent_names, .num_parents = _num_parents, \
-		 .flag = CLK_SET_RATE_PARENT, .mux_flags = _mux_flags)
 #define DEF_DIV_FSELXSPI(_name, _id, _parent, _conf, _dtable) \
 	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_FSELXSPI, .conf = _conf, \
 		 .parent = _parent, .dtable = _dtable, .flag = 0)
@@ -394,66 +355,6 @@ static const struct mssr_mod_clk r9a09g077_mod_clks[] __initconst = {
 	DEF_MOD("sdhi1", 1213, R9A09G077_CLK_PCLKAM),
 };
 
-static struct clk * __init
-r9a09g077_cpg_div_clk_register(struct device *dev,
-			       const struct cpg_core_clk *core,
-			       void __iomem *addr, struct cpg_mssr_pub *pub)
-{
-	const struct clk *parent;
-	const char *parent_name;
-	struct clk_hw *clk_hw;
-
-	parent = pub->clks[core->parent];
-	if (IS_ERR(parent))
-		return ERR_CAST(parent);
-
-	parent_name = __clk_get_name(parent);
-
-	if (core->dtable)
-		clk_hw = devm_clk_hw_register_divider_table(dev, core->name,
-							    parent_name,
-							    CLK_SET_RATE_PARENT,
-							    addr,
-							    GET_SHIFT(core->conf),
-							    GET_WIDTH(core->conf),
-							    core->flag,
-							    core->dtable,
-							    &pub->rmw_lock);
-	else
-		clk_hw = devm_clk_hw_register_divider(dev, core->name,
-						      parent_name,
-						      CLK_SET_RATE_PARENT,
-						      addr,
-						      GET_SHIFT(core->conf),
-						      GET_WIDTH(core->conf),
-						      core->flag, &pub->rmw_lock);
-
-	if (IS_ERR(clk_hw))
-		return ERR_CAST(clk_hw);
-
-	return clk_hw->clk;
-}
-
-static struct clk * __init
-r9a09g077_cpg_mux_clk_register(struct device *dev,
-			       const struct cpg_core_clk *core,
-			       void __iomem *addr, struct cpg_mssr_pub *pub)
-{
-	struct clk_hw *clk_hw;
-
-	clk_hw = devm_clk_hw_register_mux(dev, core->name,
-					  core->parent_names, core->num_parents,
-					  core->flag,
-					  addr,
-					  GET_SHIFT(core->conf),
-					  GET_WIDTH(core->conf),
-					  core->mux_flags, &pub->rmw_lock);
-	if (IS_ERR(clk_hw))
-		return ERR_CAST(clk_hw);
-
-	return clk_hw->clk;
-}
-
 static unsigned int r9a09g077_cpg_fselxspi_get_divider(struct clk_hw *hw, unsigned long rate,
 						       unsigned int num_parents)
 {
@@ -880,9 +781,9 @@ r9a09g077_cpg_clk_register(struct device *dev, const struct cpg_core_clk *core,
 
 	switch (core->type) {
 	case CLK_TYPE_RZT2H_DIV:
-		return r9a09g077_cpg_div_clk_register(dev, core, addr, pub);
+		return rzt2h_div_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_MUX:
-		return r9a09g077_cpg_mux_clk_register(dev, core, addr, pub);
+		return rzt2h_mux_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_FSELXSPI:
 		return r9a09g077_cpg_fselxspi_div_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_PLL3:
diff --git a/drivers/clk/renesas/rzt2h-cgc-clma.c b/drivers/clk/renesas/rzt2h-cgc-clma.c
new file mode 100644
index 000000000000..fffad31f9fed
--- /dev/null
+++ b/drivers/clk/renesas/rzt2h-cgc-clma.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Renesas RZ/T2H Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ * Based on rzg2l-cpg.c
+ *
+ * Copyright (C) 2015 Glider bvba
+ * Copyright (C) 2013 Ideas On Board SPRL
+ * Copyright (C) 2015 Renesas Electronics Corp.
+ */
+
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+
+#include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
+
+struct clk * __init
+rzt2h_div_clk_register(struct device *dev, const struct cpg_core_clk *core,
+		       void __iomem *addr, struct cpg_mssr_pub *pub)
+{
+	const struct clk *parent;
+	const char *parent_name;
+	struct clk_hw *clk_hw;
+
+	parent = pub->clks[core->parent];
+	if (IS_ERR(parent))
+		return ERR_CAST(parent);
+
+	parent_name = __clk_get_name(parent);
+
+	if (core->dtable)
+		clk_hw = devm_clk_hw_register_divider_table(dev, core->name,
+							    parent_name,
+							    CLK_SET_RATE_PARENT,
+							    addr,
+							    GET_SHIFT(core->conf),
+							    GET_WIDTH(core->conf),
+							    core->flag,
+							    core->dtable,
+							    &pub->rmw_lock);
+	else
+		clk_hw = devm_clk_hw_register_divider(dev, core->name,
+						      parent_name,
+						      CLK_SET_RATE_PARENT,
+						      addr,
+						      GET_SHIFT(core->conf),
+						      GET_WIDTH(core->conf),
+						      core->flag, &pub->rmw_lock);
+
+	if (IS_ERR(clk_hw))
+		return ERR_CAST(clk_hw);
+
+	return clk_hw->clk;
+}
+
+struct clk * __init
+rzt2h_mux_clk_register(struct device *dev, const struct cpg_core_clk *core,
+		       void __iomem *addr, struct cpg_mssr_pub *pub)
+{
+	struct clk_hw *clk_hw;
+
+	clk_hw = devm_clk_hw_register_mux(dev, core->name,
+					  core->parent_names, core->num_parents,
+					  core->flag,
+					  addr,
+					  GET_SHIFT(core->conf),
+					  GET_WIDTH(core->conf),
+					  core->mux_flags, &pub->rmw_lock);
+	if (IS_ERR(clk_hw))
+		return ERR_CAST(clk_hw);
+
+	return clk_hw->clk;
+}
diff --git a/drivers/clk/renesas/rzt2h-cgc-clma.h b/drivers/clk/renesas/rzt2h-cgc-clma.h
new file mode 100644
index 000000000000..5c3c9d3f7a48
--- /dev/null
+++ b/drivers/clk/renesas/rzt2h-cgc-clma.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Renesas RZ/T2H Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ */
+
+#ifndef __RENESAS_RZT2H_CGC_CLMA_H__
+#define __RENESAS_RZT2H_CGC_CLMA_H__
+
+#include <linux/bitfield.h>
+#include <linux/types.h>
+
+struct cpg_mssr_pub;
+struct cpg_core_clk;
+
+#define RZT2H_REG_BLOCK_SHIFT	11
+#define RZT2H_REG_OFFSET_MASK	GENMASK(10, 0)
+#define RZT2H_REG_CONF(block, offset)	(((block) << RZT2H_REG_BLOCK_SHIFT) | \
+					((offset) & RZT2H_REG_OFFSET_MASK))
+
+#define RZT2H_REG_BLOCK(x)		((x) >> RZT2H_REG_BLOCK_SHIFT)
+#define RZT2H_REG_OFFSET(x)		((x) & RZT2H_REG_OFFSET_MASK)
+
+#define SCKCR		RZT2H_REG_CONF(0, 0x00)
+#define SCKCR2		RZT2H_REG_CONF(1, 0x04)
+#define SCKCR3		RZT2H_REG_CONF(0, 0x08)
+
+#define OFFSET_MASK	GENMASK(31, 20)
+#define SHIFT_MASK	GENMASK(19, 12)
+#define WIDTH_MASK	GENMASK(11, 8)
+
+#define CONF_PACK(offset, shift, width)  \
+	(FIELD_PREP_CONST(OFFSET_MASK, (offset)) | \
+	FIELD_PREP_CONST(SHIFT_MASK, (shift)) | \
+	FIELD_PREP_CONST(WIDTH_MASK, (width)))
+
+#define GET_SHIFT(val)         FIELD_GET(SHIFT_MASK, val)
+#define GET_WIDTH(val)         FIELD_GET(WIDTH_MASK, val)
+#define GET_REG_OFFSET(val)    FIELD_GET(OFFSET_MASK, val)
+
+enum rzt2h_clk_types {
+	CLK_TYPE_RZT2H_DIV = CLK_TYPE_CUSTOM,	/* Clock with divider */
+	CLK_TYPE_RZT2H_MUX,			/* Clock with clock source selector */
+	CLK_TYPE_RZT2H_FSELXSPI,		/* Clock with FSELXSPIn source selector */
+	CLK_TYPE_RZT2H_PLL3,			/* PLL3 Clock */
+	CLK_TYPE_RZT2H_LCDCDIV,			/* LCDC divider clock */
+};
+
+#define DEF_DIV(_name, _id, _parent, _conf, _dtable) \
+	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_DIV, .conf = _conf, \
+		 .parent = _parent, .dtable = _dtable, .flag = 0)
+#define DEF_MUX(_name, _id, _conf, _parent_names, _num_parents, _mux_flags) \
+	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_MUX, .conf = _conf, \
+		 .parent_names = _parent_names, .num_parents = _num_parents, \
+		 .flag = CLK_SET_RATE_PARENT, .mux_flags = _mux_flags)
+
+struct clk *rzt2h_div_clk_register(struct device *dev,
+				   const struct cpg_core_clk *core,
+				   void __iomem *addr,
+				   struct cpg_mssr_pub *pub);
+
+struct clk *rzt2h_mux_clk_register(struct device *dev,
+				   const struct cpg_core_clk *core,
+				   void __iomem *addr,
+				   struct cpg_mssr_pub *pub);
+
+#endif	/* __RENESAS_RZT2H_CGC_CLMA_H__ */

-- 
2.43.0

