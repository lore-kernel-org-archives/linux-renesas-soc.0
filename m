Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838634;
	b=qxoSH/+qwJPEXu381/HUyubwFhN6ztFUJk+HUkWoUDf3BdAfxTBdQaoX678PBg1pnLJ3
	 PDf7PcBDM9giyfvgy7+JHsBmClY+rlfr/zsqXRK6entMYzB3nnGx9wcdes32e+kLyaevv
	 uwfu/5JXLBMj2ujddM8/HjgotDPQpb+DJMEYuUCntV8645Sgm++40CtSCI3ep5BDluUSk
	 h/Fu1iUmRx4JREu7j53dZqXa4wzOvuprBPuIkmN1HsNnOSmuRJYet+hj5hXXpCWxxT7DB
	 qU387ldbklZ7icKb2otEzjFP0vIcd7XosaU2KLHwZuHLfOHbxIDyr7mAv7zZQnrZJUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FCNa2sDd7HCjuCOeTItSBlxeBvoIu/3aYdKHysxmRyc=;
	b=rqWh1mDldjb/4Q9j8dOrFtWuTepDLU+hZLNqmNHs9+7DtVUXaf/vq2zIQalKkl39tlAd
	 iewV4fZDOpIu8DIfjHKP5IaakVcNJ0LUUyXeCLulhO/i5aoYRfTigKKKhIiN1v6B4fIKW
	 OpjJNN6y9DW8zTMatkBaluvsW43PEME+lzuZwrEjnQWXzNdj4Yd/DhGJftAmQ/nSN/1JC
	 iVwb7ht54xJB3Qz+Ap9d4yVxEfCZcJH1CDFp+q8SlxGCnr6lgFQ1tSbr3MMEioDrV6NGN
	 RasiR3ox5x/qYOkgKCFg/ML9ej6SKa7INRsmeZV4jpvFsSfTEibWuHsI/Kv2ulCeuKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jdd/NMS7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5484606A335;
	Wed,  9 Dec 2026 17:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jdd/NMS7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796838634;
	b=S/05pFG3P+duAf8iDMkZJ8eKMGWaug3PJZDvLnGPrVS4pfiirWab6ixs92gZMJ91AVmB
	 Rtpm9k5MNEdEvxdt1ucMAtoqnCUqpUHxyKxBZ+TrPudD0zaJ1yNHDw+E1gV0TFYwzVNe+
	 fDFFbPEwuv1Os/ok39h1vyOdN0cFkxlOQlHIlcdF8ZhBJt803Fx6Bhgba9GsyQplSHzzC
	 aOCU9UsD8+dKcSeKFlxUZYxOILJtIZHTEeexVi6p8c7TB23yW5O2GijrLXtZmwH8QEbCk
	 BEP1dTDMWbhEZOQzPWXY950ZlnZZFnX4OAOhjHm4C9UtmAhSlIeII6mpzvUP29lQQhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FCNa2sDd7HCjuCOeTItSBlxeBvoIu/3aYdKHysxmRyc=;
	b=gzCqu3kRvShBc4bTj0iG+8dTBUBxRMNQ8b2QP+c+CXFdN/Zbi76I5tSz2tCehqci3g8F
	 dGGmqajyQy7RuhPMOYLSRaS1HGhUc4B62QdRJvgC+HJuv8/f6e82Kxx+V+41JFv19/Wbq
	 gAGJh4WVn8BQAZyoRQaaSN3AU0XKsETa3PuwVXkHuZYELULKqPr2vIip/0+ivoaFbulCk
	 wjIUwUBqUBGqlSv7tDxWT2ijgRr/ePMp10EagZvAlawRGpwnWHZKdxDWfv8JtP2J0VjW3
	 beBCQUNupeEws4Z/ezShp2dn6Gw9kW767Q+CTR5It6fBC5FAsXgkW0+adAftbw6vPig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE7D61F00A11;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838634;
	bh=FCNa2sDd7HCjuCOeTItSBlxeBvoIu/3aYdKHysxmRyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jdd/NMS7+gcfrdAkwbArzDFU0RZN40Z0F1MEZNJ4k8YteqdhQmBhVkCaHsLNYAGpB
	 hOJkCJF0X/wESeI2zZ5/eN+uCKX/jXIo/GhZl+8th15xE9/McFnRDy34Cjg+T804dw
	 8XoFzDHVcb8wE0GhLnIWYe6EeDr1lQKGQLktZ6Xmd4DAN3oKx9jeHvXs57ziLA/WqE
	 4co3+wukjMLiThy6LpJxtwNm0SS6cZf8rCCqdfxkkM6Gdi6+TPPzdPx5xdtlQ1p70J
	 PATH88jipdMycwM8kMQnXNjMNOYK/IcYDLLMF1hUc2KgOg9D5Ss9cHcHNv8XTI9Ozk
	 czIet4GBA9gDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D2DA51AC4;
	Wed,  9 Dec 2026 17:50:33 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Date: Wed, 09 Dec 2026 09:50:29 -0800
