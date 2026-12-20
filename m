Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797774297;
	b=IxiVAMPaEBC8WlzUb/esN43imWdPusN9CBZwHDjDtETxWHn2cJLjPe6GqlyRnD/UdNxX
	 XNQHtMQVf4DsI2qNu2JiZnWmtgGk629L1QU4fv1uBUEe3Hgm+wTneMJQKtQ83G7xmN9az
	 hDN/RUOBfJuH8fjDuXREoNpxUoLerRBqRJ7Ub6jJsNFquO1aC9c1Js1B5TDP1N6XFiHCx
	 dEQ8ZJsM3zkYLzDCMuRsu8Tid+x3mgVWVRn14lXgGrTrbeda9eV+EWS5VQyeWlh/PDHC8
	 2nm0uV4NT5IDHSe3j4Xx18rlcTf6UImaf3M9CfOf8C15wRcALgA2E/yTM/04pjYVnbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
	b=b2Mcyc230v2+0TIJ0SGPJ0A51M9cMJsHlQAH+kmZPgd3ARdfY17xHIThZFFo1VWLlQA0
	 pTCzhaHcvORI5O9R6hIGQc1Z2TAJf8/e8w6/Ss/GKBowgFMZ/fv0LyLh4gGU+Uaasa5rx
	 bceHt6LXeRydywLQBHGe4yOqJahhnG55Ik0nKHO+3QPnNpiebY7BOZm8LWLUJ1MQSAai9
	 1iMJArBfhIg8J8ICEaLzLO07pAkCG0Yye+HDahDnAUoj94QIKjIubV8rcQokGkJkpiev4
	 GUJ6uZrgA4ComoxIvWD6Cqq7L5oEqS9JjvKzDpkd+MEGAEkl1rAPIZONZoT9B7nzPNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bHZvQt//";
	arc=fail smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619C6606A31A
	for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHZvQt//
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56076c6532dso6747461cf.0
        for <linux-renesas-soc@vger.kernel.org>; Sun, 20 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797774296; cv=none;
        d=google.com; s=arc-20260327;
        b=lzR6khwqqxQuOvTR67jPyb87dSd6cPZ31juOUSkhclSH8nkspi0JY6Fat/C8a1K1R2
         ZCmp3SHIFo2kGGJurOsJfZYPj2kHsDb4HITvw255ljyVeCQhqhUQv2zLv/ye6DE5SLIA
         vg1kbA6u1EsbUKYLTd9lhVzKjG5d0wxe/fbnrbRfTe8my4rniV5r43Z0ewR19vNqlU+K
         zaq+Rk09+BUYq9NwhQApSmIe5x3RKSL6yO/VvZj5eOAod5qw6sYgZfCYQAX5d15+WPCY
         BJRhZxBZKka/zh2FB4HA/V3l85FKwsjyeSRPJPjVet5mbO/01w5cGTDosiN1SQ4WxX6n
         bWGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        fh=zh/tn8M9w9BMB49eZIxJf7P0Aso34MG476lmfEpZX8k=;
        b=mLbN0bk7mTtxRX0z2qfJ81FBPhfWp+uVXhG4r9CtuCOk7HGzExdq50XuE8vLClnPZA
         b1gCB8k1Eb2YxZSGr63Za/Yvx/x0V973dP6i1ZkXhPegjBY20LS6HZR1VFlZaRvCXqJk
         pucpMLkuAo6Vsx0SPOfQe/E5OqzX9mrIlW3owwHN23lAv5pEEfuc7WZSEwRX1bdHAKod
         EdvkUphsrcih8Mff5mzMqwioHLLShPlZxHcKb6W5uV/drwD/AkzHOkYQg00tWQ5sBf5l
         UWQ1BKEUQgsQaJSKm+d9iGjpgdvPoiDCfMlflQw65qJlv/bfFyPta9kYCmGpUNphcu15
         ZKFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774296; x=1798379096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=bHZvQt//l3fA+1kYPM7ySp9I0oyv4CMnWC7caFVuzp4Pr/fdMFFvapLs/EaPWeMp6V
         h7XY5Dn0M1EEOUORnaXjzRoBkkdKpCmSlNIyROrag0N3EO960BesIy0W/U0Vujfvz7jr
         GO5r2AwIN49Q8GKCk9cKnbzoaYCvHJoGxrMEGwcVcfte4HD1oGwsXvSTR+K5G/1JDrFl
         jioPrVIHBrJh1hNQiammf4/DMp4ll1vCezkg9FUZ3/WpZ/OI9N1skx79Dcz7tD48lYq1
         u4XFm0utd8ls+9rMo91TULBafTnoqUsxzEVrvzVQ9CZScOYIhlDQHkx1DrfOMWh10EWO
         CLaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774296; x=1798379096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=FSAib3WNpSLDeHYWI//2eTi0st2S7DQF0LYsK6pwlRl4K7JgBGye6g/ZCe6KlWdf2K
         CJpYzEMg/cYPJSh5mhZouxhu2gvfefjplmmJhczrt99L1Q244LWkNNaHOqpIFBOdCXMr
         V9q9H6NCPlXkVVi4Du2ZyQB4VEVQOXGdJu+vTDzK/UpylF8rZfk6PuP5Yx1/z1PSP8zg
         fFDV59iMkdV7ToujJ9CH/oN8n4mxHev7DeuHim6c2HPhEoXVb89Q8Rze5OWKTrf9Vlb0
         5zvwSHk8VhBrKRQWpWrVOkvr8CpNidDcX/fRfWJgEE+Mi1E2CRcqiP8oRLJNwdXC2VKr
         Ahww==
