Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668323;
	b=nB233lxRVqaxxeCC0o0GULCCrLREEpmmiMiCN8H4gnT+3sV3RLnKHqRl/Clt8Tn6FILZ
	 /bFuhL3MWsV3vuiOg79xRawX/vB+QLwx1CzWca1B5H5ZYOEFw5dqhARgUkkJNsl4vGk9E
	 E0wyBQCkK0g6Wnxcz4VKqdyBWKzpoor9rii/IlX5kcBfcasH1JPEAfU/n2+OquE/sFMtp
	 7FLwzcTN1xsodgpak0+ts8jjM0erQZt3uvOym1+EEVjdaBmpZOmsFTk/75QrXT708z0tR
	 a5Xujd3xIBeeWy0MnrHMjdmQNqMS09SgDIssg1FCMeHad8Yt5W/p4IdplsxUgLabE/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
	b=4MDZZiKpsH8mXLs/13M7jaeYLpVW/eLl3w9kiu8KkviXJo13UrLTDp2F9E3fiTycI6/2
	 jBDEb8IXcXHD78YlXruLug2w6qeFGdTst6zIO4QUUvMVG/IkY9u+6zFX+VAgnzOdgmJY9
	 Y1UM0E97NWq33mpopjVfXngwcA3kHFgefG7u9iaLPQLDEhGUbvm7xU8kuYfAO9Wk1l05p
	 kAYDqSizDccENDYvaWMXlrlhIeihxbPlQpE2gEN4EPXWJ4dR0NmTyXtIAKNt5SKihZazV
	 TqbDdSTLpGGNMw8eyT+apyjnDD1AU4lUbGEL3YSS4qQl7tvfONSIN28V5rx8LmGgyjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfFTTpRX;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED01606A698
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED01606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfFTTpRX
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dee593f18so3855766f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668322; x=1797273122; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
        b=hfFTTpRXlRe4iUCYZEicVoMr04etfVrhfuK1Fa0jo5ykPQY301hVlUlygIX7qeX73H
         tJFlCAGIJEv4ZCOaHdC3GAq6K9uWtpGxNafm6O1OLZD+8zlywqeew0ZWMh0a2Vk3lKAX
         8TMPDBqOaRWWv6XuG6cChOFuEk5TeLIqH96qclPoDlaE22jQWR744Jj0unI43dm8ybyF
         6C3A7uMbZ6JfuBRkAu6SYdYtFB9L9hMmGbt+BOcTyqgaxIYa1gu9oWDl9adSxDsvDOX9
         tcG5cF20OLCpgpi+sNGDkpa5TETZNVneKhMGvc1romytRfnQslTFWT9LQB2J9wPrSMIq
         78kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668322; x=1797273122;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7w4/DBpjwgxcg7x8uEp3/P0BWrgus7axc6SwBqGETo0=;
        b=KUMBuTQNOs3ROJplF23YEwUyPFMO3oEIGQdghTg7t1wOEoYNml70vdi4C0t+ME9O9o
         b0JuoP9OBkgULwBcdPQ7zMhNgtweWDjio1LEYh5BEhju2z3IMDYfUoA6zajt7uR+AjhU
         3EZ2wXAtrS57TUEOCtYuYm/yUkpqczOHiu9BBbvRTBI6ED3yQKZ5sLOGOB8qoZHMn4i+
         hqOi9NJLKOuB2r0ha30u2OfTdG5BeKgNv2F3rJRovVW/YSriFUHrY70vVbHfnQVe6g+B
         /GoSrzbXRY9fIDwwR9Zvp+0czvHyyJ1VKa2+k49Ivw0nGFFF/yXQHf96O3QBEIBZ/Mj9
         FtJQ==
X-Gm-Message-State: AB4q+uEptZfj8wk3rS8hrgKP3ADNo6nyuPsnfihqeieNKXbaa78Dw72h
	4lJVTaGdY5Ni3nCdBTJt0ETfRp8JJuJm6yBU2Ao4rIoPS4u5uLdgQ3kD
X-Gm-Gg: AZFdTZe/taw0Ar/K4MjxaFCoxzUVi8wG+DV6C3WeK+uk/hnCT3O6RH2KS6giG/T7P8E
	ebrvGbLFsooIxlFb5FojZ5mii+KIDf8OeE+S219AGS0bH903sbDYpmmwJ9jGZIxEO7lWmNw36Wm
	vt5DngVXi7nrDZ2QTrGLL77/rXB9SdXZUHtcSS0Ar0iop8PZZQweuEJItlJEV7BYc+g/1fNT3wm
	tLzAGURjk2o7A8bK6w9CEJzn3YUrboW8woblEbWfAPiYI+pIC3z6VMsnh87cRQhnIkxRCZ0xCzb
	OReIq4Vw0S9NSwNPx8kfHUCKzgTWOAQw8fRPSWuIsALlkCGsAdsxJGjguXFEziw9Ztj7TWobV97
	PRwRmJn1yDNkXYtlqrYg04Mi3zv2+APEpzxtSq+Ba0/Gj7zEZUMi1WhKOWz9rOmeyh8M3RFWtEi
	/79CESuexF6HErUv0f4R/VyxsPAcYCz5eGoj9fOBzlYevei6Iv2ukRQJaGaQIgMmt4E498Gtoio
	Y+0HXpeTm7hayu8aOE7aj2VTNHOk/JdFS4k7L/YxX6S24UqmZkqSsMb0gq5kQ9y+FwRLYXIsIyz
	Q/UOUEdRDYgbWw8gLb4EqiqudxmbbV1FqCacoJEgK12B60tjxNFTNBaMs+tKj1Ch16MCBpPjxut
	i4zMlgdc9Fg==
