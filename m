Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305860;
	b=nQnbCHmhctib68sWpcAe0yxQ17yjF98jZK7yM7E5AG90jmVJ5wEfRR1758dQmlyYsFgI
	 PiNYOqzT7GSAni646vblEunleeIKq9bF+e33oWA0s+HYisSVFuDr7wemuSIPjS3tsihSS
	 8W0BL9LLgJ2PnTbK36FGiezn55ApIyhVAIgXTbecUcTuPquwK2p9837nRTRG5H/Wm/9Ud
	 ZaJXTO3yiOnVsx8tDspAZUEmtcTxyxbrbpGKNQ7N54o98meaiWTxkzkm7sVfZjsnJiMvJ
	 uWT8itaKr/oyHRl++fd6j21hhz6PkAjcJ286HgDct/11QLyaan7PM/aIzITV/sfcXwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
	b=b+QLxuHO8g9tuKsZsOEuW5jZy/DULwj5gf/EpDoXSSz7jvCXatN+oSH7dEPA8LVnduz3
	 qN9gjpMnFyb86izUbaGiSCmCMSqYGsLkSUyqTkHLjbCwLP92ycqnxgT2R1kCzC5q4jWr6
	 UcUY3YLY6w0MlGxRu28bBeddA2EgkbJLo3Sahzo96Z4EOX/WyZqgfhUibZfo/COY3mDhj
	 G1u1K9d/NuIXHj3Ob6weJf5eAOjroZId8vptwdiCEFZjL97NFW/ry1qLP4eRRWP/3tp32
	 oNGGtEgf7flhptneQglUNRo/YUz3UAptTUcNboM+Q0WWtWRkLr4cBCv7F+wdKkb2iQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mrWea7bJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6915A606A336
	for <linux-renesas-soc@vger.kernel.org>; Thu,  3 Dec 2026 13:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6915A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mrWea7bJ
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4fb5d96b3so15252367b3.1
        for <linux-renesas-soc@vger.kernel.org>; Thu, 03 Dec 2026 05:51:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305859; cv=none;
        d=google.com; s=arc-20260327;
        b=Vt9L2clM3nDF34+XF5XVsmH8W74+8T6zq+H3SDXXwseWqO+rYaG8GLusRGVhG8er47
         1JzxMPdIwrEXxJv4cNb/9wZLZWn5DcA5dR7Nv8N/c/HBniajnA3AaIKxCaVNoXMfYOFI
         +z5UDBOzFV9KYh5qKpR6q/WCqXpUM7bDHwmY/ekSRhi64W1jpzjXLCMNtO8b7bwndjs7
         1cGBx+ou5LpXL9smSBMiMiRHCZ+i3L+OqYfANIIqtLAo9QKbaEpcoBC1tNhZ2VjDuQBw
         gw9xBRj1xp8QkVVOpmKqtBTlsgEcrQB3oQ1fmcp5yLt0iiTRBF/LX9ZWs6rT0mDzp8J0
         MKtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
        fh=mdrSMX02rPB13Rir+xVIzlrUeGWZQiDKgr+SgKk2TYQ=;
        b=EVhoyn1xRHAwp6vr6ML9048nzatE5oiFCO8O3bg9Loo7U6RrZGluhmu6bruVsh3CsR
         jASdej2XRbuY1hD7Ux9izE9WZH2gbTidjsJWC6htPYYhr6u+eW9jP4bYS5hvyK8f4ZiR
         cslEU/PMZZ7yz/DH1+XTI8TBGTMZhhA3MQMOEtry2fiESGP/tyCpMLDrv7c4KoBRHQOY
         ZgXm3HdN9vLk9bHzvutRn/X+cI4HjcGyC2ZLgXaGKSNeIFqpiKlVO1hZQCalCSgDMxjs
         1yj43TPrMn4pcz8a6rDtWWq7EvdOLpNK0IHNv9TWgRJlASpThUOyxsbZMZUjHzeDpUiF
         jPFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796305859; x=1796910659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
        b=mrWea7bJSTjgNWQeFQSeQ+zMuK4lowbCKBGAjhuNewioUL0Pdp/iMWuOpsEPNovdRK
         Ns7Q5JJkDRt02nVSqqtTkc+LUjmgkxGCFQLIUT3McpmaHpY4L4oL6D1ljHgTrKL8NPSx
         QnelKwVRzyfOaYnVEODywr0A4INniD8HlaixUbQovRA9cZgCy4B0PCEjaqaA096+yZD8
         ceiyFYNHO8Lb1XEHrdBH3ayK8hWCDNPTZsY2e3Zi7j5zk6KLTly2qoH6U8m0tSUFuN/d
         /8kmeTaZ557wgtKh7uMLBx9uo4VVIII/RfWNFyDoA0Lfv0Zm2gHQc1jGtZ1VpykMNT5U
         U0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305859; x=1796910659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g98yPAZxHuKwWBD8whxaQq8rdgIEwsKg2brMaxR35Ic=;
        b=Hm8Rb6GJfuhGhLJSADDDDcYmvMNFv00YDHx2EuYepxUYB0KNtBuaTglPJFYdhctaUf
         UKX8eNZ/cvl43US87MXz9nENQu+Sa3FFvEtCtG/Vu37ITiSDNr3LOWpptrHQbMJMGNFg
         08+RIwjSh3GHI3bHLQ7IYcpVmz3By0Yx4bUURsDOEUC5BD/0nknnKcNnGg+9v7NyLUZW
         VL3lsZqolxRfAtMqWIO/WmXUSutxS+LimLAgeKeMmutPNz8m4sPi/G+/RClXmmA37Yfe
         AX4XHJmVIzKQJ6O6kzSsKwpCpyQZpuLIHoO7zCFUcQm0pPvjYbHG2ZvWEOfEa145ZRyM
         5mHw==
