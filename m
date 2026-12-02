Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198601;
	b=3PzFmC8MlBOBwhlViuLIobHAQeWNzMtxewgUb3c94RJI1eFuOg5RCGfnj8mvYzODfIMl
	 6JWpVFQYHu3NEdXXqVbP9HBkw7PgupHcbDAy22iNM89UexLvcQoYImP12xdGAhJzwLHoT
	 pUgZlP/PJvglSpJVEXexpV36yXiWyYVsFRxULmvmwzEBKEDgp1u5PX64ot0tCoNva0Eu8
	 2vzo569daG5hyMxmk0zo8e9KGseEqmsDUcX2xz8Hw8ntOisC0LXCMJFsAcBQVwf7fLxB7
	 8E8D1M6EGSgLMTNosYPXVfXZRjg93uE6zbopn5zJtWrfxcPbxwxFuXAXQnnteTUlnNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198601;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
	b=PLgjsKFE60cQsr+ElxymXQfIMhvikVmeyqvcDXf3twqgAH/0IE1frlVPQfGvUuTNxFfp
	 t/f+EBxyc601/JG3/TNBFjzM1rapU5rxmU+dZv5nUL63h7uRvD4M4MQy3F+WxKWnhlI99
	 B01PDpZDQFGTEteL4oJgc20DGTXZDmgbU9NjHxqSacM+NnKwK5VGrkjuufCaopLp+fz4t
	 ny+zlu94GYCfnnoBmmUpjybquweEv36tK5vtbokxP/0EmSCqaBS4pTVaX7r2Mt1z6/lH1
	 1FKy6ATU6SELmpZzqVzrzguu80vnwrfYTpl1rqMU9bpmZYNSRFIxlWNc5V2FWVe4WmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5FD606A325
	for <linux-renesas-soc@vger.kernel.org>; Wed,  2 Dec 2026 08:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92107df3f13so120193186d6.3
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 00:03:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198600; x=1796803400;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
        b=ugDEmgYpnb1WtPTnCzLoRByBusTrUPyEIjHdNfVi+VzHotvzxQchs7InuNeQ2Iq6Gq
         AMRXy8l1O3igmJpI8QGRs40G8eq5QSWoEbL3dS9Ao7UJjiOPW1NWSxcEhT3lnQhOa6Wr
         m9UoP0XJNbrImvK8uYsJoiFB51auoQHhXt5eSfhOmvU2wNuDgw1ChSVqw0ND36NvWFMA
         rqBuLan/Q0TjkuiM9fWyFBP2uNI+06SKEqnvmppLSko8jIBPARKnPUMHBXt3E+63af3W
         S7gxVRHZNZx5Vvkh8vAI3RAgSZ6ZY7BmhOc9YSSYcawxtF4DKvzlRXZd/mx6p2h5H529
         ipMg==
X-Forwarded-Encrypted: i=1; AL+hErEOru8ZUGbBQV0kgiOpkCxOsVyxb9opaFiLsxEW4GjT0xhs4ckwJfJuJS8AgT6OBsN0yK6o4OpWHiXG3WVBr5Iz3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8sGa9BNWcOq2yg8pA/Pz8sOvXGRqkvJb0ufu0ZoHIxRVCm8mvC
	fHJJRPbF+XxVweNSQKCBRronHfJo1Kv8YC1Icx5LNSZfszOAl/Tdjk0qaDAg95bg
X-Gm-Gg: AZFdTZdiGtcmfJn4iZJFzCOJuQHOsifFhcXHdLmNA/1dC+tBh1sXpU/TvRfSJBkMju1
	SOKurKCWGbPoKB9EVvK0eSalMiwnDCelVbF/Immv4Z1Wc9K/hvXQDAI0dBRDx6PrgMynbHE78o3
	P3JAMBIkSZFJvothD7CCUfack2bXxDG+VVxrc08VcOh48XWIB2bgdYc+Vg6TMLyHrN3NBWN715d
	tRdkhErCFD8KBNT0x1Nh7VfwYCDEeR+fIHtsnkyWdAWMjfthli3ws07LppsMt9MtNw8j8gF6QVu
	6BSNwbhNjYEjZuMekm1OOpLvGVBhtHYmdVzP8E0ybb0NJvz4RUrmFVTGdJMXJy/MKa8pbB9bJ5e
	w8YFjNX99i5ZmT8gqN7Yl0zRYWiDumOoU/DZh3Steh0J7Q3Kqbs7XQKSINBHHD27Vv3KWPpZ4eP
	uJUX3cqSxyxOzBl5xWOXscW5naYplnC+dyBt072FZdnbnsSg26fbFtpAz5sgszGJYOnseLT5Ycw
	gCplzKFHSDZrDvV12z1IwJEOX/cYE0vjG5KXmO1bPtwcdK7HoO3zNK9R8uzDb2pHcvkmNhCqOTN
	YKGfAnVB8koDM4mk50hbKTnepcv36Vp3K1m8MPem5RPijFzziRbXWU+Mqlw/a1eavQ==
