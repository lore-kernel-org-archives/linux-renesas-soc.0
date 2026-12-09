Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835155;
	b=wQ18ybOTMD6NpT8slEdDLolKhWUyavhuge9gIZvpKMjyep0rNVAvb+NP2s61UvzIchN/
	 KRhBAsSMC8kGf0iNe7Pz1HfDMaiwvRBI7HpS9csnXtN+kk4JZNNffAjff+iDu/43bMsQY
	 RzL0zQqQTQNlG/EJpy+y3JzIgJwWSJMrBnqIhqbDhL/3aBuspviXXxUyEORD0yKZXxDQC
	 9tCNVKaQYa6SNTHD3z7bJUFsyzJH82brwfoKcjKwq/A/GQN16SoQymAF2GirgWrY+58tK
	 +LJiFenS9f/yB0lBqsc/CREmPybKEZNf0IVwcpqyQREsPJHCM3kl5wtyukU162YAZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835155;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xJg3hwe5sloIacOQY3jsWWHoXDTouwjJM0WDNVu16NI=;
	b=IIg7DLzFGRqPlHgXTJHOw4Y/ugp55lqeKLOxV+H5knQOotMKdO+cNeHrbhR7EF49PMfN
	 GYz6w/+EVrmYnc4mh75hV+CkYF31oCdqjdDbqGwxiVts0yBKaZUz6IAGG6WARr6vjiZ34
	 VegjeWPhFEBEINOqpSLWGvfK3iMITTrp0XOgT+Zzkw6KafIRkYKGfSuCLIYl+a4wusogc
	 aauqNbBoplgdiSW1TzE/oawyBG+g8IDsrlDsRN18JMvntTQsMPgNx6INe1qPN75uE8KOs
	 91XrhZpURXoUUQX0cDmESjZKE216I4JszS6bRDuBAki2PNR9oNme2wrFq6+XRv351aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AE460A2625
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81AE460A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=xJg3
	hwe5sloIacOQY3jsWWHoXDTouwjJM0WDNVu16NI=; b=G/6F32vXflegjNUuHuuk
	DzD+yDjK4DphC9S0YSWw/0YjJdK4x7HmCBNmXCoz6RpGUiXlJgTJmhoPcH/zgteT
	OKyFa81buWCwu7lBenIfyvkBojtzhotI5xQMDC/C9XGLDQYFQt7Cp6xoGEx2cLjt
	T0AfNg7fHRvlxXeod4itcR/zQ2P06o0EhN1SMNHSGmbHTUjYyYTnnwDJaaJbjvAb
	8QKfOoao4kvFsjYR4yDK+5+BDwo5zTHO6oCy2GezYeYLaAJZsZENqfqC+mSZcHWy
	VVorddNZtg59jj6D/hRcixNLiHpnv1ar3t88k6RNjuCBVkCvNJnscK7HM6ajrf7S
	7w==
Received: (qmail 367880 invoked from network); 9 Dec 2026 17:52:27 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 17:52:27 +0100
X-UD-Smtp-Session: l3s3148p1@q9ejSDZiCuUujnuP
Date: Wed, 9 Dec 2026 17:52:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Andi Shyti <andi.shyti@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: rcar: release DMA channels when host notify setup
 fails
Message-ID: <axmHSV7B4otWSc47@shikoro>
References: <rc-b1-20261110-vc-182-eee62ef398fd@gmail.com>
 <ec57d879-3b89-43d0-855d-723086e0a9fd@app.fastmail.com>
 <8EEA85C0-CEAB-4E68-AC57-4979DCB7369F@gmail.com>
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
	protocol="application/pgp-signature"; boundary="xT4rmbxqX3AOs0LP"
Content-Disposition: inline
In-Reply-To: <8EEA85C0-CEAB-4E68-AC57-4979DCB7369F@gmail.com>

--xT4rmbxqX3AOs0LP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

> You're right. I said pre-Gen3 because the driver disables Host Notify
> on Gen3 and later. I overlooked that the pre-Gen3 controllers don't
> support DMA, so there's no DMA channel to leak on that error path.
>=20
> Please disregard this patch. Sorry for the noise, and thanks for
> catching this.

Yes and no. The described situation cannot happen and thus the patch
description is wrong.

I think the patch itself is useful, though, because we might later add
some code which also bails out to 'out_del_device' and then releasing
DMA is needed.

In order to not overlook this tiny detail in the future, I'd vote to
apply this code with an updated commit message. It won't hurt now but
might save us a leak in the future.


--xT4rmbxqX3AOs0LP
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZh0kACgkQFA3kzBSg
KbYwyg//eKOMEQjZo+UGHjPl9Hw6oOipSWhV6Lf/Z9Yk4+rtbdPwAt7jJUOyY4N+
ROho9G6tZlFuNMLHSMa8QosVon0HvkjSQj/JX4++Z3U38PCfgYEhRNJ3XrIaZjg8
ID6ZATUrtEbrufQoKbB3yi3zSzatRtvcJ1qbQggm/oYhC86TtqERGQddJIvJsphX
RtM+9EMVM62SjoD3rsJDClFPJ6x0ODqvXaxcftD9bZcAjiG8ewZn5mxq6uKCtmkF
uWZlR6NdS9LOy5CqCS/xxFgGWOubMpnnfX9TacUVpdhtShx3un9YbRXcJ89S1klJ
Nen6lrWC2msA1YvvX23o2h+k4OwQaJEn67px6Tibg33zcmabXBJoV+OQLwKRyf9K
PgoEzrlFwfPmfoDgqWitWsk8yGWrncFMFhIXjnyK3YCGeJIIx5QVGRtC7ublFBCB
KqpqIxjzD4q9hW1g4jm6UTB7SreSST4yUHxdHtX7r9qlrvMRx1AJdqRK8+re13zh
SlshIyH6KZf4TG1OFDU7YPmT0aQKAyhitZ+xIp7Frql4aDYuhaGvdWqwlHPmiKKe
ggCuFE2BUPluKAC+5rRvhqzvzUhWI8BS8uBr0Pf4bs0CqE4iDizqWYNODpr4dL5O
bW2D3rRydebWy8IetvN9ECrUhpm0SoHhbQHKuI9pN+LC10oj97A=
=IP39
-----END PGP SIGNATURE-----

--xT4rmbxqX3AOs0LP--
