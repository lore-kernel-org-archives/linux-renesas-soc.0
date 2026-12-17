Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524259;
	b=sH+5XZamP1/+P9jmZlQbFsmYkJg9DwM+lZFRofnJAJwDOzL+LkD5py6RupvoyesQd8T9
	 XozxDRPNbdSkDFXmgS4UkC4afM90w4wrWiz1bz9sisjSGTI7UL/eQkiGAmdkQhK/n2iw7
	 neRC/T0FpE70AD/YN9J53GGZEvZNylNrhSs8ksRvCJtmQ6WrutMfrutqDAUndvkljyamr
	 2aOKZ+acSNeaw33BxpVMYkko9derSj/ro1ATb5OysjQFJ1+Y5NOdHE9ude/PIS9BhSmCG
	 TCGkMA0YzD/jssH+2gcmiWos8+2WYE4cSMDIA1N+FAfkwA0dvbFr153bOSqFmf4yzvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524259;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FT/u1qvMdzPvh7hkG4UolazjYSUwTOLvAfdTadZegIQ=;
	b=VsuFV/91ySGVBTgh1ovS1E5qDUkkAGF76ToRMvJTmEEx5394n8Wwv16v23qO2Bw16Q4F
	 6g9UEXffTpGNO/9yDHvZ8xjjt0zF6SHvQsXQ6RoBVkGcwdDmgi0fgXFFP6fMeIuqTzolQ
	 0uZnYIMXMJcScZol+rX4j9+DYLNnXSRjUqNuZrV47HhZuZhi6yENyFcG9gXVkd/FXCsrH
	 /S06BbgHfksDPxOf7gCBhVVh6vN7KcmnYB0+uubV2otR+G+U7YvJDgUHVUoGa0jvrmzWb
	 zMpkptk6kaZe2eBdx3LY0qZu7epjqrYQA0+tX5+8gqB14TvenbQZ2kQmjgP8raCLBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=P0QyIb7G;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1441606A32C
	for <linux-renesas-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1441606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=P0QyIb7G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=FT/u
	1qvMdzPvh7hkG4UolazjYSUwTOLvAfdTadZegIQ=; b=P0QyIb7G7JP+0wgbhIkO
	XA9B3sJma1mf2aC9jcq8e7G7bm9lafE3trtCzc5ky+pVkaGjFN4yPw0KzntL/QNf
	qbl1yJOek/5dyg2i4+AHFg9PvQ2fDAI8qOYJrXJmabOyT5OH6qE6OzimQmUa21vo
	4A/fuI2EyaaFPH3MP/8DYrXxifLDhK4KBKVlKxPnwtBWI6NaX4Nt5zAtWfWw9RwV
	D7BFUmdHxB6yFEPmQcapOqHwcs9BnHgiu8Abzj86lUsEBGEIyVsnr/j9ePejX0IW
	45mjQ85ZAy/V4j0vOrJ3QIqSNc3FcbKV84ALcxLkpxRJBlwSlsHDAiG2iAShcIbH
	aw==
Received: (qmail 2145346 invoked from network); 17 Dec 2026 17:17:27 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 17:17:27 +0100
X-UD-Smtp-Session: l3s3148p1@82g8utZiutUujnuN
Date: Thu, 17 Dec 2026 17:17:26 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <ayQLEmTslNv2t6iR@ninjato>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
 <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
 <20261216-stable-armband-4ce0434a3c39@spud>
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
	protocol="application/pgp-signature"; boundary="Wlmi/OAo3xAPJM4e"
Content-Disposition: inline
In-Reply-To: <20261216-stable-armband-4ce0434a3c39@spud>

--Wlmi/OAo3xAPJM4e
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Conor,

> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - renesas,rcar-gen5-wdt
> > +    then:
> > +      properties:
> > +        resets:
> > +          minItems: 2
> > +        reset-names:
> > +          minItems: 2
> > +      required:
> > +        - reset-names
>=20
> Same here, "else: properties: resets: maxItems: 1".

"reset-names", too, I'd think?

Thanks for your support!

   Wolfram


--Wlmi/OAo3xAPJM4e
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmskCxIACgkQFA3kzBSg
Kbb5UhAAtO4CPiok+/BU5XLeFrQ7VDoj1u8UqX9aUDki5vP02NJ5f/5MI5MGUGhh
mZ0lFa+hNO3plgnBTe/lFSfEOXSqNdrPiWXxOYmbICc2II6qUxNsNPc8GmFvQDcR
0aJgsWV2U0q7AqCZHMluVtt/UV1VZlBgjyqcklQMYSeWwRYa8tAqHhVoU9SuMBNN
JrOcRp8FRWxiImw45dvaAfHUCHP9PuRls0V16LkNWpgucP1YBarGCXZCaW10XGAV
49Wkpd9REuUbFl7hyqqxz2tJohNhodf9ueOy5x0Gk49BC33OSOeB+gBJTHM8qvPL
jY9qsrclqP56OaEz3X90+Kzt0Mnj25XXYiSXbvHf5kROn+3XWMjjARacJGRYXtBz
/0cihWmxxBOGLvA/HBowdwOSBp+avnnQcHz7PmQSUeQaBRlY+HxCpziSHVSFqF5+
WeznTu3PqwIEkMCjvNPnYmlO8iUv0ySC6POZEOWXKttk0D6t2959kk6y2lR5hZrq
9Z1plMbS9fN5+tENLqg17FEMo80B2JJZebStRdNVhOI3/pp+wC9OUSrahh3lWWXl
3VmO8n2OriPgJcp6g9Ir9Wu+nxb49LBe8ISHlRGiW5MqIpi8QYTR5GnQ5msrAhqf
OEfGQsoN4+qXpWUDWgwJKkoV/KUhSEVbMa1zc5OWEWk/y3tg7tU=
=jFHk
-----END PGP SIGNATURE-----

--Wlmi/OAo3xAPJM4e--
