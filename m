Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439116;
	b=TW2ZdwR4yYU86Dqo/fx5mJMSba84xHaDkYcuR+i5eeA++h1O9mPafxFizTuvRj/zPDby
	 izyvfs7jBfr0hLQ17q6l6vYtBJ06jDtbmWK8k6QU4Gh/zry7uyOHV822MGHgt57pVDWmN
	 scwAOTaMg0rIbKxykJ4uw+1YDTX+K+mCHLbqE2eYIgBd/F3LzWhs7jIg7CU6aM9uEC1fr
	 hMljqQ9M9Sb71OkCDP7K/vTq9zOGjjyMyE7M45OF6PCsERg4cJOwVj52hlhNPKkmiq1fj
	 R4K+9GJHpGhQVFg2mMnaaTAV5rDVSH4TOh4QCbRdGxo2UUxiRHDZPBb7DgmREx9BqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sv3btmf2WdIE2fLV5ToGuLy0A3MFLLFrE56KJGDpLbY=;
	b=bn0+qoYeBdEoN/KBRiN5hTFW9Crvwlu/jop0HeOGo24BvlQU66irQ49VPgzynVIxLNbq
	 K5sjDwN6vhZnhFE/6ocxlZk9QYcV4sZAWFPyvxD5qXca/9bk6bqzYia0yxpEiiDR1+FXm
	 j0EgiUQICuNSBeXX7Y0Rzmyn91lmNgp3/ollB99ZIO3PSlaWSHhKEN8w1XsJeH8ul9ODW
	 nn66hayHpTqvu0AoQA7g8ecAMBsAqPaKZy4im+QHTEnu4arQbREixkOybHtQKI5xbnPSv
	 tLLjCkcoLIefpqjFlMWy0hoMDXEw2la1LoNkLQ1cEElu5JIVPKz4NDDr3hRf2nVO+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LZ+qJNA4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFC7606A32E
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFC7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LZ+qJNA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=sv3btmf2WdIE2f
	LV5ToGuLy0A3MFLLFrE56KJGDpLbY=; b=LZ+qJNA4WXBD/pdGczKe6U7NZJOS+q
	vdl2gg24JzgD9AZnO0WSzYcXSmtTtVd4Y+79D8O0w+l3biWiAXuo1vaV7E5wh1DK
	JAeTx+4bb13A4b9xpfpO3Tw/SmgX1GBzgHGTpJG5ppUMykCC3hGoOC5r1hLnL9qF
	ny9D43CxJq/LA/PGshnrDFqzN4VRHCyQK04/Z/XgI0vviB6z9li8aiulvFItQvBh
	vpQAu2dN9f1r5cuKLBaBkK2OIXxbMPtXblTVaaYnePw8Ac9EmcAuMeVDdhRLMRL6
	Ty4cZAYxx6cH1WsDq7SzHTevug4pFTU9X+PAcAG5MK8s4XHPHaEkLigA==
Received: (qmail 1113788 invoked from network); 16 Dec 2026 17:38:30 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 17:38:30 +0100
X-UD-Smtp-Session: l3s3148p1@d5Go58JiKKgujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: [PATCH v2 0/2] watchdog: renesas_wwdt: add support for R-Car X5H and Gen5 SoCs
Date: Wed, 16 Dec 2026 17:38:20 +0100
Message-ID: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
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

Gen5 describes a second reset but only one clock and interrupt, so
update the binding description. The driver needs to be adapted to deal
with one interrupt only. Changes are described in the patch
descriptions.

Tested on a Ironhide board (R-Car X5H). Regression tested on a
SparrowHawk (R-Car V4H).


Wolfram Sang (2):
  dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
  watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
 drivers/watchdog/renesas_wwdt.c               | 22 +++++++++--
 2 files changed, 56 insertions(+), 3 deletions(-)

-- 
2.53.0

