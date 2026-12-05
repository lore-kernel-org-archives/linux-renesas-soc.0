Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449111;
	b=Lxskc8ITU79W5radG88knL0JhXKf26GaUISMA6pgw+1VGfclpnNkcsiQ8FPR6v6cLY0U
	 8E++u+IVP/sLB29zDLnpNzxYojoq1M8Y0qrNksKved4Ue4mlGOo7D+8McUR1VwM70paej
	 YONdp/5RjYxrs2F18Oi1OVkjSCLAH95DtVxwPTl50WsAQm0p4vB48WOlojFBQPpC/RZjM
	 BFVN7lWl0IMqXcpdLQ2/rshtSpAYaDiegle6cEVhUFKhGuInOhsC+YJGcNor5KDfbqfFj
	 XuaEKdoEZa+KF7YR2GQNk5gY8H2km/SczE2iBho119gQ4t5eTjCWNaCl+3KMD7TEUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GgCFkoQHq6oTF2lq+SbrOOSFPOeYXMwNrtpYxQf6e4E=;
	b=4+x0X8jLd1K8NIU2WmXSA5ZkybivYvNCVXTl+G66Yco9SsvuaaYsp2M45JkbqTg4M6j1
	 lM2ffXMjpvsG9S9sB1R6tdoP8z2zwBA0P1srH3lgv0mniQOkaAgH8GiRKAYT5R6omNpBx
	 /qgTL/HXcOKhw1Iz1Rv2gQmct8AX5hA44nNwaUrS0IwQquY0x0Bs+1tiM15ooVcLy8SGh
	 91C0FJDpc3dI9xbtnL3orP/DY6aHMzkO60USUWynRimSQ8ouN20Z/KeWK3VNp/nCI+EDC
	 PlTlqKfsdXKBLkCem2kdsoNIukIkVWPuVPqFz6exAhpJORXj8hLsiulcjd0Il6Y/wEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibL1+YjH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73B0606A330
	for <linux-renesas-soc@vger.kernel.org>; Sat,  5 Dec 2026 05:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibL1+YjH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387504e1934so1799080eec.1
        for <linux-renesas-soc@vger.kernel.org>; Fri, 04 Dec 2026 21:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449110; x=1797053910; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgCFkoQHq6oTF2lq+SbrOOSFPOeYXMwNrtpYxQf6e4E=;
        b=ibL1+YjHN3z7xGkolNHOdSptrevHJkb0+pU0SE3yMj8dN1HfK3StdKWmuQ8csfk5OG
         GlfHOKkF90eRASzPoD8OEtBS7oy1RJUcLO2baKqsQpf2VKqv7zbU9XufV+jwxQ+3/6kc
         VWMKqNPMt0IS1Ljz/WhSSMGJYbdV0koes1qXivRR0Lxztnr/4C3jdxxMEa0LlkS0LZNt
         lLrAZDwgCCvSAcX6XTra+ate4SK1KS7pF0VBMWILvwpJ+eUWSfV7oKtRlM8w5mWwLKp7
         dmP8HmJA48DE+v6jbADOvfCR4+yDF9a44dbV8GilD12gh/s92ikgbi/9Q7ad4YB93YMC
         gM6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449110; x=1797053910;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgCFkoQHq6oTF2lq+SbrOOSFPOeYXMwNrtpYxQf6e4E=;
        b=xUncSc26krgcMCniFX4Hmevd7X358xlxeZBNSNYjtXp9R48gwporCYP48NjXIPJ/nS
         jndsIlJlXpV7e2VvjfbfMHIz3r5eYnnSBWR1IICy5k6Vsp96+qzyT//dzwpMp/JZkHP7
         6dabC7KaMXQbA4MKdh4qbSwv5WadoONay0/ECU6O1RNziFBiU7oMg9n34M2vk4ssNC2B
         e3IyePYEC+ubHdOT+Pan/+l6cVCwH0MPW/82T+AGW8+7U920UhxI5cHF3Fnerx50VWgm
         4ZRbutNF38uwyjatdUJtTIfdOCzjVlLh1YIkqFV5bvqQTQnRtbyHSut+W2zhg7SY7r0a
         5pgw==
