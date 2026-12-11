Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995317;
	b=H8raaV+rxq/sOdNw17YY8iHoXaX7jTqxgGq3tMZnUu4yZjUhswrYPNV7EpE1p5NP8T9F
	 gHHGq+8wBXu5IWlvnN+1zKMjKzwFZBQ+eVBTbA0R5GS9gR1WFBWaRpFNPdrwHUaT4phKR
	 oqEKE/IpC/kVkZqXoOi1b5QyFN6n9lgu3/p/7a3NomIPrJJLvxQUHXUOnppqMDwdx5T4e
	 AbLaUGQ9DxeWKt6Yphv7TghAsLhoYkkvNMjrVpbXvyzvoklfbx2BjurE1SqsIOnunwId+
	 Q1vXc0mJJ5/m71JPAspqLSjoNfnD8WX6vwBKCCK5b+LR9nVR1vdfUcvlgcqHooJ+egg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995317;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dmYJkQlMwKHj2roQIiaT/8hLy4i1Tw+bouE/cK2Av08=;
	b=5NZohQTeZ0n5lBV7Th+89ir0/JZwrtRzi8sUJ/YOJ8Ss1JeGgyC3AWB/K/qzvAhtJkWb
	 1m7yWJ0J3uwmnnSazStv4KcsoU8xKPEF6639tmaonHvtA1TAMdbCIocvureqLSUoeSA6c
	 2l8zzYsTgZZMAnfqV45hrHuN8lS6hHEQZq+U9TFO/Z/YPV75KzSHjRz1mbemUkXovCt4q
	 dTM3mcDrGZzYL5vvV70UbgiEVflzqTwVSz/8SKWSrmKUYSo75wqE2hfHu4F2uugcZW7kR
	 AuBjXl9rNM917z+pdy+fKzInzWDkuzwkUETYXEzAq3ITzbrv4VbaqMr+YxsHz3pRkdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hl6vH/79";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B7A606A31D
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl6vH/79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5ED1F00A04
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 13:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995316;
	bh=dmYJkQlMwKHj2roQIiaT/8hLy4i1Tw+bouE/cK2Av08=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hl6vH/79McxKzOwb4zuoqhWAIOc7I7WJ9VEAakrmUA93F+04Pr/sc7Ud7RpWJbhIo
	 JciPZfRbM7LUVVleXquyE7oFKCKU1GE8Uh0O8avVzzy3tHVycLkrTCLRDk8ZrJvA3F
	 CX6grblJ1hT5uopkdMQ3T22ARzNYpHLkkHxwNe6gBsOIveXVuojgJ5cHAYXDk2tN1I
	 R5OADZnlQ7DKDwNFfl55B14WOuDawdDq8jtryiWMKtn8A4TYU5ki+jyOIkY4VIvfiL
	 4MZcExnrdyeQM2UAkTn7Hd0ousJe3OFAj/BEx6wE0h7ZZSCqiEp+0DOvW7he4ezy/l
	 qG3woUuMt3sZg==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ace304021eso6738841fa.2
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 05:21:56 -0800 (PST)
X-Gm-Message-State: AB4q+uGlqnFNK/hEKvOFLfpjw0RqvPiyLsQs/+umaLW4gzIAu42EB4/G
	db+tW9ATHPgdEOvY1N8khV35WtCTVe6xFF+Ij2YOQyLv5DzwMp+C+LKAc9J/W5AStGyOfbc2U0Z
	tOw2AL+azJ0XeXdC9TDmcEzX/HgxjW1A=
X-Received: by 2002:a05:6512:110f:b0:5c0:465:3fb2 with SMTP id
 2adb3069b0e04-5c505462dadmr633998e87.3.1796995315737; Fri, 11 Dec 2026
 05:21:55 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org> <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
In-Reply-To: <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:21:43 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
X-Gm-Features: Aa3M54qRB-nxOFWH5qN3K5rW1T-0wQUQDGqsdsFO5jOUoxqt8dL_JVtxHemLOgI
Message-ID: <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
<prabhakar.csengg@gmail.com> wrote:
> On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> >
> > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > interface. Describe it with a SoC-specific compatible followed by the
> > RZ/G3E fallback.
> >
> On the V2H(P) SoC the CRU IP is not identical to the IP found on
> RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
> input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> is not possible on the RZ/G3E SoC. The driver for this needs to be
> redesigned. This work is in the queue and should be posted soon. If
> you have bandwidth for this work please let me know.

This sounds like I should rewrite the patch such that RZ/G3E
is not a fallback, simply?

Yours,
Linus Walleij
