Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288935;
	b=OSQzSVy18QFeuA/GS2/VsTESQbec8qq8SJkCR7+ZbXdruxQZcKJjaSh7PLPSvpuz0qnl
	 leVSqLCGgSm8n9bGQ/XqXfT17TI2YtOg3NmZ4lVfHx1mI6qocpTn1tCNYXbmG4mxq/pG1
	 S93HubsmCy7pWe2+0bH/2Mg0o8ZgS2ID704OGT+EP3rkKMC+r6H2Ng76lTom5N7+vUT18
	 p1oJLFWlEMa786eEW0Ks4S9xAIKRaZ0Bbo9ZGqeV/eUDw4mlUkK1NTQ7hbHhrAAwnb9Or
	 skZnKEEs/BQfNfQV5IYVOuUfrPr2RauyCqAKtnrygwIfv2jXw2LbkN+pQLfqXbfGYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gyZCLAETV/P4P30Tui2V9hopC8Je8QwpvE7Hsym9D2w=;
	b=MkD/PEIRk1gmP0T69J6DJnRP8fUGYaSSlPMQQ10YsG6RjdRCS4fZtvZAoDG+qsItLryz
	 qLzvpyfwahQhdadIGA0QrMK64jp1KMlGAdFaL1dZMXonumEnhTvXv3jiCsWVB45WgOelv
	 X4feHuQCamVPwrCMN1B14goUKS4dysNrTs7Ja3eCxty9VstHnv03/ggkCpIp66PT5DLXS
	 yXUUWwrA4kaRyrqm6ii3GEML5JmhbCzs+inZvWCQxFSwlATLpVQUa+fsCU4RKkUH9/xsS
	 LbdBDI3UoUX2ujDJurPC6aPOyOzWepWYKWwfs6BKQ18ygDBDYEVXqbEH5zv2rx69gug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVnCCuw7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386AD606A32D
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVnCCuw7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EEF1F00896;
	Thu,  3 Dec 2026 09:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288934;
	bh=gyZCLAETV/P4P30Tui2V9hopC8Je8QwpvE7Hsym9D2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lVnCCuw7WNV8573NFRNUNnjVUNI4OUVqXPgIQ2qaG6frAf/sW9iyQOW8c7P33ZDXA
	 uVS8H35PGCK2H808n3lSEJaU+ydLbh6B4Fc+8akwcqavdow2vba0NdrGU6fMvOTimk
	 r+wFMpLLrn7nCDIc5oRjvxgC9sLhoT3rNYL1Yp2t66PAYTuxckiVsQYTd5d8/9sPde
	 J3kR3B+84iW0u+i/CHGubTO4kuei9HJs1kE1i08B0ZqjUiMlHrsqJsH2l/ZPMuYk+t
	 3wPLfcCtDVlIlczCqpk1byHr5DSC9yNeID/mdmmy8KGMh6/pWIlpuyQlztS4MvT+A3
	 AaREbBypBydIg==
From: Geert Uytterhoeven <geert@kernel.org>
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH 2/2] arm64: dts: renesas: r9a09g057: Move wdt1 node
Date: Thu,  3 Dec 2026 10:08:40 +0100
Message-ID: <ee1efc9190f143d47ba85e969d6880c4b44ac8ca.1796288797.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796288797.git.geert+renesas@glider.be>
References: <cover.1796288797.git.geert+renesas@glider.be>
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

Removing the wdt[023] nodes left wdt1 unsorted.
Move wdt1 to restore sort order (by unit address, but nodes of the same
type grouped together).

Fixes: a3f34651de428713 ("arm64: dts: renesas: r9a09g057: Remove wdt{0,2,3} nodes")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
index 3a8d1e0aef5c6b4c..0bd43e6d134adb54 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
@@ -598,16 +598,6 @@ ostm7: timer@12c03000 {
 			status = "disabled";
 		};
 
-		wdt1: watchdog@14400000 {
-			compatible = "renesas,r9a09g057-wdt";
-			reg = <0 0x14400000 0 0x400>;
-			clocks = <&cpg CPG_MOD 0x4d>, <&cpg CPG_MOD 0x4e>;
-			clock-names = "pclk", "oscclk";
-			resets = <&cpg 0x76>;
-			power-domains = <&cpg>;
-			status = "disabled";
-		};
-
 		rtc: rtc@11c00800 {
 			compatible = "renesas,r9a09g057-rtca3", "renesas,rz-rtca3";
 			reg = <0 0x11c00800 0 0x400>;
@@ -1181,6 +1171,16 @@ pcie_port1: pcie@0,0 {
 			};
 		};
 
+		wdt1: watchdog@14400000 {
+			compatible = "renesas,r9a09g057-wdt";
+			reg = <0 0x14400000 0 0x400>;
+			clocks = <&cpg CPG_MOD 0x4d>, <&cpg CPG_MOD 0x4e>;
+			clock-names = "pclk", "oscclk";
+			resets = <&cpg 0x76>;
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
 		i2c0: i2c@14400400 {
 			compatible = "renesas,riic-r9a09g057";
 			reg = <0 0x14400400 0 0x400>;
-- 
2.43.0

