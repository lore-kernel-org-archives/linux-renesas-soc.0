Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122912;
	b=zDbXTYPxG0yksRtw7BFk5JHfD6UKGd2+3BVozyR4SzCHWVy0DvipTNUXThNB1MLwWm3v
	 jpLMmDF+eM0tjO2rN5ItJE3LklnLXfLygrIu4Q2HCi7xjbz7DHIGaGuDtsVxNdJKV2Yk6
	 yynouNZDuhx3HmYeF0n8JwtPf0UNLJ5/MSJiZdfX6ysR2PgTcnygSEmGTdt4xlREjM2W9
	 pGUFNOXseweS4RNkQqhMRadRpWMvSrzS2LM/Xn8bgf8adzMgAzKGXnx4DJX9cpa6LZOkD
	 O0z/SkxBr1j9dynjESEbKN9FnqIizkVKlQItY1VI3Mp8MD8V13K6A9brERl1taQjp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i/KAfBvXrHCGm8lxubD2WGM3IczuzBeeUTACBvMW9ZE=;
	b=vl+TjcGdUI/N0xlMbJwEEhSMvMIeVuVfnv3RbgxxYUXxfr40Tubd1EOJe9ZDKQBwtivA
	 /+9u90L0nKVYUUY+mCdZoPgFrpJuVmpDzuv+iG1WmZg4unHpC/3cVdS/5qORrKc+4EQMf
	 wC+4TG9kiXnYGnSZJyYZ0q0EYrtAAYeWHBn3bxSkVus3mkXn8BmnfXaLOLXpJl5iUmzKF
	 ZH1LM7Y1b3J3i2CMrqWjNDgN0SLLZmVgSqYJHm2acdVTPXs8kkUcM9thW1sAcoZ7HI0Fn
	 J1AndAy7ZIXzpU/QgOemwryi5tWc43+yJqVqmH4tvzCEN5tPfFIt1VLlgorhEIWwmCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=VMDxuTNq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D229606A31F
	for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 14:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D229606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=VMDxuTNq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd84544573so21057335e9.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 24 Dec 2026 06:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122910; x=1798727710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/KAfBvXrHCGm8lxubD2WGM3IczuzBeeUTACBvMW9ZE=;
        b=VMDxuTNqymuLPp7KjeG1g8/oRFgXDsqmvA+tPxdtfpluz+PByY6I5yUB9Z/MpYwVEg
         +Y4+8TsbPMZA+XZnhCu4gj8mf/durP9kFIRBGyEfp/LhaOHRZ2Dhdt/gpvbhVrynsNvu
         z8BZF4MHNIhu53HcjOOUbigFYZ2gAfET58y+v5BJ1Ja/JswJvv8R+9zM4xZuzRQpJwwf
         Q239+KOO6ZEc2p7dRzAJX5T6zJxJO01OwouuBKwiVU7n/idoRPhV6XgIPMHlowRNg8Gk
         dIz5J0smX9Lgwr9wDgQatf2RWAIUjDD9IpdsoCN5sDc2XOD0S3B9TTs0dujvbkLtzz7K
         x/qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122910; x=1798727710;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i/KAfBvXrHCGm8lxubD2WGM3IczuzBeeUTACBvMW9ZE=;
        b=QzBH3fv214urUDpSGV6zPGgnlZUz/7b7kJiIje3ZwnpOC5OZ6+HXEGqbq9ma5uHynz
         vu9cYppSagBWxQKxR3pbEpcOT0lMjjG9lnbD3s9yMvK0PdFZe4G/4denHFDna4VwrJHe
         +nBPb8CSEy9kxeuVZTmVXADz6u1ZiWM/rfuLo/y3tGcNw4S2j7/2xFnTs50ja0j4lfe7
         wcVivqbtNWx9DatyYzsnGBZ8eFno0C802DS7xAsxvW8+S3NVB3HLKaE4UQtAKhq+gTxr
         0W7x6XI0Ky7h1TZC4iYUtjTU+erFRCP+2bpkFDgJbK1TKFDko5/6t8aIE81OAYZUYrlp
         QoLg==
