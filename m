Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838634;
	b=rnCocqdQ8zeg+yjJd6mZnxSdAkQjQWAGh8yY8taOdYQYdTnrqghvbfhaEsTW4jGSV6Ri
	 iz5aIDsSST6hubYoZEHDki+KsDyQ3PMCpJ/fUx7BaXbFK4/brWN7e8N4Ijo5TAOPgvZzS
	 Xe76MdkB3O3C9owSd3BLKvFQ/DEQYTwmbjpiB2/JZkpX/CNmVAXZDkhUW2b+Ry5MnSbnS
	 uR2V8LOq5xlJHB1uxxXCxYiNJePiXgJAJgr1VeaYY5h3+2SfHCPCsJg/q84fldlLWJXAB
	 aFPm5A7uBP0cHZJ2dYuQe7SBwEfiz1T7SxNxES8lIoyQoBzJd2R8vI6G5O9EeJ/PXcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838634;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3487PdvcxPkHbnslwgci2FjjNp/IUfrgKND+4IHekRM=;
	b=iP3sOhIeMKjhKW2M+2CtxOK2P+vb3OhBOIL0e8+YDQVlTG2l79yMOnzcDySJXEif/7md
	 ofFfZvXraZ1YAteZ79MfR1emVf9/q18ddT+kh0pILwscB+Z599B6FWLapfwmx9Ix2H7gj
	 cNuFjLe5FxoKP+iRrO2QpU4JAN28+rR6k2cAE3V07c1JvQl3/SxJhn8ZUQOgcH9quVDuH
	 VkmAvmRqMJv2ouM/1lXzAAanyQ8FVtRJrwRp//a7kobbMTJu+jw3ZFvkIDeBSz+bcIU87
	 6WgjN7QysgYz/Y3tEoP+b1PX6+fRcEAy7N8S+4oBBNfmKXLWuDHrIYxQD4JSTqaD94g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkC3Vl3C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E60B606A31A;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkC3Vl3C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796838633;
	b=EDFPpr2fJf9Dhed/iB4yeyhhWRkCcENH+b5ArkrQgwL8LMpSes5YFE7djcg7vAwmqtZ2
	 oMWV3xFWjUi3xBljR1ywlnaOdADwLkor7SNmOIubMWGYpolY2Y1Pg0ccJGOocDm9RKgjY
	 /9YDOG42lKUUggABjrXZb6TgOue1sTJx7Fk4LcTOhFNA2nTz0bS9ctY1jxb8XWujduoAP
	 UnYYYCOVG3pVSb4jVsQJSqYYqXFLzT/nhSHS/8EHjtyQ1AeObMLrgGQfMlkrXvgf1EplV
	 +NpKqDDr3b8nWNqHIJatpCBoRjtTfRwZepM8yO/kNJFcs4Zj1KI044DCkA6BZTs6XnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838633;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3487PdvcxPkHbnslwgci2FjjNp/IUfrgKND+4IHekRM=;
	b=fvWClrNUtQIq3blUkOFKsVL6Ttehk2a8RJNR5+nj70X5VmVakx7OJPki0uOAVSHlD7Ae
	 lZxEVQWvKA7MEjf/p5BuNpRwhW948d9vSnwlFhTFtoFcL81yvEH7Yn4QGFAgumqLzv4QQ
	 dzBo41azrfQAfrtyGOWIp+00y8plgMVrB5mEihEt+MAq3+qITmYv6wCL7uuNOTK0w4pQg
	 jSPs0IqosBURpPzWkU5Ha4qRun1kecYOmqHM64+KL4Ju9lUFYLBnZKTmBM21iyCjhMLqY
	 FL3KZgJdzTmjit92vEM/JIFsaFKwg68hhHfjPCEYx1AlWpBKPQA/bNm+nmYSQNuimmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10F2B1F00936;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838633;
	bh=3487PdvcxPkHbnslwgci2FjjNp/IUfrgKND+4IHekRM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mkC3Vl3C7e/heXBUZUghgH2kDtqiWxZ79Wex5w+lmqA4fCowy/GhFJZ5aaHWAdqkL
	 wF4G75DsXp3U24n3NVMJQOM261RpbAfr88eOuFsazGXQkt9gqMHduUgKvLirZSJWDP
	 0ZYiPD9p/ES2tsJ0oIV2EaE4EpHX+qRl7PJTXT/sJxzNUCm8qarUCluE4RYUigSOPe
	 FRVZGUUi140W1gn1OzRhA24l9quY1nOyngqtUSCh48rnchmZZMzWtjDyStc+iRrhQs
	 ZZYWt2Uv16suNk4VjzKzRTPvzPoI9YbBtAsBg6QT6Y1tVtAIaQUrTUOl1SOLQNRsck
	 R+d9ChxXvK2jA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66CA451AC0;
	Wed,  9 Dec 2026 17:50:32 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Subject: [PATCH net-next v2 0/3] net: pcs: rzn1-miic: Deassert resets on
 RZ/N1
