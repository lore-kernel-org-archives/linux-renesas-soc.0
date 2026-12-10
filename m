Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897155;
	b=EGD83PlNY+8HZj6BVpybe49ZPCyEE2S2tqkpxs1PIlt8VK0DjvHHXfF+wCVOsMVmGcij
	 WZKmzpQ8hhYk1P1keRnKBX4rzhFda5rDkFt/dCYv7X6poMBj0WmVpQuvBsykIdRxHqEcB
	 LOsZBOhf5fTSx9sm1Edg5U2HPTuztEJFesjB1xO99iIRizEVP1c8gpqKnVHV7LsM/1teZ
	 gkwBZA62AZJeVCgMXtXFzNNy47vU47+X+NUHtoJW54N20EoQ17MF0ItVL6vPGms/hw5cX
	 xJFCzKqfv368r3rLq8wd9VOVUO3YefK96nPyzoizLRKLXWTvb2mxVq/IVzyAL/LK8bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
	b=a93PUy8dVucg2uTIfHbAt35cz/YaxvCIaO5lj8gYHLax3kTKkDYDqbCMJOfxSox34PdG
	 cZ++PKjgqiEe4EiAHDnUR2iazu2JfSD15F2Cbvp4kYJjXfgWMG466G+dZB065hHYvWwED
	 E3IxWJ2mp12N87F+idZcE+IritZQGyaIK86H+E0QFnengoHujtsynXn7lzqd7H2Pt9V7N
	 X75uJBlzgPYy+iOe7DIZE5nGp5xdSblHZBgnz03und+qmOPyadJzE+U52+bj+2nrilfxu
	 1ebxXt8wKgn5yxBRqDDAcwQVLjd4KOPqqxYsVfPfhRdyCZxnd5re81bxnigSAO4VUUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7QIOw9t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0349606A6A9
	for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 10:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0349606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7QIOw9t
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1203044f8f.3
        for <linux-renesas-soc@vger.kernel.org>; Thu, 10 Dec 2026 02:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897153; cv=none;
        d=google.com; s=arc-20260327;
        b=gPwCF0j8ZsIyOe+9h0LY7bkEukoLoqeLpfWQnczJoI7EaHexZvdp7EsG6N9/iDS6yy
         Cx4XxSYRJQqOKFC4vkAk8ZZ2+PHEN5WgsWzlCZ+5H+W8CZ+uflVTXNxFO0nQSiLqGjE6
         HLuiY6u3q39Yh6l3kEJgPfVQoqlwZvnieJ4zu1QfAGz6AwMZq8w5YfNpg+H/IejOUqxY
         CwUt920O7PRJI60yMFB41bNAbSKkS/Qagkn2qUVQmt7mZQCx3fFm8PxLVOwYUQT3frmM
         +8kV2pG8bqZohbzK86nieBEL4xBFk0Wno7doD/HWSIKv+etWhdoodCgmESbn3lQeiVJS
         Xctw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
        fh=lMRwREKh9M7IPRWPogpyTEJm6fd5W4Oy53c4Lzoj35U=;
        b=eihDKDIrp/U0jZKdcpsUxAB4l1eyuyMjsyZKSLNmxcm+6WRP00NRlAvhKfp1Rdz6Sr
         qyOPE2bHpbAf9B+CGBfytqHQLbjOJsz9ADBBCpJkGXfVkosufEfukUnO7eXv2v1eQjoi
         zYWYHSoB2MaJ2O/FZWXQ6V65cz7NKv5oryH6uzlmXh1LIRIEmGjHp90Mry09nDxclfye
         Fzi6q/D+34dAoLcYzdK067UlEyMCkLcDrSILIfJyNCSjdfYiop9zFNZvN9DsDR0pQICM
         yw4d9ORZBj96gOlCrcx4Zzz5g08h44pZbhzFwYLBMqzN9mpQhf13cim/gl7U8Z3p5hCp
         W87A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897153; x=1797501953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
        b=G7QIOw9tALmKNMuKJHxt9OQ3b+GOdkH52ASHHF0m9iEmq+hXzfWkj1gdY68ImukpqU
         da7TA9/h5TARa5tAv/gzVhDxbhN0cS4icn8kq1KIPZ6CUxy9OKHshNl33LIsov7ERNr7
         aJwm+2uu0BU3dtaXvMTGzV7JDU/Afdkc6VigNRtKpksqyVqUm8i7o3nfKCj1BvZjL41w
         sB+zh6MdlUb8lhnxAQ4rCO6b/RnlSrpGHJBVKCwd/9SGK3ZZkiJEWQ7zWDap1q5NpXRr
         B4j1DGkL8cMI7b68fNab6oCO+wHTOtvfyekHxC4x9X1sxtvNGSSVhFM05TzrgForAZ5z
         4d4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897153; x=1797501953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
        b=ZNKaLE9wk0wxxy7dYncy618UUCKGbuJ34DMuQWuN8k2/xqY0XmAjmO5vgko2feyco8
         8AknfEetUD0Y/e41bBeOIvsOWaoY6oKai2t5ZZIenbN4bKGzO2IG6yDX6X3EL2eAZdQ7
         6lEpvWpb9KfokgB7+L3LYrzUdBssp11TNGm4tqdVUJfAouRIGydCfOjoCw+ohJh5TUyo
         aUkU5YQSbS6dkA8xYIcbgQc1a4ES/ULRXoNMYufyPPP3a3MILdQrL82OQo9Onx6aX6Pq
         HHS8vHq6nljnkeTZfIN5ubD6A5P73UJrqHy03FnCwyrKnGwXwbXRAerR9gbbx/FCTT1r
         VFNA==
