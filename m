Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980866;
	b=HkHpA8mc+u+hf6XmUmyWPU2wxw1w5trm2vpc+wgleG3gV9jpltoyzncHhAm4+lq37cSg
	 YpaWhkF/b9q77Aup3YBbWOtusa32WsAdy33whi2PE4NRazaO7zra8YH4+FZmoSQNhqgVn
	 wEdDxDxD8rQ2ISNRyvlHnSheH+dSMLM04GCvsLRO/46RbwmsZiAhueqz/9IDcgxjVbGlr
	 ofD2MmoXctUHt0emMT8+f3YJO/TI3cSoTx4HhzQVKxCXEC07pPdmAAoGWNS4QowXyax8Q
	 XRy8cChcEx2E2zyK1HnxrJzPMU6OVl67BoV/gDWyhKeSeDuxlwV02q4pTRkbnHWGrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zlP8NyPOSycYtqYIZj9Ww1I5tCDCEsiuoa9IPmH1yFg=;
	b=gZ21juaTdu6Ql1yqSkoD+hNZQGNam+ujY9Tx1hOBfrt7CsZST6yBl85SJXGnIPZXY0RL
	 7+YRCdAW4mO+rrOWE6EkGgFbkogDmALhReG+ebzwptPCdbRVHb9KL25G+LPJkIXFHoXqj
	 hDyc0XpfLl462M/Bvf+zgomrfdugE3BloEWua5JlXrOYCYiY7idN3Y+wNN7ceXoPNeMry
	 0q9X0DXaSJHTlVQkg4Kud1vCJvVg/JPWF0kQtNvfnlfP1QmkAhqgNYwEiH2M9n6qDMECh
	 ISQ46cGGhoMJK2jOaq1vjDq4iPLTcUXI4CzapZGFARdBYipfAxZgrBcfkiS95jO1nOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROLkM74I;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A1C606A31C
	for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 19:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A1C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROLkM74I
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3adef977ad9so72636271fa.1
        for <linux-renesas-soc@vger.kernel.org>; Sun, 29 Nov 2026 11:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980865; x=1796585665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zlP8NyPOSycYtqYIZj9Ww1I5tCDCEsiuoa9IPmH1yFg=;
        b=ROLkM74ILfNiPof9ZZH8eF/N29TgcseX8tikN2zD7oRK+3HY+SoMtzciV8VGZj1X4T
         f7qH+2ReuK3azhRCXHVShAV0GnPK+oYh9O2CtJiv44uWPoekJFipgRVO12HAQ4eU7hxx
         fDDXeI9f5+9drQ+6oihhnU6HyMfjUS0YhmBZVLgqa3rIlH0UxgoabUsuWwSbS3D7SOMQ
         sIyjZide6NnzSW4qucszE+iwAJRzCcyEqafZnGkCh87nxfx8i1y9nMfBI6LqUdzZvSG2
         /IkisVpKlifyOumfBkxDZKvfhIcqpH2h8IeHqur+lwFcaQFgp4P4Mbpc5nRa7o625Cxd
         5jbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980865; x=1796585665;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zlP8NyPOSycYtqYIZj9Ww1I5tCDCEsiuoa9IPmH1yFg=;
        b=aLeSGOz+aKXOsAJ5V/FzbvOVUfaH4XAVjry16S5jUkjV/jm9cNQYucdC4sib3vO6pE
         V5pHL08iVD1D1Sal4mbTSw+SobUfDrk6/Xc11SERIhbFB38/i5zrSGb4nfTL/yLWpej8
         ISEkcbOUHihiy6dR4pAu6BVtpmUciMbKTLvnPWb95u5LJKNay35ZKl5milEZAZ28kGQq
         cPlgOz0YSMHZeCuPjaeJ2cwRBCdNLrZiE3fJWzzucOGYlch3SLUVDEim5o/iy8B8WFdk
         OyISDudWOLCQp/DYxigmwaDGg8GKzrZzzavyQ2OW28MXdq94Wq5BY9GLL8qWAAzPyIV0
         F/Bw==
