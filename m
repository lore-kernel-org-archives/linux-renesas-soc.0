Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609380;
	b=ped/wHfQkhC+5IKLvLbQ+Nzo8JBXTlqCJE+MTxo8BJb8znfUbBFiodEtTF/hHF5LLsuP
	 b3CPXLNZnhDApmEA55NC8VIeqcCtJiuqvBj0eO+ivyRjOHE2n67NX98k/R0yHFxtPowR7
	 a0rtv0slwwxXknfsDI3h0I/nlGMVXjTl8+AeGDua8n7JosjZAy/ynS/d0ufPoY49DXDbq
	 d1KPJODlHsa+EbjACCDLlh2FfIvRS7TVhaFTwjhuYB48Hv5Grnkv3CbtpMOFhlUBNJCvD
	 YnCS8XixS8olnucX9WRdviUtflGpzB0r61Jk0PsAk0am9QWsJBZszQUMoNVta31rH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
	b=lKQzvoJyqYEQUoovcytytgMrrEhBLRMSQi0Raqvq90/J3/l5o9/eVc7qBKuSNg5xbjei
	 HRKFJfx+99tV0b157rArMUCg02sC6RKj7t/TNqJZoBWLrFk0EN4Uv4ZmEzag4I+hejVj9
	 51036hdj1QcZF8hh0ybHDnECZuHCkSGSjdzXgm8q+OZrEEmK/vtIcQTA2SMVUiX3WutMD
	 pl97/FO5swE26gDuMeiVJf/EO+s6fS/FxRurAfEHSbrSXn7a5Hu6PhGAVUAyDHBt/XBLB
	 1I3+joBN7Kud2vJ3+gT78YOr/aTdpNhQrxnti9KDhVDO+L9Ny9O+598SC+q1HbaDcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pUwa/azD";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8D9606A31F
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 02:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUwa/azD
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so6480297c88.1
        for <linux-renesas-soc@vger.kernel.org>; Sun, 06 Dec 2026 18:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609379; x=1797214179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
        b=pUwa/azDsLpZmzsYSoILzMEbGbkL4H9J66WZlhzHWPQHiSh9FFaWU6q6oVXja9xcJo
         f8kXdP/Ri64tI2DTYDZwznjJXLFs6ZVmez2XTr2JO3QFowS9nbBgOao4cFkc4r1pqB2a
         pOxGkmbIPF/gh2PbdxC0hXgGfHjECUHmmuTgcmPt+RrEtJfHZxad/AW0nGA+gUbD8a/B
         XrM3cJvFnfykZSUz7/Aj+c8fLSiiakY2WLNL4q9fAMtZB1TABL9+VvI1KuU6a7VKesA8
         T/0qjoU9p/p7pN0nh5h4ZtdRMj6SmRLdypOoXGbzj+8cZfPiuGWmp+wXGeGqTwW+HhQq
         AwMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609379; x=1797214179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
        b=Qy03WXDD9gKrAmrQvLY4BjtcXQbBdLabXZozAEFzdZtKrFckUnH52UJBXcTJedgfTk
         B8MXI5Ni1PPuEhtfPndotEV9u117BRjIygllACjMJdRorYp76h2fhDZLDqoigpwFsBM5
         2xXYEy6dNIVX7zTRHPCROUzX6wN0dnvSAJYhynfmgl/T01ZqeHVQngNIVAyDGj+Zlo2z
         HvmKzyRgwcz9fygPgi+7WbeNbZEw5wRfNtGeDq3UC2oVjrOT5w9u9LEORp7zNuh2Gg3T
         GPBCw82cteckW5Jh4A8JrYaZ1+ImOjNifFiDMk7jnnfqF3+dRncrpeU3ubGOsL9c2RIq
         4Uxg==
X-Forwarded-Encrypted: i=1; AL+hErGMH8bnYq2KQJENDn6m/sFwbeFUw99mZC8s5cSQlMaxkvCjdJBwzGt5FhGznb8ejFfMr3F8Ux075gjkLc14moe03w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/eqGe/IgWK3oXpW/qrcjY1GV1HN9jeWcd+lq5nGCtWeTPALa2D
	LVegov1+ZWo12+bnLryO1m3sOdT0YC0qltWUb9buBy8FkHfawuIpUjAJ
