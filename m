Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896914;
	b=c3qr9zR6Pn/b2W9BxsbsKonK82cMvXU+b6PjcFDZ1Kyai9AYloskyU7UBuw4HoZ3p4nY
	 zyJwIT2ghW2lPNPonXmVn4vRtO7WRLuVFKAaZUH68S93+Linm0GSX2DL8cQQfWNJzIdHK
	 Rxpc64P99rEfFbLAK24g9gjbu6uLk7wI0DygmUOyDlDNpI5s40HHYdG0Thk0X5Lqp1ff/
	 4rZ1oNJ5K/YPJjvsa6t/m0oxI8KNVzLku30LKu+ugKgQMkhh3nOad4y/Q99Oumbmf/Emn
	 bgiecBRaBSrSPsWM4u+z4vNjrIhqJ815hcLUW0KDSh5T8ur/JKNjIHGZcd8ENgXQTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896914;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=F5ghWvV9jrTbhprBvzZH0llySi+3dvUmpfgikZxgbyM=;
	b=NP+4obIeRFGXbU0E3PAnBjIfhyRo2I17y0KTewFALZqujsE1zhA57sEOsQa2EVTdZB1r
	 CwSVPkpWQUTw2Ffdwn7gYIMgEjWvYC4UNZ/yU1glpqo5htZjBv5d7Fci2x/drDaoonRVj
	 /ZhVLIIlfzLX44hsbWbn45y2aS0VKHIVuVGNWRmV7UZyKbzmCSasw8PUP8F2fRdN/9a2A
	 dj4H5X/LmHx9rco8FrfUKYdOkE1OqjqDTmIejAI+JEOImA0bAgTwH5V1F+8GNQXQbLwMU
	 SLqdVB6mPvXt+P7b+rVlPO9gH9/Hp0mXGygK3W4kS1x3b1rMFGpJNBafGcXJSwi5Crg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3211B606A32D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 10:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3211B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fNQ065774
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:41 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: [PATCH v3 14/16] riscv: errata: andes: generalize cache errata for Andes cores
Date: Thu, 10 Dec 2026 18:00:06 +0800
Message-ID: <20261210100008.3628967-15-randolph@andestech.com>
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
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BAA0fNQ065774

From: Mina Hui-Min Chou <minachou@andestech.com>

The Andes cache errata probe only runs on AX45MP, where it asks the
Andes SBI extension whether IOCP is missing. Other Andes cores that
need CCTL-based cache maintenance, such as the A27L2, which has
neither IOCP nor Zicbom, are skipped.

Keep the SBI-based check for AX45MP. On other Andes cores without
Zicbom, call riscv_noncoherent_supported() so that the kernel allows
non-coherent DMA. IOCP is configurable on Andes cores: a core either
has no IOCP, or has IOCP that the SoC can enable or disable, as RZ/Five
disables it. As this is up to each SoC, leave it to the devicetree
instead of checking it per core or per SoC.

This does not make any device non-coherent: only SoCs without IOCP, or
with IOCP disabled, mark their devices dma-noncoherent in the
devicetree, and the Andes LLC driver only registers the CCTL cache ops
when the devicetree describes the LLC.

Also rename the ERRATA_ANDES prompt from "Andes AX45MP errata" to
"Andes errata".

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/Kconfig.errata        | 2 +-
 arch/riscv/errata/andes/errata.c | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 3c43e065aa01..ca8e52bee497 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -1,7 +1,7 @@
 menu "CPU errata selection"
 
 config ERRATA_ANDES
-	bool "Andes AX45MP errata"
+	bool "Andes errata"
 	depends on RISCV_SBI
 	help
 	  All Andes errata Kconfig depend on this Kconfig. Disabling
diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index 015a07aef413..9840a0de9a33 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -52,11 +52,12 @@ static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigne
 
 	done = true;
 
-	if (arch_id != ANDES_AX45MP_MARCHID || impid != ANDES_AX45MP_MIMPID)
-		return;
-
-	if (!ax45mp_iocp_sw_workaround())
+	if (arch_id == ANDES_AX45MP_MARCHID && impid == ANDES_AX45MP_MIMPID) {
+		if (!ax45mp_iocp_sw_workaround())
+			return;
+	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
 		return;
+	}
 
 	/*
 	 * riscv_noncoherent_supported() needs a non-zero riscv_cbom_block_size,
-- 
2.34.1

