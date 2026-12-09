Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838634;
	b=xKzjO1S12fu9elwUfRV4L+9/zrCRR5nFecgKLcROuiAvfw05jvbD0dPL0QKtxb9a1EXr
	 aa2wvIEcHzMsWM8Z80pVDeNxKMgGr8xJmaqEGnjOe0K+p1u+Q1TKWc5PBKNCXMfwrYf35
	 gebNe6SkeXCcJd+ZJPWM4JmIuU4Fsbj8O5TvmWv3jJOXbQ/2pMQYGSMe8OEbPPaLHBy9e
	 aw1NDyf3+u4gy3+0nOAvCgepMnMnddK4hrADyMcT1/yzYeobnYWwrHs9Ru4Xor9dgdt8N
	 71OtNQ0haI/uoy3KFr9Ac3/EsV+RgceGiBzMi9vHxaAZ+0lpa76kHWUmwcf11TnYHrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=acqn1eIkCHExNHBa9G2gKBqeBRWp8Cht4QlE4uva8XU=;
	b=sMQNoUnJlyKK2pqyaUnwWbCqC8ezrjg9Rm05cvB1BzA8Sd4LWc5X/mZd94Yc9kxenfYN
	 Jy38w0XWbxhVapn7UfeU72vUlb4zmDUWndZbAtkkCc69zlWDTtGP6dW4c/eZbUx/NlXbO
	 lbLWQe8fNUwzZWUe4DyT47xRjkyGznFNTL2oQNFpc7gPrS9Zu7DULmbMXBlnHZuAN81HL
	 F4yC6NcE2ppBGgVPtOwfLYnmxXlAXLdpHJjgqRoGdv2KiHi/rj5o5okbJCrewKIdpay3q
	 O590BXSby0UJjjgRd7ixzTHbsIhItTHdeP/IJL+p/H/sO7z8B/ddCbft9+5NO6mZRBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFFsN8Q5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09FD606A336;
	Wed,  9 Dec 2026 17:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFFsN8Q5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796838634;
	b=PKoLzUFxmzD5T3bFDV8UgZ+YNw/WkTx5V7xXAiJsrt6ozaMzjIUF1nYrwjUf1Rr6rJlD
	 dKwstN3Z7XtcbZIvIVEGERt9FtO6ElK98EWS4ib4kbnvXbjZsW1vZbi4h7MUFbT1UQP7e
	 9mm6gWU5CmWHo23iOFuwVP3UhXo3y1pJ0y1Ippz4vdN1FdmhhrjiCa5I8rF9E6yEfklGi
	 1RYGBG1h/Bgu13WFHVZilWC/c9ErY1XLFcxMIKZAH/04R04SNO8Z9WTQNUHL64YHrqYlx
	 4EzHuTYGqRu6wsuROr0HEb89DSMpKCb+04zjtKFWV8rx3Gg9eQl0E7b6bAh9wndSqDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=acqn1eIkCHExNHBa9G2gKBqeBRWp8Cht4QlE4uva8XU=;
	b=07UIc6MT5CuQgv0kH9+UWqLwQ95Zu9pHp/NM7uY0zGhup4/TKbY0VtnbY91mfytOWJj1
	 1v1nFVFP6Vm3kjMYC8MuIjT2kBn/kO3lvuqfvM6/+ZomCyTduD0rY/Nda62AtF8lbE2DC
	 dPI++N6FZzS+15RxMJuA0TKPUaLVSRhPocvqcNQsGoTCko/IqwivQnVZblWXs4pqfK+dH
	 gWm/GytjtObOFX0+IkeAZjI/eiwNXSj3WtaTHyvv4QM+fxyscd6ioyPB3yrpD3kcitxNj
	 NMFwF+q2MdFNAvRBsK5tfV5Y1aD5lvKBVJgTsOX7wQ3r41iTzZz24XoejVQHM2d8pfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB6721F00A12;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838634;
	bh=acqn1eIkCHExNHBa9G2gKBqeBRWp8Cht4QlE4uva8XU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YFFsN8Q5Nhf9lvVt+NEkT4H5c0fb5+JtqkWAqozwq1LJ3VNOLXCzNjPrbsvLEVqj7
	 nTpcyM1ijcFjoNd6fIw13CfDi0dA3xgcBOT9wbnz/7m+Qzbe5nqnnpXEBoWRMTjAo1
	 R1zMIJArEsCCAobfPbr4M3JCUTHLpfWdFgLcl+0YaZZ84gZ8F29CtDsHzwF6ZAfu6W
	 /3cYH31isXZZdU6LVhV8GBQMDNV7Yn+NahmskRf1rlNvaUE/D7xCK9OQ8EpvyjnK2v
	 +mrHwMRLTyn9noOOLTEJfxdw+24JZDbA8tbdP59JtyxnTkSptqV58eLJnkWrUkXjwY
	 o60S3CBfsqpbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A68A51AC8;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Date: Wed, 09 Dec 2026 09:50:30 -0800
Subject: [PATCH net-next v2 3/3] ARM: dts: renesas: r9a06g032: Add resets
 to mii converter
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-miic-reset-consumer-v2-3-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
In-Reply-To: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
To: =?utf-8?q?Cl=C3=A9ment_L=C3=A9ger?= <clement.leger@linux.dev>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, Kyle Hendry <khendry@reliablecontrols.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796838632; l=852;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=4DLahx7bFrolBVikiLus5eSLykEi5+Q78iQybZ5ztik=;
 b=I7Qo+uRLn2OiJzq7LuXRNfwW4d2gPQW75h4SQCp03vux8kawE8aVkrr588VMsu8uphEiCoj54
 7dCDYO0VdEHBkNa3LPHJBZqrqRz81ZQ3wT3ZK4LQgg07WNflNwAqp0k
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com
Content-Transfer-Encoding: 7bit

From: Kyle Hendry <khendry@reliablecontrols.com>

Add references to the resets in the system driver that the miic uses

Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
---
 arch/arm/boot/dts/renesas/r9a06g032.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/boot/dts/renesas/r9a06g032.dtsi b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
index 8645bab7ee23..ff8aa411d0df 100644
--- a/arch/arm/boot/dts/renesas/r9a06g032.dtsi
+++ b/arch/arm/boot/dts/renesas/r9a06g032.dtsi
@@ -462,6 +462,9 @@ eth_miic: eth-miic@44030000 {
 				 <&sysctrl R9A06G032_CLK_RMII_REF>,
 				 <&sysctrl R9A06G032_HCLK_SWITCH_RG>;
 			clock-names = "mii_ref", "rgmii_ref", "rmii_ref", "hclk";
+			resets = <&sysctrl R9A06G032_RST_TS>,
+				 <&sysctrl R9A06G032_RST_MIIC>;
+			reset-names = "tsrst", "crst";
 			power-domains = <&sysctrl>;
 			status = "disabled";
 

-- 
2.53.0


