Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956460;
	b=1IaKItqIsbaxGbBBXSW9iwmbsIxUZdtumNq0qpJ8WQ5rWgWq5olISbUr/HCockPZjPmQ
	 JWmjjGGx4PGrwJdM2He8LUY+TCT6CE9v4EFqytykQ+inNWzegQ2iWYMTM+OMuabhpTVor
	 SYLrC1YnpfxP3cPIPP600gHhkcQ6YCAPaAvugZZe2dEsXIrXGih4ix3Al8A1xWOpuFDOs
	 srdxfRFB4sySG2SKUtPIL6PpPea157bbOyDKsLTRnqFsFbEv4XnjNLgAiPmzXwrwnRqt1
	 WVrE6C+9B2plTCNkgZLPsjAWfHjJXvJaRO8upjO6otFkaIWuevgRMIIfrFKAbchzxgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956460;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=4dsI3klslqR8cW0Adav/1tXtP+/9iUv29nfIBUDoowY=;
	b=wotZtWiAor97WJgmKrO7F98hMe/LwdjeIsfSP6Pg9Iwh/7AGQhFLiK0WqQTwh0BMBjXx
	 YeVVbHrqYSux3TVp8GVDg/IlzhVsFpLSLJGQ+J803gtlfbDOl9sSa6ud5hJjslOiQgM9a
	 recZkVf/RGoe6g0czdjL72+5dBNRBV3+7w7VG7OpvjnL1Xz7xND8K6BgezVJ2/CZX//tj
	 RYxuPYpTCY+SHsNeZdiTgpi+gCI6NMr+xCjvUH5Z6xaW7SOjNVVC6F7LFuu622Iw1+d3T
	 3tT2IRMn981ISIpvUa+eTi+LWX32wBTS2S0pF0b/wd+tnBfMQY1usinN2pf4fRL51ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D550F606A338
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D550F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9a37c38413fso496033241.2
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:20:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956459; x=1798561259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dsI3klslqR8cW0Adav/1tXtP+/9iUv29nfIBUDoowY=;
        b=JXhyQ/NDjhcBdC0q9lU3NAb/caxGvn1UvSSu8m+2rNBcE8onvGNW+lKcDrG7L2O+sz
         QIxuuDVrOOsXsT81z6rohqBQQpDL3OgUWYxmIz3ozAjk2kXEmiL22J3k3U9d0O7t8JpP
         gBfYevRyqBhILfphzAmA4TnKvzjFEby5gyr9elGxZbJsU3Z6i86unLQWTEtK24Iwp3UX
         LuIag1KM9bHTXJxxA+9lqfBpzvNlQ9C9ojcLAv8RKZV9W5MvEVai8lc0fXZiMLpIny51
         kRgYtYSw3oMibM8QLqYJ8UYFYd2XRtlwqZgwulq6cRC8SssBispXqnBvfIc+TKeeLlMr
         Qjag==
X-Forwarded-Encrypted: i=1; AL+hErF4EHpRH0DVSPm6aCEPh7h9LPqeo3tszwqJYhsVwZzPiHItsarCzxOCTZGIqYq7sIwUo6D+lm0Qpo6MF2z03Lml6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+/kmxRmm7aQ2NrVvnVPXoHSbx0Ylw8KOSx389h7EqQnjAIjZG
	n/SfsBL7LQeRseSP0ppiWAeXyDyl0KvjZqQZKgR52GgTf2Yf+TlCt6DnwRPpWZvv
X-Gm-Gg: AZFdTZfyajwk9ANPUGQADWp60NwowN/gUH+afRWGHW6o4AjBjEIQ1Of6gadOR1kCkeO
	H2WVQlt33mGm5RIl2ZzpuJYfhtxzUCAawLBOb+UGMrJ36Xl7f1MsP8N7AXrZP2/CMYp7QiKSxT7
	d3jmnh0q+4uAEuU+4GvaZ0ACjBTTv6guMmkkxbKjXAikIXwqdw2Z0lEzXRkSW5KWx4yxLkFH6b2
	c1/9Mp0KPUaOq8exK5lmihlXpPaYso2fir/taC8H/iooYhDk4bmVAnZZkdVjas6J3DWNPjLk8YE
	aSFcje6rbCjGA09NDpQ0M1+Xqp8tTwnw5UXynOhJ/mj+ySikgbPAtS56MC0C1IfaibsiC3Q6e9G
	2AYuOJ5gmyIgdvcy5nTsZsg3PpxDpGHDDZw7a7+vNftqkNkOV5R7kTVCoZwDd0vhBlUbly/skSP
	Oic1D2NkRcWsFuIuSFrL0NVT7AJIOE7H9wzdFzCBVACVhwnUt7rlVFunW98XKhFTevKiD8cmUjh
	Z7TLeRVD1k/C2txwNjtCf+KZcLH1tQwUY2VdPHplbxONXoz1cj8RWzTlKhxJiha6AauSCFqiw1y
	AghcNdTus8SABp9MF06gzZLJFrNKUkecwud+a/PCqNL4U7x10PPCfhi2wXAICJk4CrLQEe86Lx8
	2NpfHqg6P1OECia9W67/6ciFUhY8qg5/+0g==
