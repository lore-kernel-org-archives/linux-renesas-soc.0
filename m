Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689666;
	b=MqkwR9nRt5laN1jK2vpBZJklqnAR3VGj3VrXO3D+8e5armitFUjm5sFfih0RUSIPnLiq
	 twVyzGqBo90aGPwz5Czcj7JASMbzDtDcfWa3DhYKC4VW1Yqrxu5plQNpz31bNgi+NNbr/
	 F69P0pAFZTHDxiRcKxNN0/s+CY7LhUOFVTGiFuYsVXw7xcuGKtpIArt/SyQaObpvZg3DN
	 VHnAgySsmUTvz/vqA7qR8DY8/KAZ1Kyy1wlYKfIxQEZrWPU8KsyJgkY622Cvu76Qahjwd
	 dqb8F4DfDGiMBD5VSun+IXChL+6Lm7MJuhDmYoBTMkIO9MeGPJQQUHRu+fQXIVMoBRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cao4TewDUhRRnDdPDkI3VcnBnTI5/n+hTfxKPQNPWQY=;
	b=N6t3J8iXDFEjtoKcLMY2whDB7B6vcFv74+65d5Z0E6bxFCCqXdi08Ui6oUlu2tYKCgES
	 iQi/2xhfHB4EOCamr+984CwjjQkgbUFno6b77z5zi7ORS5FwJHBkQkBX7zL4erEodl3Wl
	 CyEK30ySsiIgaaelSXvqIHut8hDkMCG/uNfdu+DhfoIIsIyMOW5BkE0FPBpfwuVtwqzMt
	 xTX09IQ4B/ASbLZO8/dsxBzcgl8dgGMrEEu73Q5pMlatcI5IFNmZ5eLqGuYOqg6sFV/lQ
	 vc2ksEA/FCDRBAsjwBBJ2Da9bHTnWk+EQx49646EJBUGP7To+yohStXzXPNQBjvti8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MUfMPgnT;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48565606A33C
	for <linux-renesas-soc@vger.kernel.org>; Tue,  8 Dec 2026 00:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48565606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MUfMPgnT
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e4dso5020667b6e.2
        for <linux-renesas-soc@vger.kernel.org>; Mon, 07 Dec 2026 16:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689665; x=1797294465; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cao4TewDUhRRnDdPDkI3VcnBnTI5/n+hTfxKPQNPWQY=;
        b=MUfMPgnTqj231QZRrKcNEKQKOXRschM0deFb1TsJ3Z7lFigg2m1bCRot6M5EGe5klm
         jJrq2R8EP9Q4DhRtPfybEf9iM+4y9MauJcf3uFXe8HE04NadkM4JS8+jwV/cgMo6QwLc
         rK+MEZ2eApgPMlYFibmBlgIcU6gcLK+xsLwAOpwyH+QcFScKZpJ6NaJ0Dfty6w08oBFh
         BsNHD7LolZvFlgyfomubnq5lmdfNjbHAWkGbxkpCljEEe3w9ftJQmbEyNkMXJZKTz2Ne
         m2lieEYeikObgGlaUMgkZdLU8VkwBB6mEphPy36z6uBSHzCme/J/8SugbvW64owlQmpx
         G7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689665; x=1797294465;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cao4TewDUhRRnDdPDkI3VcnBnTI5/n+hTfxKPQNPWQY=;
        b=M3mcsKe9XEvX6R3F6Qz2cCbzGpvdf1ecCg+CD8CS3JXKnEOx6Mz3/4B8BPYtKIM7fr
         1PYv2KPUir7f42pXhAiz2DfjFqnufXnZKufQS8BobUEQjwW2PCzijZCRKbzwosXC81aH
         r5lrz9OIIW77osc6rZ0dCHDqEv+1A6YA1t0GcsG5uQ5cFJUOBPjJUSRJby0voKrqply1
         1fkr8Uqbzb7sytXDUJydSsCCJGzFvq6Y1EFDj9gO/HzJe+bhqh69a7IRi4HpHYI0AiAa
         D/xf5n1GmbCLQrnM3iVVzzgAHdC6JHit8jB+KNu/UrdA5gBRggkcEYK2lJbAgrYSbeer
         gc3w==