X-Forwarded-Encrypted: i=1; AL+hErEZw8zu1FGLkstnRt8uSW+1XIEDgZ+1IE/YqI+EEEBMQzn89IjuMeDHdwQExCGG1Ll+OE7IQKewqL8HboJp9OHT8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2iqIbfOVhJn/B9i+7VLkKzjsc2bpRJFz/skSo0iLu15i1ymP9
	sBgmLXUMZBDsiIh12HxPqI82PSbqIwQp2hHS4UOFme6QctRgbYmMlhHHp5sV8KhgE0DZ/O49Elb
	gLxgasbEClNFdJ86U6mC8eIVCmcfbcpI=
X-Gm-Gg: AZFdTZdjQu4jcgsEXnG5rLFHw8KIQ7MG75uyzsFedaUiuA1r0I+yx1x8VFZjcUbfczq
	nuwxwS/vZNEWKtE//EHeKDZmmzQ3l3QpkVVS8zKZArGfIkwjAmFAvzWG6J7A+SNMXmDptNQ1+wG
	dUDUPHFrxEgX8uqaYSuyg2PiL5hu0AAVvS8E4CUuDVG2vNaHEwQVsXU4N92sJ78/uyspg+z0q1b
	mA7JjuimrGYjjzuzkuscw/3sEbSdKTwxrnDlDsAOjC7uyjDGFgCdbtlzGkeMsouHiGRwLqAejGk
	+eLu5g9JYr5PXJbavxelAsDEYg1e3/RsBDQAG4rD2lVYsLY3eD1ro7v8KPeo9o03K0Vj0vcWEnZ
	kwL0NV+hptcNHDwOzTKIxOjvyHANs6kVfgCg1dKDdhcnu2v8dJknwL3/s/eOZDdGxIJTl/gzkBl
	uBgiYR4knZY2sX1KRlmr0EWhFwG2Joup56JSvO
X-Received: by 2002:ac8:5fc4:0:b0:560:7791:8ead with SMTP id
 d75a77b69052e-56077919368mr33905301cf.20.1797774296336; Sun, 20 Dec 2026
 05:44:56 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278630@kernel.org>
In-Reply-To: <sashiko-outbox-278630@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 13:44:44 +0000
X-Gm-Features: Aa3M54qT-aun_GKCKF2wCsT2KGPbaiFSoZTvIZxnVk9qddVQ40w6fCChagPb1R8
Message-ID: <CADT+UeDn4=5LC8qcROcLTe8PqPgHwswe4GjJCJUML9gYFhjh7w@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config symbol
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] soc: renesas: missing Fixes trailers for omitted PM and
>   PM_GENERIC_DOMAINS
> --
>
> commit cfe21b4b28c7e6b7735acab3f0ca01388db26747
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> > soc: renesas: Introduce ARCH_RZT2H helper config symbol
> >
> > The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
> > but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
> > PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
> > selected.
> >
> > Introduce a hidden ARCH_RZT2H symbol that collects the options common
> > to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
> > select it from the SoC entries. This fixes the missing PM selects and
> > avoids repeating the same list for each SoC, so that other SoCs sharing
> > this IP (such as RZ/T2N) can reuse it.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>
> [Severity: Low]
> This fixes the missing PM and PM_GENERIC_DOMAINS selects for RZ/T2H and
> RZ/N2H (without PM_GENERIC_DOMAINS, cpg_mssr_probe() fails with -ENOSYS
> in pm_genpd_init()).  Should this include:
>
>   Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config optio=
n")
>   Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config optio=
n")

Ok will add fixes tag

Cheers,
Biju
