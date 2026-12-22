Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971950;
	b=cs5dq5oCg4Z1CLLat3asCZ5wL3W4+EyXW7r6lDgHeTy9fl0CgxLZPupr4iidAwXP9aSa
	 532hlj+qovYQjnVJvJnPRnF+qg3O79i2707TLoErBjfLRZr42Hb33FcexlrZ8VmobFm8n
	 20Tnh2cQEmr494p0FS2hlXPPeV8DuV39bKqkjSwoItV9zeS2sbdWOWACv+ikGD/fATQyE
	 xiXAAawT3a1FoaGYA61JFas6cvfvfI4V7nfIJzDuIdw4WeR0ERj8SvQfQeGbbVEE7tCCp
	 +JZz8xeGT6C+uR+Ud2FIKv6PtwefrZSiLCpfPQM7FV4CYshJSe8gjJ6Xyo5jIOjrthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i++XJxMyQFOKfxCZPYwuFr4esrLUytUoKHxpCGE66xY=;
	b=I5pqG8xAQLsmq9o31fI6PrAW536nFz7eFDxfE6jrW5kGy6EMMMTvNsm8anXLnRHbXgxV
	 5Y1ULJu+1vki0vPY5/g1lyIMrInNNftxFMo9PYntRW72ZvRQmGDY0GWNQ+oUpt8E/daHp
	 eFZVEzmL/dIU02lzBOiPlfhPb3/2ppqq1mEbC5psP2DmwkGEkoq7WLwF2+veir0kToFtK
	 6MnEEk3I6y4ZppjIF9HYykpd+5ux7woNh361eRXIG+eRNHsZJtM1MhDJ7gPOMJZ9upMNZ
	 3LkedgM2NH4h4Xy+ncJvkFoTaAHJe0qBYcmJgnU/0PmWReHk7NPQWH/Q6F+uFN6Rtyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFbR+3dD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D30F606A337
	for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D30F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFbR+3dD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso9350135e9.1
        for <linux-renesas-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971948; x=1798576748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i++XJxMyQFOKfxCZPYwuFr4esrLUytUoKHxpCGE66xY=;
        b=ZFbR+3dDayNlujObbgGneYYOjVmEbWm3rtX4vTUydsTUQO+//+4UVIguD5Z3BBH3/R
         iIVsYXz1Y0cnYMBkraDaiMumpkouwJjnZYPptMJAbGuJvuMD+DDi+nFqGAkP4NBUwYd5
         D0Ab+vmT5G+bkbsv0BO99OWxa9jGCNpJ/NbljKzg1HIhGzkwE9m1m+gDaCDI6fHACVh4
         Vt1qREjEEFfW3kyC9CyZgJPA2Xk6BJBF5RHL30JAiuA4vUkJab3HS0eSafL4kx11ccas
         BmJSvGiy/Sp60mynl7MBnlv8qnPW5TLM5sOLi8f/7RGH4NB1g7WYmw+Dfyw5sqySHhPj
         5QUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971948; x=1798576748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i++XJxMyQFOKfxCZPYwuFr4esrLUytUoKHxpCGE66xY=;
        b=ln1J1FJWSp6HExjAgyxKhjFFME/GBAdFyUBPz7UGsv3l8sQ1bsmmiathzhLLA7wZw7
         711shzbuQgUke4g5KcTF2mi3JbhA/QGhmt6OWsjv/qacE/kWnpnpDQTKMJw/sYH9Mioi
         9SYS3AEPo2bkUfE/mOOvfaShxeVW7WZRpvCubBmKIAsk0USK5Ty+avNXx52r3/yl9w9e
         Q3FKa+vdQM0ZhvMiM94Lk417VC0m8ApQIE+YhMhGj+TgHVTj0bVq8Vhf1saNYf47dqeh
         Up3oFOmlf8liuj6bPKcr0PWkcCjffjCqHejv3E3QcMi7NhttTjRbKeJZXdC5m7DGaq/p
         qtug==
X-Forwarded-Encrypted: i=1; AL+hErEe87UMWtIB9bFR64f8o2oIX/odH4PQ5MahCNI3HlH1qO+4O0vyjOqrpBOhWM8ue8btFhoNArCOFLkCvfbRqUzdWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRiXc4Xd66uF2vTXvDUjP+/ZxoGyTnGnR9fe/za+6zxrOV0+o3
	hnPYd4o1TaTjJ8D1H/eYKxaygp+MYVLERu/wiiEe+Nf+pr9jQx08hfjx
