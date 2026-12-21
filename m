Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847473;
	b=z+GzzWYXHmkharOOrpHZw/Mk6Z0QNi2V4qBPu/VIcjYKsgG5fUyd1GYAbjMDAO1CxXtd
	 GnYuuz7O/71slyaGlPxWjndp9faIyZsxp9zB2kJILMHlD8zCTSoaH7128RtDKlhFuWwRN
	 HW35mWc4G3wdjqbP7481yUsdfRa1oMW5OcvdPqiUeST+DgMlpP3tglU1J39OE1tWK+ZO7
	 wqzQlH9YWjppdcB4OPOgRjn3NXudAt+LbuXAI/0YHM1EJS3nmsX/WCfVgo8E//FPx4A5G
	 0RgnmDrEyeJm31u87wXqUNgsYi6j+4mpzYmek9kgAXdkNYXQi/60Xrg7yQk6nxoYQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847473;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K8wJDezdJo6CAGBMZZLTS3vgrHNp60LEK/cntleqrnE=;
	b=aZov4ZazFrF+EouWdvCXhdYqOynRVlYPM7P91qC9xDGw0/OkdW11Xj2hgTGC8UBAKdax
	 ozxR9QlQchctTRqrIqVRTzeO6q/O+wpGjrByUVHmWoqexOGcEpvQWk3jLkjHftZOilIgh
	 qiuQzS1gRE9ZMdpUUaUCxPth0owGErsx3sNGO57AhBBU/I6LkW3GdVjIdaJSXGPSFFTJs
	 E5zxu+J0i9pMDRK8xq/mwkr3LXrvuQqSrfUIHH4a1s1igj45E/ce/Mvcg9/28n3NM07Xe
	 OoUBcCMdS823rQhqTyZDTLWmfIrqM5B1sfb6vNft53ZUN+8s7+U/oLU3bkY4E+vye/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G2tCQfO2;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89428606A335
	for <linux-renesas-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89428606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=G2tCQfO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=K8wJDezdJo6CAG
	BMZZLTS3vgrHNp60LEK/cntleqrnE=; b=G2tCQfO2UiMKOP1Jm2z5DTFRZ+w3+Z
	S8aceC8x2cqqnpKpDFM2EZx6L6EU8Rql88T1Dkff9f1z4lgbfkNEB4FlgC4sQVDo
	qNdhutpKM+AGU+kjMQgFNzCFhqjo03VCgPD570TVcNPLF7M30EUsbii1og8c5JIp
	ggPoGG6ikjTAp2RESNF67IKeWayGIV9u54E7qeaDShoV26owvEZeR8tmaoiTJ6fo
	jXVrMMNJiXBTPLfWkJ/IDGS0dhKXMc7/BTtMjgtQ2lM9YhJasJQqvt7POda5OO3D
	3JklkA/15FJQ+6iRLSUV/okewa9gFfrKOQ1zYPSmQCIDHUJyrPiGkLaw==
Received: (qmail 1348822 invoked from network); 21 Dec 2026 11:04:26 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 21 Dec 2026 11:04:26 +0100
X-UD-Smtp-Session: l3s3148p1@iPGc+yFjxugujnsD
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
Subject: [PATCH v4 0/2] watchdog: renesas_wdt: add support for R-Car X5H and Gen5 SoCs
Date: Mon, 21 Dec 2026 11:04:23 +0100
Message-ID: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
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

Change since v3:
* add reset-else branch for older SoCs (Conor)

Gen5 describes a second reset, so update the binding description. The
resets are currently not used in the driver itself, so its change is
minimal for now.

Tested on a Ironhide board (R-Car X5H) and DT checks pass here.


Wolfram Sang (2):
  dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
  watchdog: renesas_wdt: Add R-Car Gen5 support

 .../bindings/watchdog/renesas,wdt.yaml        | 35 ++++++++++++++++++-
 drivers/watchdog/renesas_wdt.c                |  1 +
 2 files changed, 35 insertions(+), 1 deletion(-)

-- 
2.53.0

