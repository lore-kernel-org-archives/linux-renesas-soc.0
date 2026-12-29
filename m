Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563735;
	b=HjkjFmg5et1P+v0oJK2OTPv0yNOPx+LhUX15Tqk5cO7rG3tYGaoaPqmhvec5DQvSdKyz
	 3cjK0iSjtlB8BtAHl01K4YNyhVAJEUlr+1NNmSNJFFEVe37hKwnIQki3+T233ZZYtoQpZ
	 abBirbUDO4Mt0B/2tw8Hs7iaGQocW+HHGYZpaqN8KTG0RMHPihsE9qXMMkMZnFA5DmUWr
	 Hx/irNrUjHWUF3goHO1OiCh0ddeqkO/9/wOfmzf4XoYlOT1R6p/sM2OBg0Dbv57TCetJg
	 JshzffWoy/0kJR7l58iTE9fFXapY85VejDBhse/dqnClhifccSTjMIEmfipsoZBtvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5JxY/rr7ln72oF1OXH2LmSommgtCN4BAw7nMihO++0=;
	b=vySe2tupEaSp1rcWBg8dv5gSUTsCbJqTaCAGFUbNklLWLIDP8C/6Kr+BMQGn8zOQmlZ3
	 jBNbJAbU5RCmcPmTwLdVSCHbGw3oPs7g7fPvCP0U4onLjbUbnP5QzBzYpxV0xOoGIBspU
	 sCHAf+x6F0K27FWOgDGM3QouMJ531nb+LIpyVExJ3/IgQKffUSz7IR+6hWRSM3GlWOopi
	 VD2WBfNwdCp8IcDwq8vJx2OIsqaR4woqZG2q/++8dKS74tfhn1ca8DQZglgLZZ5Ih137E
	 Ik2NN4en0Bisw1CHuTDpP8dtJjDiteVUBOxXKd7AoEOvSOXnSjnLH4V9rtyGbrF9XkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dcYakti/";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD27606A31F
	for <linux-renesas-soc@vger.kernel.org>; Tue, 29 Dec 2026 17:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcYakti/
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6192204c88.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 29 Dec 2026 09:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563734; x=1799168534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5JxY/rr7ln72oF1OXH2LmSommgtCN4BAw7nMihO++0=;
        b=dcYakti/ih6FwooJCdA+hAqzU5VFiDDSKrQQW/G/9DjuLSqORtGi0kWwZYrDEFKLr/
         GPWUOVYM96AxWbRcWCEcipHVgiEtbVn+JkscGRISTBX1WsG+3FVfmX7+EfsKDQ2AV67y
         ePKvTRNH1ULsVVXSVlUJJA0GPioyKWhz49hIjtAnJJ1m+08zb8+EEwGbYZlwZCxn22Xp
         EQZ2BWP2ra7BuRyxkHcm7qubSNR6tRBi78CDSgfgZuV4lmuY+2dqjMSatmmO5UP/NYNU
         Ri6Wew7Mr4798bm2I+N1Ii9xYDxyY2HHGst+zckp2VUjbnxQnlas+47hlKqBH66v87Qb
         Hhhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563734; x=1799168534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5JxY/rr7ln72oF1OXH2LmSommgtCN4BAw7nMihO++0=;
        b=0iWMGC2j1OKpsd4S36YJO2SwaEwWAqXpCwcAeE+L2IQZcjykDE/WheFcKjUEIcaNgh
         /TUPL5He6nImhuEC9ZoR48PUjM1G2I6ed4Mh9S8ec+MJZp+j4k1F2EoXdCLp8RF2NeNK
         m1jabaL1zDglXktTHAtlD3QUer2CnpB1ydAUsxBI6W4vHc/t49eeyfltY7E/nbVY4C/u
         3rHcuEK5cnXg8aS6vqrEkZgl/UjKl0608t9IlpIqx8HHU4kfFhCUHdsv12gLM+m0GcId
         /U17Kk0tobqFrp1Ny/Byn/aXifkYTeEfxIM5X4D+7342N5L8q7QSYUu8cxRB/BHpJMaX
         Q2qw==
