Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896857;
	b=UMC6eUmgvxyavTwcjsgt9h9DEorAr7ftfFNq9Fi1uAB5SZwmt9YI892e92TLTKb5+N1i
	 fc9kcGWGYNXU4pOoP5INEchaRlarWbHjJ8NucZeKsqxJ+mFFnPnHTTts2kFCwZRYZdwrB
	 Oh7mBbVWwSJtJoFNCHbh8arlFEVu1w2GLb4SLVOn0UX9cQr5GyYLUSQYjukM6o01lt8TC
	 gwE5ef5H8Izo2iW+gZBb09TW8JTuIYz/ZcLzB1Kp4jYZKDQ5c12VZRB3x1uxMjPYGDxwJ
	 K/h1f1dXMBpDzTiJwExNBw0alTAy8FuaYbhJkNGYQhYOa9H8hJE2mpNXMbVCpkljvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896857;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-DKIM-Results:
	 X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=Rb5Js8vHWnNyVT894xrj1TkG1HjZd5q0CmDnznVkBtA=;
	b=uid0aMQLRN/ToHZAigwYAxEp2GMei0EsrpyrDSCHRrRs+kXz/IbXVp1J9xK9nATpzGMS
	 U/1is1GZJvew75tYAyETW4GiQZEtsZ08ndSArHtwEprpq5ld9Bljzx528yGybP5d9Z9j7
	 MLwUwmwkoZb68VXb3RLNE6E872gDEbPifmqFhLfmUoIr36oqU1zknxEQwY0XJ6aAqDsKT
	 QJMA+ztP1lAu6LWyc+XQfFDx+FBbCzmVrb26xrOAsLSfLqhjHexDZsDya0w1HC6cYrF7s
	 gkagtNpLcXLAe3BqUet9cRnseDRUyJInlC5cNFZHpjn8z78t5/ild6y6dC196JPA/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CAD606A327
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 10:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CAD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0dFq065760
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:39 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:39 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:39 +0800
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
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 00/16] riscv: andes: make the LLC driver and cache errata generic
Date: Thu, 10 Dec 2026 17:59:52 +0800
Message-ID: <20261210100008.3628967-1-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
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
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BAA0dFq065760

Mina has handed this series over to me during her long vacation, so I
am sending v3. Her patches keep her as the author, and she stays the
maintainer of the driver.

This series turns the AX45MP L2 cache driver into a driver for the last
level cache (LLC) of Andes cores in general, and lets the Andes cache
errata run on all Andes SoCs. RZ/Five behaves as before.

The Allwinner V821 needs this series, as its A27L2 core has neither
IOCP nor Zicbom.

Each patch builds without warnings with W=1 for RV64 (defconfig with
RZ/Five enabled) and RV32 (rv32_defconfig with the driver enabled).

I prepared v3 with the help of the Claude AI coding assistant.

v3:
- drop the A27L2 CPU compatible, it has been applied
- drop the binding patches and the andestech,llcache compatible, other
  Andes cores can use andestech,ax45mp-cache as their fallback since
  their LLC has the same programming interface
- drop the ANDES_LLCACHE and CACHEMAINT_FOR_DMA selects from
  ARCH_R9A07G043, ERRATA_ANDES_CMO selects them now
- explain in the commit message why non-coherent DMA is marked as
  supported on every Andes core without Zicbom
- update the riscv_cbom_block_size comment in the errata in the patch
  that gives the value its meaning
- probe the errata through an errata list with generic names, so the
  next erratum needs no rename
- check for RZ/Five with of_machine_is_compatible() only, instead of the
  AX45MP marchid, mimpid and ARCH_R9A07G043
- patch 4: use the ANDES_CSR_ prefix, as linux/soc/andes/irq.h does
- patch 10: don't report a missing LLC node as an error on platforms
  that don't need the driver, warn when the errata needs the CCTL ops
  but no LLC node is available, and name the riscv_cbom_block_size
  marker with helpers in include/linux/soc/andes/cache.h
- patch 11: don't register the cache ops when a hart has no CCTL
  registers
- patch 12: add linux-riscv and include/linux/soc/andes/cache.h to the
  MAINTAINERS entry

v2: https://lore.kernel.org/all/20261113071143.1446167-1-minachou@andestech.com/
v1: https://lore.kernel.org/all/20260330102724.1012470-1-minachou@andestech.com/

Mina Hui-Min Chou (16):
  cache: ax45mp_cache: use __initconst for ax45mp_cmo_ops
  cache: ax45mp_cache: rename AX45MP-specific identifiers to generic
    ANDES
  cache: ax45mp_cache: rename L2 identifiers to LLC
  cache: ax45mp_cache: add shared header for Andes CSRs
  cache: ax45mp_cache: standardize macro naming for LLC and L1D
    registers
  cache: ax45mp_cache: rename ax45mp_cache.c to andes_llcache.c
  cache: andes_llcache: clean up cache inv/wback functions
  cache: andes_llcache: use u32 and fix the cache-line-size error
    message
  cache: andes_llcache: write the full physical address for CCTL
  cache: andes_llcache: register cache ops only when the errata needs
    them
  cache: andes_llcache: use the hart ID to index the CCTL registers
  MAINTAINERS: Add maintainer for Andes cache driver
  riscv: errata: andes: allow ERRATA_ANDES_CMO on all Andes SoCs
  riscv: errata: andes: generalize cache errata for Andes cores
  riscv: errata: andes: probe errata through an errata list
  riscv: errata: andes: limit the IOCP workaround to RZ/Five

 MAINTAINERS                                  |   9 +
 arch/riscv/Kconfig.errata                    |   6 +-
 arch/riscv/errata/andes/errata.c             |  90 ++++++--
 arch/riscv/include/asm/errata_list_vendors.h |   2 +-
 drivers/cache/Kconfig                        |   9 +-
 drivers/cache/Makefile                       |   2 +-
 drivers/cache/andes_llcache.c                | 227 +++++++++++++++++++
 drivers/cache/ax45mp_cache.c                 | 217 ------------------
 drivers/soc/renesas/Kconfig                  |   2 -
 include/linux/soc/andes/cache.h              |  27 +++
 include/linux/soc/andes/csr.h                |  12 +
 11 files changed, 360 insertions(+), 243 deletions(-)
 create mode 100644 drivers/cache/andes_llcache.c
 delete mode 100644 drivers/cache/ax45mp_cache.c
 create mode 100644 include/linux/soc/andes/cache.h
 create mode 100644 include/linux/soc/andes/csr.h


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.34.1