X-Gm-Message-State: APuU4Z+VbFV14FkcQsZI3ZdyotDq62H3S2gDd6GqP/eRcCtBR0xzFfzi
	740cKnncU/ut9ckXvffYjLhj+PtVhdOPh3Ix5UZm4I+z5XIiG+hdOXkVlzj1O2JM0gYkTr8Ebx7
	paSDSDHjOpFzd+rdSNsemZCiupmpcfjRLYekZdDswSg==
X-Gm-Gg: AZFdTZfJ2sJptoZHrhbeTlNdzMyIRVtxmbrgUeeRECcElfy3mV9PqT7fNTEB7PT74Q9
	sB+BxMtUZefFl+JnLXq6Wspk2BMEOzzkf8HPM5IidbcnIT3w/kvg54r1hEYnls2J36HGG2meL9h
	U5mS/aEjKvQapFc4lnduK2kZiwY10Te49pGOcadJcg6OjnJs9FFJUtl1rQyW6/+9eQ5ZYW7qZvj
	n42+TGARh6ahcwIpufMH26/ytsVEbuoDk/MImQmLV94z5Z+lMmz7cqB6yrVJkgeo/kK63VyusaV
	Zns+isE5X+T1rNiBLdMYU9hNXqwj7MfpU+srU+9Uh1gI3WlKsdEeKdv+9jJuRk6vOZAM99U3zUN
	NwKSQ3JeOC+XLhY6OjpoBj4qwUPi/aDqPoE35ofIdSCIQ3NfxNyrAolecJ2q1TVLW7X1yjCU=
X-Received: by 2002:a05:690c:338b:b0:8b4:bd06:d72a with SMTP id
 00721157ae682-8b5f5965b7dmr10379217b3.7.1796305859456; Thu, 03 Dec 2026
 05:50:59 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
In-Reply-To: <CAFQZb6JXZPg3Ku2y5bKPFfJRD+qdR7Th5sUa01+t6FB41mYRuA@mail.gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Thu, 3 Dec 2026 07:50:47 -0600
X-Gm-Features: Aa3M54o5sqpQp-eb_LFimFSrHxNjsRK5FHhXoGTCmGNfMVau2p24MvMlGRSQWio
Message-ID: <CANLsYky79gbFQ0Ogf6fN_7zZjN6grgvTWXprBW_y4N8LLgofSQ@mail.gmail.com>
Subject: Re: R-Car V4H remoteproc and RPMsg support
To: =?UTF-8?B?TMOqIFZp4buHdCDEkOG7qWM=?= <levietduc0712@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, wsa+renesas@sang-engineering.com, 
	geert+renesas@glider.be, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 at 22:24, L=C3=AA Vi=E1=BB=87t =C4=90=E1=BB=A9c <levietd=
uc0712@gmail.com> wrote:
>
> Hi Wolfram, Geert and all,
>
> I've recently been working on IPC between Linux and Zephyr on the
> R-Car V4H Sparrow Hawk board.
>
> So far, I have managed to get RPMsg communication working between the
> Cortex-A76 and Cortex-R52 (RT0) using MFIS, shared memory and OpenAMP.
> I've also run some stress tests, including virtqueue rollover and
> backpressure handling, with good results.
>
> Currently, I use U-Boot to start the R52 firmware and Linux to attach to =
it.
>
> While looking through the mainline Linux source, I noticed that
> rcar_rproc.c currently only supports Gen3, while the MFIS driver
> already supports V4H.
>
> I'm interested in extending the existing remoteproc driver to support
> V4H, starting with attach-mode support and reusing the MFIS mailbox
> driver.
>
> Before going further, I'd like to check if anyone is already working
> on this or has plans to support it. Also, do you think extending the
> existing rcar_rproc.c would be a reasonable approach?
>

Extending is always better than re-inventing.  We can revisit that
approach in time if need be.

> I'd be happy to work on this and contribute it upstream.
>
> Thanks,
>
> Duc Le
>
