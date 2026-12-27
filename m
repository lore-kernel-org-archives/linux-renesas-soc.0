Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411629;
	b=A9yCyiVWMN4sxFh9Pu9Vm9pVQWXxG1+VwSq8IxgqqJtTb912TwSbAeD1PYGKjCBkYJNl
	 UmB0fyi4/EqbVsAwgvjU+xKL9y1iv4FOmuxkou27xR6b3GXhJ+wPiNsFJC070i1mmr6qf
	 mFEuGF7LETSwzCCwMx8oY7kzxkJ2Aa4Y5n7dvsslu1bhCPtTH2euku70IuggLXbfENQTC
	 iWC3QzmEw1EsrnU5azfWk2RCknxWuLSpxrcEJHk1uMgu+bn3ffb+yrXIdAEorCILfyXo1
	 tluivJAbZbmpeubg4DkCjTi1o9xobJV/xWt8RtKYBnpJ6BJzZrCnLQKbwgLw1oUe1OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
	b=NNBF1Jwmmen1QwxOkfe6Y877dahnKFZWAZeVXea49hEuQzIg6kQLnVF46xFOEPHktKEH
	 Q3QTWoV0E+Xp9AyldpLmqc+L+tYW3nEsXzmB0ZhDJjiyyOpcAlDIiH/r+rtKMdDyBQoTx
	 OE7FZAqjQO9zhm6z0yDKFJHE4TE2aQEMzvUqZVm1TA7oSIzX46PRWZbcn1Gg2G7Ux02+K
	 HxcCQzuLgrgPfe+tSCJRyGtuQY4Rf9XoqBKggoaNgeJEPBJlUGyMc0l8GMc4n6tJbJWvQ
	 7c9zDhCGbgruEV77wq3zR2/G+MF2fAiye8aYXRQ2LaQrSniUhwl+Us5AW04rV9jRFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F170E606A689
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 22:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F170E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so34688735e9.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 14:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411627; x=1799016427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=y48z0Wmp+RhhW5SC2QXKMDRj4sLSL6SZk2ltn0EGcF38kb51AFoG0JhC6J5Ec/4OsM
         L4A4/+4jMZaVhLJxGebV2Kn7DXpIwp+DKVXKxSoi9MT+TrNI68AHRdg1A0+rDwMNj/Qh
         DuedA20CIqD3GK13HDGOcdns+p6bkezvw8PIBAc4wB9h+QqdUsq88dZJYqXUWfTvmEs9
         c4AyEoyhNxdhJHVnrBTbnsaKivVjCiclV5I8vl1vWFh/su6F8aFKkmDSF9gmnUeaB1na
         b+6+P0RAIgjGbtJq4mA0yxU+Hv2hX63SlA7vguDfYTeR2W+fnoUzlN+VbLaaIAJMpq8k
         5Fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411627; x=1799016427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=mdQT95HfntRkMASo27HX2DE9CLtfUvjJsyX8Sh8JZkHUXcOPvZtyD5NhXMMa9ed5MX
         kN6ArVggpUWUyr22NPGEjdQn0X3qazYMBShz5J4RcXiiwpuOqxcqCbbfg7c2cJhdIW4H
         JpqCX+gbzyEYB1fm+8LJeiEjAXK1cRTQBJ5m2FH0CXPPc+OSbLcNlM6wCSnBAhu+TAcm
         Zm3Wr7vTANgrZsdiKDE8r1XJFUnDwH0WMBFhaMkIgDG8R3qdq1liGhBq/7JjKt6jQ0HI
         nGJWXzZwnncdA78clfyVxctUXOgXAn/PBtuTy7ODMbm2rWXOeA4dMsq3Ynf1NCnXGVdn
         oG4A==
X-Gm-Message-State: AB4q+uHX0F8QMKDnIYPfqz/909dDnfX+ZwpusjVRgtlH4b7FeYDzTprj
	2Q6kbOYxYSLSeuAnwZSX9PU8fXPtlTCtwkmE9C+4WiZMpD9GFtBOq3XK
X-Gm-Gg: AZFdTZcY1wmcDuXZrUGIrYnGwpfSv6LLFF307HNdfIw0UaYQoGpT9P0SvbqYEQylL4T
	HudxFEWwPw6a7FveM3kN1OSkSwgQjBVqGNQHDsNSuAd6N4lnhL3e2/v1609DyEQxqxHbE4bn6Vt
	i9yBo6Bb1fSjgBwwPkgPQpx2f6S3N7P9fCHXKdt8rHtEEEY19MN/+wKCUJ9F878C2Sf3kgsLViB
	fUqhCfUL1TGyCJYH0Vaw+AGU5k8+HHOThOD4BQ7b8WnLfrd0wCkZy17tbw66HpXLpNk//hCurEL
	UgZD0V+elEVHLjTkPH36mZ04to261WudvDJJsvwZJaP8x6Zrqsxjc32+oKiX525nDSXsZrXp1J0
	HWW6VbwZErpfwLz1fsQ55Kjkn6LR8Tlgi3YL94jeIYHXAEl9l/+vZXZTlmsbmSLl3erOKWsCkdG
	B0E4uVZJtNeivpbMULBDjlfwMC47f9wuDXgoOVyNkKq7i91fE+M71E5JlTiRTOQAUc+t6Mrhx5j
	jhgt52CIQYU7PdTSfJIe9bf8Xg1PCRtHM+bQJK5nNNtjlFAqyUuLWd1Al/pI1vWTcuX4YRfHyKo
	jpSTi8or28R1vJG+tdBhJlaDsDoXxrRPSIew4pqhWN60un8eLQ23cqosBAut5542vm6E5shlkOj
	DmAtegQNBBu92yFwKB7p5RUufShr6FKlZeNt69E38X6hbmEYc28AhKBfMdIWX3zvkPpu2El29j4
	KnXQXBLho190UjPouoIw/y+UeHJp6QbA==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr296287305e9.5.1798411627396;
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/7] PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
Date: Sun, 27 Dec 2026 22:46:54 +0000
Message-ID: <20261227224658.152862-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add the RZ/G3E-specific LEQCTL configuration for PCIe x2 links and
associate it with the RZ/G3E SoC data.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 313ffea6a57b..1edffe0b90fd 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -2118,6 +2118,10 @@ static const struct rzg3s_pcie_soc_data rzg3s_soc_data = {
 
 static const char * const rzg3e_soc_power_resets[] = { "aresetn" };
 
+static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
+	{ .offset = 0x1bc, .value = 0x08080808 },
+};
+
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
@@ -2125,6 +2129,8 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
+	.leqctl_config = rzg3e_leqctl_config,
+	.num_leqctl_entries = ARRAY_SIZE(rzg3e_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
-- 
2.56.1