Subject: [PATCH net-next v2 2/3] net: pcs: rzn1-miic: Add resets to rzn1
 info structure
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
Message-Id: <20261209-miic-reset-consumer-v2-2-6fb77b895200@reliablecontrols.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796838632; l=2741;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=3DgaDT1cjPoccIKppcC8nbL8vYEIw+ebKNmwbckb+CY=;
 b=lZ4H+UU5+bMUc8qkgvZw6z3/tInJtoPry9Ny6l9d7TylhZds0Orr9qkLj/aCNPmXUWrfEiWXh
 nWoQvqkv+zYDUrsiOpktEc3zHCWmfaNY1eYp+NpjMpk9np8OnFIy8h5
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com
Content-Transfer-Encoding: 7bit

From: Kyle Hendry <khendry@reliablecontrols.com>

Update the rzn1 info structure to include the resets the driver needs to
deassert. Allow miic_reset_control_init() to succeed on rz/n1 if there
are no resets in the dtb.

Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
---
 drivers/net/pcs/pcs-rzn1-miic.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1-miic.c
index 682a73cf5a87..af9c6f2a48d8 100644
--- a/drivers/net/pcs/pcs-rzn1-miic.c
+++ b/drivers/net/pcs/pcs-rzn1-miic.c
@@ -128,6 +128,11 @@ static const char * const index_to_string[] = {
 	"CONV5",
 };
 
+static const char * const rzn1_reset_ids[] = {
+	"tsrst",
+	"crst",
+};
+
 static struct modctrl_match rzt2h_modctrl_match_table[] = {
 	{0x0, {ETHSS_GMAC0_PORT, ETHSS_ETHSW_PORT0, ETHSS_ETHSW_PORT1,
 	       ETHSS_ETHSW_PORT2, ETHSS_GMAC1_PORT}},
@@ -226,6 +231,7 @@ enum miic_type {
  * @sw_mode_mask: Switch mode mask
  * @reset_ids: Reset names array
  * @reset_count: Number of entries in the reset_ids array
+ * @reset_required: Whether failure to get resets node is critical
  * @init_unlock_lock_regs: Flag to indicate if registers need to be unlocked
  *  before access.
  * @miic_write: Function pointer to write a value to a MIIC register
@@ -244,6 +250,7 @@ struct miic_of_data {
 	u8 sw_mode_mask;
 	const char * const *reset_ids;
 	u8 reset_count;
+	bool reset_required;
 	bool init_unlock_lock_regs;
 	void (*miic_write)(struct miic *miic, int offset, u32 value);
 	enum miic_type type;
@@ -766,9 +773,12 @@ static int miic_reset_control_init(struct miic *miic)
 
 	ret = devm_reset_control_bulk_get_exclusive(dev, of_data->reset_count,
 						    miic->rsts);
-	if (ret)
-		return dev_err_probe(dev, ret,
-				     "failed to get bulk reset lines\n");
+	if (ret) {
+		if (of_data->reset_required)
+			return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");
+		else
+			return 0;
+	}
 
 	ret = reset_control_bulk_deassert(of_data->reset_count, miic->rsts);
 	if (ret)
@@ -855,6 +865,9 @@ static struct miic_of_data rzn1_miic_of_data = {
 	.miic_port_start = 1,
 	.miic_port_last = 5,
 	.sw_mode_mask = GENMASK(4, 0),
+	.reset_ids = rzn1_reset_ids,
+	.reset_count = ARRAY_SIZE(rzn1_reset_ids),
+	.reset_required = false,
 	.init_unlock_lock_regs = true,
 	.miic_write = miic_reg_writel_unlocked,
 	.type = MIIC_TYPE_RZN1,
@@ -873,6 +886,7 @@ static struct miic_of_data rzt2h_miic_of_data = {
 	.sw_mode_mask = GENMASK(2, 0),
 	.reset_ids = rzt2h_reset_ids,
 	.reset_count = ARRAY_SIZE(rzt2h_reset_ids),
+	.reset_required = true,
 	.miic_write = miic_reg_writel_locked,
 	.type = MIIC_TYPE_RZT2H,
 };

-- 
2.53.0