X-Received: by 2002:ad4:5dc8:0:b0:91e:a3e4:838a with SMTP id 6a1803df08f44-921349d14dfmr704806786d6.3.1796198600206;
        Wed, 02 Dec 2026 00:03:20 -0800 (PST)
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com. [209.85.219.47])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm341552176d6.0.2026.12.02.00.03.20
        for <linux-renesas-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:03:20 -0800 (PST)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so109734136d6.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 02 Dec 2026 00:03:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErErJeoYiIzS1gzB42farbpl1Wz5pOSeWU44eYqwAZy/XebXiZzbwXNzg5OqH424aufJrtyNVKW/gqH1ugIKkp3Ihw==@vger.kernel.org
X-Received: by 2002:a05:6102:374c:b0:7c1:75c5:c4c with SMTP id
 ada2fe7eead31-7d739570939mr23187905137.25.1796198115011; Tue, 01 Dec 2026
 23:55:15 -0800 (PST)
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVeX=6DCLv5GZo1UFU2Nn1Y4zGxCMovxyQGefO+JpuZ8w@mail.gmail.com> <20261202022652.GA372687@killaraus.ideasonboard.com>
In-Reply-To: <20261202022652.GA372687@killaraus.ideasonboard.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 08:55:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
X-Gm-Features: Aa3M54pL7IFZRuvhqLJsMOP67ofSpFMM75sedAKRQJa5CoFs3Cv0mlTLf6YJLjY
Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
Subject: Re: [PATCH v4 00/13] media: rcar-fcp, vsp1: Enable on R-Car X5H
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Elder <paul.elder+renesas@ideasonboard.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-media@vger.kernel.org, Phong Hoang <phong.hoang.wz@renesas.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

On Wed, 2 Dec 2026 at 03:27, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Thu, Nov 12, 2026 at 02:37:46PM +0100, Geert Uytterhoeven wrote:
> > On Mon, 9 Nov 2026 at 14:34, Paul Elder wrote:
> > > This series is based on Geert's
> > > "topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased" branch [0].
> > > A branch including this series is available here [1].
> > >
> > > This series enables the FCPV{B,I,D} and the VSP{B,I,D} blocks on the Renesas
> > > R-Car X5H SoC.
> > >
> > > This has been tested on an Ironhide with the vsp-tests test suite [2].
> > >
> > > Full summary:
> > > /dev/media0 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media1 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media10 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media11 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media12 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media13 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media14 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media15 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media16 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media17 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media18 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media2 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media3 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media4 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media5 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media6 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media7 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media8 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media9 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > >
> > > The last patch checks the device revision and prints it, which is useful
> > > for debugging but is unnecessary processing for driver operation so it
> > > is marked as DNI as well.
> > >
> > > In v3, most of the patches have become DNI because they depend on wip
> > > cpg and mdlc driver work. The non-DNI patches are targets for immediate
> > > upstreaming though.
> > >
> > > In v4, thanks to Geert's new rebased branch, all the clocks and power
> > > domains that were in DNI limbo have now graduated from DNI status.
> > >
> > > [0] https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git/log/?h=topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased
> > > [1] https://git.ideasonboard.com/epaul/linux/src/branch/epaul/v7.4-rc1/x5h/vsp/fcp
> > > [2] https://git.ideasonboard.com/renesas/vsp-tests/src/branch/epaul/fix
> > >
> > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> >
> > Thanks for the update!
> >
> > > Changes in v4:
> > > - Change the clocks in the dt nodes to use SGD1 instead of SGD4. (see
> > >   patch 1 for details)
> > > - Removed "clk: renesas: r8a78000: Add clock for FCPV and VSP for SCP FW SDKv4.36"
> >
> > And it still works without providing these clocks because the fcpv
> > and vsp2 drivers do not manage clocks, right?
>
> That patch added the SGD4 clocks as fixed clocks.
>
> On X5H, the FCPV uses both the SGD1 and SGD4 clocks. The documentation
> doesn't tell what each clock is used for, but the FCPC documentation
> indicates that SGD1 is the AXI clock and SGD2 (FCPC uses SGD2 while FCPV
> uses SGD4) the APB clock. I assume SGD1 is the AXI clock for FCPV as
> well, and SGD4 the APB clock (for register acceess).
>
> On previous generations, we only listed the MSTP clock in DT, as
> documentation didn't mention any other clock. It may be that the
> functional clock was used for both AXI and APB, but it may also be that
> the APB interface used a different clock that can't be gated separately
> from the AXI clock.
>
> So for X5H, we decided to keep a single clock in DT, and list the SGD1
> (AXI) clock there. SGD1 and SGD4 can't be controlled separately, so
> listing both SGD1 and SGD4 would create complexity for no gain (as far
> as I can tell). It would also cause failures with current SCP firmware,
> which reference-counts those clocks separately. The SGD4 clock is
> therefore not used in DT any more.

How can it cause failures if no driver actually manages the
clock(s)? ;-)
This is now purely (unused) hardware description in DTS.

> The situation is similar for VSP.
>
> What's your opinion on this design ?

OK.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
