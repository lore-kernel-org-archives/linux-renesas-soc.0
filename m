Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979764;
	b=5h1FOdDxDV3cAVUp2StcdJ3scTlsJ7nBG0jPJA5g9J+Plfgdq8QTaIEjnV7Asxt7WlXR
	 /20+BtR5nCRz3PJoBD7gIT6S6+zOJ2N6YDoOtO235WY1vsSJWpSyd/NGv+yAKp+4pVD5O
	 PSEmcP919KbG/v8koK6Ed9Q1Q7DiOXtxAW79jPSZGkAM1tiiV+4LPsGfPBCMg9xHKn1VR
	 +P/NqG49iGpdYvvWAEki85jukWDzuqa3auPbg+2IihpQ2yXDy1I+2FSGN33mq+1Zss7wT
	 FVtDh4/r3JsIDmiOgk/PmDgxhcXtstubgEhy04gFZeZfT8KPi56fM1FCTO+5XVh/ggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979764;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rWkHCVz450qFon90xeWOButCUNpWM2ErR+/Hv//FbD8=;
	b=a7Ctdh+KvH7TZQDIFRkG0DAHz1IOvKWXhRg5tryEA+ABFa1RFF+2HZlOgbOapUrOqtoc
	 GsaTrj5KM0AhkHmi1OuC+hR88+r6TKOAw3PNTzflhNmBfrUwl213/DaeI8YPzz0AspgfJ
	 vwo0WZvX+dSt6rO2/YIV1ylX9/CahkBRKXTmTFJ0SM1W25YeW0JjsQHuU0LCfUrUfhm0Q
	 oj3j4OnOuXzPAzG2jD+a7GP4Hufc+z/XBJIIh0LQ1IXaucn1uYjxcO5hXZHCwTujXWzrN
	 IVASi38+aEmBi+6b0+YdYhQsQ0Ef+wKOm9p96jOcTFMdp9PiooYXhPmMJiqu0E4hCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=cd37xgCD;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B438606A334
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 22:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B438606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=cd37xgCD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=rWkH
	CVz450qFon90xeWOButCUNpWM2ErR+/Hv//FbD8=; b=cd37xgCDaY/if0Q4waZL
	yHWq7MVMFNw4p5BJdi3j8GYAKI/NGgzLkAvxw4K0cfQcI64HiszRD/jGVi90qDtm
	DugdIwo7TAPOgNIXDaFeIAzt+W2PA9mWOke/3Oo7kpY6zEvFMECGpyQleI2MjpnE
	FWZeoEHq7CQqaD1B2SfDF/5RupyyPcJzZY5UTuUady36adz5rHqugNFrNfAG6tpV
	N6Zpc4wM2vJeUfP3CZcDFIkeHhJVXVS/J2LsfO5ZZKr33GQIwK1qxe+O6akxqzJk
	hIhg+I90szZqfAaTPWdSNQSE3QuwAoBQxlWeyXXaLA90ur1mKJRtNXStwB5zPqky
	7g==
Received: (qmail 2223354 invoked from network); 22 Dec 2026 23:49:20 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 23:49:20 +0100
X-UD-Smtp-Session: l3s3148p1@MmzzyEBjSJgujnvT
Date: Tue, 22 Dec 2026 23:49:20 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v7 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
Message-ID: <ayr-cCYZjDtypWcI@shikoro>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
 <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="3QNqWW3NawWRXKhA"
Content-Disposition: inline
In-Reply-To: <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>

--3QNqWW3NawWRXKhA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 06:39:37PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
> its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
> HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
> delay and does not require the OSEL bit.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

So, my only review comment is in this patch a slight part missing in
this commit description which I described in my review. I think that
maybe Ulf can add it while applying?


--3QNqWW3NawWRXKhA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq/nAACgkQFA3kzBSg
KbaSjxAAriHEjKtWvwfSr2P1H9zWbrjqGz+/IYhY2L7Gnl8jm2tOhGbzukciQ/k+
cyTFD0w2stMUmdU1E+AP4GKGjQ8ZElL647boIkZanccVlw33WZ3ODjyY6udRhusT
yuM0UXiRWbOCdt0mqoK3uFQthAczSplubh6S17LtBJUyt1xTGMXdzSGplvf/3zbt
O20a+ZecF5FWlHBMTwKuHg5DAftRzTziQ7DQQ1SSu5IOKg8HddKkpsAWNJ7rARIy
gfgFJpQpQnq5k/AseudrqYcfep4PFeMXSoL3+FXgi4lm5eZUVAXqk11GMdXnYJ/m
iUTFyST3WX+7lfQAbQmcOYBUaoU+8b7J0Vl9nP0I8xqviTkFc2V5JXn0FeKUEKR7
FXK3AGMt4lMxBwuaxPnWfXgU124mcaHHe6CRVbg3jC2BFmdakSBfO8yCT/zUhF1m
Nh6+NUBJW8Oo5JDvf0U7H5REq9HP/GH5vsU8n0QyTKtBCp0sM0GQxc851JF0PJLn
mVhtwDUDsxJGXVA/UtFzjxufArk4dg4sVzTFV4Rn9zgzHbfRwnd8CyrcfgfGBpgU
bifW0jdpA8k/xyYt5X5/mBCNvhmEPVPIlZBMeNDabiLgz8G3hJ3YEqdrhWPPrtyB
BRjg776mH9adXY6I5fR2hAGW3yXPHEFo77GcOc33RiGzqbFcvNk=
=QDnP
-----END PGP SIGNATURE-----

--3QNqWW3NawWRXKhA--
