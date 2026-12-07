Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634700;
	b=dEpAkNYFDUnYby2BfaPH2aHyoGst5jd0akEqhxxEbCFiKjpE3fw8cguIxHUr0E6jLlkU
	 7WhRwaVEw0SAMe7yFLv4eKxVjg1Fiv20RJbz9gDPa0WyqzDf9Hx820/+YzUTX4ik9ce0a
	 H2PWwMwlUXSm83u8IlZjLnIgiKaSn6FnEHqtBZGziYEjpvE9hLGZTiP0Ssu1ZM9K+23Dc
	 N4c6Sj1am2McpF5IiISQnGyCTxk2r/3ISPmOkvptSt0pQAt9A2y/ULZgmJ9Ys8SMyS8d6
	 x8xp4dfm1ZsUxMJJ8JfcmRhWH0MaeGiFpTAyupSwaSUNAjDmZTY+YzeFXsReo6GB6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634700;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EZMidlWYdtQS6+Vw0nPiniZVkC1bZGJqhxe7/uoXjsg=;
	b=aDTInokt9Mh7PkTfG32MtK6d/Rlhnbxco6IVsvHlLAYv9ygSWRMxn7VW5ZE+jFqNQIUh
	 X6xetH9a7lhv9j5h9nihWMOoX03rFdQwwMuOjoMPETCzb899F7sZ/0zWZIsUfvnip140C
	 hfkf5gF5bRNqAGGLT71bV78VtmOomaJ380StBtt959CIz6jeesfh3TjAzIbBNuZuPDU+2
	 U8oMbAXnbGYkipqK8xpTqOukKjFMwTYP6L8x0SGjH/gNFg86uVFqbkbeRBJcXBWki7XZm
	 A+5DLip03q8xk1lL/A+eQDuVv7LtyaLmGGG/jEQpe002kPap7+FHPyqqE3mSJZ1q/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="BAk7TO/Q";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122C7606A31F
	for <linux-renesas-soc@vger.kernel.org>; Mon,  7 Dec 2026 09:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BAk7TO/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=EZMidlWYdtQS6+
	Vw0nPiniZVkC1bZGJqhxe7/uoXjsg=; b=BAk7TO/Q2UaQvwFtec2hAhDlk5Y0lq
	5mufCDH3qSwIW1ATLmLuR6g/rIXmGC/mXzZXMt7uXRhQlHrQ/LOWlekysQO5HDh2
	wo5eHRrcWu+ltzJ79eZP+0Y5rAi4IrP0r7Il/lxwVLwqaremkkjeVw+8VHaPo9i8
	paMAwz5s7mKAzCHGl5sqIEO0Qj1w36AwaL3Vjt7k/2r6zYJSTUAAoHNCcNznR8Ta
	C8s1MqEXsGNJHgcJLhlUiQ6RxHkZ13DKv8bKGT5FT9gYXnnaYzJVfIxfFNMI837h
	OjFUrUAi2oLtlTMnVfVYaQu9Z82ZU3amBAJmcFVh0OJ7/o9NXme0aHjw==
Received: (qmail 1820510 invoked from network); 7 Dec 2026 10:11:36 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 10:11:36 +0100
X-UD-Smtp-Session: l3s3148p1@i9LfnAdiht8ujns0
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
Subject: [PATCH v2 0/2] watchdog: renesas_wdt: add support for R-Car X5H and Gen5 SoCs
Date: Mon,  7 Dec 2026 10:11:27 +0100
Message-ID: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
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

Changes since v1:
* added tags (Thanks, Geert and Krzysztof!)
* added commit msg to patch 2

Up to now, no further differences are known, so adding support for R-Car
X5H and Gen5 in general is pretty straightforward.

Thanks and happy hacking!


Wolfram Sang (2):
  dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
  watchdog: renesas_wdt: Add R-Car Gen5 support

 Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml | 5 +++++
 drivers/watchdog/renesas_wdt.c                              | 1 +
 2 files changed, 6 insertions(+)

-- 
2.53.0

