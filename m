Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=rzUHLBogBrQTzLcYDs+4dAcLLwr0QwBi9y7RFhMKyGRmoKsw+8FL7UtNmNHLc4Vero/s
	 bZtAPWav6BbXzoQcbGVqox8XCDZeNOq56obYw+a0/JAvrgrqa6kcFL+VZhB6C+fK3Puiq
	 9Cipw8WUWYdc7OG0XOBdadqcUG/grTNFY0cLXR5T3nqqO+gZGEgbC0EOwlHUK28DqlZf1
	 2aio2I1IuJFtpy86cTPPXhxWleQhEPANa3wC1aWItGdmw+g6AYjAcTpQF0/SFgEGmjxls
	 LL+YM2tVFrPEl4+6jWKYTyfBQf2Z1gwNGxQ0Ammm6RZTUxjXZFvGnmFPz+a8KMoOLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
	b=hOEGXnoLwvS6WFo/6YKfL1PaJaXVWDJTGqqgGgUmMIqETbHPvmzJx51oHvaS9+zjbNTB
	 u34ZttwuzlWPVyyWmx8XHaccxkytaI3VJE9nVZQnjAFeAjXGcKIGca+3yCI3qafDzbTBH
	 Zu8Xu4aELog8MuII6tIRsA8gDt99Vf+EisjC6HwN2VmKsmI2FEmz4kAAiPdJ1v3Um81q6
	 SJnOVvtgth+p2/pQEtHCQsztU5IdBHkga+YPDUIJTAKuHhWoHxSUeEUfF+ZyWJYUzsM9H
	 uV8Fsi8TpoobzBIZu7aP796D/INLb6Dzf+twBKXsHPcQtcFcR6jtLNM6o98UhXEygEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92756606A68D
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 22:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92756606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f157907a7dso934890f8f.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 14:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411629; x=1799016429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=mwatwuttWe52sYMvO8k+XfWiSSE65+Nv8QC5YPLvPXHC9OjwY7dFq7Tk4nP4/80Zxy
         DgPraBWEFgmvuJyP1CI8YYrz5wy7Z+DSem/nHAvx/6rSG8pqWPreu/nRwArnf/oTMhR1
         Oq+XVw/sGshd8lQ/LIoem0+0erB3sl/PArDDjsOuBzGccgpwdVSdno2iTWsCc9KQPIYv
         O8kzWO2W/krKrvzb3ItjocrfzjJgM+jgVaNbhiHjRfIJlvvo6n1g8GjOMRjjEdeZyrYX
         Qu8fIpQ3QQ/6/f/ZAVC1VHxy3GQ6nojvuR5j86hce5Kr2Sir/rQO6pKYyUJU6dCqDWZ6
         Acrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411629; x=1799016429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=HB1zqA8r8A+5lFCgwyz1W6JLqqXoFCk1GrRuqwmXBy9iVNvbHqkskcHwOhENwAnmS2
         qdnTeqElU1ZouaA2xjpBcqd1A9M+3spRO2ivsV8j8palEGFf5VGX4a+NJhBXVUVGjw69
         0UAb9VtxOH7BJ14LSbAWIQ7MMWS7h36zwQt/MMWV45NgYoupmp9YqkE5LMX+HA4vfbTT
         yyDyMEgVNHHigTIDil8ggulx2L9NX9ZN5xzxpQjjrvEprrkWCCqOOCqI6Tr/bSme9imq
         KZKNqDwoY7qOeFgf1BhK+PRYT3K2tonXAANkHfJZVYbWam18bJSiq+3UidyhL5RhHYXe
         pACQ==
X-Gm-Message-State: AB4q+uHKbmmgSYsy/X2crVX2Ix60+HF7N/zAKERDP5GMrvlv4dMkfHYJ
	GLpXIKg58W56YEOaEOk0We/sBNqf1j/ICYzI/7YBPO4D5fXjg06qdEdQ
