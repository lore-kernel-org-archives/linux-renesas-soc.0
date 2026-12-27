Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=GDa8LbOKkLSrWWnc2VbfLCnZVuyMq30bQN/yg24P7RkDOzFNAqbYhRkcPjrDrlcLBmWg
	 NueZoy4x7nO3QYnJUxWcmBwOgOLTOVuX431vB1fzYWBXJ7ns/qYf1vMisUlnpfWe3pwea
	 MVXEQdhcZb34O+dAlxLZNWDCnvP7C6MTnDhjsli0dzhsI3fCI4pqvEue1zaJRl0x/m1WJ
	 Bj2qcTFkZF4hTl4vAa6CUHG/Q9CNOaRs8542rO30QRGJZD4nSxEd8OQcTqVmdjx7rTu6+
	 ZhbQqfafn4Hf1dUHolwe+qwIz6iPMQNZ+cEZX91vc3ABcUShTdrcjxNpUaBPHNIWBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
	b=PqIKgidUwjN8u87XtClVmi+K5WU49F2W9q2RInMpwWE+mz2wHtOwCUZg87d20FG1N0lG
	 bdLIeUNd6DNu7za+qQwouRv6Y4tfwiOoMHR0JsrX53mu6llKsk4lO0bYgEukk8cS3s7hb
	 uO7MB2dOIrMS6jlCz/3yvicuhJXKoQQqZGnTaOgSV49cukzIyPA7A5L3Ts5VC9WdLyDQU
	 DTc/BXWe6urjgHPo21IKUz4yEJn6Uf0GoO2agdZWo8o8lVwlwyEKPWMlqQDMSqAQtQNB3
	 sgcPM5c6rpo7ANN5yoO7mQg6wCi1RDhs9JdOfVBnxvFxqsrYW5vX9AOp/wREaABYIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04B2606A6A7
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 22:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04B2606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so34533165e9.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 14:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411628; x=1799016428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=B6W1QCjAMFQcPqhyHgQTngTkq9lWUFIh0KIwBgEL6fC2bkFg9SZtmh9QF93uIK/O2j
         L0m2E+vS8u37CWi3TFUFYfrq1PB4/xkv2wWhOhCORHdUHs7Ohq/Apk7Sw5+MNElkV0/G
         z+YDtM1f5GotDYnbUThnUq0s8rgdhix4D9ud/cK36qZ5Y0INrapguaEa1aePzLJb8jbN
         BqRH+zIb07fNs64gMJIYUP+EhHRXjjDzgDbhNm6yRqyfUXyBaWJ0GfkUwQAh0n5Igzpe
         rmbgcjeowsSAnf4yo9OxKPLZY1pppqYoLkSK0Fs7/blJ39LEAnGtySvwy/eVZ2oFo1X4
         udiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411628; x=1799016428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=fw1G1KrCkuOyUzQyPykNFZ40zkRigC7+gsxochA9LXDRWAtXSGN0k4yxxqwIiu1qb3
         OrjuR7gdyBH7GUeE8+rLiL9XRRwEOZxylw+wWapyS5se1/nLiGq/+qy4sMeNcirFPVIw
         eA2FcBiTA6Xbq2xC1sESSQynIvnx0XWptVHmkCSChkz3RUWMiReyk1FHbG55Jm/Oriba
         OcaUJxV69pKfBX0FuG+Rdm+yZvRiOtguhhvZUakyLkDIkbQ2zU/TPsDJJyb3CVWplH/D
         49Y2L/ucaNqlVbbr2rDn+9YfJenC82i1kzCbTyaz+Sfq6dyk97DhnCS3ipLmva9Rbq0N
         JbsQ==
X-Gm-Message-State: AB4q+uEh4bZay9cAJBnjf4MZL40I/7ddw2fcdgFBeABIVhC3z+nBckRI
	TKyMm5V/3L+xq/mX8ufciY8JsDtPRP+4MEYEthzbWBtQriX11kCbX3CU
X-Gm-Gg: AZFdTZe7c/8HuLvlFFVSNoqPiECM+1+bBSqnbXzcDBD/9KSehRQqxV8HKbpJD25Hrwc
	UipP1Bl0DkuSPdzQQCu1SDG4GbvQXvG4hMGaZ4YaLRl0rIxI81FGJdsDAjpP68EQlM5QXtg0Cmm
	0RAoF2ZcXW66ls6xRKid/Ucl5DeTe5Z4ajAu6lf9AXMaSABiFZ+tPUj6M1lZaBaskLRbFJS/YMN
	7b9lpKwZQqfHqIr9Xbi/Gg1NVe+RZ0ROF/JJR5emacQgM9hVkkCWFHw5D0hgZwG5fqvDJq8Slda
	FY5CJM0/trL3Oi11fuJLqdgvGhK00/n6NuCDeRsLnrrL8VwZ5gkfi5bpWRDbX1O9PbJwP8PrGpi
	Up8kg3+9CH2thwoEJmGWSLDoHlhiwkLZBAqk2FCFkvlVesrbXEqrJ1asZ12vbjN474jDh4Y3l66
	a5cuE0mrjeUUUZ1+8ZrkW0mz539Zxli9KORa8uSpcbEL0zF9IRx8a9QgR38Pt/V68Tl+pip6gSy
	mMwlMnJ5s9oIkkK8fa7ELMJwvkjaNfUjkx/YSxigqzAA0VuEu557jYaD7wfG3QwmBjW8oyfAceU
	MRAAPBNj0CW7dHoVYtQss9Nf0Wqwn+hMtVx4j2KTbjBhaaHPU3J2wnN6LOD5JAxpe+V6UGvW3dB
	wxuALTN5z11SqtpFqq2l1ws6llqp4EH7sEpxIcz9HQ5S6QP4a0LGU4790mrqrMRsEk6S9Fj9adO
	lop6tyynZMb6FC6+CMnkEbJbKvNijZ0g==
X-Received: by 2002:a05:600d:8492:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdcf8b5ac0mr206450975e9.15.1798411628218;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.07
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
Subject: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
Date: Sun, 27 Dec 2026 22:46:55 +0000
Message-ID: <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Program the RZ/G3E specific XCFGD10 PHY register during PHY initialization
to apply the required configuration values.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 1edffe0b90fd..551206bbb153 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(struct rzg3s_pcie_host *host)
 							      host->cfg_resets);
 }
 
+static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
+{
+	/*
+	 * Enable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_PCI_PERM);
+
+	/* Apply XCFGD10 configuration */
+	writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
+
+	/*
+	 * Disable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
+
+	return 0;
+}
+
 static int rzg3s_pcie_host_parse_port(struct rzg3s_pcie_host *host)
 {
 	struct device_node *of_port __free(device_node) =
@@ -2123,6 +2143,7 @@ static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
 };
 
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
+	.init_phy = rzg3e_soc_pcie_init_phy,
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 1,
-- 
2.56.1

