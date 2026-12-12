Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036279;
	b=YMYmQa3EDKV4M51eo7WFalDax0SQXYd0U2h5WIXiduCd+RlaT1Wf7VD77R8WW9RQsXR8
	 D6VvPjLjDlciN4p9nQL33eGQS7UXNP7gXm4TyeIoDKiTVHOvMr9YeqZTzNiU52zOL7s23
	 Ioq0fGd/grubf93bnyp+NlKxv1DR6GlupFqX2vDHPdMoG8+iEOyR4gUKZSQbjIsWrhF0B
	 N3vMQ1Ud9jym2rOh4Cv5fDPMeCOPo+5BeVlpZ6PTXm2JRCqkynZvMq7zMvKqabHKfF0rG
	 qZeLTcfEUG0hH6DclDLLkBeoqZ7PaPZfqwvSQBJs7slFcBsOlUiLB+OyUryR+FK9gNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
	b=t5zJnpVefmFiTBm91ymdTxW3QHW6YHJs++fXFEVR5/TTbFHAxWq1gm8mgVGEpNpUnVDV
	 U46fOlhEAvt7tCPHn8AiQG0Y8IP93/u7zWlNgHSrj5Ddk3R/K++L5X5uG+yei0avtCHaL
	 7Zx/EyKzSjHijeGvgGanSECFLVYQUl+IEKnkdy06kIiXxP6nY8uzLDfiW5KAcxO6abhdi
	 uCIl7kyM+SosJciD0HoQvYJSIWiY8hEn2UrdpiYAT8LTdvnvzbYXMri23sduOPsJ1ICF2
	 GbzXvJ+WKuTjIU/qBt4FTVXMuPDUyu7BArY+z0V+B+dLJCIOYfnt/LxYUS7UJJGYHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SX1IZ1Wu;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C2F606A330
	for <linux-renesas-soc@vger.kernel.org>; Sat, 12 Dec 2026 00:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C2F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SX1IZ1Wu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so852068f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 16:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036277; x=1797641077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
        b=SX1IZ1WuGeKdJpI+7spgyw0oCmPBXlUDgtqhWgM522RlvvqIPpHrryVUN/TZYoPoh4
         7hVRMb/k2FKV6XL0zPtGdGhNVOsgGnHKqHG2CElpPl7XMfKdmCF2Et407PiDSy3BGRcz
         GDCwmVjCu3s9V86YA099SPmcn7ohFraO0ZVKjIneP8ZEt8tYR+9mChN9hkcdCtKHsPs7
         1ozhIZxsh4NwNawXYsGWjY4bzeEeG6z6tAqzcTc43nfFqDoVr3xQuzjnTcPhM+NtcZFY
         jkce7178Ciqm64nRb0YoKGzaGL8y9c+fK/ehN+ya9r9H182FZXwQfhrixh4v/kScBNIE
         +w7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036277; x=1797641077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NmL3AwnmhKbMr87ropxPatdz4Q0Q6izpgx3Ws0UsbGk=;
        b=RdbyiXWoDVSECFiQ2Xpp+J0lhILrmj7jHTEbEIUN+LOMTP3BKYi6rvatbQXE/GxVNB
         o/hSZvoVOrhSUXlLF7xRJ8aRfPQjBadsSCptJ+osBdQNO1lowgtdzBIKIKSm9P40eHvX
         XoT2zbLbaRN70rm0GPFA9R+fzBxdl7+adVdxl2vsN3N/2k389WAXgo0JEwJFN9Os0xRE
         4ZQwauZkO+7vpRE7AKr4EB9pT++YiGuAZXLkKIiddSXJJ60+yYjo3DK41Qu0pxVnqFg3
         zZnSkYiAnXxyfdDH9ZNfFSfJzeVOs+uTdhqCJVqq0bUqGIF81dlc+pkaJXPFIBnJ/yBa
         yxKA==