X-Received: by 2002:a05:6122:f1b:b0:5f0:d45:46c with SMTP id 71dfb90a1353d-5f1f4bbe71dmr1007917e0c.15.1797956458598;
        Tue, 22 Dec 2026 08:20:58 -0800 (PST)
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com. [209.85.222.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029149sm3143026e0c.8.2026.12.22.08.20.57
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:20:58 -0800 (PST)
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a3703e7e96so454400241.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:20:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFVaMVs733IjIFcJuIJC/Orl/JOHaQn3URi3oezOJx1tLTum3pAs/wK3qsGAZlulHsEM6oduSIT47Q9QvXQCjvLaQ==@vger.kernel.org
X-Received: by 2002:a05:6102:4190:b0:7db:2e75:9dd6 with SMTP id
 ada2fe7eead31-7ddc0057e3bmr1071405137.17.1797956457686; Tue, 22 Dec 2026
 08:20:57 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
In-Reply-To: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 17:20:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
X-Gm-Features: Aa3M54o929TUpUOd7SyosxxXQbdMtCgc5-CfzaRQ4XQQ1lAyiXZNkY9FKOym_qE
Message-ID: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
Subject: Re: [PATCH] ARM: enable PREEMPT_LAZY
To: Linus Walleij <linusw@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>, Mark Rutland <mark.rutland@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

On Tue, 17 Nov 2026 at 09:21, Linus Walleij <linusw@kernel.org> wrote:
> Add lazy preemption support following commit c8597e2dd8b6 ("arm64:
> enable PREEMPT_LAZY"). Define TIF_NEED_RESCHED_LAZY in the low flag
> bits inspected by the assembly return-to-user paths, include it in
> _TIF_WORK_MASK, and handle it in do_work_pending() by calling schedule().
>
> Keep kernel-mode IRQ return preemption restricted to TIF_NEED_RESCHED,
> so lazy requests can defer preemption until return to userspace or
> escalation by the scheduler tick.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Thanks for your patch, which is now commit f5b2b08e715764c0 ("ARM:
9529/1: enable PREEMPT_LAZY") in arm/for-next.

> Tested with Debian armhf on QEMU virt with four Cortex-A15 CPUs, in
> both lazy and full modes: 45 futex, 21 POSIX timer and 12 nanosleep
> checks passed, along with CPU/syscall, affinity and signal stress.
> A temporary test module verified scheduling on lazy-only syscall
> return requests. Single-CPU lazy-mode boot and stress also passed.
> ARMv5 and Thumb-2 static-lazy return-path build checks passed.

Cortex-A15 has the arch timer...

> --- a/arch/arm/Kconfig
> +++ b/arch/arm/Kconfig
> @@ -21,6 +21,7 @@ config ARM
>         select ARCH_HAS_KCOV
>         select ARCH_HAS_MEMBARRIER_SYNC_CORE
>         select ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> +       select ARCH_HAS_PREEMPT_LAZY
>         select ARCH_HAS_PTE_SPECIAL if ARM_LPAE
>         select ARCH_HAS_SETUP_DMA_OPS
>         select ARCH_HAS_SET_MEMORY

On R-Mobile A1 (Cortex-A9, sh-tmu instead of arch timer), the boot
hangs at:

    Running RCU Tasks wait API self tests

Presumably this hangs because the test is run before the sh-tmu timer
is initialized (timestamps are still "[    0.000000]").

ARCH_HAS_PREEMPT_LAZY has impact on kernel/Kconfig.preempt:

    choice:
         prompt "Preemption Model"
        default PREEMPT_LAZY if ARCH_HAS_PREEMPT_LAZY
        default PREEMPT_NONE

and on kernel/rcu/Kconfig:

    config TASKS_RCU
        bool
        default NEED_TASKS_RCU && PREEMPTION

and on kernel/rcu/tasks.h:

    #ifdef CONFIG_TASKS_RCU
            pr_info("Running RCU Tasks wait API self tests\n");
            tests[0].runstart = jiffies;
            synchronize_rcu_tasks();
            call_rcu_tasks(&tests[0].rh, test_rcu_tasks_callback);
     #endif

Before, I was offered:

    Preemption Model
    > 1. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
      2. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
    choice[1-2?]:

The default was PREEMPT_VOLUNTARY, and TASKS_RCU stayed disabled.

After, I am offered:

    Preemption Model
      1. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
    > 2. Scheduler controlled preemption model (PREEMPT_LAZY)
    choice[1-2?]:

The default is PREEMPT_LAZY, and TASKS_RCU becomes enabled,
thus the RCU Tasks wait API self tests are run => hang.

Note that chosing PREEMPT triggers the hang before/after, as it
enables TASKS_RCU, and thus runs the test.

On Cortex-A9 MPCore with working global timer (e.g. R-Car H1, SH-Mobile
AG5), everything works fine.

On Cortex-A9 MPCore with broken global timer (RZ/A2M), I have
PROVE_LOCKING disabled (the bootloader cannot load kernels larger than
4 MiB), so NEED_TASKS_RCU is disabled, and the test is not run.
But the ostm timer is initialized earlier than sh-tmu anyway:
     subsys_platform_driver(sh_tmu_device_driver);
     TIMER_OF_DECLARE(ostm, "renesas,ostm", ostm_init);

BeagleBone Black has Cortex-A8 and is not affected, as dmtimer is
initialized early:
     TIMER_OF_DECLARE(systimer_am33x, "ti,am335x-timer", dmtimer_systimer_init);

I guess sh-tmu should be switched to TIMER_OF_DECLARE(), too?

Regardless, I expect more fall-out on other SoCs lacking the arch or
global timer...

Thanks for your comments!

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
