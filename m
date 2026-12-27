Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411632;
	b=MHeA+O9jq/JZghQq8fYSlGr788gds7oK/Ll6Ozu9koXo9Xz+yjK6noeDXuUqGUVo7Ye8
	 ErNmsm+/oixX7hIQdPxop1ukhbVHvr+DWVD/VyQGCvHPak98a1qJdQaMz45R4otyHIwi7
	 AY8KK0J2tNCqKvlqnnpVP7RyPR46YTl73g2yv+8510tcvO0qsJ371BugudoY2krKTajET
	 6HYVk5fXvfJmhqCpRtyFpztW0CTtHKHiV7pVq5jqKx2C4yyBHd5G+EU+foENnB/9oZcQp
	 3wLZa/c/T0HzhNUzIgiVtSHjOR7+jVDWpYXhebKSFXcBX00mCppTykPUmXQ3zmgjjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EEUVsIcf7jpe4qUAJLhJnpP7+uMyFTORhVi1rNpfAN0=;
	b=bFlvPFqJsZBavPrdUdBbaKiNcBjYdbqZt8Wg6JrTsDVQX1iMK7fTNYzuTDGBFlsbGqOq
	 8F8v5MWccX1KQXGIYRwqycNy25q/wMDDCa759sjNuNWd9Abufn/XUDPZb+kbYUxdwCb/B
	 nsH4UuBqwH8hoC3lkYpRPifHAkFmHMcaXUOfjI0LGCMcwoeQyk9Pljwvj+1uPzHheGmln
	 dXddrSNvJPGEVvT8KO4x3OokbSQ6mgBCXFrwshcoSBwyXZE2muqKTfHqfz3j5SMfYkq/v
	 yKE5nBNkoTviyq6uuCOgG6JdNxrlRQ7/3rsStmnFZh4IzTM07EeLjY/fu9qE+i5CPDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf3qXYsw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73728606A687
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 22:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73728606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf3qXYsw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so34533345e9.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 14:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411630; x=1799016430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EEUVsIcf7jpe4qUAJLhJnpP7+uMyFTORhVi1rNpfAN0=;
        b=zf3qXYswzlBhzIlh5CnROVJQzEj2vy/6/gVDM+HuaFApiqbwDfLUBHvUSJbAl3cwwT
         FDNcKL7Yl582qpcJWkeFc0h9itqAADA3hxkYEfd6gd0TbbSB8MSdgdn2c7dOU7ZfJrjH
         hCNefa3VCf/OvzdBx8VJvpwF4Gk+3nnKolEm/qNkWGqyvzP873Sc7WuDmrSpXqNgzycC
         LRccBw3GZh/BUAx3ZkbPycXLfK6VAJf/JcIde5yDO5fG4Bmex9Qq7tQKliMMq9NZWbdr
         Xyt7DVLSn5hcbmevjbo0ZNb7iF6lFMOo8mtoKyuF9+7FyNejWn+7K83LGIHig4E5KbEM
         o6/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411630; x=1799016430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EEUVsIcf7jpe4qUAJLhJnpP7+uMyFTORhVi1rNpfAN0=;
        b=EoEeeo24ixjMfxTtgQyq1JnFHFjZ5SpmrqcLhAppWVGIQKU182i53LAFKDHuxSa5Mm
         NTUY/h779RxZEo5i0TEEaK+Is9FGRFmgjcBLkBcCPn2sbN/sSVK5vw2XViTrP/ma06FM
         BtTvKvm/qVWbgxSRj2R0tQ+a1qQB1QFjrzh73Dvlfb5QpUliQXa3pnaikex7d1FRqRDd
         ByamK8Pdn0ndWcq0tVXsrc3AZ2WO2fnIXzF92G1eHPoy9s0kmx1UkqBMuq+li5DwZBEv
         t/xfdHSscHTFSqhQ7P9Hd2SESVSIgH7LLAZtRcriuN463/7Wc0XYp5wbrYYpmA1Mzxyv
         L0kg==
X-Gm-Message-State: AB4q+uEGEUP6BAqu5Am769kBkpp3Tns0U+cjfFz6py7Vg/aZ1hafIzgu
	Dm1BId3tw3q99YJVtd6kzSMbVsdY83fGGIiFhDkiXBopjUh/g8fb/C2H
