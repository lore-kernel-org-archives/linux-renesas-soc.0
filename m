Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039206;
	b=3DD6DTyaFHBsMOlPaztX+ltOWQYpRpBjkWwscLG8vfVH0AfFeAh9B9YMZV9aW+g6/xrV
	 pnN3+zL149v2GqF/3ZtRQDHcGJibE9tlBCMqB4nVv2Wp7Z5sfJFKyMRCpr+a8XwQ9a1wU
	 9uWTFsBVxBNs3Oy8GlLF6PRpBXttOB/E3kGgx+aDArhyoX45JfK0UeLnVQR71FnqVKE/6
	 VjqWmDojgzsbBH/iMRwtBdLQUqOgaGM5DArjKoRftjeoNxVjaIIBustX4cFrwtqsAhzo3
	 jRnmxBZ88tt21V8dMGx0OBQZeehBn8OjCgnnR31/IUBv/HcEYuM4kaCzAoQZO/epIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UOQ9z6tlQSSa68IvfNfFMDfKx4gbjzyfoB2hejORsyE=;
	b=N3yTUjYzoUyKZecGtTM+w6D7WKN8YKLhcQThvQ7nj2AqRz1uh10kr9IgNBuSQyXqhV9a
	 GfOj7hL1VJ97MA2+wknZ+PBVlWuEJ4Bqcu2JEHi9rmIdYSlyai+haRIWfBSirE7LWi+NB
	 F9pkiOotYh3Lab2itx24hovkxyTLbN3OqBOFuBH7GF711cB4dXv4vSi/AQ+oo5/Pg03zI
	 2G2LDc1w2SbKDuToJ5dT42VbEQIbXgKIQ+dEQr1tK1qhxncDxCeIVW1sjRpftE1kDacIR
	 Hk+qW97x+pL/cXX/NGyOGXHSO9JpR6o4FY/XAvQf4uzAteJXIoBfAE51jO9bUrj7xJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vccWUOUu;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5DF606A32A
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5DF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vccWUOUu
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1109722666b.0
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039204; x=1796644004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOQ9z6tlQSSa68IvfNfFMDfKx4gbjzyfoB2hejORsyE=;
        b=vccWUOUu83lPJbcLcXpuLOhTl0m0bekYLuFL2ZIip5rm4DABPwXu6oDKrgEo8DC9+Z
         DYNq+BNkWvs+lwgwggB94eHqsiEgKHzP3TCU7wGrz1ZBrXRDzDV/62ovV1Emtlrh4EgS
         0WqhEu21vGzWihxmCt32LLE4x+cWGEHwF76I8kJwsyrZLezXSeJFBlAyLCYJDU07d9oH
         B8ajNraBHWZPuItK+3s3G6dL08wx+XYUFkE1n7ZF4zgl5J51DbOt5TH/Q7T0io+q3ixF
         Z/7W7EArt/SSt1DHriOqxBg2q4wOiNxWTzfBCHZyz1tJIvX9/cLIR72IkFu+nbIedl6J
         VzuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039204; x=1796644004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOQ9z6tlQSSa68IvfNfFMDfKx4gbjzyfoB2hejORsyE=;
        b=vqjtsVE+3XKTorekDRtqjYjeHu2YGLbtK0Eflap0Yg+PLHdHI7k8CXx6Zjc+aGyrnI
         55/OOuhJFAGxr5aDi7CH04zcEuyUySg7E0ZI08XoxIsNAEIggdmVlTkqQrUUt0r1FNsQ
         kGueb4F9wPrW4nxdjYJQGMUFspcquBJ+R5doYbMOcy2rPF0s7tzpVIVuLSEWTgyQDgp5
         2h4ZXsRa/9wJtynkVHUDTJUBHuuzZuqOrfBTXcrCO5O745/LMF/LMesK5o7OiiZT94ce
         jVhv38srkKQo12xsEpAyUO5mAZ+yQZ1Q3VP/5nOcCwWYcdS6+GPD6ZKXymjPSeKus0fb
         PZDQ==
X-Gm-Message-State: APuU4Z/9eLTebLXPrCnmKs8G1gI5q2qPHuRBpdnH+mQMkyK2upwpqitq
	xExSYz2Pj096Qv6Ps01BI8mDJIHe8O9oL1mB2QwBrhcSUXld1TSHYdCx
X-Gm-Gg: AZFdTZf+SB2Rasn+7pAf7Uwq3ZEylupDmyxQDJ36cN9Av0ZdsbVn4B9jUWiCHMdTF5p
	zCDpUReXL7UsHYsh0sLg0PzCUsJg8IhRrb6tqZhEDblHriS+EpdYZhmMylkr1fRDnWniSi1fsku
	h10mKxXcIEHIWjLFX425gBwBJIPQv+vIVrDcO08/fIt3909ltlkFf4p6f00EUCYRJxGNnVlN71M
	F3REufKgsRTVElaG+FfH0QxEz+1PE1+1HS5nsl/v7L963RcBm6ab2bXUka/x5a8Hb/kyWwY2Jsg
	YXYG0oiBs0iToQUNMHH89xCD4i6yXm/HO/Krm/1qYCSz4I6jRihEoIa4jMJutsv0AdXs/OaxDYk
	HWvPSXwO0Dwmf/u+x8BHBQbSseJe1u4SrAt0ymEDQxcsSMo46oVgxz2omKDk5m/7qyuiWdO42+0
	niRPQ6gE+EM32nZx5SclvoFG2FqtCUgqV4NBru+XEUi1MjLzT6iUIq4d2NsMKcZyuQCZJQ6oadN
	FMbyv0Bj7XAsV1vctKh1akvHPEEstRkKmaiY4nkLYABaAPKmnuf39qVmmmGK2Pqqf8KXDsUTvuG
	QboDj7fyEBQnH29LyOQ4auglcW7vBnZ3tDa5jDYiH8bGe4sn33BHrSnL3CTDUMnjTFhgbyKB07b
	+dgR6TPXepX2RenOc64GKqnp3bMiqon49ipZPbCsSZ0TZHmeghoWg71aAVx4kPmR2uPmLCeweQQ
	Vnj3895aZvCL8M47TsffU=
X-Received: by 2002:a17:907:c08:b0:c46:88ef:2e46 with SMTP id a640c23a62f3a-c513a433bf6mr2720648766b.1.1796039204479;
        Mon, 30 Nov 2026 03:46:44 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:44 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 5/6] arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:34 +0000
Message-ID: <20261130114635.2828952-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers of the GMAC IPs on
RZ/T2H. The stmmac driver does not parse these properties for
"snps,dwmac-5.20", and derives the number of perfect filter entries and
hash table bins from the hardware feature registers instead.

Drop the redundant properties. No functional change.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
index 674e35e4f242..1be6a7ff08aa 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
@@ -567,8 +567,6 @@ gmac0: ethernet@80100000 {
 			resets = <&cpg 400>, <&cpg 401>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -722,8 +720,6 @@ gmac1: ethernet@92000000 {
 			resets = <&cpg 416>, <&cpg 417>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -877,8 +873,6 @@ gmac2: ethernet@92010000 {
 			resets = <&cpg 418>, <&cpg 419>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

