Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411628;
	b=bftjRIaaI3FUb9rr1+VN3ImAxe10D5Z/3/wYTrWSZ8rd/WFg49cWJvZ7kx0Sg2JVkTwu
	 udDOzMSS6tRV0XrnN0zkbKpVdIAqsBSLOBIXCe5BE/7Pl/v710U5rbrNoDCrF6owpGbjT
	 MNlPGRBt9fyaDW/a6froUDE+5DPzcAmnRl26Wv7xgp8tuWmSciDJcpb2YhXcCRdBZ+BSw
	 cbmsNYWBpNnppEFSZg4ulTLztv1oLPaOa+4pA15nF/Jf4HfEpX9Nn5mihocWGuEs5deM3
	 5GQyfYltTPUB8d0KIVqeF6aAmYz5L/bdLxi+sVqpkqdIHiJ2YgcBc6Q3vbNhiTFOXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mzv+f+ItpcaQr+mNUwiipoKtkP95YsLBNeJ+hToikYY=;
	b=ddR5MMHHNVT9wh2pL+b3wJMC4cu3TSK4vS+832ViUXduAu0MDAtgjp3lWhrDG0u4fcSU
	 afN5f9dSDP0im5LW2skvxuY7jKp8AU4ZMGeGCfcZhPis40Dkvq6OcXlSaImNVaKmiI/lX
	 fWhjt9GIHubv/v1o8mK3B69rckdrc3xmhDsTdejZfbzex9FBehwOTdGx0/pNZTHRj3fkm
	 iacsod1bm/OokS2uBCT+uo1lAIk2hXf20FKZB6wcQziO35mBqXrKU/sXmY83SJiDytsGX
	 XNsrBklbgf6xb4KQvzgF0GDesgJXA/9A54/4zR5cemv1Os69BW6DvyneATYYNQeFOiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXxxah8n;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3953606A32E
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 22:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3953606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXxxah8n
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso44976625e9.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 14:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411625; x=1799016425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzv+f+ItpcaQr+mNUwiipoKtkP95YsLBNeJ+hToikYY=;
        b=jXxxah8ntywSNObMVWxyygbIM8eI3DDV6Sv9eGjGOnpHoBtpwZlZ+S5KEYylgwKTBb
         fSFRMG4efiyf5k8WSSl0jPqqkZZzPPt0wru7QO19MD5PVh/XqU6pOBt+U5aVdihjb20J
         bIxncM2Ahorf3OLmOalprOhISvdZ73jUvtw+BCFNcD/hiLSl6pp+WD60dqn3iM25HqDQ
         UKJaF6WwtG8mXYRD7evA9nNBGf51WcdpPuTpQIGeWtAJO7PX4n414KhjH/Nn89xMq8oA
         +LGip80juAfXJtnAI3VrvSAOUAUEmD5xaUEfVJrZW5JHzp4D/WittW8Zb/Sj8VdhiwC8
         tWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411625; x=1799016425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzv+f+ItpcaQr+mNUwiipoKtkP95YsLBNeJ+hToikYY=;
        b=J4OSEfPio5oZu8lXVh8+YhxeAJi52ErM3XGYIaG/fnFRLH8HvMxKc+Jx94kBEhs68R
         96QwPvq2Q2+OcszLsVaaey0V3FFpN/5IMTc9jg8nrLD3UxJ1/rn6Runi6minflrrWUSH
         3EMgti8qI87Utx1f2YfxkSdJbpjwou1ltZkIcM53V4VXVoUOpeggOFOB/OyEH0TRCDlg
         0e7eHO7yNw7hNu76HLl2nPRwdN69VbyJpsT6kNGUj1fZ3yk8mvDiWVG4j4E1j0RJSu2S
         xJYcXAfqUKPWzfPIlvjg0z2X7mHXGx3SSUa8KiRKuo2Gt6C327jgeeBt38QY77UUrQgg
         VKZw==
X-Gm-Message-State: AB4q+uG5RGTGSfeg0rYHuDCmdEYZvHSiZTYoMQCaoxeqnYHSplWpv2Fs
	2FSatolS0T298rwAE6di7rNPILq3ISK/C4iIYhTwTkqP02oKzFKS5ij6
