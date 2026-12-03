Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288926;
	b=5kTjiIYwcztV8M231higM/U5VHWv6XGsPxfdqDGzJxUOSzrTBtIF3fEpUnscd4wl0U6f
	 G4yhqsPr017SIuSQdOmFWTuwXUK8NPcJNnlL2gYW+RZVgeauy6jzS0A60BCe0nZIpNM+K
	 xLs9fCI4YbqXuQMokvbYFhKJ1CyILVM/YJdc7nsclO8agVObGleyZBdYQKXourFv7oj9y
	 MfDDDMocz6aqdf9agYhYG1DTR7tN7I7d2ZCIKth4uf/yuVwzaafN+B2kIL0DA+dY2rIBq
	 STFKJD30I2+U/Bfqfj3SatudQGIujaquElf6DLCOBy4TNTWAsGBzSElucQMLmePoCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+YVh4LPnmYdChtZzzpVNBHKZpV10BpCqn2Ys8wZZhUQ=;
	b=BqlCeFDR/dcwvQhBUSaDV41HHtnZSFrWgzvev3CQCJi/zsT+3BGQsNuak1RsUunbTyEO
	 Vh+46DTcYfY7/tGXv++tcWw6WAjA4NJMH38o4jMGMYLt0Wu1uG6HWjzUYMkBQGRFrFa4o
	 IjYMS2FNWbxOfzwPcRq1fn9SH6CIhJHElPegMLkIFm2IK30Y08k+T60wqXKGr3CE55q9e
	 T6gEDWPKpCGb2EUOrcrC969muj6QaXrA/EFR+bQs2cd5KmSlTsKV7pK2aIGfXf626vnJB
	 y+ry7Tr0jVge9nMprOUE2sWB3aFejBnTtwdKbH++fTOCrbwzoOguhAf1MmHcWupzLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQGM7Oi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5613A606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQGM7Oi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216051F000C1;
	Thu,  3 Dec 2026 09:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288926;
	bh=+YVh4LPnmYdChtZzzpVNBHKZpV10BpCqn2Ys8wZZhUQ=;
	h=From:To:Cc:Subject:Date;
	b=FQGM7Oi617oo2J7zhmAwGiiyObmH0NxxRIVdwtcU58JehBp04slZLX7sI6b4LsRTB
	 wbko2aHJ5j2a+lfcOgnfxVi/rNcoONJli6sNbxR+cnIToicbXBbhCCYTFEnj210MVI
	 yw3fLWIZYub1F6GKTN4vznSu9GPUg2jw2wdKq+t4f+DB7UKJ0vPYZ2xSBoz0iwHJdg
	 A49+8T0wULw97UO//t90I318fhsxQttrh1HsRFJ4ysGJEZpI19caS4MbBYhwQP3blL
	 tE12cn+Qyc8ac+wUpq3XHR3weJ0UGg0khrySiEfR7L1b9pWJbZOGVRmdoA2WvKIBd9
	 CLcel83GF9wSA==
From: Geert Uytterhoeven <geert@kernel.org>
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH 0/2] arm64: dts: renesas: r9a09g05[67]: Move wdt1 nodes
Date: Thu,  3 Dec 2026 10:08:38 +0100
Message-ID: <cover.1796288797.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

	Hi all,

Removing the wdt[023] nodes left wdt1 unsorted.
Move wdt1 to restore sort order (by unit address, but nodes of the same
type grouped together).

To be queued in renesas-devel for v7.5.

Geert Uytterhoeven (2):
  arm64: dts: renesas: r9a09g056: Move wdt1 node
  arm64: dts: renesas: r9a09g057: Move wdt1 node

 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 20 ++++++++++----------
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 20 ++++++++++----------
 2 files changed, 20 insertions(+), 20 deletions(-)

-- 
2.43.0

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
