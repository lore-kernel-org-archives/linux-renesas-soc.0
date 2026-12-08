Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765415;
	b=gSPo3UAn1oy2HC3bqnN7icjf7I2RcKZS2OpwAsZNWBTRt+WfhlYIXo7QnpQqTTQz/pCM
	 PfaF46xFamSBdVGQq58uTikhQ77YXLfNA8TjKsA48a7Qz2LrwgTg5Dk5ALh4KCIGx3apD
	 AUaTilb/l2K1zxtnTM2wFT85iz4q2LXCXmcfcRVI7w7jbs+zddM0uSAlxPGBwa4UL7/S5
	 4j6TqjG2apIQWZHn/oMVGro9LP20hiLH613mJ6qCdSatVFd43Ody08DQonPV7/BXABhcK
	 lxm2CV65fjUL33RCbkyb+izwPSnNU0em5KUKHQwNNmyhFt1nXPrP2waxmVt57FzNU4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765415;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PD0YIHSe2LOmV5nu62MYTJEr1GTfa761S6OiCYThUo8=;
	b=ul7V5onvrsLDzp6fHU7xtkRJmCGviXnL2RkTseurDHoPlmS8B0yslmoIDe0Lwe722Gqj
	 PEHL0KhdtszpK3BLU9eB2B2yJEM5WtCEc3wJ9g1Dz+btTvTr/FPor5X0ql8AfKFUlq8yw
	 yklNx/eFYdHSK3ecCKeYnQdj9ifVYW0gXyZ60u9Le6hMUO+vyx4j5KBw0p54Lwb0Jvavh
	 xC+Tetj7z/t9P8xivU2R3ihvwnc6Rh+TpMmZB6pwUmxjejjtut+nH7OA1jjMjtKOtyrIa
	 CGuXjSLyPfUK/N3TG6/6da9zuj2HHKSzIxTUcsyEdxS+JZqdfI4aONVnV250i8/aaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=gwuv2s9v;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7EB606A333
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=gwuv2s9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=PD0Y
	IHSe2LOmV5nu62MYTJEr1GTfa761S6OiCYThUo8=; b=gwuv2s9vWWxJ45vapSk9
	V3dgKwd1hWE5+afAeJci8g2L4nnOX3GWQnWJTGurD3eSVZ605B7yKmWoSPcWNwaE
	yAvZP9En6rPFfuLQ9QOvZhTgdDtFTaST4Hi2SrnEf6NXelVVo4KG+u2wrSlOxP8M
	XavVVx0r4BkWKzkYGnpCs3Wzbw/kGadcWlZc9GYL9DpVNA9TiKe1wAKCV9weqMLk
	2Hka6y9an8mwbWPaXh7vLfoK9agkieNY310MNtX1ULmeOetzEKnKAfD4mmEmmyDl
	/dyxgo6Pxolu//i88YeqiHH0HCbRXv2I5RXwWdw3LiOKPWdrd0DQDQTQSlzIf0cK
	Vg==
Received: (qmail 9637 invoked from network); 8 Dec 2026 22:30:09 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 22:30:09 +0100
X-UD-Smtp-Session: l3s3148p1@SRD3CyZi0OYujnsb
Date: Tue, 8 Dec 2026 22:30:09 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	chris.brandt@renesas.com, andi.shyti@kernel.org,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com, andy@kernel.org,
	geert+renesas@glider.be, fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v2 2/2] i2c: riic: Wait for bus free after bus recovery
Message-ID: <axh23FUhuSI-ZJp5@shikoro>
References: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261207122016.153186-3-ramesh.shanmugasundaram.vt@renesas.com>
 <axao8LGgawn81VcM@ashevche-desk.local>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TP0Yibivs6onYIxR"
Content-Disposition: inline
In-Reply-To: <axao8LGgawn81VcM@ashevche-desk.local>

--TP0Yibivs6onYIxR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> No need to resend just for this, Andi/Wolfram might tweak this whilst applying.

I'll just drop the comment. We don't need to explain that we are using
suggested fault codes.


--TP0Yibivs6onYIxR
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYdtwACgkQFA3kzBSg
KbbCJw//a8KLVSLALgG30vnv7bYofUGAmEdKqEB6PpkojruNELnC0/4Or/1iLO73
wPL1nBQVMsmg2Jp2jCAcyf8/9BsHIbTZX+LuesbqnLx44JzADVHhqQvS6j6FFJHJ
n0VUMO9zHYxWxSkbagC4X6jvKtoJZceig4exKgsFz34zFEEfKYmyTqDOVzeMlPr9
iCnwITaP9HwpOIAJHb6QZy9+ibxCN1+PW5VfFzIvzgWtussb2BfjpUiiqi/tHbT+
bhPk4S75etkRhy+4CtA5qiuv543cKATqJx9VaEeeBmjZBk6DJtwK9vwArqddG7wX
KsNA43qrl6zoAXWunBjUu6O+6rQmkO/YdTe+pA1hQzABTXukfp39/SA6rIxH/xCz
PJwlAkKh3ltHsSgfGb3ui4PWtjcdb9IwgM+Q3KOmWQL6kXfE4k/x+Sk7u9mc/jVc
ZsedDD3fMTQAk+1h5plIo2iIALNE5qMzljF4m24QzwvT6UYq3AcnIWw2pDzLAElD
u6ZZa1zv4APV3x5Npa/tjyeUXU6TK+LjqCBS2EEC3U3nyaSV3V+Suddg88+V2Mpa
xBZ+Y8TCvuU3aIKP+cAoqtQ7z63Vc4/VDE8XA0cUtotErO2CRmBq1co3Hb8ewdPA
IJPRB7RT1gXOeewPnki1fO/GmA3DZcVbIJWwjZrIZujU9FgIvP0=
=bRTf
-----END PGP SIGNATURE-----

--TP0Yibivs6onYIxR--
