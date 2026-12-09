Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=CrZCybG8pfvPc9MJUmqE2R8JumwD0a8O8l64J35hSpYcClY/fCazVh0hBXtq/X9/rgDM
	 q/BR/kHANtnqZxSBWrNG/6eiLgnlPCfiv5aOFZfqUrvBrzFP7PuEoXpmpyZvxmjaVQaGJ
	 TwEcFxkWpdZKTskqlNQr4IiINevyf1RtviByPOCXev5NLaODWB7azt2mR7N7jnKPBfnUL
	 uqXF/wccSNDgkOMI2c3dmi1sSR1c2Dg9R14r8Q8tWci1xzMEkMCnFiihoCajadMR/udsa
	 dZuJwLYV3+U132bMXLxqnoxoMw0qWT3yrU0ww/P1GXztwpQGXgjA1p6CPcCTTs1WzGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=Jv3qPvA3uIAmGd1pQX5WlQjHZrHrgFeR0NJa7wGnA+4lUpBjgasZeo/+AGYclTqww7/+
	 bpITD/wvuWrOZviQ2hknhmrE7JBRKUAg7fQDgRMWp5bHSfmcZNu39sluUIRqATOj4J9R5
	 /BzA5ayDvCaifICT6vON//H1u6Ftl3q2+Ruq7yczjbYxBSRtHrOS5Y3IZirDZkFRGF8Az
	 ygv3iyg6fgrLMzxC1KpsXyzphaV5PYAusHFs0z5VKyOa97ZcjaiOHgauOfJ2lNluP5ex8
	 lOnjCzeyGay03/LyVpPuTJuBhjhaYJoQKPqdNTKMmxQHqB1OtEaCrAtEUiHhHTYEUBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78BA606A33A
	for <linux-renesas-soc@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78BA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso853470a12.1
        for <linux-renesas-soc@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=hCubEwx3wpWa8/W17t2EggPdyMdzFbn2MKTMEVlTnXIQ9xBgA5L7NGMP2IqvSYd1YC
         YLaTbFeL8Dw1FbECHe4FpzIQDYt3UrKG1oGIsdQlhxNL8O50g62acetIvq0uSX/Uz1v+
         J8KpGhdcD5k4Wr4FP48p7jJGZXfDth8lHBFSAfiLcOGGzQCOqaxbdvCDLbzWVFzOBivS
         LuP1DuAwNal06hd6HbBER4zXN/PS8gx/w/UD4JsFKwEkwDKPzx5OQGeVGzEt0/arO1b6
         6kkWZjlOmY2zms3wZMPqz7FYLJt6AMzsOrT1mfn1eOIs+u4KR1sBB59XSqOVrO3HoaPM
         +2lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=RLoi68clCeKH/h0WX1nhjBY21K8s6ptoeBJN8xIhNac=;
        b=VTq5hfpcU2yxmXzMD64Za2rMW7Pp+dodbAqmTwIsVGNEGSAHGZVjEJ9Vt79m8WxJn8
         4rTugSISQMVumOjCwG35NZK94l83jPRuEQls6fGixI9dRc5a496hz41OegO+8+aGzrz+
         bjoj0OBk/mD2k3IGNI22jSbGp6+A2VF3fGkIRKuTWUBZ8JZEBbSEx95D/716Q1I/Y7Hz
         MMvBYWJAuK3G2i4SWJ1vR5cSDtsk1Q4oinlF37ufDuv8lXmM4RCX2dcfMDvJ6Jgxzg4u
         QgqRw0QZF0uX7o7IcGPeFQZP5hxZgBhZu4XcxqixAPO5HY2GnoQ6HXb9J0sHw5xvBArl
         Mv3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Rfd0Pr/1xwaIaC1U5WZbct7aETNswz3rBnwA/OlG8Dw2xvrlPUQcwvKpPDsWKQv2qO
         FWPtp90AF/I9DHG8LgPj6bRxGo/D629nT8O3l05KIzCOJA3LAA88ZSwCFidh7BFCgo61
         ZdX/iqDXPg2zgqwm/YvS9jkiY9JeKbyPYWVrvs15tkx352wSYt4nFprkWvq0MgI7Exi+
         ls5qDvpx9H8yhLBXlpw2IOQ6L8c6+3LFf7CSdgCHyuOIOo+46aFnc5dMSvgFHnzkr5RD
         Ueva3/4IwW/cKjTHJvXO1S5z85QtwQd9737wRvBAH56FBrOeDqWO9AJF3OtPzdERpPoy
         rBtA==
X-Forwarded-Encrypted: i=1; AL+hErEdOuYCOXz79LerFrtZzQ0lb5CnqqTT0Qxor1Zwhux53ygRIAv39cHirn7i69yK4Sa/jvX05S9LQWQODjSjKGLL2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEn5m8AtHgfgtXENbYXSKGoQtsqP4gLGzoVJ5z4z0ml+Q76a0Uf
	8afuQ7DH/dTDnWFjhU1iJqucT2D4QbzeYxAdSs/FOl0lYAx5iEOSHrdxfv2va8PQ2jgnovOl4uC
	N1uSGZFbXpsKDp1s7FFiGxQ2pdQneTQsNs4sPVIA8dg==
X-Gm-Gg: AZFdTZfOPsRh6IYH1B6ij/N6snR8Yhbfi6wao0rBE6MPQX3TVPeL+nY7PdplniVQ9RE
	QRwIb9AQ19tf52FArJD1ZEDgHyn4K6WAdetPaJgWOcDqu5LFcy/KXrfrkwMdgVE+hswlyV0qjCx
	85+qDXZAa9QMS+XD5wjn8/+eyFUdGQ9LGqc4y9j4ssV2k8FTrZIo1VbhfwkqIuD2uaSkB7bhPT2
	QJ8VcBNDtqdKHQsvYsiajTzX34Oushh1CGqptCFH+cX6lJHZWxBqeh0BOk6gYneIlyIWFb6hhii
	NK+tinBQekpxG0fVl0/kA0MkteWXlQ7V4w9okaeSMV2XtFUwUTcrObuDLfDISp/Nvk8B7HubYNU
	bb5DPgaDU0za1szJUPYEaJ238KS1q7Gk1rYv/jDAyZ/Xc5RkEMJ70hXLq15eXnxZkKXtgWY1d/S
	CIoS9OR68Wn9GBOwB7yJGInWlhsyOAz+GxbW6u/u2koX0M9VhArSpZLKWIAobQvUuN8Fwkrsr5b
	3UxdLk=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
