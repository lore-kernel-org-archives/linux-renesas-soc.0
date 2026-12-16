Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420683;
	b=nNUaqy95TP6L4eyy+M1V48TyFIFDzr57UGrWndkai4TdTpwSlGu0xVTOattkbJ0+4S1B
	 wuDWee1Ht9t9zSWTezqmGdaC5yQZRRW73rZ9HP2nU3BEhHN6EOt50P5MZNsx/TymEPrQ2
	 tc76eKj8AxBplA8CRGyy2zB2wBCwjamwicvyVUi4eXGQ+v72Gl2BCTVvYyrdMLdsdLbKV
	 mTN+WgG9Medaw1lO0HJt7l8hWpMvb8E7vk4Qli2+rkTDkjGaBpoRiTRHm2b2KVPS9GkxF
	 AF1p3VHToERinbEu0igfQzXNiPWzEISqSwx3FGwhK8hyF6U386LL1Fcbfgf4vpBMq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TsDcux9pPPZpIhyG6pPXq2Lh+b24whjmVLM6VzXdUHU=;
	b=j8jKDWQEQqnc37T7lz4OcNzDBHluLNgMhVC+3HaVDUYz0i7kHNZvT2Va7bwsMBgKh8e4
	 VWMr/7Rt1fuUhCMeN1EDxHaoXzP0+3s0ZzyYFakn8a3c3jTMtK61ONeVqK3US1UUuGtCo
	 QvGKyrSR/MZtI6AKekS3yJM7nReCttqpP+aP7GBDjf/WKEO+HL+Rma+JVshosO2MbzND6
	 +XlWHEiY8V8jDQIIcfp9lYGd/0CIr+3EO3kZw3WwvNQ4fjin/0XxTK1yEg8uNqNgTOj2f
	 zOWEh+AitfIM+w9OD1pXrmUr7HozbKEUFWvsMHXznheTIOPSc4pvgLfvcTDtxFUnjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=OcPneJmi;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1507606A321
	for <linux-renesas-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1507606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=OcPneJmi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=TsDcux9pPPZpIh
	yG6pPXq2Lh+b24whjmVLM6VzXdUHU=; b=OcPneJmiojSNQnr4i875Vyr/zGJ9BD
	pfMmvieV62Hvs5IWEoGyVxSOi99LVnurEdS6OE/SJgRxf1BIiBLDGR+hEBDmuEKT
	ZxLWBKTzYSHPrxzUJXXUy4GJo8renOA2ahPxfIMXXqfA7W/Sw9In64UFvjXFDE2x
	8opUJ0+CJtrQaGwGQWFR6UcnIat+mCgFAgzKhLhf5Y1wlSsA+gc3T0ebzc6t7Gyq
	TEwAW3A9s2dXtZq0KZ2X6DeJozIBqeLVxjXqCNsPqdiLBFo1oW/Jg3DJEUzpi4aj
	CaEdXk3sYxPo8XlRyjpOAnwvrDiGu+EbqQ2M6z5WVdFeVonIhRhhSP4g==
Received: (qmail 1024940 invoked from network); 16 Dec 2026 12:31:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:31:17 +0100
X-UD-Smtp-Session: l3s3148p1@M+r+nL5iypsujnvj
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
Subject: [PATCH 0/2] watchdog: renesas_wwdt: add support for R-Car X5H and Gen5 SoCs
Date: Wed, 16 Dec 2026 12:31:10 +0100
Message-ID: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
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
with one interrupt only.

Tested on a Ironhide board (R-Car X5H). Regression tested on a
SparrowHawk (R-Car V4H).


Wolfram Sang (2):
  dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
  watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 27 +++++++++++++++++++
 drivers/watchdog/renesas_wwdt.c               | 22 ++++++++-------
 2 files changed, 40 insertions(+), 9 deletions(-)

-- 
2.53.0

