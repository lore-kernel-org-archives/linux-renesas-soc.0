Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118810;
	b=DqNXggLIYD3vOiqVA72qzPey+iO67nX11cVxtSQxF1/iYuIqMTNMU7DNEuFZE7W+L/TS
	 M6eYFrAEBiiFDq2eyOuqB5CGchjzY3P6zK5gfn9KmmcexKhxTuxKz9DzFF6ppV5P0MBFb
	 GR4lX+eFTqNxjsBpuRiLreiri1xf9vPi21sOUWKsja2Tt/4gGilRJQY4bn2+PJW7iXRPk
	 HxX33Ew+utb6KkZmk5sEsYTJw4i8PY0akDWY1Ct8Kmls0GcaP+O7JAdAh6S37adpulyIY
	 p1EsYo+Vb8IbMVFagR3gYdQSR14/ACk28pwZFglSjF/Rq2jFk5oEG/lHndCtt9xLxJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118810;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1KQ7NGMrp+Z2YIwDVQzDipascQOhOQ1BIvkaEvhv/s=;
	b=C3IZ8ZcZ4O8cT5oNKP8bhnOv70JLJog3LYsBLcpxWltdy+MqzmDkyg8HjcuPv0Bjw4WA
	 X31hpyxJ/jXlgkIGTVEA8TQ0WN7ivHgE1T68hgA6CuZ8V84hIO79hyEkrmMjjbIm6cunJ
	 rTHlNBPE0CPTwJ8uRq7JQ/SPzdksWFaGod3UGXipsY7VcOs6xzLiP9yjRaD+3KblzAIio
	 1qfml0rnlWbZCwCiSJDCpHdQ3leMdBWAilunSjVPUB8JAqRTiQpbFk9I95TZ+E2p1aptD
	 5dsC4RvSEJf4eOIsRB+dvo+UJEbFAVk0KQaI0cwVEQNNoI0L8hJevwKlfS+ZO5T31ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=VpDjwTwj;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F68606A32F
	for <linux-renesas-soc@vger.kernel.org>; Tue,  1 Dec 2026 09:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=VpDjwTwj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=w1KQ7NGMrp+Z2Y
	IwDVQzDipascQOhOQ1BIvkaEvhv/s=; b=VpDjwTwj+dPtuVbI4Q0s458W2ZYdQG
	Rjn2F3D/3Eg9/cJoAwPUdHDuHefaqf8SD/cTpig9iy1gvA54zrQKNedv+NHLIRHY
	RGLrgGpqfrb9t1ixA0H2FoZ9oS/ot7EPKDaoQyaCU5F5dP3vnu0g6RWAk57w+4nR
	8LRfHdR3mgS8+KJ9H/P82ZBMmm3SPIPeRd7btBk84CnnNcuCCF5ertVr8vW4iZgf
	D4aPDEa+3DtsVGLovDd4MtV7kBaQ6xtwEF7WrkAlKATTYJ00voFrIy1y49bLo1DZ
	kSYGtJxXVTtawrWkYc8VLgPABqNeIZx4IoKZLcxyVdEcup12BdoDMs9A==
Received: (qmail 218326 invoked from network); 1 Dec 2026 10:53:16 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 10:53:16 +0100
X-UD-Smtp-Session: l3s3148p1@jRHHfo9hXLEujnuD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-i3c@lists.infradead.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Subject: [PATCH 0/2] i3c: renesas: add R-Car Gen5 support
Date: Tue,  1 Dec 2026 10:52:57 +0100
Message-ID: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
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

Here are the driver changes to make I3C work on R-Car Gen5 based SoCs.
Details can be found in the patch descriptions. A complete branch for
testing on the Ironhide board is here:

git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git renesas/x5h/i3c-experimental

Looking forward to comments!

Happy hacking.


Wolfram Sang (2):
  dt-bindings: i3c: renesas,i3c: add R-Car Gen 5 support
  i3c: renesas: add R-Car Gen5 support

 .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
 drivers/i3c/master/renesas-i3c.c              |  84 ++++++++++++--
 2 files changed, 147 insertions(+), 45 deletions(-)

-- 
2.53.0

