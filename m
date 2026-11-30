Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039207;
	b=4SlgoRhYRAWx/aZQqR/TwGCXFPHiZu4C0Xg4/xZUI4luD2MRl1Hj3R+0V41GG82c37vQ
	 YTFFaZXEcYPC5zV/QKy8KokdskIYxg8snKs6hoHegqqcJ/TasFRE/OAHUG7vpl0SP6N9f
	 FkFYHULGX0fuAaUGSslm2BT/txwS70P6I7zkoOcFSob3hAo2qkH+Tv3L7etdhsO7pOK0z
	 4vVuALU1LuH66aJrjioWo9/H+67fy9nhz0lVrwP53OKphtcC/jU1ZMysV4GusPCdI9uWQ
	 tVjCSf1KAX4FNwn4nlAkFUg3+qT3wWNxBO6QEePGbD2IpkbFsuU8SzZMfdTlUy+bnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=62IVNgsBCnSxuHof/WM6MEK1rotOkd19GLQ36/elvLQ=;
	b=cmSndQ/IdI7zSoM18lqdMm4py/Tw+NUnTTuqcIvEuKQGZ8BaPDSHzptd0ncysd0Zi5rX
	 ZYbA9Ep8abaFKp62wKB+JmM4w8u2s8Cu7114RHPTth/xTlWeTaasCN1OOJpYmv/DlPSSE
	 Wchm7u2ghj0kxMgaHepJJ78Ywb03uVC4551rMAB3esj6nAYx9iKIc0L/otJUBFfXf8bHj
	 YJIIO/S1rVDVQXgD+MOliGg8GRFi06d6beHr80GcZvf5jxui33Y8q+SDX0JAsoxi6RwT8
	 EZk9rGydUQVuGtwMA3EGXz1JwBijZaivvp4kbTASO/pMeyVQq9wj+d+GW7rnecOaXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSiQEGF+;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15E7606A331
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 11:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSiQEGF+
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1659365066b.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 03:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039205; x=1796644005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62IVNgsBCnSxuHof/WM6MEK1rotOkd19GLQ36/elvLQ=;
        b=lSiQEGF+dLrEKe6SGHOlByXP/K2giZXyX5l/Ef43Zp/kd2SwBtQv+s7IGoB8Xg2Fvo
         +ABna1+lacwzgsE3rlVIMKKRVmUkyRvxQ2QLmgo3Sns3APJVZUbNpfnL4QtQzUzxxtfl
         /OHZKyG+rTk3IOSp+DHd/064uts9SBQWVsTElICSlkq+hSs0bUfEeiPaspUWFOx0//Bp
         F6g4sm2W+PH5CJRfbjCQjbi/QFV723j6gP+8P6A8m3stThl2zDgA5gm6qgV4ipO/wUbE
         ydlSgTaOwbCkkYYLKlilwYYOd7e3kEKiXxK2ZJJJf6GdcVqYcFFDVJl9VmvD1zV5rYmL
         gPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039205; x=1796644005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=62IVNgsBCnSxuHof/WM6MEK1rotOkd19GLQ36/elvLQ=;
        b=mmVjidf7IiPtz+Won5bq7AS6PGynomhfFtuZ8eEu1y4oJ2t8YIatkicLq9BO1M4///
         0bt3ambu24LXmL1I7lTGJWXwb7FNwn2aIOGBJc3+6ehcAV+2DNgP9CKJit+IXWpUjO/K
         w6qgcio/FBUszn5ZakPS+uirzomMV2yjgCrFj4tfXjmDqLnmT0qQudBEseQEOaXMAN59
         MRXIcVrcKY8k+2cai13yg2pqU1i9LszoRlEUK2wCt9kF8bwqoEmbhAsTP9im+F9vNh3z
         FIqXKyK3Pgy2GwLOd9+nnked9s5KfjFG7K3m1RO9Ram60A0uvdoDEHa13ahmC81hUsOD
         V5nQ==
X-Gm-Message-State: APuU4Z9VaVJyJEl82E2tko4yUn4ojDOXGw4F/pNbirWIj5O5lIJF/9DC
	i4Ykm2JmK9KfbZVcSJcRsjzxjnDhngqhNE8kUjvrp8oNWmrz7VN+oaID
X-Gm-Gg: AZFdTZd+AJ3wR6Eav14EVgEGp447eUwYYcJvFlRWGbS4Hco3jt4FwtNEm1sTFZcE4Br
	MLdRNdoOmb4+q08qZcaptwhxu0UdAUA6VjwuVUvPNBAY1JTTu3vO92BaLZ9MDU4nyBNTRuKyl8g
	qZEKD0IcBBWxBvhxGUnBVgVwNbbf83c9RbqJK7e4zvWhdSgqoAd3e+69Dmz42cU4acaxAch13QE
	9op0sMIkx9KAuMZqJCM9ALeWOjQnUo1TgZte6fKe7ELAAKQpG8Qjyi5m3FeXo8QCKcqP2r0+o/P
	O92eIZsUQugbHJVYpqjtXshwx+p0RSZd8GAXGmY2qIvyGYH7a2yYMlKoDb7TdcuMKd2y/xR8qRJ
	cs1AaxYz6jsXyb/WZ/No4s00vPChEVF7r04MSdNynarpcLjsLHAsMhuiFFZ+H3HLuYicTd2WTk2
	Pr1iIWw02U8CfTWgPebxgF9KCoYhpRVFxoZ4/Tg/kbIGI6Pqk/k6mv7WNqdHUSt8GjPhs9YY3Cd
	rh7iWxlLL8aMnlJ3GpFZsWRB2Y2KoAUzqU0NTaetP8vy2ssvUxf/9hV/2jwKbPEA+zRMeNUkla9
	8NutTqD6Jo+t0RGetXZuQQaNVybWKNyVGEVDHDIFW2yjE8760ojdQeiSO6i3uE6AFeruaFPKUTe
	lU5R5chr0DQn1uARgAsFoF5uxstyanDr6LrqNt5pBxE8ThnFnzZmHQ5vX+nm/HhW57Y7HhXIQi8
	Y=
X-Received: by 2002:a17:906:d14f:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c513aaefd6bmr2117250866b.49.1796039205077;
        Mon, 30 Nov 2026 03:46:45 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.44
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
Subject: [PATCH v2 6/6] arm64: dts: renesas: r9a09g087: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:35 +0000
Message-ID: <20261130114635.2828952-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
RZ/N2H. The stmmac driver does not parse these properties for
"snps,dwmac-5.20", and derives the number of perfect filter entries and
hash table bins from the hardware feature registers instead.

Drop the redundant properties. No functional change.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
index 68c8daed557b..0e8ad031e14d 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
@@ -568,8 +568,6 @@ gmac0: ethernet@80100000 {
 			resets = <&cpg 400>, <&cpg 401>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -724,8 +722,6 @@ gmac1: ethernet@92000000 {
 			resets = <&cpg 416>, <&cpg 417>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -880,8 +876,6 @@ gmac2: ethernet@92010000 {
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

