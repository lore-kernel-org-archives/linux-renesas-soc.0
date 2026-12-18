Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628443;
	b=032nJqqfiOEKejh6lVZ0DuJWwV0hHWHBYpbjt5/v5INcGR+DH2u1//qbDBw5tkKuqRMP
	 9Oa4/T3EFGlusdGntCPbJe7XBlJFGvLuPkY+aj+FbKI/W5p8HQ59kuGhigvQxg+kW4z5w
	 gj93FZXauiQ6bSlkZSG1slwqSYKMAFKpr20NbV6egmkq37X5VXUk35FSCgBudI1InzaRM
	 3DaQTyDQl5I4uvWRDvo8sME2VDkq2EuMqclf19OIx5VQom2NbWt3fJKNIhUNHspy9cxHB
	 lm9MBBQ5NCP9MO3lppzKcBSVe2Tiov3Jjg/jx+MN1Fj/18tcPDTWC1gRTgnuZNwUg2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628443;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TE7+qAhF6TkuSdGiR2FM5AZQcBVUu7qy1eNEdCXefW8=;
	b=UXDd36Yu/yvpGoFTpp+irsvsgBzKg9YKUcxlc3vNbLOYlGF2CAejBa5Ivo2U555A49sm
	 eS1prEFHkkq+IYIuy3I/E/XoE8un/v+igIxhPms+s+bZZclXf/8ufw0y3rmji8QVy4DwR
	 Sy95Qd9L0OV6A6pJyAWYYGqTKf2vK9gedYjYPPT8i/oCLsa2oo89P6kc0ZN4TatrgIAiD
	 /N6kqHFx/paC2JO0XUMJlhs0t1REPoHsboqFgMBO7QeIeOXjMSjlLK1B9MkihCoyt9t7M
	 mLBiTzRfoSJblCEv9WkvKd3FeoCVT5gAcE804maVpe9F3IYvq3bjKeEnOqcK8nGbWMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=FqGOKqOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.14
Received: from sender-op-o14.zoho.eu (sender-op-o14.zoho.eu [136.143.169.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACCD606A32E
	for <linux-renesas-soc@vger.kernel.org>; Fri, 18 Dec 2026 21:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACCD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=FqGOKqOU
ARC-Seal: i=1; a=rsa-sha256; t=1797628390; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=GgURm1gWCOY2G8HypAW4gMcl1eQ6831GAKUVfvNSRaVPGj78VhprctspAAP9n5IYQ2J7MJMgXWoPNxQ1X9sW86kFnO+7dZp3qa1sks03H6ONdmiUWa84FAigZvGOau7q/4f0lRT2zx8R8ZJy7pX2cA20/1j17LCwQH9QilY0GIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797628390; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TE7+qAhF6TkuSdGiR2FM5AZQcBVUu7qy1eNEdCXefW8=; 
	b=EEVdG13n2PhfliGGozb6LD7GrHej7iu2ma/ae0lZiKBqhQfPctNVouPYXiXwrFIRFeQh5jScoXMk9CbCunGNRd1tEx0Tu/OOR40cyYRgcC7w09S+TyXGLsZxz2SQoUldl1EtkEKl1oSp3iLM089elvWNsKt9N7jZG3mVqP7rqj4=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=FqGOKqOUmFbyodER3I+epiXgotuoCxaHwQ5oNWAWZwJqEfQN/enByL3fA9FDzpo9bln5c+HPnZlV74oqxgW9FJdkdOdQSBYV63hW8dqKnPvwN272Js4QznhjSeE6Jg6cII+XukzZwJ2oAzL/W+EQ5bbHPISSeDB9FfR3Bl+KM+Q=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=TE7+qAhF6TkuSdGiR2FM5AZQcBVUu7qy1eNEdCXefW8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797628388525575.237500801363;
	Fri, 18 Dec 2026 22:13:08 +0100 (CET)
Date: Fri, 18 Dec 2026 23:13:06 +0200
From: Igor Velkov <iav@iav.lv>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Russell King <linux@armlinux.org.uk>, Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>, "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, Chris Paterson <Chris.Paterson2@renesas.com>
Subject: Re: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from phy_resume() to __phy_resume()
Message-ID: <20261218-230435-re-607e91e0@iav.lv>
In-Reply-To: <TY3PR01MB113463FB20FC50C03F10A6FD186222@TY3PR01MB11346.jpnprd01.prod.outlook.com>
References: <20260412140032.122841-1-biju.das.jz@bp.renesas.com> <20260412140032.122841-6-biju.das.jz@bp.renesas.com> <b3521be0-c5da-45ef-b6bd-64e4a7b97966@lunn.ch> <TY3PR01MB113462DBCD0E25184E2B1630186252@TY3PR01MB11346.jpnprd01.prod.outlook.com> <TY3PR01MB113463FB20FC50C03F10A6FD186222@TY3PR01MB11346.jpnprd01.prod.outlook.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Apr 15, 2026 at 10:00 +0000, Biju Das wrote:
> This kind of cleanup/fixing will be in 7.2 cycle, right?

Is a v4 planned? stmmac with an RTL8211F loses the PHY interrupt
enable after hibernation for the same reason (ODROID-HC4); I can test
a v4 there.

Igor
