Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896876;
	b=V278Th9HfsuqFOqEICDK3IakyvP9dnzzA6/D9bLFbe+AAbQBdvnnsQ+pVVkR06krebiB
	 emHbsUIZbZsKZAKkLFuNBGB5F43Hpdt6TqLwezbcSkntWWx97N9ZD6bZFdaAPOaL6ORYA
	 fSsSJZ0RuAsqUDFyjof7l6EDr3bETqA2kzsPVMgMWgQCySBEwfitbA11QOSfcHs6PCgdb
	 FpTIQ79n1dveDbyzyiaZPq2LRcsa4A7uuIEVLdbedb7VCI8I8iYVxZZnHnSl8a3+Ay0dt
	 XMIGmhzTMRflqum6mRZaX/WDtWCLccJb9iuIhs8V3aEfSiQVi6uQs1lM6lM8gI9umMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896876;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=WurOxumVLcROZ24LHT+2zuNB2i3G30g4Xu66M5/lFg4=;
	b=XRhoCAaataPq8i6m7DBHIYUUf0AyQnGhAGWVpUOeMdSNKUWdoFsTi/mmF0J/fOfXeN1w
	 2QA1v9W0d+lWAtXfyq0Dea9H8JU5BwiRmcFRl6ju1pGVovjk6WBEpz4EKt8466zkNIjmj
	 yF5NH2aKCJND/fR2Rmic9DZezsP2dKLA2pLdEqcX+ZwUE75R50HSkG4EVW9q0X8+Ai03n
	 7HmgJh0wNdJpFWTVQ5P2ghSzsuK9MFL7EsW3Py52fAElPWGnH6RK8FwX+n8oZclk03WPr
	 ckZg4TQ8SsBsoKpNUis6pmDy+pdK35P6jS9YIz3GFap+foARtzjiQx6/D4Jt7PE/Amg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9422606A327
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 10:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9422606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0eRr065767
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:40 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:40 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:40 +0800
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
Subject: [PATCH v3 09/16] cache: andes_llcache: write the full physical address for CCTL
Date: Thu, 10 Dec 2026 18:00:01 +0800
Message-ID: <20261210100008.3628967-10-randolph@andestech.com>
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
X-MAIL:Atcsqr.andestech.com 6BAA0eRr065767

From: Mina Hui-Min Chou <minachou@andestech.com>

The CCTL access line registers are 64 bits wide and hold the physical
address for PA-type CCTL operations, but the driver writes them with
writel(). On RV64, a physical address above 4 GiB loses its upper 32
bits, and the LLC operates on the wrong line.

Write the register with writeq(), using the lo-hi helper on RV32, so
that the whole physical address is always written.

RZ/Five has its DRAM below 4 GiB, so it is not affected. QiLai has its
DRAM at 16 GiB and needs this change before it can use the driver.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 drivers/cache/andes_llcache.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cache/andes_llcache.c b/drivers/cache/andes_llcache.c
index 003c7e5ef2ec..117e2fba474b 100644
--- a/drivers/cache/andes_llcache.c
+++ b/drivers/cache/andes_llcache.c
@@ -8,6 +8,7 @@
 #include <linux/cacheflush.h>
 #include <linux/cacheinfo.h>
 #include <linux/dma-direction.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/soc/andes/csr.h>
@@ -72,7 +73,8 @@ static void andes_cpu_cache_operation(unsigned long start, unsigned long end,
 		csr_write(ANDES_CSR_UCCTLCOMMAND, l1_op);
 
 		pa = virt_to_phys((void *)start);
-		writel(pa, base + ANDES_LLC_REG_CCTL_ACC_OFFSET_BY_CORE(mhartid));
+		/* The access line register is 64 bits; written lo-hi on RV32 */
+		writeq(pa, base + ANDES_LLC_REG_CCTL_ACC_OFFSET_BY_CORE(mhartid));
 		writel(llc_op, base + ANDES_LLC_REG_CCTL_CMD_OFFSET_BY_CORE(mhartid));
 		while ((andes_cpu_llc_get_cctl_status() &
 			ANDES_LLC_CCTL_STATUS_MASK_BY_CORE(mhartid)) !=
-- 
2.34.1

