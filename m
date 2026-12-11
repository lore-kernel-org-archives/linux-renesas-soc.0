Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004108;
	b=Hi17WCNj25h2Vf6EQ8dLukNMJvgoXs5aaSHugSX7zUq/Kfst/Wad7XpznLYvQqyo8LJ2
	 taijsDHzmPQPVBoiIqrILcWM9AF+WQwo+xv9CAD+y6OHc+xw1VKEe0GydNKP2FCdYx4Mu
	 auvhh/1v8tx15KwTXPHqQcibqFGjBCBibysrmIM9iPD5JB41BzRXR8OdLQpvGU4qC2I6K
	 gHC1+yG2ON9dCUn0d6f2osAvXSSxBSzCNSR5ocgIF9PrqiaoiIWWLN7wPsGRgL5Ek7WE9
	 2bW6tvtPYTSTu6tNz/0FjsA8+uP3OCo7PTw7aw10RoZtsd46gNEsMoO90TxrAlGZtcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004108;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yugAmlH1/kAmGVOw0OBy3ZvFq5+jeNP1X1xA25Bdy6I=;
	b=vPylp9MYiRc9RBRc8AoTFcJBYFcs3CkIDt9muwv/5CfElysR1DYL1LKr2MOM1gBACY7/
	 ve1rGX1RnX6NmeQ671Q8ds9gGjMwcM7W5OlJyPdTeVH6YL3v6heE0QinIAAAc9/hll3rn
	 kq398qkzwvnFuFtjPy1WNpfD3V5TRFBVzHR3XjRW0fVAX6yK/YCm6TLqR88ROXt1Yz4UO
	 jSZdYMaEF0r73acp7R5zVumfywEfwtI2K91FWF6XdjsLsOEJXVZbFodXxUoHfrEvlZrAS
	 sXaTLVGL9aK+snISDjAqv1kjZtdBQQ2ONxG9itu4yh7ZtNXLRDm1Z3nkS+ht1dwdi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="HccSU6/I";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8028B606A31A
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 15:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8028B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=HccSU6/I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=yugA
	mlH1/kAmGVOw0OBy3ZvFq5+jeNP1X1xA25Bdy6I=; b=HccSU6/IybQeWlFsGCb3
	QeTe4VHQHnGkbHkBTyZpAu0cin3LGIVCL5ZaDVwfYd9r7cunUnepVt5kUk+a6fXb
	9zD/y7xroJEL32XrpUjZ1Rm+8GI1EhHVna5jqxm2K6UrwvSU5J2XzalpC877i33d
	UbSjpXdm7jIfo0uw/HzNifSHmMpcFk4QPIbwNOSvy83yJRTJ8L0xkDxVW8zZux3P
	x9A2E+2pLkbfwGe4ib9iTgLNEXk1vxCG5+T//uusZFe7opaRK2mtBXby4+ND1zBu
	PGKAPciz9kzgJQxSGbH9FV1YZWCAopXYnZFwBzRSdZ855jDmut7f2zVeYCxKuZhS
	wA==
Received: (qmail 1501274 invoked from network); 11 Dec 2026 16:48:24 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 16:48:24 +0100
X-UD-Smtp-Session: l3s3148p1@8xFRn11irNMujnvP
Date: Fri, 11 Dec 2026 16:48:24 +0100
From: wsa+renesas <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"biju.das.au" <biju.das.au@gmail.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: Re: [PATCH v5 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
Message-ID: <axwbSDhbZxokwcO8@shikoro>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
 <20261211-sdhi_hs400-v5-2-d885ad14bdf6@bp.renesas.com>
 <sashiko-outbox-263839@kernel.org>
 <axwZGOaBVOhq2iGc@shikoro>
 <TYYPR01MB66033A8E888731D6FFA627B086532@TYYPR01MB6603.jpnprd01.prod.outlook.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <TYYPR01MB66033A8E888731D6FFA627B086532@TYYPR01MB6603.jpnprd01.prod.outlook.com>


> we need to define tmport2 in soc specific structure(sdhi_internal_dmac.c).
> So, it must be in header file for sharing between 2 C files.

Right.