X-Forwarded-Encrypted: i=1; AL+hErF59gCd0ynQeG/smEfW3JJeiV5Rf0LnBSndWWMarlMBgZV19BDJ1Py2DAt+fuxBfWOVaKw7+ZcLVOsD+3ED8T7D5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFr3yxIirFVmem0smZomsg9DoRYJDC4lbJ1isIaojl0SWbWIlhF
	Y7qr+DpGPenxgPhwazMU22vpC9zlX8B4aW39J2r/DDPd5j5mdi61kzRKU+7vXbxvpS18/bg7EgX
	CfGG14THR3LwNN+8TUioePzaD+jyv6w0=
X-Gm-Gg: AZFdTZcjU23owr04jsnyRv40VXJL+WAQTOtVErruiaDe7JLRba903m6utfu1NWIEJRU
	yLuy6QVm5be3v5+t1HOpRl8/c0ivnSjP+i50gGK+aly2Uv1RWOyqWPNzX/6rE+AWfxlok+E3vsZ
	KA2gaDjWRmFTz7TrthVCoOrF9k3jIBJWbJfW3BTOcpC+ARKsgQq9IPniQH4GtnIFRl/GGgH1hW7
	Th0VVapG6BjF8BDf/5/5zzqZAilNxLEbNRy0IPVjsSdJjypRZ96kQlXkqTdfh5raTZr3O+3uZKc
	r5yCoVP57KbgR62f9sCrjxNCnk/GLy/yWznzO0biZPGYlhlvJMvgjdBbR9A9nB8ClISQZD5k0Vm
	tYDHuqVNhpGyPaPIXuMyRh2hD8FYJvPHCmf09M2+QsVc/VxQ3ynXELcGy9YOCCbFaGIbN/32zFk
	mc1oBq2hZTm91OpYTAMDW8jt35E+JOvk6kWHilxVyULQLO5VPb5fUAsoa2HspfRVWO864cTDEr8
	k50y6NqPD0X0/By0ynw
X-Received: by 2002:a05:6000:1789:b0:4a4:39bb:970d with SMTP id
 ffacd0b85a97d-4e040bf6df5mr9322200f8f.2.1796897152824; Thu, 10 Dec 2026
 02:05:52 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <willemb.17b39b0157e48@google.com>
In-Reply-To: <willemb.17b39b0157e48@google.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 10 Dec 2026 10:05:26 +0000
X-Gm-Features: Aa3M54pQRQtxKX1dm7F85TYiyZU8RAFtkHuFBAB8sNJUzK-Hq6OyuEhvEeQAOKg
Message-ID: <CA+V-a8sNjJoROvDEaoQDuWZEiig6uJFYJ25ppz1KrGMFhJTH8w@mail.gmail.com>
Subject: Re: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H
 and RZ/N2H SoCs
To: Willem de Bruijn <willemb@google.com>
Cc: =?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Simon Horman <horms@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>, 
	Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

