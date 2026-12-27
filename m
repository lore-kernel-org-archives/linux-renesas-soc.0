Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411627;
	b=k9ZH2z1A1BZqcSp/kD+jFcL9m9V22OW+EpGoFFRgvMJHJzt+xkk5NFYrvZ73lF3Filuf
	 j3QmCUO8Iyp4hDYqJP/RKbaT0oNQw/zWHJFOvsQDKjI2VAyD9T/v6Mm7+FFhZYZBkK5zq
	 luFcRDfULOKz2TNbjUIl8tqVPYp/QGvvANAYuSskZebV6MX1KO4yMJr5NdWfLbpSiHWPb
	 gt0PD633NG69m84EOnEIG3ub/I5au4GUe+TyVIi8AmNtQrbIkr6DNsWOM6zNt+SExgtbP
	 e8qit6hEwdzsiNy+CUIp7svaOG+KGOf2BDLry1eh2UTP8WnGX0XHyDQcpjaRu8Twraw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
	b=ndqhp9KdB5/Nc+ict7FsMjkDBmKjOVUy2n+jii5+Z10S7Ued7WMVhsgVqK0u2N0ZJUqW
	 AS2++Z60USAiHw2XkWwMqYRlM32dQVz4tzCHhf7lwdbWUk5jIQiSmSppgV3ZXCfKNpPDC
	 5cDFP35GX135Od6FeLOzy95wffvF6X1jPXmGrmDWNA1nRwNXpr7rNf4yQdSDMudwcDq9Y
	 sTtL6Tyxy7Bq7mRe9B8X8VMhoaHO3eJxLsHZvrbCTMMm/zcuSc18dzWyHRHeF4vRkOGvt
	 8kL8ZL2M2I3PjD8DKZtKd+ryv3hCwAVrZWUMP4gAVcI9rMs8EbjbGpw2/MjNQTgHxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oYUX3yZ/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D1A606A32A
	for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 22:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D1A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYUX3yZ/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so976245e9.2
        for <linux-renesas-soc@vger.kernel.org>; Sun, 27 Dec 2026 14:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411625; x=1799016425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
        b=oYUX3yZ/UIt18Dp8Z0pDUaugXFXte/Wjk4XrjFKXLntPZaI2gK2Ru+cHgDBrGPiuCg
         bNfsFbIsQ/x5pY2tBUQV3mpePBpgomezTMTg+9ahifnCknBLInnmVX79Uum6fPpNfJoB
         xKgnoY+Hme4yYfloBhsUsUK837JncICMEhozwQUBAv1Di341fQ+42ww12Nq6ouqVP8Z0
         FAzwveDaKIf+JcKZ/u8dIYYpKX9qfwlFU5sDTEIaaG15RImYwWrUKfZxin8aDJQpmdcb
         h4m5jAv5VGUiBZs4xrxRxzK0uVxr9aoKSbBSCFJGGgAYzM7Xn1KmrcNcs1V0B4ifP64W
         kDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411625; x=1799016425;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
        b=SofCKTxh5elDfdDxJ64D8sOVlUJkC7140KSJ3LCUDXk2Y9h571UHAlCLzGHXYONS4R
         TYKPjXNG8pFaFm0MGnWJIeESjScX+g78f6LrniC759lDmOEzEltQ4HMAdKUWUNSapYh+
         56MD/prrZ5L26tS07LmS/zUQZQQOS6vQjF3oVUahjf3drSrgsmoqO01c3D3DrvWkmKnG
         WJXx73Lyr9GINjmxLbEGpolRlDRQyaNSGLyXFWBRh/n7Q0ZWvLRxe30WnIc4wIEL/6mt
         AKmPOlYoLexaEX+J4nlF0ZV+Nmg8Fo53dbivIKBnWTrXtaqNFrWPEexli2h2F8rNSBmi
         0fYA==
X-Gm-Message-State: AB4q+uGKkpnu+BG8lRAwC9IXeFch3pqSK3rn6wnjPjyXyjqzCmchf/PW
	mt2zoIlemC6y+68jWGiLibnVjxThu96bDLHJOkkCVsHpua0c1ZY88gM4
X-Gm-Gg: AZFdTZczQ87oEF8i3gjzSKecFnxIVRNu3Vc+t8c1kebiZymRKvs7kd92lTDwdIqYQx/
	We4svsb8gdTKUZLIpbtxxcwTHCGRSmLsy6AQ90vz0CbW2gd1OmbcIguN8KQtYm4v9lKtxUH0b9p
	wUJF1RPm4fiYGHejZQLa20IAZO/ABoGlHs2NOfAGdDVlFrkaCn/SMBQpjTNstyRqyt8VMxQxzHn
	vmBhHwAqTUYIGNCDHobJSOW/F3f26RpJ6m4n0jlbgO0M/2MNtISV4yaa6WHK5p/zs23FlCbVndG
	ykI9DVnnnmAgt0qhry7bOoRXzNSx/CjAmn9lx0xCrJVrtZgMv1V7xCiJHJHrsC/NFnyXWBztG7f
	/eQA/TQOSSyhorxj9IqMBQhfgrC3x76zcN/VVEl5kVYW/dwtSXqqecdMCLQdq+EZkhiFqvm+UEw
	+HBRJ0eAL0BXXH0mkhlio8OiipqlgRVqpjdxh8rjpX9/IwvWC+Qbdjw3PmNDzcAIOXfyxQmHzeo
	bVtCqaPBN2a6u/qvRS9yH220T4nbCzfKmTxYAnubFM3V7o9Hwii/tLHnrVKN/O/Igz/gBXxbJ9L
	SfNwiybFq+na2RJzT64nBzfZ7Opmq1S6WrqG/O2PLoNOqItaYldyS6+bfGFOX6lZfw5JZrlLUMX
	JXwjYvcVrVfzXY9Hj/2fgIeEdTJd0kaRdOF46plwEOvyAwyD8oOcB5h4cRv/RTUjo2c0mkrgxzJ
	i1lEmzgSq/PG7Er7q92yxu8Z1BYlmnEg==
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr185787725e9.1.1798411624557;
        Sun, 27 Dec 2026 14:47:04 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:04 -0800 (PST)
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
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/7] PCI: rzg3s-host: Hardware init, link-up, and MSI fixes
Date: Sun, 27 Dec 2026 22:46:51 +0000
Message-ID: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

Hi all,

This series fixes missing initialization steps, link-up handling, and
MSI scaling in the Renesas RZ/G3S PCIe host driver:
 - Patches 1-4 and 6 apply required RZ/G3E and RZ/V2H(P) equalization
and PHY settings (EQ_AUTONOMOUS, 8.0 GT/s LEQCTL presets, RZ/G3E
XCFGD10, and the 250000 PCLK RxEval wait time).
 - Patch 5 waits for STATE_VC0_NEGOTIATION_PENDING alongside DL_Down
Status before issuing config requests at link up.
 - Patch 7 enables all 16 MSI receive groups on RZ/G3E and RZ/V2H(P)
(512 MSIs) while polling only groups with active allocations.

Cheers,
Prabhakar

Lad Prabhakar (7):
  PCI: rzg3s-host: Enable autonomous equalization
  PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
  PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
  PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
  PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
  PCI: rzg3s-host: Program equalization RxEval wait time
  PCI: rzg3s-host: Support multiple MSI receive register groups

 drivers/pci/controller/pcie-rzg3s-host.c | 264 +++++++++++++++++++----
 1 file changed, 217 insertions(+), 47 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

