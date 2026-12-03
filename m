Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288932;
	b=u64C4GjgYm/tYTHwlLYH6H0oprXL6SsSGpRXpvWTPPD6LIY71ebCBjBIrMH3stMX2APX
	 8KoeJcz8e2aIVn6to/jcWr7uP2nNnlKsXghRwXxky3DEUzEAmtHMSBYp4eWl4T5RxRCFA
	 nR/AZ1cVHmK75hqCneo0MwglvIApFymc0HfOFUB2git+GfBkHw4vcg2lHkJRapPugu/Z/
	 7ZmwKln3K5OyBV27j/0G2FNTezu0V896AZk5FLRGhUQqyHR6iu8a6TV4iPVFutLJ47GeN
	 6nEE1U7bBJ+x8YbP030cQbGakJbuRQuADycTpb9FrLf4mZZkbHOXgmDF0HAoR95Uj2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0xPUwtbaS5x9kOA8eeDO9VfqZ22cO7ERlM/QAsKcZBk=;
	b=dotnTosMq3QBFjH/L2EE8HqoBOFcWXy+sxQ0BksceHMoOE1TJB21p4Wh60TY0J0fVlv2
	 38dOMFWfCbaMJPlotKi+1k5c0GN7wAGxZQvtuONNsUSX709EhvGmQoVvFeIrTECPHsbN3
	 BCzGSBM7pu9C+5I9P59DBfKBmBKSjWIvFvUoSCGUYQCu3xjZi/0YPGP8bxfZMD6Xb1lfj
	 ucZh0hm0VsAfsumWr4OY5Jy4JE7F8P14wfOY6vLU9kf+9ETlHwepcr/4Nq/kH1jdsdj3r
	 KNJfxdmnVzDIn/LznVCo3CaaKRmgJ6aQ7/o3O/J1RLQIVYuw16wbq3KrpVCtEsznBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfsyjni5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FD4606A322
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 09:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfsyjni5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4801F00893;
	Thu,  3 Dec 2026 09:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288932;
	bh=0xPUwtbaS5x9kOA8eeDO9VfqZ22cO7ERlM/QAsKcZBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bfsyjni59mFqtRmuJVH14WQnjLdjZGlYtmLkko8mMuTXuLsd9SGMkJXxpP/5x7rs8
	 WXWkMrbDSRAAPujl9G8MXX7ruPPU3zaRQfbyYddSP7hgmbOKf3onQqyaRF65XnKl4F
	 xfWtDeBIuNbdFwZooglaUMIRMdHgAnMjDn6DcSFIBys7xiD3M7qxCPxqNyL0wMnQic
	 UTnvYh92n83Bex2N32E2iBvhPpDqX1S3iT568YDlGWUIkveOg4L7h5ig01HsG+VoEx
	 mcJqoFZFnUo/QKisuru722SiQc7i8tbPizmk4Cb/ZVXwms+cAdC+m2WWBZqilVu7d/
	 HXPvvv4ylEjWQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Move wdt1 node
Date: Thu,  3 Dec 2026 10:08:39 +0100
Message-ID: <250bc2535f4f451e91a1c06d61b80dff2a106bed.1796288797.git.geert+renesas@glider.be>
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

Fixes: 830558b4aabac59d ("arm64: dts: renesas: r9a09g056: Remove wdt{0,2,3} nodes")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
index f4bc722d139ea5b5..5dc2cb08d0402696 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
@@ -616,16 +616,6 @@ ostm7: timer@12c03000 {
 			status = "disabled";
 		};
 
-		wdt1: watchdog@14400000 {
-			compatible = "renesas,r9a09g056-wdt", "renesas,r9a09g057-wdt";
-			reg = <0 0x14400000 0 0x400>;
-			clocks = <&cpg CPG_MOD 0x4d>, <&cpg CPG_MOD 0x4e>;
-			clock-names = "pclk", "oscclk";
-			resets = <&cpg 0x76>;
-			power-domains = <&cpg>;
-			status = "disabled";
-		};
-
 		rtc: rtc@11c00800 {
 			compatible = "renesas,r9a09g056-rtca3", "renesas,rz-rtca3";
 			reg = <0 0x11c00800 0 0x400>;
@@ -1129,6 +1119,16 @@ pcie_port0: pcie@0,0 {
 			};
 		};
 
+		wdt1: watchdog@14400000 {
+			compatible = "renesas,r9a09g056-wdt", "renesas,r9a09g057-wdt";
+			reg = <0 0x14400000 0 0x400>;
+			clocks = <&cpg CPG_MOD 0x4d>, <&cpg CPG_MOD 0x4e>;
+			clock-names = "pclk", "oscclk";
+			resets = <&cpg 0x76>;
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
 		i2c0: i2c@14400400 {
 			compatible = "renesas,riic-r9a09g056", "renesas,riic-r9a09g057";
 			reg = <0 0x14400400 0 0x400>;
-- 
2.43.0

