Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655529;
	b=5E0A+G8VlSOxeU4Drq9hkJNZio3mvOdRUmMtzFvjqcb91XGO+Znlo7SUhS5EdVe1cLKd
	 NEXJocSxd46/t1OiCjXLS/HcIbPO6ziLzNhaKLQhzl3QLHH97RYIIZ1fNEbrtrYXQTGx1
	 zuksTW6Ne6V6Q6QfYWoE5p8Od4t3jQvuo4MyvmIvBGzvk3Cp960i0fEu7D+bTz55i36TD
	 HKwLUaMmzWqwRGk9RLsAW6HQmSTJ7aqICjSmb+MC3TvFfR/vx5U+zfrFM3bsAD72u4stk
	 eyeb8GyJDCLD0lhaeSiI4Os2a224T0hoFJQvoHzpGCy704cdLk/8XnxzhuSWpgFXHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e32YhxXcBogR8g7IKAHA3OJfSAt14R6VIwGgMNgrtiI=;
	b=xTzqILjw9RxEiobyTOPJs31vp+6DrpC5Ech4Sn0Dg4tIEY3Xs3y7qjm3lFGSo2T3xeL2
	 ZrkUY7MLAaQUI6Fgc2UEKZCcKE/55woGoaRUKC/hCAeBQrvsvwVwmvmuAd9mruPCEAqn7
	 fLNDXr7Qd9MrbfWNOaGRZpjnXPn3HtwdNB4fiDr8IHiURNEyst6gjgOb7zKxE3MRdaBN+
	 SHJOF8yW8tD7nJjQgEzHQMgrcKqoW1K/Vn2QjVqRKyTAYaYTuHqINKVLimKXsAwsnLMeQ
	 wQoAVXEi0qlVYUBm2rV5JOwQGUMrDxIRGpGpyJE2TkfDcruufzKR58cK6w8jpfEHCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C69Za3B1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8901D606A6A8;
	Mon,  7 Dec 2026 14:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C69Za3B1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3539F1F00936;
	Mon,  7 Dec 2026 14:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655529;
	bh=e32YhxXcBogR8g7IKAHA3OJfSAt14R6VIwGgMNgrtiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C69Za3B1URXo83Iml/iTp45V5yiGdBAnvvyv0WT3RUVc30MNNu0Bz0oVcraVthoub
	 +t7OxH9CSOy0rOZjpyqgPCBFg4iGVK24GDHt7YhwmpACI/NP5wn6IoBP8WgfuSkH3B
	 ENQxYamesrhp8ZUhx1KXNn5Xq9xJmJg+uO4DJ8SCVVOZnpiGkc+q4Ro2P8UHLOGbld
	 VYgATnIn2IcabQ5VZcJme7uneg/UN2FWYXDvoShjrngR4gZqode0bQ1dC7dkuc1Loh
	 9UtCN5XPr4XDRxd8P0TLvWTVFOd62GRMzeyoaAfbWeSfmS5Dry72JBNomz3khM9Yzr
	 LWsTkqt0aNvDA==
From: Geert Uytterhoeven <geert@kernel.org>
To: soc@lists.linux.dev
Cc: Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL 1/2] Renesas driver updates for v7.5
Date: Mon,  7 Dec 2026 15:58:31 +0100
Message-ID: <cover.1796654057.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796654055.git.geert+renesas@glider.be>
References: <cover.1796654055.git.geert+renesas@glider.be>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git tags/renesas-drivers-for-v7.5-tag1

for you to fetch changes up to b047a1f76087a7ad7279351d3b31707eb0f94ae1:

  soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for RZ/V2H and RZ/V2N (2026-12-03 17:13:40 +0100)

----------------------------------------------------------------
Renesas driver updates for v7.5

  - Instantiate the power sequencer auxiliary device on RZ/V2H and RZ/V2N,
  - Miscellaneous fixes and improvements.

Thanks for pulling!

----------------------------------------------------------------
Diogo Ivo (1):
      soc: renesas: rz-sysc: Remove SYS_I3C_CFG register

Lad Prabhakar (3):
      soc: renesas: rz-sysc: Make power sequencer auxiliary device name SoC specific
      soc: renesas: r9a09g05[67]-sys: Instantiate power sequencer auxiliary device
      soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for RZ/V2H and RZ/V2N

 drivers/soc/renesas/Kconfig          | 4 ++++
 drivers/soc/renesas/r9a08g045-sysc.c | 2 --
 drivers/soc/renesas/r9a08g046-sysc.c | 3 +--
 drivers/soc/renesas/r9a09g056-sys.c  | 2 ++
 drivers/soc/renesas/r9a09g057-sys.c  | 2 ++
 drivers/soc/renesas/rz-sysc.c        | 6 ++++--
 drivers/soc/renesas/rz-sysc.h        | 2 ++
 7 files changed, 15 insertions(+), 6 deletions(-)
