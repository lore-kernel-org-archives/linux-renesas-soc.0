Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060238;
	b=VWq3WZUmP17nl2/JoIoM92vhzZi8OIzwvNx2st+tK+WB1GMyGsSk279/FauXz2R0LCoO
	 zOAAmB1hep0Pr0ppQRn100XrSVXnQ/fGPUWZsGIJ8Bp1B33tscMDeLZqnT9Uvmm/sHVC3
	 V75GFPZ64Trg8RFoTCG/8yUV22zq4liv2yfJ1hs1VH35cgDF+DYKDlHWwrvWxH0oy0lMW
	 bw4JNSVTL8NG640ifXwMMdFvRdds1SlI1jpckZjAohon2xBiH8CfSlukyLdxfIqilhLw1
	 ZDjXLe9JB/4fF7iAhVNFFK36hM5SJs4nV46ydUJEmHcuqFnx3jXxXh9LFADyVJVA49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=epbYapdeb8w2OiKtcLA/ljq8EWyk7UF48rxoJB/XCAQ=;
	b=uZVuTpZHevv9N0ZwNU8hzS45By02EU1GV+KjehpwZ/YKr3M5iHJHgg9AEPoFnBvuLNAo
	 HatXdS+N2BI1u4URR9uzVtQWTA0n83CpkmdtcNmvVCPzelkaLp3sTMkxSiZEx/5FbnEds
	 i9eyFJQyeLRWCd4dKGZ3n9Ulo05kwwn5LNTEGd7l3Qkl0Aub9spno7xQHdB+EjVGKA9Yp
	 VlWYEFHb0T+sYFdr+63cP+G9tGhcllqkM5jUgy4OzGH7/SqYyBiTFJoV5aho7BB1KJRwP
	 wr7cAoqirKjgm4QDKi4jcHhxWkeE3XtUj0o0/85IXTqxUDqMFI1cGAlNRgR5R938Niw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QJbTVQUn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38EB606A333
	for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 21:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QJbTVQUn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso16337565e9.0
        for <linux-renesas-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060236; x=1798665036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=epbYapdeb8w2OiKtcLA/ljq8EWyk7UF48rxoJB/XCAQ=;
        b=QJbTVQUnP/2P1mNUC0gd/ISjtHl4V2dv58+LQYIYDMkPO3gRhWEkmb5ME4AAWL0AWQ
         GlRKVq3A1EONT/Sh2xHOor4ElDJGOPDh8y0DXDHtXQ81aws76yYEf4DBYxPiBSNR8qSy
         qPbdFJetYTJfy1zGweDy/zYtYHP1g9Xcbu+EkquPJlUxZtx/nzp9TtHYcKrXrc58X+Ch
         H0FGYAGLgbngO64feLDy6ntW0YvE+vWKB9ioTqAvy/2QzZ2+lGvoST61XqV1Nz75IMIp
         w6IijXMXzSncd0BcLKEJub+gjYbf1Eln5deJRJ3LtiWdLfq4jZkGrN8iZRsvwJoDp/mC
         ZSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060236; x=1798665036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=epbYapdeb8w2OiKtcLA/ljq8EWyk7UF48rxoJB/XCAQ=;
        b=kOWuvG2KE63IyKwBO2xPw7cg4vYijt6ufEYGAlCL1lEwyFsMCInIYJmmFvkNTTKw0d
         3gEQRecwq3ERWDAr7/vAN3B3LfHG4iJqpf4Qdysbguir29zDnTcdl60gZR2hu7qRxhcy
         IkeoZfmnHvAxh4UosiJJ/y+qfE7l2vCR5L04N5kKsZcaqzzJk800m+5VvlD85RK+cxmh
         Xvo3kK1/qkLZgnbzRvY8lWDbsBPMeTjshi7urc6scm7e8tBTrpmgqfCZE8TXOI7VrMV7
         6B2foVtcGvI1gmKPEqR7Fk3uvlcBTsxbZMU7npc7TgLKosHjwoTWiz+sWBoFrS1TeiJI
         /6Lw==
X-Forwarded-Encrypted: i=1; AL+hErG1MyhBij0ZuCk7Yjk1anlUWBHJckmgmYuk5uRIUE0mig1Z3PJddT3vGoUFMbboCohQ+nbq11X1K1zi3uqubSAWEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGJs1IGyJhmXKYn5QxVHMOy155Q8LePycAtAwaXfFUdTZ9ppk/
	UJM/WVTGWx4Q3QalIxEVaXwLQgeYabsj/tCjo2nT5GX9XNntuoSFIwZPvfuX7X8o6O4=