X-Forwarded-Encrypted: i=1; AL+hErF+hGkAYhYEQ/UT4Z75LaegGmYxHPllKTYjltylmi7r9lE1G2vyGkWm5q3LElvGvRE6PVVsps9pupmaacyAIpuFVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIwiwC6tbx8Qg/qZl1X3c6QbI4RqplbrSdn0n320NrGfJgBXl6
	zCn40LwaDySS3GCZ5n+LEsdWTGSc1AV6ahvyoVlA/FvyYjA06d0kv0q9
X-Gm-Gg: AZFdTZdhJr1yW+Jb0dlqZP9MR0cL9n2b76Svycck0E/uN08/sODyDPUAHTx9G6mYQ/a
	3didZncPIejZns+0dTMOKe0hxuvTwqsesAzKATWGCg+ea8qmfdb/8YHcISIb+WeLNuXtqocKzR2
	a3I0u9+CYCNmLC3nDBozQRZLxQ3/Q65cVUm2DwR/Zh2er/PqwrQat4PS32J/8psRn19iO9f+iC0
	7nTnNKmqa8UA/FcIADdKoMZTDx7/gAa8LubOcJ9/GPeCM7DmvLtwFhvCk6vWDmUpOxPlYSK3Ewp
	7pW+JrTT899TBgaseWsS8T3AjtmOlbzsC/lxTDVzcsCYZyApiouT72Yd31XQS8g+P2a6saKPzlb
	Vy6nPNPBHDG5gc94JjqxpSaUYFV/U2YLOXFERqE9OX2qWjYQC9AAciRR45mXLxtirJi+N3sKcWt
	9o1ypTSraz4aKfGciRblYr1c7v4+r7Kqc5FlbsBz+ZLC88z8Ixj3y0dOkza3DCDeHUX334a53kE
	GRfLObSQ1XRFUwcukcivZ803rj8DUH53AaDqN4qwTfTQhIjB46I8LdcFtvbAbOc45VpykwZPkhP
	DUN+T7lgA7n5tY9lE3H+l3cMbEmSUpVH6OD7KCRsyM95HbtHnvGF0J2cHAdq20PQswcBK/ZwphE
	rGHVG01PMLMqobrtsoJFCFcWfXkrHxZ2GgEgYGG3tY5rTEKHzYr6s3N7UK7bepxAKBPM7nM68pa
	5jiw==
X-Received: by 2002:a05:701a:cc47:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c9b9c975f9mr23580805c88.3.1798563734080;
        Tue, 29 Dec 2026 09:02:14 -0800 (PST)
Received: from codespaces-3819c9.2t4prynt4dlezbzls5ze3dxsqg.rx.internal.cloudapp.net ([4.240.18.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92876707c88.6.2026.12.29.09.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:02:13 -0800 (PST)
From: V Sowbaranic Raj <industriessnic@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-pwm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH] pwm: rcar: Use pm_runtime_resume_and_get() in rcar_pwm_request()
Date: Tue, 29 Dec 2026 17:02:07 +0000
Message-ID: <20261229170208.17588-1-industriessnic@gmail.com>
X-Mailer: git-send-email 2.56.0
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

rcar_pwm_request() returns the result of pm_runtime_get_sync() directly.
This has two issues because the PWM core treats any non-zero return from
ops->request() as an error without calling ops->free():

1. If pm_runtime_get_sync() fails, it still increments the device's
   runtime PM usage counter, leaking a reference.
2. If the device is already active, pm_runtime_get_sync() returns 1,
   which causes pwm_request() to fail and also leaks the PM reference.

Use pm_runtime_resume_and_get() instead, which returns 0 on success
(including when already active) and drops the usage counter on failure.

Fixes: f2e6142cdc10 ("pwm: rcar: Use PM Runtime to control module clock")
Signed-off-by: V Sowbaranic Raj <industriessnic@gmail.com>
---
 drivers/pwm/pwm-rcar.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-rcar.c b/drivers/pwm/pwm-rcar.c
index 1733cd700..9ce6f5afc 100644
--- a/drivers/pwm/pwm-rcar.c
+++ b/drivers/pwm/pwm-rcar.c
@@ -133,7 +133,7 @@ static int rcar_pwm_set_counter(struct rcar_pwm_chip *rp, int div, u64 duty_ns,
 
 static int rcar_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 {
-	return pm_runtime_get_sync(pwmchip_parent(chip));
+	return pm_runtime_resume_and_get(pwmchip_parent(chip));
 }
 
 static void rcar_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
-- 
2.56.0