On Thu, Dec 10, 2026 at 2:09=E2=80=AFAM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Prabhakar wrote:
> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> >
> > Hi all,
> >
> > The RZ/T2H and RZ/N2H SoCs integrate an Ethernet switch derived from th=
e
> > RZ/N1 A5PSW, but with a different port topology, additional clock and
> > reset resources, and different tag control-data semantics.
> >
> > This series extends the existing A5PSW DSA driver to support the ETHSW
> > variant while preserving RZ/N1 behavior. It adds a distinct DSA tag
> > protocol for ETHSW, selects switch topology and tag protocol through
> > SoC match data, handles the ETHSW clock and reset resources, and applie=
s
> > a management-port frame-length workaround for an ETHSW hardware issue.
> > The binding and Kconfig entries are updated to describe and enable the
> > new variants.
> >
> > v5->v6:
> > - Dropped the fixes patches which were part of v5 as they were posted
> >   separately (and now are merged)
> > - Patch #2 is newely added to fix module alias.
> > - In patch #3
> >   - Squashed the kconfig changes into this patch
> >   - Updated commit message to reflect the Kconfig changes
> > - In patch #4
> >   - Updated the comment to clarify the SWCTRL port speed selection
> >     mechanism
> > -In patch #6
> >   - Added reviewed-by tag
> > - In patch #11
> >   - Squashed patch #15 and #16 from v5 to limit the number of patches
> >   - Updated the commit message
> >   - Added reviewed-by tag
> > - In patch #13
> >   - Squashed patches #18, #19 and #20 from v5 to limit the number
> >     of patches
> >   - Updated the commit message
> >   - Dropped reviewed-by tag as patches were squashed and patch #20 wasn=
't
> >     reviewed
> > - In patch #14
> >   - Added comment about TX_ENA being kept set on RZ/T2H
> >     of patches
> >   - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
> > - In patch #15
> >   - Squashed patches #21 and #24 to limit the number of patches in
> >     the series
> >   - Updated commit message
> >
> > v4->v5: https://lore.kernel.org/all/20261120002549.1908299-1-prabhakar.=
mahadev-lad.rj@bp.renesas.com/
> > - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
> > - patch #4. #8, #9, #10, #11, #18, #19, #20, #21 and #22 are new
> > - Added RB tag from Rob for patch #5
> > - Updated patch #6
> >   - Replaced the patternProperties expression
> >   - Added maximum constraint for reg values
> >   - Updated commit subject and description
> > - Updated patch #7
> >   - Rebased the patch due to previous changes in the binding
> >   - Replaced the patternProperties expression for ethernet-ports
> >   - Set the maximum constraint for reg values on ethernet-ports
> >   - Restored the RB tag from Rob
> > - Updated rzt2h_of_data to match the RZ/T2H hardware configuration
> >
> > v3->v4: https://lore.kernel.org/all/20261104182105.1102555-1-prabhakar.=
mahadev-lad.rj@bp.renesas.com/
> > - Added new patch to DT binding to restrict to use only ethernet ports
> > - Added restriction to validate the reg property in ethernet ports
> > - Restricted the reg property for ethernet-ports to maximum 3 for RZ/T2=
H
> > - Added RB tag from Rob for the DT binding changes
> > - Added return value check for of_device_get_match_data()
> >
> > v2->v3: https://lore.kernel.org/all/20261014131906.990077-1-prabhakar.m=
ahadev-lad.rj@bp.renesas.com/
> > - Added new patch to restrict ports beyond port@4
> > - Added a restriction to disallow port@4 on T2H SoC
> > - Updated commit message for patch #5
> > - Fixed typo in commit message: swicth -> switch
> > - Marked of_data as const pointer to avoid build warning
> >
> > v1->v2: https://lore.kernel.org/all/20261001154326.754314-1-prabhakar.m=
ahadev-lad.rj@bp.renesas.com/
> > - Added RB tag
> > - Fixed review comments from Vladimir.
> > - Added info about the IP issue and the workaround
> >
> > v1: https://lore.kernel.org/all/20251121113553.2955854-1-prabhakar.maha=
dev-lad.rj@bp.renesas.com/
> >
> > Cheers,
> > Prabhakar
>
> This fails to apply cleanly against current net-next in
> include/net/dsa.h:63.
>
> Please rebase onto latest net-next
> and repost as v7 (preserving the existing Reviewed-by tags and including
> testing details per the netdev-bot+sinfo query).
>
I checked against the current public net-next tip (9bdf19a2c247,
"Merge branch 'seg6-add-end-x-psp-flavor-support-and-selftests'"), and
the v6 series currently applies cleanly there without conflicts in
include/net/dsa.h.

Please let me know if I'm missing something.

Cheers,
Prabhakar