X-Gm-Gg: AZFdTZcLghy5sgEYAMExtQnbqN5YL+jq+eZ4BdKhKYgYkOlzhXqtaBhUTjHF0Xa1nSv
	nn8+e4ddZl/e23pw+sUWECleqMYGFvfCoe4NNdcLcc2gUiCE2rQv+EHLe1Ox0xvbesQp07mn9XM
	Jumw/Qblrz0LdCOE9HGK/KKdPgHAZnZ6W/wXpvhDBVsGucMmtT4JQBf0CUroZHPynT2I5XzFrpB
	jDKzlQQNUB9orfOoE9WQMn/O3Bm1fl4rtDZ2DwE/sISr7Ba2UvbNBwGl1bj6RldyvGItjpoEk9g
	MtlogKogZja0BFY4UtyLz2PG4OXYd13h5j/x011cLriuG9vBzDUllg9dVvslgiVhHshYW0PhW8F
	ksjQ+W1nCHdwJ3ZuQPuaopBkztqBYpoZCxUKcn7y8/zCRfwBHUyHZPSgbG99oXyWZn+PyldjYjn
	gVVDE/HfP6pbUoJ6JnXyKowOjBucWwIM5DyCcqI+xNhjmOly8b0XdgVLAoSSFsWOIiC2MERhJ30
	tKrV+IsF5QFlvEt2pgf3e/VLNZz2A7Ze/Fx/iKN4OGQfl1K67PIkYDMqrePUYZQMA3zBCESxuZO
	dGHmKW6O1ggl9daiMvJJh0HgdsSz2jZOIoISyB2AbjlZw5eNUtRd0YaoigEyn9a3hiJkIuZVvvz
	IS162mw32EAx4ZUrD28Ywn2spM0jyyC7l6oY7XP3AJQ==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr127733905e9.34.1798060235985;
        Wed, 23 Dec 2026 13:10:35 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:35 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 1/4] can: rcar_canfd: Handle close after a failed resume
Date: Wed, 23 Dec 2026 23:10:25 +0200
Message-ID: <20261223211028.286504-2-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223211028.286504-1-claudiu.beznea@kernel.org>
References: <20261223211028.286504-1-claudiu.beznea@kernel.org>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

rcar_canfd_suspend() closes every running channel, calls
netif_device_detach() and sets CAN_STATE_SLEEPING. If rcar_canfd_resume()
fails, the channel is not reopened and stays in this state while the
netdev is still up.

Bringing the interface down then calls rcar_canfd_close() on a channel that
has already been closed by suspend. Running rcar_canfd_close() twice is not
valid: napi_disable() hangs on an already disabled NAPI. A second suspend
after a failed resume hits the same problem, since the channel is closed
twice.

In addition, the netdev is still detached, so a later "ip link set canX
up" fails with -ENODEV because __dev_open() refuses to open a detached
interface.

Return early from rcar_canfd_close(), rcar_canfd_suspend() when the channel
is in CAN_STATE_SLEEPING. In rcar_canfd_close() set CAN_STATE_STOPPED and
re-attach the netdev, without repeating the teardown already done by
suspend.

Fixes: 3a34330f6339 ("can: rcar_canfd: Add suspend/resume support")
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index e861006962a6..9878b8e26831 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -1676,6 +1676,16 @@ static int rcar_canfd_close(struct net_device *ndev)
 	struct rcar_canfd_channel *priv = netdev_priv(ndev);
 	struct rcar_canfd_global *gpriv = priv->gpriv;
 
+	/* A failed resume left the device detached and in CAN_STATE_SLEEPING.
+	 * Re-attach it, as __dev_open() refuses to open a detached interface,
+	 * and set CAN_STATE_STOPPED.
+	 */
+	if (priv->can.state == CAN_STATE_SLEEPING) {
+		priv->can.state = CAN_STATE_STOPPED;
+		netif_device_attach(ndev);
+		return 0;
+	}
+
 	netif_stop_queue(ndev);
 	rcar_canfd_stop(ndev);
 	napi_disable(&priv->napi);
@@ -2392,7 +2402,8 @@ static int rcar_canfd_suspend(struct device *dev)
 		struct rcar_canfd_channel *priv = gpriv->ch[ch];
 		struct net_device *ndev = priv->ndev;
 
-		if (!netif_running(ndev))
+		if (!netif_running(ndev) ||
+		    priv->can.state == CAN_STATE_SLEEPING)
 			continue;
 
 		netif_device_detach(ndev);
-- 
2.43.0