X-Forwarded-Encrypted: i=1; AL+hErEmkxMNLXP3Uj9vaSlftzbXocsA7S+mkYOjQjQQzRKrBzCn6tDHz1CcQKbfUgy8lY/E9x3XuxzW00D8ximOmkbzkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxm8NO8+Z2a1Hd7o2l62bbQ2wEoiYvFpkMD2o7eYz2sdRfEjNm
	5wxUjwr5BrpXafQB/pS2/0YYCiEScYwbSMisWAd/27+85DAji8HRvGM=
X-Gm-Gg: AZFdTZcO7uVPRK4PdLEa0ww1SRS9tPuguAhD005auZuBEdKtn0pDMrtLDBmaWwi9555
	jyE7LeDnpAiot0psXq07DyYUAYO84XARuj4i/RgLrO3f8jPwaDfI7ou35RszocpEWDCc/C08Iq0
	EKQ6Qk+/D5EID7Lb43gIjRcwNoBH1I4vSiu+JOe6knkOKIjVIvbQeCsvvesD+mRqPdTxqXgxxyJ
	kPZX8PhkTQoLQAaGWOWzD/giqK6GGim2pWSm/7x5r0vCe/vX5/FH8NTRTZZI+jy7Fd/KaBMYkbp
	Pl0pLfkg2WW2lSn+q2vXdW1U6gXMr/FSJvR8FYU3KrgwlcWYBv+FalNq6Djlg0+SzXEC5EFQOlO
	3r7K4aQRqmlIdhrhX9ntzM2gSjHUDYJK/BtKOEKCt6SWuA0RM38ljFanNEQxoi191qE9viC7WN1
	kxMNd0nXk6hYSr7HRntxfHd3cPyU33bFTnD3v4Ul2dNauJDCVduZcP0KAZX0Xiy/H+bXmx5IoBn
	WwsTiaIDqnuRdg7Q9yOh8iPmGletGixROeFWHqxv34VbSuT6BOLZzVvTg8Puvltqu3YrkUOIgOc
	Lo9LFqXoNLiOL+fD+tBbfCyTqgg35WhCXbT/ORNV/bKAPVPPlReI1C+ThTkAZ6HJQptwy60=
X-Received: by 2002:a05:6000:1ac9:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4e349500579mr8722939f8f.31.1797036277450;
        Fri, 11 Dec 2026 16:44:37 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:36 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 1/4] i2c: sh_mobile: clean up DMA before releasing bounce buffer
Date: Sat, 12 Dec 2026 01:44:13 +0100
Message-ID: <20261212004418.25588-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

When wait_event_timeout() returns in sh_mobile_xfer() before DMA has
completed (either on timeout or an early ICSR_TACK wakeup),
i2c_put_dma_safe_msg_buf() frees the bounce buffer while it is still
mapped and submitted to the DMA engine. Subsequent DMA activity or
SWIOTLB unmap bounce-back in sh_mobile_i2c_cleanup_dma() then writes
into the already-freed slab object, corrupting the SLUB freelist; if
wait_event_timeout() returned with time_left > 0 on ICSR_TACK, DMA
cleanup was skipped altogether.

Move the pd->dma_direction != DMA_NONE check and
sh_mobile_i2c_cleanup_dma(pd, true) call before
i2c_put_dma_safe_msg_buf() so DMA is terminated and unmapped before the
bounce buffer is released.

Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 1aefa1bb54ce0..c294a7d1dfec3 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -683,15 +683,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
 					pd->sr & (ICSR_TACK | SW_DONE),
 					pd->adap.timeout);
 
+			if (pd->dma_direction != DMA_NONE)
+				sh_mobile_i2c_cleanup_dma(pd, true);
+
 			/* 'stop_after_dma' tells if DMA xfer was complete */
 			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
 						 pd->stop_after_dma);
 		}
 
 		if (!time_left) {
-			if (pd->dma_direction != DMA_NONE)
-				sh_mobile_i2c_cleanup_dma(pd, true);
-
 			err = -ETIMEDOUT;
 			break;
 		}

base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
-- 
2.25.1