X-Gm-Gg: AZFdTZdGQIYVSJCNn67PvJhitlhU8pqYacNfyTLCXdE5AgDGjaP1myrdNfml2EXI3Af
	sCozzuNgR3byctmyBem1LukB1QFiExoLLVukM145j6Dq1qkM2LQ6VMzhTbmrTvZOUvHnpdqMk0b
	tQK3W2NDtxhD8ZigpMK70YJqiC/t8taEPZy6gXMPK2WDVZ01RFzZy3MrKkXBuwMw52GoSMMDZ/h
	eZQlYxnLkM0BivhfQH4e65MZnzEqKNPX747A6LlOoVi1clXDmBYyhAGNjUUX87h6eee/RnvHp/P
	bBYC4SX4LPr/0TEpKuCucLylG+MaWCITZSUlsbjRvy+eg2kgfJeEYGHVwkcSTDMPEA72fojAspf
	0xW9G6sOfFrBG1dvWvZzhVXDDsJ5D0UnWmOuQmnPq3i6YvlgY3n6pNWbqz/twkF7k8ngHDQWeD/
	eWJtGfA1AUF6ZyzMUkg/km3I6KrbNJVg4FbLCdKIV7/WanqpmU+S/4dA0eVXjdJw5MWpnNg+DPW
	LtASmTLopybaul1ruKIsAKzruD9FzPTLZvW5mOQG01trKbX5VSexeps2hW09NEJ4b6sGW6navMC
	s20U70J87LClSi9UgxprDyJRRdY3dnv5A6lJe5+xtTsDCb2JHHtuGXUUIPk4or5d38N+SNvbeUQ
	D1OYImaZJ
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr62623155e9.20.1797971947726;
        Tue, 22 Dec 2026 12:39:07 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm178845605e9.1.2026.12.22.12.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:39:06 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Paul Elder <paul.elder@ideasonboard.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH] media: rcar-fcp: Suspend the device on system sleep
Date: Tue, 22 Dec 2026 20:39:02 +0000
Message-ID: <20261222203904.1216313-1-biju.das.au@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Biju Das <biju.das.jz@bp.renesas.com>

On SoCs where the FCP, VSP and DU share one reset line (e.g. RZ/G3L,
LCDC_RESET_N), the FCP now requests it as shared. A shared reset is
only asserted or deasserted in hardware when the first user deasserts
or the last user asserts it.

rcar_fcp_disable() drops its runtime PM reference with the asynchronous
pm_runtime_put(). When this happens during system suspend, the PM
workqueue is already frozen, so the FCP runtime suspend never runs and
the FCP keeps its deassert reference on the shared reset. The hardware
reset state is lost over suspend-to-RAM, but the reset core still sees
the line as deasserted. On resume the DU and VSP deasserts only
increment the count and never reach the hardware, leaving the LCDC in
reset. No VSP frame-end interrupt is raised and the DU fails with:

  [CRTC:45:crtc-0] vblank wait timed out

Add system sleep ops that use pm_runtime_force_suspend() and
pm_runtime_force_resume(), so the FCP always releases the reset on
suspend and reacquires it on resume.

Fixes: fe39b5f05004 ("media: rcar-fcp: Request the shared reset control")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/media/platform/renesas/rcar-fcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
index ab5d792372ad..0821ed7fc769 100644
--- a/drivers/media/platform/renesas/rcar-fcp.c
+++ b/drivers/media/platform/renesas/rcar-fcp.c
@@ -211,7 +211,13 @@ static int fcp_pm_runtime_resume(struct device *dev)
 	return reset_control_deassert(fcp->rstc);
 }
 
+/*
+ * The asynchronous runtime suspend queued by rcar_fcp_disable() may never run
+ * once the PM workqueue is frozen. With a shared reset line the deassert count
+ * would then stay elevated across system suspend, so force the suspend here.
+ */
 static const struct dev_pm_ops fcp_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
 	RUNTIME_PM_OPS(fcp_pm_runtime_suspend, fcp_pm_runtime_resume, NULL)
 };
 
-- 
2.43.0

