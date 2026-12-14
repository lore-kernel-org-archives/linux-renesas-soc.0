Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258619;
	b=F/EpWYtn64Z4tLlKX2EnxEmW/44nYzRpRBH/ccaN9U77ok9bqTFtQ6PkHfDIRc0bLWCU
	 uywedAvb71hoVypv/Nw8tsfZBwtcDB18Hapqw4yJJoSZJyqwPnkUfkchh0IhDzQqIF3UX
	 1OsyBuv6oMgX8g1zfTDNlOsEU9efZACQIIaQpRBGUEcMtl7sxmxz/epYbrmNo9fht95s8
	 F58twxKdULfuXrUvSMk2UBOg3D/RuL15qg74w1smYHzVnF62xj/gtkeRCIBo9fvgZs7fc
	 ressB7e3+KqS446WzymQEpeSrEitz7WtjcoZvzJ7swUlywIv0bFFfYInDSN3qPqxQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqtmNcX7neHoaOjkqPKc66NMygjhnOugzFWLqS454Wg=;
	b=metGIk8Y2WI/BOOliKfBUQHGGFuoq4arFE0Ii2JiksR5Kn9LNCR9uigwhi46YpfrJcO2
	 H1RThVhYJRf0gXouOnZpMVY4kVxK2OAHt36X26zDUpPKhAa5ZXSMfxOWREqyWvxKZIdD7
	 6knqMLIwgXqvzP9KgCRd/DnOvCp9h/9HpNvRHZijkWgJJ8gKoHoIon9/Au8I0lc4y2FNQ
	 13/bFNHsH5vGQ+1lFomFjOhqRiqOl07/S/ZnwY7387oNv80gWdnFagmOiT9XwKqH4Cq/D
	 WbK+vhD7tJNQIobpkFIFvzFXR09R5xYNq/OzT8+tKYDepPJxzUSiz8jl6XVw+JZ7gIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4Vg7oWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6986606A327
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 14:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4Vg7oWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F021F01564;
	Mon, 14 Dec 2026 14:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258618;
	bh=MqtmNcX7neHoaOjkqPKc66NMygjhnOugzFWLqS454Wg=;
	h=From:To:Cc:Subject:Date;
	b=I4Vg7oWTk6GL3EF73eEVkfABo70RcA3RMzDicVnN50UM0UwFK+cSyTCDTvs1fSnP+
	 782praNLVizGActewi8LJAG33vdYuOywZpXS37PGjOuvsFACWU96nI256AqSINYXUn
	 q2PTJUWu+NxfuvQcrIs270MC3zqj/wHUA5D7dg6NAdH7O3VdcG9T5UgLEHgQIZBjlv
	 v9wmfckUOUUwCG24vEcQUFNWfctSjAw6xQ8vXzEWaLavYLP0OEFlg1MgdU9TFzmbKc
	 u49uZnpTeUN+KoXCJ0HUmQaRWeMcCseAE0oScYoc4axRdJQJ1yXSJ1ol4zIo+77qx2
	 qbm6TbPtDWslQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] i3c: Make bus rate constants unsigned long
Date: Mon, 14 Dec 2026 15:30:13 +0100
Message-ID: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
have type "unsigned long".  Hence add "UL"-suffixes to all definitions
denoting I3C bus rate constants, to make them "unsigned long", too.

Replace the related unneeded use of min_t(unsigned long, ...) by min().

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 drivers/i3c/master/renesas-i3c.c | 4 ++--
 include/linux/i3c/master.h       | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index c473cc99d270a842..793d295859a24228 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -603,8 +603,8 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
 	 */
 	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
 				       bus->scl_rate.i2c ?:
-				       min_t(unsigned long, bus->scl_rate.i3c,
-					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
+				       min(bus->scl_rate.i3c,
+					   I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
 	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
 
 	i2c_parse_fw_timings(&m->dev, &t, true);
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index d58070a72a49600f..19533472a51ecf43 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -263,10 +263,10 @@ struct i3c_device {
 #define I3C_BUS_MAX_DEVS		11
 
 /* Taken from the I3C Spec V1.1.1, chapter 6.2. "Timing specification" */
-#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000
-#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000
-#define I3C_BUS_I3C_SCL_MAX_RATE	12900000
-#define I3C_BUS_I3C_SCL_TYP_RATE	12500000
+#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000UL
+#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000UL
+#define I3C_BUS_I3C_SCL_MAX_RATE	12900000UL
+#define I3C_BUS_I3C_SCL_TYP_RATE	12500000UL
 #define I3C_BUS_TAVAL_MIN_NS		1000
 #define I3C_BUS_TBUF_MIXED_FM_MIN_NS	1300
 #define I3C_BUS_THIGH_MIXED_MAX_NS	41
-- 
2.43.0