X-Gm-Gg: AZFdTZdNVf6WrfTkVoXTCv4lfx6Hxc/k3NdQFzT/Hd4duPw27f8HZvuQaefn4J+/6p3
	XgEtw9MnMNCC/XwkJp9EFfDAsnPCpbDXz5OlpPB5hnmu5tlGMBjflXZucArqXnYNPYB55ovCrms
	fdDjH47ogPnAESzhwJTKo1xWcAcxwGnhr5Kgi8SILws3Z1hNybWXMRXNfG3mPd5yE3zScG5IqDR
	cCokGKV1l+PqxwQ822LH019IxE7uuTN4K4D82PwgtOjrbpTamZdTTC2XpgC7Jqd3Vi3A+OyL/oE
	6O2cUGV1MHTS9fTfnwAVaqjJCGTDHH6qs7tsV5d8aPnsvBaRzkjqyHM4Eg+PyYKkCf8XAlK7L4p
	HQ+e3Uo0Qq076dKzkExrGeV8QZz29us1Op8U8M1Np1CkEEZV/kyJBjQfWnND26GHazKaxAaRIzs
	RfQBTmk42sdYWOsYx89r2CDxq89cwTb7MeZ0048xim91R6DqMo4hlUnp7QZzKiM9Bdhbi/z3RvG
	tjdL9sotBPQZ7j1S7w8jlY/dyKd3mfPh8iJ13iBWKtvD0daoEPqUY8iBuxjFHX47SGeqlTmAHU7
	62zyxpEIuL8u2/7CJi8GHRNGg9eSLgHGJ653P+VQIVBr0TDAb1GxLwz24BIrC0TO+uL4CycErHA
	9dgvyml1corFfj/fIz5GO8N5j6rocy4GXyzoZMzhb1ziKJT1WYfwQmSiPYBFQASZqkShOqWXtqc
	Ju3vgLg4H6temH8eT5pJ7yISb74syRTg==
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr267554845e9.1.1798411628982;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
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
Subject: [PATCH 5/7] PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
Date: Sun, 27 Dec 2026 22:46:56 +0000
Message-ID: <20261227224658.152862-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The HW manual states that no transaction may be initiated from the AXI
side while PCI_RC_PCSTAT1.STATE_VC0_NEGOTIATION_PENDING is set, and that
software has to check that both this bit and DL_Down Status are 0 before
using the link.

The driver only waits for DL_Down Status to clear before it starts
issuing config requests. Wait for VC0 flow control initialization to
complete as well.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 551206bbb153..0a2aa710fdb1 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -103,6 +103,7 @@
 
 #define RZG3S_PCI_PCSTAT1			0x408
 #define RZG3S_PCI_PCSTAT1_LTSSM_STATE		GENMASK(14, 10)
+#define RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING	BIT(1)
 #define RZG3S_PCI_PCSTAT1_DL_DOWN_STS		BIT(0)
 
 #define RZG3S_PCI_PCCTRL2			0x410
@@ -1517,9 +1518,15 @@ rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
 	if (ret)
 		goto teardown_irqdomain;
 
-	/* Wait for link up */
+	/*
+	 * According to the RZ/G3S HW manual (Rev.1.10, section 34.3.1.35 PCIe
+	 * Core Status 1 Registers) no transaction must be initiated from the
+	 * AXI side until the RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING and
+	 * RZG3S_PCI_PCSTAT1_DL_DOWN_STS bits are cleared.
+	 */
 	ret = readl_poll_timeout(host->axi + RZG3S_PCI_PCSTAT1, val,
-				 !(val & RZG3S_PCI_PCSTAT1_DL_DOWN_STS),
+				 !(val & (RZG3S_PCI_PCSTAT1_DL_DOWN_STS |
+					  RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING)),
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI,
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI *
 				 PCIE_LINK_WAIT_MAX_RETRIES);
-- 
2.56.1

