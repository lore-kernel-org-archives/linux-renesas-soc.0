Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228690;
	b=bwVVm9nHS83XPbeNpOQZE9iErxubh6x807tFsAkDYXcXX1dsyrgpTDSuPNLRSmo+BN8N
	 M9n5w2j//wrWS3dmfQdDAPZCxioaPrPDpT6SURTnez/cHGz/XGj2BikXyGhVlJmwfgOMf
	 +imCNJSi4mLRg9JI+BK1yS20QLL9l5HrrjkK0ERw/tQIyZbvuBR+I3blPRo1zgKR9b6WE
	 shNCURmPDzcouNLkw/S6HmHXbPBP/AvSlgcDWyHWR3eq3Um72PAZXVvke27GuvLpqN/H+
	 UH1HbQib2t23k3yT4pWDCvduABagqpOpVNmQIWS3jdUvRCZvnWTM8p5NWh6Lz7Lnk4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228690;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Cm8vzCA5qUfz7JPebVCJO+k42zylt5w2Vpuf4PUMniI=;
	b=xeGobDMvnHRQYAeH5/vU5AdZdagDV8bnUSWZgVa2k6WI6Zaw+AtOUNwmE8xGONL40yIn
	 ISnUHFtP1ENFsC5ASCIKgmRHz00tZYWZG2zqzdo7jJegg29av2UNfsn32xhDkervJmSlD
	 3/Bdegmn16a1N4/T46KOC1GFjIHq9IFaQVdGAhTL4EYW5Q++KMxqhNBWv0eWZedkhmhCY
	 0uv2gWdIOjaTJIWnftSEL1rcnWOe+l5l+HdvkroMDxy8yT0NxQtD1IpLKykffStPi/MD4
	 SiJ8YhiZe61XyGt82RkzWSVqd/bYnikj40iW76A7AZA+EWLr0FINFwNWtL1PXLGGhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90429606A329
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 16:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90429606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so3805792241.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:24:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228689; x=1796833489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cm8vzCA5qUfz7JPebVCJO+k42zylt5w2Vpuf4PUMniI=;
        b=cOm7syA3O6wdzMauwbdNmx6tH4Ktiaask9Tcp/q1JH9cPVz0ArRyEZL3ERuV0mZwXi
         1bMrrOjsSaw0iwtgB4qoNwhGdddsVXAIeevoUZYwOX7+zc1x/RncTO32e81u1oLXjQnX
         MHM3/JsLN9yMu4LDAtqku7iMOI+cyDey6XJ97mtKzspd68lk10h99kMJltgfjaILVlqL
         jhhaNd5fXXKM8uF+XEwMpNwueWT4VmoRTp0BB+beIruHSBg03hdPkXBiQ9bY+lnSWdQs
         TGFd4tVMh6wkrwtn4gP25F97B1OAutlaKCoeKpNiOiyf8jniavig9E2tP/IQZgOkyejs
         ItRg==
X-Forwarded-Encrypted: i=1; AL+hErH+9yDqWd8CB5KNjIxZ1v5gr2R2bQBWZJmLb0mpxiQWiSRHvhd0vozO60RqFvkVvvsx4PWGzmyoPs5mxSO8QJCefQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+c3C9w7ZQqfo7+jb4BHQ9nqFlWyBFu0obFDNWJK1wexVQEt8jJ
	bqfByxHZOGoTgCurDPYaWKJZeYnhTztOzM9R66XIc9YgyKmvaPxlJMLYd4rRWONC
X-Gm-Gg: AZFdTZdWhbzO7xXMAf6gn2vZD/0QRXsdujTXtybHnWRbCjXyNTMwtpDbBNW+yICI1Hd
	PNmSWqFAhUn+yKrNfh+18+NZbItEYILg4kkASeL3U7Wl7iKeefMJoytUCcyS6hguqdRkvGa/BmI
	SEgdth9NrFD832nW048tAyRTZrRl4MS3qX3k/QjaH7yoAo0/cw9LbaYxRYe6PnHhZ3/nMSzCS8Y
	nFeD8OYnUtD/Vw2RnuScXgWtgQ8F64d6+SnTqt7tkuHuFZNp2irhoT+qnmYfepxSStG+Shyg/rA
	ibE3L25KBw9iZyfrcydV2dtzGgbPSwQPa/R6xJU/eFxoUL7SoiTCSFJJumi8KuyNILhTuRLD/qi
	Td07E8UczQsEOjfBYfbSHy8CSKvBN6qzPQ+vaDkg9XR+SqcOk2hdEbv7dQ1xpUQrQzABmugUjO2
	ODzD1t5nDucFJ01xBFYtbPdm5+LTXOqK/zBMx1Yy2FieCGFJbKAghnfvDuz/8cpVuuCgyPkC+om
	GHOppB009FYqHjtA0wVCrHNkW6vygCjZaTTPKAFDdoEkMwNO5Ib1aE4M+DyuMmdwb6W6yrsVaS3
	86xS9fxjDd5yTiR7ZYrBXkj3dLbAtXNk0Qw7q7u7055MsfUA13CJy1gWh223tpp/HN2cuKFFcjd
	RmGb8x3F2Le0=
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id 71dfb90a1353d-5ee8aea71dcmr26079870e0c.7.1796228689412;
        Wed, 02 Dec 2026 08:24:49 -0800 (PST)
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com. [209.85.222.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b5a91bdsm40520441e0c.9.2026.12.02.08.24.48
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:24:48 -0800 (PST)
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e0d9b3438so3177980241.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 08:24:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsVvdc9NUlvYJ7WQEtRFdiAWbyInqGhN5j7jfmKl+ZvZW9nM+PvePLMw16sRoFsT5xzhUgRfb91K9LKON8ouURHw==@vger.kernel.org
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id
 71dfb90a1353d-5ee8aea71dcmr26079776e0c.7.1796228687923; Wed, 02 Dec 2026
 08:24:47 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:24:34 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXoH8mEc6O=qCUqo5MYkCj=ThKg8zBF-R3AiQX93BUVjA@mail.gmail.com>
X-Gm-Features: Aa3M54oGFLEHXFbLGDSjOti5IQlNXa__6gBlWAZYYBf9XRCH5Bxcor2coNf1PrM
Message-ID: <CAMuHMdXoH8mEc6O=qCUqo5MYkCj=ThKg8zBF-R3AiQX93BUVjA@mail.gmail.com>
Subject: Re: [PATCH 3/4] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Enable the ADC on the RZ/V2H EVK.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