X-Forwarded-Encrypted: i=1; AL+hErEAa5gSY4fBhQQMxZg0zPHGdKUFa7Lrdc0pNZrNc3r4JRgN38EyDr3QMmCuaA6ruJbb4te/cBaF2rGfwLOBXfcPzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ECo/dFm0ztFfgMMXbSlglVjy66BL/MSs0JB+3fb5e20+a7FcM
	px79fzAQ6OXx1gvzUxKke2zWZUo+/G8R/hJqLtS6XnDsq9kxudheOD8zfr5G/spTbAo0s9/ufL8
	2pZVp6rL7uM0L//qOVcaarzZ4Y37VBQ==
X-Received: from oihg14-n2.prod.google.com ([2002:a05:6808:e88e:20b0:56d:7b0c:945f])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6708:b0:568:1649:9c3a with SMTP id 5614622812f47-57f20830426mr10945555b6e.43.1796689664993;
 Mon, 07 Dec 2026 16:27:44 -0800 (PST)
Date: Tue,  8 Dec 2026 00:27:01 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
X-Mailing-List: linux-renesas-soc@vger.kernel.org
List-Id: <linux-renesas-soc.vger.kernel.org>
List-Post: <mailto:linux-renesas-soc@vger.kernel.org>
List-Help: <mailto:linux-renesas-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-renesas-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-renesas-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-renesas-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208002704.2542659-2-samagazaryan@google.com>
Subject: [PATCH v6 1/4] i3c: use actual_len for read transfers
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Sam Agazaryan <samagazaryan@google.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I3C controller drivers report the length of a read in two different
ways. The amd and svc drivers set i3c_xfer.actual_len to the number of
bytes received, while the dw and mipi-i3c-hci drivers overwrite
i3c_xfer.len with it and leave actual_len at 0. The adi, cdns and
renesas drivers report neither. A target can end a read early, so a
device driver cannot tell how many bytes it returned without knowing
which controller it sits behind.

mctp-i3c relies on the dw and mipi-i3c-hci behavior: it reads len after
the transfer. On the other controllers it treats every read as
MRL-sized and fails the PEC check on shorter packets.

Make actual_len the one way to report the received length:
- Clarify in <linux/i3c/device.h> that actual_len is the number of
  bytes received on a read, valid only if the transfer succeeded.
- Make the adi, cdns, dw, mipi-i3c-hci and renesas drivers set
  actual_len on reads and leave len unchanged. The renesas driver
  returns 0 even when a transfer fails, so it sets actual_len only
  for reads that completed without an error.
- In i3c_dev_do_xfers_locked(), zero actual_len before the transfer
  and clamp it to len afterwards. It is then 0 for writes and when
  the controller driver returns an error, and a misbehaving
  controller driver cannot make callers read past their buffers.
- Make mctp-i3c use actual_len.

The mctp-i3c change has to be in the same patch as the dw and
mipi-i3c-hci changes: with only one side applied, mctp-i3c would read
the wrong length on those controllers.

The i3cdev driver added later in this series relies on this to report
how many bytes a target returned, both from read() and in the
actual_len field of I3C_IOC_XFER.