X-Forwarded-Encrypted: i=1; AL+hErEZR6dxOLxc7iBjyG13978Rt5sMrJRCvuX8JH2yGdlPAnMSXTIkh5VzXaDlHxdN5cZ2nqIo3c3KPNDYlOZJ9jLNsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/46UJL4RQoA0afYCzVNBavlDRCYFbfbyPY07YsSklYjoMvQ/wV
	iOL62bxtYuaVxyH+LfIijZgfhuzSeVgHPRW44FJvAT2+r525YiOZSydT5qVXcgdV
X-Gm-Gg: AZFdTZcqYhvrj7MkGZDmlfocMwwjljftcUamnh+m/eoX8M3nst1aj7/f7wvsqE6w27l
	CEuG0000rKOp2UkXhoWHAmlHhFgZYk18+9V7lpPxUHnIl0vMFCxIM91AfEQzQib82ppcXEUGqzK
	3I6VoyYbRFex/Y5zRzOypbWWkhtEeO+9mrjTCe8KwrJ7y51nMUmbuSfYTLi2IQUxkIPeOcJdEkH
	mYO3Zy7F6tnuBu3ZYl+sEySm4P08fGbeMYVpAMv/4DC/hfYSSdZXEKOWvj4EBqYxddkRExc/U4D
	YoteXdGhW2gz+OwvZfao4F25hpOsnS+ZTyxpUjLPVIgebRlzq4iLTecbNcgCk/jzt3rBo8vOHu4
	Fa0Cj7kdQEjkBQb/wM1A53RNrOZJNCoL1BzgpJkXwlF5vchLXD/GLNRvg6cSEt6KYtiNqugZoFC
	8WkmfeP2sHDzGVsYKhPRnsfUe4oQd0cJNw3+4fknNNtJ3Owwzhqk1JNw6wfcm23jBgkWIYgua3+
	kskQnlmvGurXUsHyQu4GFMOFXhNQs1Xk0bVo9hBp1QduzffGlDqttz6XzBy6RBxm+a8dKP+KJ9K
	uDBl0aPYKa/PzwcZLAgKVf+6K/RbDw==
X-Received: by 2002:a05:6512:6682:10b0:5c1:c3b6:49ca with SMTP id 2adb3069b0e04-5c1c3b64b13mr5758838e87.42.1795980864525;
        Sun, 29 Nov 2026 11:34:24 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:34:23 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
 William Breathitt Gray <wbg@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: [PATCH] counter: rz-mtu3-cnt: Abort probe if clock enable fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033975.2.6271980880185966626.pattern-ext-107.15@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When the RZ/G2L MTU3 module clock has no active enable reference,
clk_prepare_enable() can reach the CPG gate callback and return
-ETIMEDOUT if the gate fails to report enabled.

rz_mtu3_cnt_probe() ignores the error, marks the device runtime-active,
and registers the Counter. Later Counter operations can access registers
while the clock may still be off. Probe error handling or runtime suspend
can also release a clock reference the probe never acquired.

Return the error through dev_err_probe() before setting up runtime PM or
registering the Counter. clk_prepare_enable() rolls back the prepare
reference on enable failure, so only errors after a successful enable
need the existing clock cleanup.

Verification included source review,
an arm64 RZ/G2L driver object build, git diff --check, and checkpatch.
Runtime and hardware reproduction were not performed.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/counter/rz-mtu3-cnt.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 7bfb6979193ce..c8050ccb7ae98 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -861,7 +861,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 
 	mutex_init(&priv->lock);
 	platform_set_drvdata(pdev, priv->clk);
-	clk_prepare_enable(priv->clk);
+	ret = clk_prepare_enable(priv->clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "Clock enable failed\n");
+
 	pm_runtime_set_active(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 	ret = devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, dev);
-- 
2.34.1
