Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896918;
	b=DQptbOUxPevoQui7w0Lt77Edg+ph8gi1sJ5TPZcw5GX0+TDL2sOUrHqyHYxKSoMV5Vzc
	 JNVgxa2CudJTKuVdmz0zlUjPVFMPb8BPgtpwTp04FyfPqpRjMVTGArNG2YKX0VYjJMUGG
	 AjIiq4ceK5Cp5xekMQVBkpDuYkHcltE9pinS9td6ldkzp43HFBOSEWgZBFZYeSu7XSVG2
	 KQIJ2uqNJs1NpBlHSOKulRGj/3IaZlOAlPfNKQuApEvGGydI3GFo9spJr5Npspg7EMUFw
	 SuJtShvDyisgVKS9OYcotpsXMG17Cm0a2RdF2QHnpjYViujTPc/eNxmVdzC1jTpvCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896918;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=sd8j4hiHydV6GIKI7w1hvoPPnTSKE15rAJbTTiWI93M=;
	b=y/F/nBj7G4MTpAGYHwNgA2aoEMU+nyoA4uLWfB2cJqawXgAyPvg7d/C4LuDnndjZzdUn
	 x0j6oPM1HpYPfoWSr6mZCzDANpzr4FVAjjt+ETGep0/p3jT3E4EIrFDOlPTJyS/fxe1q1
	 ypq5oc0Qocu9KZBSjr4j8hEga4i/mbG/yfPo92wEeAGN5UmmfgVtWlbFQvxqOUpsbzYhR
	 D+V4/fEk4wOa0cC2E/2TcsZdUXNQeEzdsZE3ecic++dGe4aLLK1A7toi0YeEnBb3t4azD
	 BLPZ3oMSFONZHDvlOFqw6iIMswUtjDci3/5SKpckIHhaKjbiEuVzd3bkjbgx1pQ9sTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A84606A6AA
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 10:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A84606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0flt065771
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:41 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:41 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Mina Hui-Min Chou <minachou@andestech.com>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 13/16] riscv: errata: andes: allow ERRATA_ANDES_CMO on all Andes SoCs
Date: Thu, 10 Dec 2026 18:00:05 +0800
Message-ID: <20261210100008.3628967-14-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100008.3628967-1-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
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
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BAA0flt065771

From: Mina Hui-Min Chou <minachou@andestech.com>

ERRATA_ANDES_CMO depends on ARCH_R9A07G043, so it can only be enabled
for RZ/Five, although other Andes SoCs, such as those using the A27L2,
need it too.

Drop the dependency, and select ANDES_LLCACHE and CACHEMAINT_FOR_DMA
from ERRATA_ANDES_CMO instead of ARCH_R9A07G043, so that the errata
always comes with its cache driver.

As ERRATA_ANDES_CMO is default y, it is now also enabled in the riscv
defconfig. It only acts on Andes cores, so other platforms are not
affected.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/Kconfig.errata   | 4 +++-
 drivers/soc/renesas/Kconfig | 2 --
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 4f77b3c6d7fd..3c43e065aa01 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -12,7 +12,9 @@ config ERRATA_ANDES
 
 config ERRATA_ANDES_CMO
 	bool "Apply Andes cache management errata"
-	depends on ERRATA_ANDES && ARCH_R9A07G043
+	depends on ERRATA_ANDES
+	select ANDES_LLCACHE
+	select CACHEMAINT_FOR_DMA
 	select RISCV_DMA_NONCOHERENT
 	default y
 	help
diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0649bd03bbce..1cdc6347e879 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -464,8 +464,6 @@ config ARCH_R9A07G043
 	depends on !RISCV_ISA_ZICBOM
 	depends on RISCV_SBI
 	select ARCH_RZG2L
-	select ANDES_LLCACHE
-	select CACHEMAINT_FOR_DMA
 	select DMA_GLOBAL_POOL
 	select ERRATA_ANDES
 	select ERRATA_ANDES_CMO
-- 
2.34.1