X-Forwarded-Encrypted: i=1; AL+hErG/dBt2OgJLe0sDTD0klNgYZAwyBJOcJSYMnAhnYO40vI9jcXn7XgRx56nk933xk5FyTQsKO9ybUmJY9PAdNTv1zQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKPrFwlSggxON34ckqhRYXnJEX8cmdzCA7q3kuW5NkMwCKCTEi
	6xaRQFfVW2aaHSYjP9a8MlnQ2CasZnLQ3KpS8umjKcbkiJnan4m10DLI8V78C1SakcM=
X-Gm-Gg: AZFdTZfwr/YIat4dGNrnL05TEUxQA8ge1QSxgp4MEMOmhpxR05kgpYllG/LQdItPXLj
	62u/BDPhlPwhhBRX06X40ZMGNxqSqH+7kvhukDyf3D8o3LHT7My5SIKni5QcxkTx4bEinY0HWiP
	FtNmEtcoVJXME21MRpY7Jpz6zH+PxX9iaaKp5zjE3uHp483blmXNtmDmxWF6rCCOwOIx50YJklc
	YkMy4z34nD7hF8aConPPgU0FFKOQL4v4HQXnDsqAzUl2h+hSNikIl7yQMjYmJL3O6vKE1hPHk/Q
	BkHqeYZ0PFTvzV+T1XSO/YhVD5omUMGvOuO5AtCRgy/zbjaMwATj6/7NUFk4AsUiNsOMxoNI8IN
	wFqN7uFuWpRGeKoFNWTjh42zo22ER1Kk1OGzWsETHM+6t4rkJuTlRESulaohFUpIiio7XMtrao2
	bxIxkv9EbyriJt49JI3JtEWQcE83yqGeJTXR2yy+bcQLaNRT29MggIkz0kaB1i/iaE/BuMq1rD5
	/uvP9f0TjpxW70CUrs5y4GJfF17RpMrZu4xhicfHWPIlKiDCsDwaaXVCemVGH/v8wb8gF6cA/YG
	oTLdZ3ra4Fz7vBDbfogf2rItiuAKQe42dLzAuj+gcrFrcnTrBm3T415uScsZxeH9TfLqR9sm6Ja
	o1hzcbqk2jqD6QplbD3kZUO+zTJ4=
X-Received: by 2002:a05:600c:e554:b0:4bd:ccde:eb3f with SMTP id 5b1f17b1804b1-4bdcf8b8a85mr139330435e9.30.1798122910427;
        Thu, 24 Dec 2026 06:35:10 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:09 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 0/6] ASoC: renesas: rz-ssi: Fixes
Date: Thu, 24 Dec 2026 16:34:41 +0200
Message-ID: <20261224143447.519469-1-claudiu.beznea@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

This series adds fixes for the rz-ssi driver.

Patch 1: Fixes the channel swap issues. Several problems are addressed
         (but all to fix the channel swap) each described in the patch
         description.
Patch 2: Fixes the period elapsed reporting with a single period.
Patch 3: Fixes synchronization issue between the trigger function and
         the interrupt handler.
Patch 4: Properly sets the DMA address width.
Patch 5: Fixes the SSI state change timeout and scales it with the
         stream's sampling rate.
Patch 6: Drops the read-modify-write approach for clearing the status
         flags.

Please provide your feedback.

Thank you,
Claudiu

Claudiu Beznea (6):
  ASoC: renesas: rz-ssi: Fix channel swap
  ASoC: renesas: rz-ssi: Fix period elapsed reporting with a single
    period
  ASoC: renesas: rz-ssi: Set substream in startup/shutdown and sync IRQs
  ASoC: renesas: rz-ssi: Set DMA address width per stream in hw_params
  ASoC: renesas: rz-ssi: Scale SSI state change timeout with sample rate
  ASoC: renesas: rz-ssi: Do not use read-modify-write to clear status
    flags

 sound/soc/renesas/rz-ssi.c | 205 +++++++++++++++++++------------------
 1 file changed, 107 insertions(+), 98 deletions(-)

-- 
2.43.0

