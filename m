Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781151;
	b=l6Wq54w/GTmQxiFyk6+sXj21srL/oWosr69zJVPSEYLYZICWCScXT2Fx+AByZeZPSbts
	 MtuAttrpPlFoucbGFOKqNxha/ae7SqFcPVw0EYRImdoyEYBpQJxTe06dPsvXbJhRdWlgv
	 +YgASyGJwaLWE2Jnfy4MkFfaIMP47JDQjoolgphMgKQ7QXxEEFmgZDjH/YNwbmLJLHKOp
	 urwt7KAWcwDmy6Yqs4nfiUnhrVeHwYKgj+/i6fxbsE8sG0zfgP1NBCFqLJh0udgvH7q9w
	 gOtoYyRqzC57m69xA9LCkHHQloddiFGti9n1cNVu4bDSIpDXM1fD/Z9BzkawcQQXepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
	b=oopJQ1CfR0mVqQHSVZXDHr7dlN8p6eLiV9iARuoypi/b5ejwYiV0B0JVRbNl/7moVJzv
	 Iige3eIpwKpK4oQtuOnflzYwkiDhxym3P/+nt4DdHzP635KQeCvPHuh8eOInbWj3EYOM1
	 4oq3wvQbZRw+hcDlS/m9XNr0BfBzI1PxRNecoB4gj/NbTPNSEVoBbFjyKPHBe0uZbxzWr
	 CCPG6VPi7oRXBb6D/FX018ZJzjcw1PVqsKVfmcGB4EhJ4BnJfe7B6UtEXDgda5YNtSHiB
	 KpnLmWkZOVbGBWzWHNt/MoiLRLFAfvPqwQ8DO2jeHlku9fole4Pg1pqg2HYFaLLvooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHjPc3aR;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBDE606A32F
	for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 15:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBDE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHjPc3aR
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so629573e0c.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 07:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781150; x=1798385950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
        b=NHjPc3aR+HSp6cGeAjvupYwtdN10TGTI9OmTzYd+/ugGnY6tBQXYzrWR3thYAF6e3/
         5DXWYAeW07N030ueBkAQtMBlLmQDjSj+XHLKRC0bWxmArBMi9XexidTG44wjOOvCUkpn
         yYrq5n8jfO8HSYRBJ7xf9mM834sfqG48GGqjgMCC4NmUMy7Ap4/VKPKlelK9SsIfrj5f
         073F7tsTW68wzt1IYVjRlw70uAIB8wkcVabg791HNcyUcLbFdHYD4wOIMkVWDvk/j68u
         gmU+Q8fGmf7A8P/Lm4I5grJTwyKM88k/71weWsKJj+nsZszzFYRHIw6qkcMdmGlfeVx5
         0hrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781150; x=1798385950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
        b=vbzI+/oW6AORP6tVpxrpXe+uD35qow5N7j42Mkd8mOXkaKT/4fOsDh73th6yoWzwJu
         MnpGU5WhzS4kGESfM9Yvo6kPdSgRoLWPtgpQapsdPWZkJxrm7jZ7NeRpwimHHlkTC0XO
         2kW/JVL2Rk8ltm0VtP4oI7LS9oJr4FzmtO39oTXettC1ak89crkOVh+ifFl2YHsA/125
         sWc4v9bQ7VWUZfxVpp1ijGjgpuSkhJi5gTwU+R6sCFFMxuiDat35Vhumxh8nUbDSZ0KK
         1n5Sc9VGfIV3aAzGZ7/zzqNYcFWhtt05/UUy9VMDTIJGbPHN2mhUbbBXz49EcH6qlOiq
         taRg==
X-Forwarded-Encrypted: i=1; AL+hErGKnznSHAKFWnFysniSAsCQYh+79uQx+UUfzc5TALhfMCVzvl3JBUbrdnrTMUWSkBYlJ4gQaC3b04e0mM3KDkYb8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOa8asW7Z/SrRnMgoPQQ9l1+UKvt4SRNJY1sE4UXAFSJf+aE5Y
	5DsGBQZrtOCSCU9obnW6KY3M7wfMeDiW8qqGRzB41qUj3WpVP2DyIP+l
X-Gm-Gg: AZFdTZdJccZuTJTgmj+PtFaOlLWHP6gvAp+IMQkk8e97LwWpg4sMdgdNRqqclKEciHH
	QtCSnmYV9r47+uKFiZyNqto140zCZ1z/pqnARTMKNr2oRnxMfkN+7XH6o+GwPZz5A0O4YLrrt2J
	sbdberFIOOkEA2rLe6Wo/Xs650sKQT9onOHpYuUxGc2Pyu5v2Kak21s8Q6P4Ts5V5Tk7BohfOpc
	NhTR1/AZEFlTAUhkGxt5PHqRvl2qKCJY5zR8m/qqS951E/p/4SbwEOKfoO6wI63jCxwTM2Ji7t1
	+46wfxA7Ys61Hvc2QWDjaMWq6CggDyLIEe0d8oeNbL2Od+qh50uxx72BC/ciDzvPnUXQA2D68H5
	1pamdQbR3tiVhQPJ3wHN7hewyxjCb5nNsKr3EIkBXEAjq8rb2XJpyxP5lqfX/HaTp+zAvx2fI4I
	9DfqfP2OhJV/6TupEJ43yHDrw6Ygp/82JE4R1Q+x9qyfhVIm4iDKUFZorO1erZbU8azudF68gSV
	E0iClB+cCwq61IxFcqcXg+6Es+0KfN9OrlJrC4hn1igTKU8GXN7pP4AK3zHaeWOzfynfUfrL4k4
	TM3NtkBfdxIzLz6cdkfsBR1r4xT4UnCTm7bk1BlYstvTZ30i8XOkL2u0R/S3SfPROZIer5GIAX0
	gE2LjRRYLyqYpftgqWDH4E2DFCh8liDQeHG3lHvbHzv0AAQhLRc+munda6NjH/O06OZQksgDYbG
	eDIP+7iP7wUJFR6uGFLLQ+8Sa5WGBv2XOZw7SCht6O6UU=
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr1203614e0c.5.1797781149950;
        Sun, 20 Dec 2026 07:39:09 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm1179612e0c.6.2026.12.20.07.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:39:09 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values in smp_prepare_cpus
Date: Sun, 20 Dec 2026 15:38:54 +0000
Message-ID: <20261220153856.26124-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220153856.26124-1-davemadmaxxx@gmail.com>
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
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

In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
both mappings.

Check both return values, unmap ap if the second mapping fails, release
the requested boot memory region, and return early on failure.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-shmobile/smp-sh73a0.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/mach-shmobile/smp-sh73a0.c b/arch/arm/mach-shmobile/smp-sh73a0.c
index 9196b37ea..ee479f1a2 100644
--- a/arch/arm/mach-shmobile/smp-sh73a0.c
+++ b/arch/arm/mach-shmobile/smp-sh73a0.c
@@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned int max_cpus)
 
 	/* Map the reset vector (in headsmp.S) */
 	ap = ioremap(AP_BASE, PAGE_SIZE);
+	if (WARN_ON(!ap)) {
+		release_mem_region(0, SZ_4K);
+		return;
+	}
 	sysc = ioremap(SYSC_BASE, PAGE_SIZE);
+	if (WARN_ON(!sysc)) {
+		iounmap(ap);
+		release_mem_region(0, SZ_4K);
+		return;
+	}
 	writel(0, ap + APARMBAREA);      /* 4k */
 	writel(__pa(shmobile_boot_vector), sysc + SBAR);
 	iounmap(sysc);
-- 
2.43.0

