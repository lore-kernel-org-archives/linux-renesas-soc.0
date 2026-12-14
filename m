Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239917;
	b=TpQAnbAWsSngYg1Pkw9fSN77FznatEENrHIFizUd3otahkZh+LU6/TUs9vIXVhOQqBSN
	 okRtGCK6El3yg5xD4JvGiuyKETCaLaHuNCaD1OoKf6/rWIKXUwI/giW2U59qOuSojSflO
	 /j9f2j/PO7fL/vb+i19guDj9b9lsaYs7COaoP/MF/vCf6FMmpqO8ownPCGwG2mNDBxuPF
	 gri1IpnWT/fv3wJkyizlA+sDTWlrZXAWf+568qITDCF9lGWkqtIldqvrLta7VRrrUSxD+
	 kDcETLctvnrGFYFXBEA4gs7gYH+4Rr4gcz6pvTSRxJrzGDYprZIlMHGbo538k8VoEow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
	b=rc6IH31Lv+3zW2orDPScDb5JkZ0bolaqaM6HEGap40kslgxk4D6mozaSvsJp81Z0ar00
	 PYZAq9NWGxzPcwu42Yahyi/P1xcqrOCNhhZ41w/Xpd7TTELMvb8qrEo1+z1foSFT77DOa
	 DdIHgEye6czPSjicoivK4vFhkLu6XjwkxY/C+MJu+WYZgsneCq0vFtBc3EWhauVpqfENb
	 x/KaH4lKuVmU4je1H7b0V7nrng6CygyA2yeuQwtafP5EqqYkxMFbW1R5SDRjD7asRHRNf
	 THiYa9+WuSE7HgTSTG/LCUhe7y326O7Xh1hPuUovStsAZo8hocQZqwCv9ER3SzFcrYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2UjK0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3249606AF20
	for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 09:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3249606AF20
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2UjK0D
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so410843666b.1
        for <linux-renesas-soc@vger.kernel.org>; Mon, 14 Dec 2026 01:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239915; cv=none;
        d=google.com; s=arc-20260327;
        b=XbCGJkIv90DZR+1STrh7NUxWoxHQiYvcgrb5yg3WBCq632LmZoNinF6A3eNJjLw/s+
         PBQEKBKOiD0hzy+6quPpYV8J5jpTK/uD3QZuDhGfvaKgeTFfZmhtiRN2cG248lc9l6IO
         GDmkqRalSk2Cg9agxrnGptigxZ9YE6i9jVtns0NZWC0v2Qhx4nBz0D4UgeiVNRKSQkxA
         OwwvpkA7LQRFNuRhjJ1alt4ltKYF073DAWD0A4s216zR6DxUH6N4JUImILKjhzXbgcxq
         iUJaqoFuw9a/n99N3lbnM5MGzIGDzz1T02Qiu9hP3v56sEVkopeUMIlv+a9pfgWmjmt6
         vV2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        fh=kIurWGqdtwsf5imeOZ5RcmfFBJwaiFEPhRzLDwqOL2I=;
        b=mQ6sHHt4eFjAa7cv4/4FqNN52EtrABIByF+Xxxg2pcr0/y3Mw0cIsH3F5XM5Tk6lh5
         xFfEY/dT3kU+8b04NZfLqD1UD6LY+JufO7GLRb7hwvggUrCZ6W1Hp0+zQ/M/uW09i94U
         NponQdrkW5KjijpNV5G3MjOxe6L9XI2c1N1W4gCcG8Wus7ORfwul2DNJPM2Z8e56Wbjb
         XHjx2ineEnt+nHKSfrfX+74mx8eunX6sOjh5ZWnvir79u4c81WGLQ2x3phz0xtKL4/E6
         Smgu80oBa/7238PJSTRlEnHZcJwlBq0m5PF7swFDkfCveXPfgP+aNIgwnnsLunUNTN7T
         g4mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239915; x=1797844715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        b=Vg2UjK0DJzakKYWzSJPt1PSVNzCeG58lzDsHDtrk02VSiMe/J7thBUXCgBQKJt5TjY
         OWYDEZ+RB8jH+fjEkq24PBY7kjuE3uuPVjAAmDl9WbOuNuvActOukyLX38im6WDWeT60
         ztdDTkhNInIAEvo6lZXz+svwGu+yqxpy/1qKaxKYn2AyU6miVBEYpe6LQy3kspPdWA6m
         gdaWoJLjjYrZoltIz4ZSYcg6aWk3+GrgL+XIbdZhC3zufA0wL8xrUe8fK6aJznPP2jkY
         sjyqKp1czCEYQlu1qa7u7jUKOJvvqhOzYbSF8WG4/8MMv7mS5EvRTGtDy7mDb3v4uyLO
         8hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239915; x=1797844715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EviXquA+znDde6yTDx1kZe+KchGa55TgZvz+Ta0v498=;
        b=s+7qx6yCN78cIT4BwBxtbowLIpBE2Xc/DV7GKkQpKSMKAg+T1o5/AzASSDGzWzDofp
         sJvXRlyXERAxzoo0l5aNrGcOxaEFtfD8E2hM9qNV7IlnCNbg92U1bVT+RC08Ml7wRqvx
         V7Z9OoBtsSbV9+voFthfFucPbKDERm35hOsgDwml0UaH3zXp0tdfON6UscfmAjsXts6s
         gSMGGp1yqi2EXac3q8RAFFy3B9ch9n0djeJwppjEUTTZ3JnT9xzLrbdaq+5iIQSyLv6p
         CKsA3z9IRF1B9bSvOh+Km4NREUSuN4BOZ3ptPljX7r/RJfh8hcjH920N15heaHuBgtpn
         561A==
