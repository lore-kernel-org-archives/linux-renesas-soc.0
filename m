Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372410;
	b=OnrAZ+SkqfCgWz9G7lY6oqP+UpKNn0fTbRtFwVV8ge2DwzenrcMna0IdBL08dQ++lLU0
	 eQTExUSa8g4cbos0rFcrbSLt0okOEMcyRcDGG2yZPIGoAbtCaUowjcr9JvXLKwW7MqlEO
	 McwFxXMpbtTIqhFHLo1QT0ThKUJ3pgHoifgiCr1v9Uo51zVVs49Jm2QzxFHb0zWyon0fS
	 hWo4ctbAetGideWhzfsMNyHYxtuyBmmyKYlpCzePbEK815Uy6heSuLxrhNXnuU2ZmP7mO
	 my0+EdjUsUDMj/MxI8MupsF8kLj42Qs40MHX87sq8cXlOE5x7qkRmhvnU/nKpMzcM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372410;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eV79TYM17OoQt+Duue5ffMhnOu7AtX1ZAMVuKKFoZhg=;
	b=yWQSjKotdp/HWujZBTwR1lqs0kpJ3nz1zy1Q+piXxl8aF99+BQtfWv//H6PDqWs03SlH
	 /maSu9PqksYgTflNUGE0s/gOBA+/Y5IDDZkOxltawpT+VyrFu9uvvCvIRB+VAoBbBOK8w
	 GPkB3vDOnnCBM3KG710gOhBHeqHMNYJaUa1ywoFFOs9HYP1hp9uRlrBlM/Hq/o2t+xEkj
	 WEqOrjzbBOVnkd+oCJX7GVjXfi4fkwryNuMftHbwyXzYaBLGWKuiXzt2uR7SRzvydjImz
	 OJFPfhbLdj+zLErNzigWqa/A5I6V9+oruTJpjd2zuPU+PCx1MqidVpI3VjmGGWNW9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="A/xEuPIz";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A658606A32C
	for <linux-renesas-soc@vger.kernel.org>; Fri,  4 Dec 2026 08:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A658606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=A/xEuPIz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=eV79TYM17OoQt+
	Duue5ffMhnOu7AtX1ZAMVuKKFoZhg=; b=A/xEuPIz7ulRGxsll8mEa0Xg/wdCeC
	0rdBWluNu25yCxmHYJa8KLfPix/97rqL3BxS1Bhu4K6+DFdQXyRlf/7fTxGO2uE7
	bghnP1vK4jZ2AQ5GbXo5Sp4ZwkH0svqCVNx/BputvFYV/jJYI9y6fPUYdxBpciqN
	cwnYYm5GSAcmb+W0L29thtK6Km7X/HQGQk5uCgbRAlaMqXWfkFWCtXGPPIJGBAm9
	YiunBiR4F4AwdU2X0rn6vIohoK9hRZ0RSpd4MilO5gpFC931ca0y6IprEUjOmApx
	h21EqJ33I+6eca1LK26jP+7hh8EgBgqy+5rRQUiRHhbMW7DTfKht7t/w==
Received: (qmail 622696 invoked from network); 4 Dec 2026 09:20:04 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 4 Dec 2026 09:20:04 +0100
X-UD-Smtp-Session: l3s3148p1@wOsKi8phmLIujnsU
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
Subject: [PATCH 0/2] watchdog: renesas: add support for R-Car X5H and Gen5 SoCs
Date: Fri,  4 Dec 2026 09:19:49 +0100
Message-ID: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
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

Up to now, no further differences are known, so adding support for R-Car
X5H and Gen5 in general is pretty straightforward.

An internal RFC has been reviewed by Geert already. As it is good
practice to give tags publicly, I left them out now.

Thanks and happy hacking!


Wolfram Sang (2):
  dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
  watchdog: renesas: add compatible string to support R-Car Gen5 SoCs

 Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml | 5 +++++
 drivers/watchdog/renesas_wdt.c                              | 1 +
 2 files changed, 6 insertions(+)

-- 
2.53.0