X-Forwarded-Encrypted: i=1; AL+hErF4WgVPU6ye5gvNWy6h+MlhSmjJ6Vc8zGvjyMAUW/6wN+6+qeqvbKV8pxQ7aNIpWVf9GPC2WEWmfYnv2/yZRh6I2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlVtaLFN5u3zCPtO/Qgs+bFykKDKKwuNPzoj6u8211bXqTV+EQ
	57JjtMWKqSYMo6CFkYhuk5AsnLBXFGNQzG9eLGqaXrs0Y/UXibyR7pAg
X-Gm-Gg: AZFdTZe03DPCbmB7CK2LW3d4pwIG4p2Oa1lWc6Bd7SC6XW/WIlcA1zUO7KJvIj1jkT+
	LDW/RM2sEGp5eElTgRZWdwgNKu/FskbRc3J5X3kuWRFQZT/gTPl7MEWx+4D9xC7PwZhBIjlkLt0
	eWOlNlF/R0Qd8XAXK3zT0XWA8r179Uh8jrHd8m/YyyldC6oin1cfzAcCdabrKXfV0OrBolZLITL
	1RbP/XikxpMevLJhbetdlCyIq8Ku1pIvpwfI+n7xASOD+jZmMICljMG1unIZUz6YXEj7kFgwvjr
	/0NIyVXxng+KcuDCwZtApMG4lDzN7d3lmmrEQzbNZllxFrx0n428FdMyE3RVQ4uP8Ye7KjaZ/RD
	nKyCQABdJXbOciYly1Y3MPC6OhqKjr3y+NxBhAGp3nqLQxGJT/tGBYLOZ+16Kk00eSDMZHzXH6t
	dFcWDGw44cJmrpFZwjoTQZPO3bgC7H5jit2ReOinvS8XJ7ZZb9GKiOkGRZbAirNvlSMWxR65Mgs
	89d2gmbcNSF6HWX56rmtc+ukT1ngywZsysagxd7XCaAfvsRFobELPxM4rBUXrJ71yAeezwcV4Qu
	YH3/CZ3KpQywS7UrNud06frUCZCAnKhuLR+U68LsMha/u8Y8SrcmBAbXXCvlnI0qzWRu66UhLZG
	Z0Igi61x0pKHBY4TMMcYTZcE=
X-Received: by 2002:a05:693c:2214:20b0:387:44b1:3b3b with SMTP id 5a478bee46e88-387521ec52dmr4177719eec.42.1796449109821;
        Fri, 04 Dec 2026 21:38:29 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm16629675eec.21.2026.12.04.21.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:38:29 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Niklas =?utf-8?q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 Lee Jones <lee@kernel.org>
Cc: Rafael J. Wysocki <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/10] thermal/drivers/rcar: Free IRQs before cancelling
 delayed work on remove
In-Reply-To: <20261204171528.GA3999746@ragnatech.se>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-7-lee@kernel.org>
 <20261204171528.GA3999746@ragnatech.se>
Date: Sat, 05 Dec 2026 13:38:24 +0800
Message-ID: <179644910405.2811168.2333848709570991116@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Niklas, Lee,

Thanks for looping me in.

disable_delayed_work_sync() prevents further queuing of priv->work and
drains a running instance, but it does not unregister or synchronize
with rcar_thermal_irq().

Since the IRQ is shared, the handler can still be invoked by another
device even after this device's interrupt sources have been masked.  It
still accesses common->base and walks common->head.

Also, devm_request_irq() runs before the per-sensor priv allocations, so
leaving IRQ teardown to devres can allow those objects to be freed while
the handler is still registered.

I therefore agree that the IRQs need to be explicitly released before
the sensor state is freed.

One small ordering detail in the current patch: an in-flight
rcar_thermal_work() can call rcar_thermal_irq_enable() between the first
rcar_thermal_irq_disable() and cancel_delayed_work_sync(), which can
leave a brief window after devm_free_irq() where the hardware interrupt
source is re-enabled until the second rcar_thermal_irq_disable().  I
don't have R-Car Gen2 hardware to check whether that matters in
practice, so I won't send a competing revision while Lee's patch is
being reviewed.

Thanks,
Yaohan
