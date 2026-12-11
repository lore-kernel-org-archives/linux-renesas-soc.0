Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999249;
	b=SjUqprysjUyj9majPkPVYukvd9liSAQlUXF/OrI3Z68XCvaT9I3srnW18sbUV8eut5uF
	 MPn0B9x2a+TNh3RFZoqFD3Y1ZQaODADrabcGacxtKpF4nq9j5oNKTEKcfRx60ek5sBxVa
	 G92kBXT7xWNjBAMcpkeKBxFFXn3FR2hb4Jdb4KH6Hqy+A7rciRYkZrwCH8xZvnIM7mXxM
	 TE1+kRB9iJoEqV+YPpPx86onsYStmSp0KGxgR7sFOX1FJqU3pD9YQamr5k2foj848smte
	 s1zafT5UlPAL09vTiIVudkZWUnfAWP3QBLHlFjgSq5yfOHYXsJgqCdAdXxuVQMPNzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999249;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rVYw15nrYDJoMQE9MXdzjCUhipN1XVb2J/BEXv7+7Xs=;
	b=Jyo8VulCDyoPyR8vkoUjemQkLgsO0Mlgs7cHY6tNCzLBdQuVEoQTPNGwTJjiRqWhj0ux
	 MVnT2a6WjHFp99HefJC13GJOcOvD0j8PzgFmsYIa5VxAclLP2ZET8SVju4SUbrbPiP69X
	 jWJJltkYG0qb2gLaUSZgn2q3XR0J7+V5bp0CHBU6tcblAOXbZodyx1WuQTRBQIlRl7Lug
	 aRwM3LHTUo/8qJDSpm9EZfO56MU+1HBGNIw0+YMIBcURGS3VebsYxiY6XhWioR0aZWQv7
	 easq3Jmb9u08PmaDREsmf3gNWNG7nWFkLnLOGxF6FICCAi1w/tuHcMQosqHvnRZH+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHHY+WsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5343D606A31A
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 14:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHHY+WsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0761F01563
	for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 14:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999249;
	bh=rVYw15nrYDJoMQE9MXdzjCUhipN1XVb2J/BEXv7+7Xs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DHHY+WsERz4gkPOnYv10n6yA1v+AW44HabWwB6QUIvBiOGUxLaffZlKMYk8QG+0+M
	 KmzHvwwGx/xBvijmVbPD7b/7pfDwQL16efKngKy/hQ7Ve4FbW/ic6vG46Zd5WdHgzt
	 4HdLXF5Yhc8WOoP7psGedTKPJ7pPjhfpW5pU9yADI9Kqo1Yj9aItgRjoZndt5mJaXT
	 2WVt8r7+KBJOcXVoNtynAWTxAw6zMl3iIh33i0VeFz+jAXjd+jO+lmcbpQ3hma+c8C
	 WkmnyGliTZYMJMbA6CGMx74tA+7KEFt27THa8XTaDobUWxg8os5pEQEQKu+On6XsSa
	 mfEFgbHbPy5CQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so690578e87.2
        for <linux-renesas-soc@vger.kernel.org>; Fri, 11 Dec 2026 06:27:29 -0800 (PST)
X-Gm-Message-State: AB4q+uGWUZcrDqY4z09Zu8ykLgY5Qg23Wl8JUSEouPerZKEWHagxs7wF
	eZ9XhBwBUTZy2DohXROeye7SSXw2VyAnVWYs7NjGwM67/oFnTRwGLfcpvsciYXr6RxdXQfokMej
	96QkkSMjZ6A5CtgE1CQAYhkzekiohW40=
X-Received: by 2002:a05:6512:b8b:b0:5bf:dc0f:5f07 with SMTP id
 2adb3069b0e04-5c5054e5c5cmr690755e87.20.1796999248010; Fri, 11 Dec 2026
 06:27:28 -0800 (PST)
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
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
 <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
 <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com> <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
In-Reply-To: <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:27:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
X-Gm-Features: Aa3M54rJMNcVJCGpTH9x6NyaqcUz9C4skZnh1A_BIbRhYBI2LZF4XFNA9gYvKb0
Message-ID: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 2:39=E2=80=AFPM Lad, Prabhakar
<prabhakar.csengg@gmail.com> wrote:
> On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> >
> > On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> > <prabhakar.csengg@gmail.com> wrote:
> > > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.=
org> wrote:
> > > >
> > > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > > interface. Describe it with a SoC-specific compatible followed by t=
he
> > > > RZ/G3E fallback.
> > > >
> > > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be a=
n
> > > input to CRU1 (and CRU2 can be an input to CRU3); this configuration
> > > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > > redesigned. This work is in the queue and should be posted soon. If
> > > you have bandwidth for this work please let me know.
> >
> > This sounds like I should rewrite the patch such that RZ/G3E
> > is not a fallback, simply?
> >
> The media pipeline for V2H(P) will also change. Since CRUx can be an
> input to another CRUy all the CRUs need to be in a single media
> pipeline. So this would mean we also need to update the driver.

There is no reason to keep bindings and driver changes together.
Bindings are in all essence a separate project.

The only reason to keep it together is if the driver illustrates major
changes to the binding (such as for new bindings).

Do you need massive binding updates for the RZ/V2H support or
is it fine with just fixing up the compatible to be unique? In that
case we can just do that.

Yours,
Linus Walleij