X-Gm-Message-State: APuU4Z8ZLb4de09VgVSh7jJCIsAx9fvW3WTg84wnvzrUhdQvXTof09Um
	r0Cx/gNUXCKX79bGTa+KyvF1RmG/P8NdurLmOJa8cFGLR/a+AqffNXlXeq6A/GvmWgGFJ22dijk
	rfo47ra/zS6CSSJK6zDMbwTQgkC4JWso=
X-Gm-Gg: AZFdTZdRMCtKU0DJz5Mg5un6ao8wQnX67jiUnP3cRQBQPUGujURtEdCodxuCOErntI5
	jzjMIxALkxsolURLRZR6LuainFUgFK4zw16okHTMfKY6DkRVfiXoXzA3whO9xqG9WMojqC/T1TY
	29u0ThlA+1WTqHHepsRNu/8oM3dGFSNaORCiShNyNfELbqtu3i8lVRwCMErJZ5WLJP44vQuFSfM
	vr3VxWlsOLkLAw1AFEdz2lP0yw6K56AlCxi4qz/6x/+obcK9W0foVwEptWNKkXB5QqfoCS0wbSy
	afC49izmw4/xWb8SptH8KkRXxYWVOfluQOwSHLqQxXX9W3iJnDUJMIHaKYPcfcXnZWWLDxDrUsi
	2vujwbHuG2he/W8bOxFHhkXH4ncbP333/Lx3sqMl3tcy3aOn40WQYGgmGJYYbXiwNMt333o7SJv
	0pNTUknwBKKRpFochyQ86YYfY2MGvg5xLmPkORWY9m09HFfPpK0F4gM/58N4SCJ7Qg8J1MznKAS
	V5t4JKXEnk2HIPKjnJK
X-Received: by 2002:a17:906:d54c:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c55f39db750mr308877866b.45.1797239915007; Mon, 14 Dec 2026
 01:18:35 -0800 (PST)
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
 <CAD++jL=hkSainFRFNKXgkMPr5QssaR2wNaFRDexHyUTjpZz+hA@mail.gmail.com>
 <CA+V-a8uo+iFLexA7b+DCTSdP9QhpT0B=_6qk9PN7W+k_jyhxng@mail.gmail.com> <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
In-Reply-To: <CAD++jLnbdDXF7RzY_UgTYiSYNxPZ+MX3y6+5df_hsu3ZB8k6Hg@mail.gmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 14 Dec 2026 09:18:08 +0000
X-Gm-Features: Aa3M54ryjxAZgSDOSqfozVPKrVRL5oWN2PyXiMRUZcTNmVKdW94t9ZRM_UmjHks
Message-ID: <CA+V-a8tVJsGXF2B0Ggb6VhSSKKS6JYiJU-2_9oNp-m2SswPifw@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>, 
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

On Fri, Dec 11, 2026 at 2:27=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:39=E2=80=AFPM Lad, Prabhakar
> <prabhakar.csengg@gmail.com> wrote:
> > On Fri, Dec 11, 2026 at 1:21=E2=80=AFPM Linus Walleij <linusw@kernel.or=
g> wrote:
> > >
> > > On Wed, Dec 9, 2026 at 9:57=E2=80=AFAM Lad, Prabhakar
> > > <prabhakar.csengg@gmail.com> wrote:
> > > > On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kerne=
l.org> wrote:
> > > > >
> > > > > The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> > > > > interface. Describe it with a SoC-specific compatible followed by=
 the
> > > > > RZ/G3E fallback.
> > > > >
> > > > On the V2H(P) SoC the CRU IP is not identical to the IP found on
> > > > RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be=
 an
> > > > input to CRU1 (and CRU2 can be an input to CRU3); this configuratio=
n
> > > > is not possible on the RZ/G3E SoC. The driver for this needs to be
> > > > redesigned. This work is in the queue and should be posted soon. If
> > > > you have bandwidth for this work please let me know.
> > >
> > > This sounds like I should rewrite the patch such that RZ/G3E
> > > is not a fallback, simply?
> > >
> > The media pipeline for V2H(P) will also change. Since CRUx can be an
> > input to another CRUy all the CRUs need to be in a single media
> > pipeline. So this would mean we also need to update the driver.
>
> There is no reason to keep bindings and driver changes together.
> Bindings are in all essence a separate project.
>
> The only reason to keep it together is if the driver illustrates major
> changes to the binding (such as for new bindings).
>
> Do you need massive binding updates for the RZ/V2H support or
> is it fine with just fixing up the compatible to be unique? In that
> case we can just do that.
>
Based on the previous discussion with Laurent, since a CRU instance
can be an input to another CRUx the media pipeline should either have
all the four instances in a single pipeline or at least two in a
single pipeline so we can connect them. If we update the binding
accordingly, I have no objection.

Cheers,
Prabhakar