X-Received: by 2002:a05:6000:619:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4d1ec91ba67mr24185983f8f.50.1796668321635;
        Mon, 07 Dec 2026 10:32:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:01 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:59 +0000
Subject: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for
 RZ/T-family MSTP layout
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
Message-Id: <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3690;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=tysud7Lu7WQyogsS/ssCseb6yVpKVbGOH0XkQY0CTB0=;
 b=WaBny7KaAhMUTZfHUzIUJ8IEy7600N2oE2NNy7xLz86TZQWH4mx26t1oT9gVdAE+nZvNuaQiC
 Ubyorj/DEnJD9XcSrXUjBZea85Np5YQ30oDwWCk6rRqr8OjMNqWCYtM
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H register layout is checked in several places to select the
MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the dummy-read
delay). RZ/T2N uses the same MSTPCR access scheme, so these checks need
to cover more than one layout.

Add cpg_is_rzt_layout() and use it instead of open-coding
"reg_layout == CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for
RZ/T2N support, with no functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/renesas-cpg-mssr.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 42236917a830..e8b6da7f35b8 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -268,6 +268,11 @@ static void cpg_rzt2h_mstp_delay(u32 idx, bool bit_valid)
 	}
 }
 
+static inline bool cpg_is_rzt_layout(enum clk_reg_layout layout)
+{
+	return layout == CLK_REG_LAYOUT_RZ_T2H;
+}
+
 static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 {
 	struct mstp_clock *clock = to_mstp_clock(hw);
@@ -296,7 +301,7 @@ static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 		readb(priv->pub.base0 + priv->control_regs[reg]);
 		barrier_data(priv->pub.base0 + priv->control_regs[reg]);
 
-	} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	} else if (cpg_is_rzt_layout(priv->reg_layout)) {
 		value = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 
 		if (enable)
@@ -319,7 +324,7 @@ static int cpg_mstp_clock_endisable(struct clk_hw *hw, bool enable)
 	if (!enable || priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 		return 0;
 
-	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(priv->reg_layout)) {
 		/*
 		 * For the RZ/T2H case, it is necessary to perform a read-back after
 		 * accessing the MSTPCRm register and to dummy-read any register of
@@ -359,7 +364,7 @@ static int cpg_mstp_clock_is_enabled(struct clk_hw *hw)
 
 	if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 		value = readb(priv->pub.base0 + priv->control_regs[reg]);
-	else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+	else if (cpg_is_rzt_layout(priv->reg_layout))
 		value = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 	else
 		value = readl(priv->pub.base0 + priv->status_regs[reg]);
@@ -1144,7 +1149,7 @@ static int cpg_mssr_resume_noirq(struct device *dev)
 
 		if (priv->reg_layout == CLK_REG_LAYOUT_RZ_A)
 			oldval = readb(priv->pub.base0 + priv->control_regs[reg]);
-		else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H)
+		else if (cpg_is_rzt_layout(priv->reg_layout))
 			oldval = cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
 		else
 			oldval = readl(priv->pub.base0 + priv->control_regs[reg]);
@@ -1159,7 +1164,7 @@ static int cpg_mssr_resume_noirq(struct device *dev)
 			readb(priv->pub.base0 + priv->control_regs[reg]);
 			barrier_data(priv->pub.base0 + priv->control_regs[reg]);
 			continue;
-		} else if (priv->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+		} else if (cpg_is_rzt_layout(priv->reg_layout)) {
 			cpg_rzt2h_mstp_write(priv, priv->control_regs[reg], newval);
 			/* See cpg_mstp_clock_endisable() on why this is necessary. */
 			cpg_rzt2h_mstp_read(priv, priv->control_regs[reg]);
@@ -1296,7 +1301,7 @@ static int __init cpg_mssr_common_init(struct device *dev,
 		error = -ENOMEM;
 		goto out_err;
 	}
-	if (info->reg_layout == CLK_REG_LAYOUT_RZ_T2H) {
+	if (cpg_is_rzt_layout(info->reg_layout)) {
 		priv->pub.base1 = of_iomap(np, 1);
 		if (!priv->pub.base1) {
 			error = -ENOMEM;

-- 
2.43.0