X-Gm-Gg: AZFdTZeX6mHUOJSNPe8XNnkZTGW2Cw4KS943AOlsg0s138tlU7DxHe8mtJolpLcxPt/
	rHPpFUHgCZN/W37NHwRDqYKerg4JTYsJPOGNtXORC3329q4qt2/ny1O+Wahz2pzoWCre6CVyWZO
	aqk2GMH3IjGjvuKUnB60AvRKv/wjvPxRyFLkkAMBnlfn+J0BVVFBEwTw0BXZFiISqSR9KclMDKV
	ID0Cxo+7NwIujEHAuq6aN7boEtAyeDkEqov89DiZfy/0n93KQkeCUcBaBL6ebJ6PWhdi+xLSFO6
	nJm2eeUb83gFsCe/Pah2D0UlugwQhyW4gF26M5FcpSIzz3YZX1eO4zGx4Gzk3tw8ENwSUScIQFa
	jhVN5mVdLdFkgqEik92hepEmXkR0V3gyb26jbKQQX0585IL+UXaStRyp0rjZGgOHLWBW2AB0P6J
	zraaPvOwhJYrhUtgiEvZR48x/2mTIBDzvBhqnBwU/CUu6GgT+5A2MRVld4lJrlSRlGGbdu/LqG5
	0CS1j/2wqF2OYRTspfVNFf5wrN6lXaALxI85GbyXMGuHHO+ux/gPa5QYOGQDedRIRAbfI+jeV6l
	z3X5IjvPwftlniNU4YwVMNBGUAY0KDEM4q/mW9w2F011bvYksNu7Jqnbyn/OcpRB6OaSh85IfsC
	PxXxhGI/zyEfkeqXAymJ/3hBLvgZO51i4W3nNJ3frTxLSgeHFa/5MO3AbZWLYLSMnX/GC9k0b5F
	Dw2mvHVgPglyL58z6SV3M0JnG/vfetTw==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr280117005e9.31.1798411625407;
        Sun, 27 Dec 2026 14:47:05 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:05 -0800 (PST)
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
Subject: [PATCH 1/7] PCI: rzg3s-host: Enable autonomous equalization
Date: Sun, 27 Dec 2026 22:46:52 +0000
Message-ID: <20261227224658.152862-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The hardware manual specifies autonomous equalization support for the
RZ/G3E and RZ/V2H(P) PCIe controllers. Enable it by setting the
EQ_AUTONOMOUS bit in PCCTRL1 during host initialization.

Fixes: 007c7304d80f ("PCI: rzg3s-host: Add support for RZ/V2H(P) SoC")
Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 97bd9f0128df..0be786a98700 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -97,6 +97,9 @@
 #define RZG3S_PCI_AMEIS				0x214
 #define RZG3S_PCI_ASEIS1			0x224
 
+#define RZG3S_PCI_PCCTRL1			0x404
+#define RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS		BIT(10)
+
 #define RZG3S_PCI_PCSTAT1			0x408
 #define RZG3S_PCI_PCSTAT1_LTSSM_STATE		GENMASK(14, 10)
 #define RZG3S_PCI_PCSTAT1_DL_DOWN_STS		BIT(0)
@@ -284,6 +287,7 @@ struct rzg3s_pcie_host;
  * @num_power_resets: number of power resets
  * @num_cfg_resets: number of configuration resets
  * @num_pcie_controllers: number of PCIe controllers
+ * @autonomous_eq: Flag indicating if autonomous equalization should be enabled
  */
 struct rzg3s_pcie_soc_data {
 	int (*init_phy)(struct rzg3s_pcie_host *host);
@@ -297,6 +301,7 @@ struct rzg3s_pcie_soc_data {
 	u8 num_power_resets;
 	u8 num_cfg_resets;
 	u8 num_pcie_controllers;
+	bool autonomous_eq;
 };
 
 /**
@@ -1445,6 +1450,13 @@ rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
 	if (ret)
 		goto config_deinit;
 
+	/* Enable autonomous equalization if required */
+	if (host->data->autonomous_eq) {
+		rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_PCCTRL1,
+				       RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS,
+				       RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS);
+	}
+
 	/* Enable ASPM L1 transition for SoCs that use it */
 	ret = rzg3s_sysc_config_func(host->sysc,
 				     RZG3S_SYSC_FUNC_ID_L1_ALLOW, 1);
@@ -2091,6 +2103,7 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
+	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
 			.functions = {
@@ -2134,6 +2147,7 @@ static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
 	.setup_lanes = rzv2h_pcie_setup_lanes,
+	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
 			.functions = {
-- 
2.56.1