X-Gm-Gg: AZFdTZfN3mCyoRlgWxpJHB4D2sSPisHPl/mr2s5fyl7DbRQvoidJwmGMJtTUK6D25I1
	ZJeIvPSDGcyXI8VaT81Pin3yuVcP048KoAls8qL982AashKyH1G2hEVBeMThttbC2ODs+9xTnYV
	8QpNwXXe8JvRmWBeA90K8ezOQuG74rsfM9NOH11oHbmsQgQI6yvuwM9UxXJ7m7f6xEXJLtMxYEo
	0dqQsjxGCQ4CwhfGSdf4RZoR5KEbIZEyU6wHx5DGBfwS8peRPx+mOF/5YYnqAPxqdK70OVjBjWF
	L2JfR6iyIWRc4BTrZpE//aG3xGSCl2pD7aRel6FoJdyK4v1Rin02qWho+3VyqNehN0VF4LGR11j
	wGfvWgUWigwEKjmtaGZPKsNaVnKM8kuMn6b1vSmf+Z2zxY/Zj5MqiLlGz1ZAMnKe5R/3EEuLwJr
	NEgKzV7mdNfcgVOiAK1BlzON8dRU+fLdUMYPFqSZTwpzUFOdZBf5BqxpOQD8t0ywDAp2H4c88n2
	DXfRUS+9p/iygrx8mWJ5+DiyEydQYMIZJkthY/l68x3PB0EXS5a+gHTthjGDf0Q6pEHT002fKxd
	gkKqWnWqWftpIazhWDf92xcGqI7Mwb/2We2yb3nfxcxQOtOAth7sVQmfeyFam2ZcGzu5OoeAIby
	oxH8h6x4G1yVx6vAQe22WiLOOvKgyS7JekSoWn6F9P+8hzap7LfpkxWFdE1gLe0/lQSG2E9otUw
	AhoHZwun0rGvPi9XB27fDyJUKjETnaBg==
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr274303315e9.11.1798411629844;
        Sun, 27 Dec 2026 14:47:09 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:09 -0800 (PST)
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
Subject: [PATCH 6/7] PCI: rzg3s-host: Program equalization RxEval wait time
Date: Sun, 27 Dec 2026 22:46:57 +0000
Message-ID: <20261227224658.152862-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

During equalization (Phase 3 for a Downstream Port), the controller waits
for RxEval to complete before moving on. If Block Alignment cannot be
obtained, it gives up after the number of PCLK cycles set in the
MODE_EQ_RX_EVAL_WAIT field (bits 31:12) of the Mode Set 4 (MSET4)
register.

This field resets to zero, and the driver never sets it. The hardware
manual says it must be set to a value equivalent to 1 ms.

PCLK is derived from REFCLK and runs at 250 MHz at Gen3, the only speed
where Phase 3 equalization happens. 1 ms is therefore 250000 (0x3D090)
PCLK cycles.

Add an eq_rx_eval_wait field to the SoC data, set it to 250000 for
RZ/G3E and RZ/V2H(P), and program MSET4 during port initialization.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Fixes: 007c7304d80f ("PCI: rzg3s-host: Add support for RZ/V2H(P) SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 0a2aa710fdb1..aa0320371895 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -98,6 +98,9 @@
 #define RZG3S_PCI_AMEIS				0x214
 #define RZG3S_PCI_ASEIS1			0x224
 
+#define RZG3S_PCI_MSET4				0x384
+#define RZG3S_PCI_MSET4_EQ_RX_EVAL_WAIT		GENMASK(31, 12)
+
 #define RZG3S_PCI_PCCTRL1			0x404
 #define RZG3S_PCI_PCCTRL1_EQ_AUTONOMOUS		BIT(10)
 
@@ -297,6 +300,7 @@ struct rzg3s_pcie_host;
  *              configuration
  * @leqctl_config: array with the LEQCTL configurations
  * @sysc_info: System Controller info for each controller
+ * @eq_rx_eval_wait: equalization RxEval wait time, in PCLK cycles
  * @num_power_resets: number of power resets
  * @num_cfg_resets: number of configuration resets
  * @num_pcie_controllers: number of PCIe controllers
@@ -313,6 +317,7 @@ struct rzg3s_pcie_soc_data {
 	const char * const *cfg_resets;
 	const struct rzg3s_pcie_leqctl *leqctl_config;
 	struct rzg3s_sysc_info sysc_info[RZG3S_PCIE_CONTROLLER_ID_MAX];
+	u32 eq_rx_eval_wait;
 	u8 num_power_resets;
 	u8 num_cfg_resets;
 	u8 num_pcie_controllers;
@@ -1465,6 +1470,18 @@ static int rzg3s_pcie_host_init_port(struct rzg3s_pcie_host *host)
 		}
 	}
 
+	/*
+	 * According to the RZ/G3E HW manual (Rev.1.15, section 6.6.4 (34) Mode Set 4
+	 * Register) it is necessary to set the MODE_EQ_RX_EVAL_WAIT bits equivalent
+	 * to 1msec.
+	 */
+	if (host->data->eq_rx_eval_wait) {
+		rzg3s_pcie_update_bits(host->axi, RZG3S_PCI_MSET4,
+				       RZG3S_PCI_MSET4_EQ_RX_EVAL_WAIT,
+				       FIELD_PREP(RZG3S_PCI_MSET4_EQ_RX_EVAL_WAIT,
+						  host->data->eq_rx_eval_wait));
+	}
+
 	return 0;
 
 refclk_disable:
@@ -2158,6 +2175,7 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
 	.leqctl_config = rzg3e_leqctl_config,
+	.eq_rx_eval_wait = 250000,
 	.num_leqctl_entries = ARRAY_SIZE(rzg3e_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
@@ -2209,6 +2227,7 @@ static const struct rzg3s_pcie_soc_data rzv2h_soc_data = {
 	.config_deinit = rzg3e_pcie_config_deinit,
 	.setup_lanes = rzv2h_pcie_setup_lanes,
 	.leqctl_config = rzv2h_leqctl_config,
+	.eq_rx_eval_wait = 250000,
 	.num_leqctl_entries = ARRAY_SIZE(rzv2h_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
-- 
2.56.1

