Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060244;
	b=nZ99mRRxSoNy9/nhfHNNLw5YfGK77/b8ieBTY+2b37XutgtfDXTAHdbkBb9eXE4Xf+4w
	 lB7CR6vAHGz2e2Ca0/1FwtEF0ONUF8442sxhvrUE+5L5K16HLIPhMY42R9q6KMcQqw6nu
	 mTbtp5Za/ok+vyccnJa3z0MnPcc5f4K5Sg4EL1KO122QXvmjDiC0igeUGROd6KwWaS1C5
	 ziOEURVto1C7mU6SDPFw6j0EYfJeGB8ALns0czzFNuMMi4hRTernoRt3thW0rkjb7F/tz
	 ewgLFSLd56PocT0Lxm9E00CExqpoN9i0y0S6h76MLNuJHGdyMHNE53BbGUZA1thf0iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
	b=3GGX9o0PRwIp0BIWcdg32TX4LImDjD77rdCuc1WSdoALXuUyztsDH702H/Nc0BaVhdgD
	 hGLJqvyzkRo4FnbaXJkMVxEpFuRT0sDi5/ujHicYJfS853WVgTG26dfH+ibihwU9A3jY2
	 iTujXbyTrcIS9q8Yp44tzyoFdQazRh1N+vi0SYR/Jsx22ST/7yCZVNa7dGl4AnucaME8C
	 BpZD0q6TX2U7JiqIreusVcydH7uC1BwNyHK0lQKcz9ySePJGCL2AjSI4frq7M6ok6rsOM
	 I9sr2+c0E9mzsnPuTRZ/eSqYl4KiIBQudFJrjfelVfPUxuCGwjdACEaGb3qF65Rkp5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=N9+t+xJq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD4F606A333
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 21:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=N9+t+xJq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so16657225e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060242; x=1798665042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
        b=N9+t+xJqXtVB2Jb1lQ/WOtnfBmBLXIjnX792yyM9ASA5RbNA0FiIjjwV2ALQiLWszh
         hORNYgbxeYVM+H+iMuJX+33oUZ/AJkMibp+obkdWrVK2UKsC3QfHVHR496jXqc4AqOiC
         loudM4EAPo0Zmzre+HLfy28DgHGV8RQnkIusHMcLPLH6cHVn9G7sHhEn9eiiphL/qU4O
         dePL+VCuBlrJvydSijZe1XCEeb9kDtKkLX8NXLSLI28lgaAg7rhhcclBBKO8a2hWG3Hy
         xsqOhqy1bC7r0FNuqMMzO68V0MMzx+So3W5TnAtYB+DDIyrYKoCRWKdSraTWgf3Trmw/
         RRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060242; x=1798665042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
        b=A6/VuClYsTNP4F2fYyV/c36MsCpGPEmrrSujrTc9gBN55/kmlQDgqVlwlYG6nvbvT1
         DZrFmbFXPeWx4LQEkwRnT4t8Lw0rVwkpr1EDbFzZVnU2aUuCzRNI6sILpLvU+V2MnOqI
         d0h9VR4c8FFJmuBzf+S5D9pvLGe309FQKqxSRYXC6Thn+fHUU3+rq5w5vvOLVg37w0hC
         K0XHOFCBqGhZLOODi7al0vxS+SihoHgB7DeLOrjNfd3TjW2Z/glidkOEK7aI5YQi0umy
         FoGzwGhHIgZ4GNaXUl2gBTfx4p7PUs63hYTRhnD0To+gR7Qfr7e/zgsU5fzXlSxeMCVC
         VqDg==
X-Forwarded-Encrypted: i=1; AL+hErG+5RHKokBKl5MV+wcufHGz9xMLo2Regf6SpLbo+Nt7QxzFRsE+zomYNRrCkcZMw+t4IcCYoKtN2eBrpZKuWWbFCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWTHDPOKwoPz2rUfxt4Up0y7RAjt9L6iyEH4qYNRx0kxhalAxH
	ZqxT3ysAEuHImqJYp9kvZqmY9c9UzRO9qNhihJH2E2YKuI4OxDbtevTokstjzx+u6QY=
X-Gm-Gg: AZFdTZcgtVj37E9eWIj5AQWr88D7wvewGkqzJw+NegsYnHmx/wTEl9IcCWUSZxfJuqY
	odqB6x/ogRgDaVLqJkUzyc/HTk9xLFAFxSGdBVZJIw62XPjU4d7mFYikzzyrDvPbiZPLrMTUdJK
	/1DuBTq1MpvUk9Nnbt+76KQ3YuY8I2aSBtN9ZA/DpNcXfgxpB0So3btTMgxpHhWEMYybAQw+Rqi
	ZOP9iva56pZ31pcWsHbJBuWPd7vx+IwteF5x3zYaVi97gTz0Qf4LoRoiq4fEB32ceSW7k+SK71G
	2/CYAm+pmy3Df27VgjKPKeY26qXyhJpwIPwTj0x55cG4xTGS8sj53rjcYQseyoKXdttttnF51xu
	jP/NSazwxjkZyb0U80bN3AZ7ypsVtBU9MTiYWHb2sxH1Jm9B8VQaZPYhxzeIax2WAeJ6gesPuQ1
	TkcO4Cm33u3bjLUtYuu/l0NS1xxazFX+DuJQRgjGfFGtNfqMKNY5Adnq3jGVsmANBW6gW71lBVp
	Qls2dUkXBQ75/EA26Tsm3onpws75RP3ySacQjpKaCVYe39pm1FS0RB4LCCkBNAZlnar4Thu+dOh
	txf1142S9WBLHiPjVuNjQo7BEmp6veQsm78SqQfnXeiUPXqDPhhynFf0XNSSO+TBKzt/djQFIjx
	pyg9mAVI5BJD03moFZ0Q=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr119024655e9.1.1798060241987;
        Wed, 23 Dec 2026 13:10:41 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:41 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 3/4] can: rcar_canfd: Keep resuming the remaining channels on failure
Date: Wed, 23 Dec 2026 23:10:27 +0200
Message-ID: <20261223211028.286504-4-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223211028.286504-1-claudiu.beznea@kernel.org>
References: <20261223211028.286504-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

rcar_canfd_resume() returns as soon as rcar_canfd_open() fails for one
channel. The channels that follow it are then neither reopened nor
re-attached, even though their hardware could have been brought back
up, and they stay detached in CAN_STATE_SLEEPING until the interface is
brought down and up again.

Continue with the remaining channels when one of them fails to reopen,
so that each channel is resumed independently. The failing channel is
left detached, as before, and the error is still reported to the PM
core.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index d1e5222486d4..0b7e6ec00937 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -2457,7 +2457,7 @@ static int rcar_canfd_suspend(struct device *dev)
 static int rcar_canfd_resume(struct device *dev)
 {
 	struct rcar_canfd_global *gpriv = dev_get_drvdata(dev);
-	int err;
+	int err, errors = 0;
 	u32 ch;
 
 	err = rcar_canfd_global_init(gpriv);
@@ -2477,13 +2477,14 @@ static int rcar_canfd_resume(struct device *dev)
 		if (err) {
 			netdev_err(ndev, "rcar_canfd_open() failed %pe\n",
 				   ERR_PTR(err));
-			return err;
+			errors = err;
+			continue;
 		}
 
 		netif_device_attach(ndev);
 	}
 
-	return 0;
+	return errors;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(rcar_canfd_pm_ops, rcar_canfd_suspend,
-- 
2.43.0