Date: Wed, 09 Dec 2026 09:50:27 -0800
Message-Id: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22PzW7DIBCEX8XiXKrlx8b41PeocuBnaZBsnAKx0
 kZ+91I3hxx6HM3s7Dd3UjBHLGTq7iTjFktcUxP8pSPubNIH0uibJhz4wBgf6BKjoxkLVurWVK4
 LZsqCl1prlM4DaZeXjCHejtZ3kloy4a2S05+T8fPa3tSHbU3B1rQssU6d4KEHphUE5kFKbXkQg
 CCUR6VMcKPxDoZRk2e8RvsLB1zR/J3YE2Gho4CxZ70x3MG09QfDOZa65q9j8sYOiMc69e+6jVG
 gwhmrRqslcvGWcY7GztgiNa9zeW385LTv+w8O1AW0TwEAAA==
X-Change-ID: 20261126-miic-reset-consumer-1fd4999e4cd0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796838631; l=1779;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=5JMmeoEqoWqg3eNJBfXFqzq+zj10aFGErLrWSPVS46k=;
 b=qtZwcmyBrwCCgKWSfriChlMi/wjWjPciWYZYF1RK4/HxRuW8cIwjadq7jOlIiK0bRobA7BARo
 DWGFOjt0d6IDTD2W4qAO/F5Zb3X3oER1QYGAe7iTQM0jHNePOX6n8Ek
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com

Two resets are held at boot and need to be cleared for the mii converter
to work. They are in the system controller managed by the clock driver and
are supported by this series:
https://lore.kernel.org/linux-renesas-soc/20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com

Add the reset information to the rzn1 info structure and device tree so
the miic driver can clear the resets the same way the rz/t2h does.

Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
---
Changes in v2:
- Make the resets optional for rzn1
- Remove rst_ from reset names, make consistent with rz/t2h names
- Try to fix syntax for describing rzn1 resets in dt binding
- Better describe rzn1 resets in binding commit message
- Link to v1: https://lore.kernel.org/r/20261127-miic-reset-consumer-v1-0-3cab78b94e23@reliablecontrols.com

---
Kyle Hendry (3):
      dt-bindings: net: pcs: renesas,rzn1-miic: Document rzn1 resets
      net: pcs: rzn1-miic: Add resets to rzn1 info structure
      ARM: dts: renesas: r9a06g032: Add resets to mii converter

 .../bindings/net/pcs/renesas,rzn1-miic.yaml          |  9 +++++----
 arch/arm/boot/dts/renesas/r9a06g032.dtsi             |  3 +++
 drivers/net/pcs/pcs-rzn1-miic.c                      | 20 +++++++++++++++++---
 3 files changed, 25 insertions(+), 7 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261126-miic-reset-consumer-1fd4999e4cd0
prerequisite-change-id: 20261027-rzn1-miic-resets-8308515aa2c0:v5
prerequisite-patch-id: 042f760d838dbbc49421e08bd4e8822b12b7cf74
prerequisite-patch-id: 297e7ad3d6c9de3e2168f6fd36e9257251fb99a9
prerequisite-patch-id: b56a4d7c0efa9bb17aa898bdc619733f30f9097c

Best regards,
-- 
Kyle Hendry <khendry@reliablecontrols.com>


