Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302667;
	b=QlQjFUfCJD5ee1bQ3frh8v5gc2bHSdVWPmVOCPieuLA9ripnLv58cPDlBfJmdvVUB1ax
	 AjNEWHcPJBa8mlg+dGEwP7QZKUFEPI8a+39gnCdeNY1JGKiwO4ZKYbcztFmKmiUSIf4SF
	 l43EMG4qgh23zroB1O79qRM4X+SkEOw87QAlJackg0QduQrzapl5omnzSlW/xwICYovrH
	 G+T3/Mt5x/G83MqQi9N4H0E5yNf2z8YaOT1GxKQuhT43yN5F8G0MmWUBfhAxpT1BGsoY1
	 KzOXDq2YiBU67fJ01zoz/zEQMMKlKPxumF3GHdlKrpS50tTnv1vm99JGyesPeNsY8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302667;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=TaRzLh1Q+PA/evDWU/uu0fDF8VB3pjfBAUbAXi0R60M=;
	b=xr/xAX+N8Mk6+laMmGB8a6hCtX+K/TAjt9Kw6gJGQghGmlv7rXxZhZZ2CbqGA09Ih9A3
	 Ah8o7o5MVpr36IN9S51nvNgQlq/HlF/ReQkZQXpJE4HkLBH/aeYWd1Z2F29/viB9Gjmu/
	 ZHSeE3RNHXTCz4lKnIRCcH7sZDEtKLCjr8t0l+ao4pX1jk1iTVpLYvMu69p26u8XOUwJO
	 Ppr8Txh0eNsTjWiZDNeyfDMNRRGaJ0v3RsM49694OvOdEDX7U8T+QCHu0mWFvxaxv7YBo
	 TUPW+BI4WVQJz2iNPOleaZtWIk1ECqSomlxdF2KtyLEBu/+o3FT6/Q76aoft/BQU5fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vq37nXwh;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A952606A31A
	for <linux-renesas-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A952606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vq37nXwh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6226FC07289;
	Sat, 26 Dec 2026 16:30:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 69F0E608A6;
	Sat, 26 Dec 2026 16:30:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CFE1A11550051;
	Sat, 26 Dec 2026 17:30:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798302658; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TaRzLh1Q+PA/evDWU/uu0fDF8VB3pjfBAUbAXi0R60M=;
	b=Vq37nXwhbUsVKVU7YGQQmDM7di5kv/6Mah7jMwdHTxpxH7JwMpkev4P+Gb3QKbpghi1FDB
	TJzeUaMppjFCfrEwgDs2luAQX7Qjc+DCZw9xCJjeEotbVwIZNpbzAKqnohyU8J5ZzxIHLc
	ylooscM9PCvZC5NDQM062ZAFUubTI24OciY/z4TQB0cfYZBFJdRu0tlWxLDMPYh8u8qkJR
	1ZmSn1FAAN4FGkCndlRNttxRZC4yi1EqTDiis5zZiBXMpM36ftE53kXrB54J8L/JCJzj5E
	evza1h4OSGqKrLBMlOozGdx28CYKh+1Yc6xIhaMVKolDE/kowVV0YlmevU266Q==
Date: Sat, 26 Dec 2026 17:30:56 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Geert Uytterhoeven <geert@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] i3c: Make bus rate constants unsigned long
Message-ID: <179830265020.2445761.16379632490390755905.b4-ty@b4>
References: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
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
In-Reply-To: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Dec 2026 15:30:13 +0100, Geert Uytterhoeven wrote:
> Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
> have type "unsigned long".  Hence add "UL"-suffixes to all definitions
> denoting I3C bus rate constants, to make them "unsigned long", too.
> 
> Replace the related unneeded use of min_t(unsigned long, ...) by min().
> 
> 
> [...]

Applied, thanks!

[1/1] i3c: Make bus rate constants unsigned long
      https://git.kernel.org/i3c/c/8704e453a745

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