X-Gm-Gg: AZFdTZcuPE3M7MHsqi3SLoBpZhqysGhK1xaTpZq6u0I7+XWxZ//IpRvTO7PjE+6dN/y
	ohtXYPDg6TC148/88PgmnNTSPH+wZG+I+4SBAA/MkP6vdMqScIOlXOGkhTsFy/raBgrQ5W4FnFP
	NA+ITL2S0X8W2VAVn0mPjZ5YB71DVnFF4FX2R2GxWrFmUaCauAyfh8x5ULshvkWfSDKXwdHH4IA
	1DiAuc3QE/eyUnTHikGgKA85acZyzzQjJ2DlICK0ruT8nPqvLaAGqg5zh8KH98RI6gDL+1xhg5x
	m3OnEbgNLqzrFI52xfJXUbe3mreFnycLuj+EngbRyDo8HImkAVhOy5JYMtkTCZhAuza8miMXt3I
	6f5j6pPpWa9tQe3049T20gocNb9cDD4RXl6/tvkiktZ9uqnP+M4DT/0yFgfuzDtvfevBLELav1w
	ypWBBGdi4f3s2ocpIh+P2Hn1r81c6ek4u+FSn9D30GKNARbOxj5BqwDP9oR0WK9QvSK+LNWUHpj
	JaibOyR1xGkG/qrvQMfC8roAPOZZBGlui3AFv//WvZtpGXGAfpakyWzgXLElAgB8F3LMR3kTR/h
	mnuqTGK52yF8lV9l4VtiCoXws6X5JVPWk+J7LeZ3XTEsvvitGoN+5HF8aAiQ
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr9631958c88.14.1796609378600;
        Sun, 06 Dec 2026 18:09:38 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm30699357c88.1.2026.12.06.18.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:09:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo@jmondi.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe() and ceu_remove()
Date: Mon,  7 Dec 2026 10:09:31 +0800
Message-ID: <20261207020931.3094639-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ceu_probe() allocates struct ceu_device with kzalloc_obj() and registers
ceu_irq() via devm_request_irq() with dev_id pointing to ceudev.

Because device-managed IRQ resources are released by devres_release_all()
only after the driver probe() or remove() callback returns, freeing ceudev
before returning leaves ceu_irq() registered with a dangling pointer:

1. On probe failure after devm_request_irq() (for example missing OF/pdata
   endpoints or v4l2 registration failure), error_free_ceudev calls
   kfree(ceudev) before ceu_probe() returns.
2. In ceu_remove(), video_unregister_device(&ceudev->vdev) may drop the
   last reference (when the video device was registered after async
   notifier completion and no file handle is open) and synchronously
   free ceudev in ceu_vdev_release() before ceu_remove() returns.

Any interrupt arriving in that window triggers a use-after-free in
ceu_irq():

  BUG: KASAN: slab-use-after-free in ceu_irq
  Read of size 8
  Call Trace:
   ceu_irq
   __handle_irq_event_percpu
   handle_irq_event
   handle_simple_irq

Store the IRQ number in ceudev->irq, switch to request_irq(), and call
free_irq(ceudev->irq, ceudev) before kfree(ceudev) in ceu_probe()'s error
path and before video_unregister_device() in ceu_remove().

Fixes: 32e5a70dc8f4 ("media: platform: Add Renesas CEU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review; not tested on CEU hardware.
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with
CONFIG_KASAN=y firing a simulated IRQ on ceu_probe() error return:
pre-fix triggered slab-use-after-free in ceu_irq(); post-fix passed 10
iterations with 0 errors or warnings.
 drivers/media/platform/renesas/renesas-ceu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/renesas-ceu.c b/drivers/media/platform/renesas/renesas-ceu.c
index 28c2e6a01..8a7aba792 100644
--- a/drivers/media/platform/renesas/renesas-ceu.c
+++ b/drivers/media/platform/renesas/renesas-ceu.c
@@ -178,6 +178,7 @@ struct ceu_device {
 	struct ceu_subdev	*sd;
 	unsigned int		sd_index;
 	unsigned int		num_sd;
+	unsigned int		irq;
 
 	/* platform specific mask with all IRQ sources flagged */
 	u32			irq_mask;
@@ -1637,9 +1638,9 @@ static int ceu_probe(struct platform_device *pdev)
 	if (ret < 0)
 		goto error_free_ceudev;
 	irq = ret;
+	ceudev->irq = irq;
 
-	ret = devm_request_irq(dev, irq, ceu_irq,
-			       0, dev_name(dev), ceudev);
+	ret = request_irq(irq, ceu_irq, 0, dev_name(dev), ceudev);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to request CEU interrupt.\n");
 		goto error_free_ceudev;
@@ -1687,6 +1688,7 @@ static int ceu_probe(struct platform_device *pdev)
 	v4l2_device_unregister(&ceudev->v4l2_dev);
 error_pm_disable:
 	pm_runtime_disable(dev);
+	free_irq(ceudev->irq, ceudev);
 error_free_ceudev:
 	kfree(ceudev);
 
@@ -1705,6 +1707,8 @@ static void ceu_remove(struct platform_device *pdev)
 
 	v4l2_device_unregister(&ceudev->v4l2_dev);
 
+	free_irq(ceudev->irq, ceudev);
+
 	video_unregister_device(&ceudev->vdev);
 }
 
-- 
2.53.0