Fixes: e5e3df06ac98 ("i3c: add actual_len in i3c_priv_xfer")
Co-developed-by: Meagan Lloyd <meaganlloyd@linux.microsoft.com>
Signed-off-by: Meagan Lloyd <meaganlloyd@linux.microsoft.com>
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
 drivers/i3c/master.c                   | 16 +++++++++++++++-
 drivers/i3c/master/adi-i3c-master.c    |  5 ++++-
 drivers/i3c/master/dw-i3c-master.c     |  2 +-
 drivers/i3c/master/i3c-master-cdns.c   |  5 ++++-
 drivers/i3c/master/mipi-i3c-hci/core.c |  2 +-
 drivers/i3c/master/renesas-i3c.c       |  3 +++
 drivers/net/mctp/mctp-i3c.c            | 12 ++++++------
 include/linux/i3c/device.h             |  4 +++-
 8 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..79d6e1dcde3b 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -4128,6 +4128,7 @@ int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev, struct i3c_xfer *xfers,
 			    int nxfers, enum i3c_xfer_mode mode)
 {
 	struct i3c_master_controller *master;
+	int i, ret;
 
 	if (!dev)
 		return -ENOENT;
@@ -4139,7 +4140,20 @@ int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev, struct i3c_xfer *xfers,
 	if (mode != I3C_SDR && !(i3c_dev_supported_xfer_modes_locked(dev) & BIT(mode)))
 		return -EOPNOTSUPP;
 
-	return master->ops->i3c_xfers(dev, xfers, nxfers, mode);
+	for (i = 0; i < nxfers; i++)
+		xfers[i].actual_len = 0;
+
+	ret = master->ops->i3c_xfers(dev, xfers, nxfers, mode);
+
+	/*
+	 * Writes leave actual_len at 0. A controller must not report more data
+	 * than was requested, and nothing counts as received if the transfer
+	 * failed.
+	 */
+	for (i = 0; i < nxfers; i++)
+		xfers[i].actual_len = ret ? 0 : min(xfers[i].actual_len, xfers[i].len);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(i3c_dev_do_xfers_locked);
 
diff --git a/drivers/i3c/master/adi-i3c-master.c b/drivers/i3c/master/adi-i3c-master.c
index ad57b7500678..ff838db8f6c9 100644
--- a/drivers/i3c/master/adi-i3c-master.c
+++ b/drivers/i3c/master/adi-i3c-master.c
@@ -413,8 +413,11 @@ static int adi_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
 
 	ret = xfer->ret;
 
-	for (i = 0; i < nxfers; i++)
+	for (i = 0; i < nxfers; i++) {
 		xfers[i].err = adi_i3c_cmd_get_err(&xfer->cmds[i]);
+		if (xfers[i].rnw)
+			xfers[i].actual_len = xfer->cmds[i].rx_len;
+	}
 
 	return ret;
 }
diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 76875301b5ce..0d29544944e6 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1051,7 +1051,7 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
 		struct dw_i3c_cmd *cmd = &xfer->cmds[i];
 
 		if (i3c_xfers[i].rnw)
-			i3c_xfers[i].len = cmd->rx_len;
+			i3c_xfers[i].actual_len = cmd->rx_len;
 	}
 
 	ret = xfer->ret;
diff --git a/drivers/i3c/master/i3c-master-cdns.c b/drivers/i3c/master/i3c-master-cdns.c
index 2d98c1ce9b12..331062c10b31 100644
--- a/drivers/i3c/master/i3c-master-cdns.c
+++ b/drivers/i3c/master/i3c-master-cdns.c
@@ -795,8 +795,11 @@ static int cdns_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
 
 	ret = cdns_xfer->ret;
 
-	for (i = 0; i < nxfers; i++)
+	for (i = 0; i < nxfers; i++) {
 		xfers[i].err = cdns_i3c_cmd_get_err(&cdns_xfer->cmds[i]);
+		if (xfers[i].rnw)
+			xfers[i].actual_len = cdns_xfer->cmds[i].rx_len;
+	}
 
 	cdns_i3c_master_free_xfer(cdns_xfer);
 
diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index 23853ca134fb..bb61a8628d98 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -538,7 +538,7 @@ static int i3c_hci_i3c_xfers(struct i3c_dev_desc *dev,
 		goto out;
 	for (i = 0; i < nxfers; i++) {
 		if (xfer[i].rnw)
-			i3c_xfers[i].len = RESP_DATA_LENGTH(xfer[i].response);
+			i3c_xfers[i].actual_len = RESP_DATA_LENGTH(xfer[i].response);
 		if (RESP_STATUS(xfer[i].response) != RESP_SUCCESS) {
 			ret = -EIO;
 			goto out;
diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 28c0927a0179..ab26b5a8c4ac 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -918,6 +918,9 @@ static int renesas_i3c_i3c_xfers(struct i3c_dev_desc *dev, struct i3c_xfer *i3c_
 		time_left = renesas_i3c_wait_xfer(i3c, xfer);
 		if (!time_left)
 			xfer_failed = true;
+
+		if (i3c_xfers[i].rnw && time_left && !xfer->ret)
+			i3c_xfers[i].actual_len = cmd->rx_count;
 	}
 
 	if (xfer_failed)
diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index ae6a48b4e887..2e881da07d28 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -131,12 +131,12 @@ static int mctp_i3c_read(struct mctp_i3c_device *mi)
 	if (rc < 0)
 		goto err;
 
-	if (WARN_ON_ONCE(xfer.len > mi->mrl)) {
+	if (WARN_ON_ONCE(xfer.actual_len > mi->mrl)) {
 		/* Bad i3c bus driver */
 		rc = -EIO;
 		goto err;
 	}
-	if (xfer.len < MCTP_I3C_MINLEN) {
+	if (xfer.actual_len < MCTP_I3C_MINLEN) {
 		stats->rx_length_errors++;
 		rc = -EIO;
 		goto err;
@@ -145,15 +145,15 @@ static int mctp_i3c_read(struct mctp_i3c_device *mi)
 	/* check PEC, including address byte */
 	addr = mi->addr << 1 | 1;
 	pec = i2c_smbus_pec(0, &addr, 1);
-	pec = i2c_smbus_pec(pec, xfer.data.in, xfer.len - 1);
-	if (pec != ((u8 *)xfer.data.in)[xfer.len - 1]) {
+	pec = i2c_smbus_pec(pec, xfer.data.in, xfer.actual_len - 1);
+	if (pec != ((u8 *)xfer.data.in)[xfer.actual_len - 1]) {
 		stats->rx_crc_errors++;
 		rc = -EINVAL;
 		goto err;
 	}
 
 	/* Remove PEC */
-	skb_trim(skb, xfer.len - 1);
+	skb_trim(skb, xfer.actual_len - 1);
 
 	cb = __mctp_cb(skb);
 	cb->halen = PID_SIZE;
@@ -163,7 +163,7 @@ static int mctp_i3c_read(struct mctp_i3c_device *mi)
 
 	if (net_status == NET_RX_SUCCESS) {
 		stats->rx_packets++;
-		stats->rx_bytes += xfer.len - 1;
+		stats->rx_bytes += xfer.actual_len - 1;
 	} else {
 		stats->rx_dropped++;
 	}
diff --git a/include/linux/i3c/device.h b/include/linux/i3c/device.h
index cb3374e4f9fa..22f51df69cb6 100644
--- a/include/linux/i3c/device.h
+++ b/include/linux/i3c/device.h
@@ -59,7 +59,9 @@ enum i3c_xfer_mode {
  * @rnw: encodes the transfer direction. true for a read, false for a write
  * @cmd: Read/Write command in HDR mode, read: 0x80 - 0xff, write: 0x00 - 0x7f
  * @len: transfer length in bytes of the transfer
- * @actual_len: actual length in bytes are transferred by the controller
+ * @actual_len: number of bytes received on a read, valid only if the
+ *		transfer succeeded. Set by the controller driver and clamped
+ *		to @len by the core; 0 for a write
  * @data: input/output buffer
  * @data.in: input buffer. Must point to a DMA-able buffer
  * @data.out: output buffer. Must point to a DMA-able buffer
-- 
2.56.1.987.g2ec0ab4260-goog

