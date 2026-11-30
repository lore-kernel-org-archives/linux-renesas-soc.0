Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024007;
	b=5ty2Oq0d4Hm1o2ya8GUV/FOJu8lcL/J2AhZcTA8HM8o0pDEDDp93mQq3LXFyJJqX9xVj
	 rtyK0ZnKGmrOXaqbVYhRfdAIHE2VThvsoFMEhYbrTOjovk8RCi6C6gr3IOKU/ib9BycuE
	 9Z6wCzcU5ElkUTIpbjl01KN7E4oPwuf/f7tm1EzmWyr8L0d44Dr984HmCQeGvx5IOi4Fo
	 e3M9DV1HFJ2y60qW+bwwXOXPgRlAIAvnUAxTOkkDyrSPhpV5JXGyJOHuycFKP0/uclLMz
	 +tSz9k5R1NQvlRkMrQWK+9NbT6E49FlKpUJ63qTvGrk3PzuMcU4DKBURl6GR7XjzuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024007;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s6znNcl4saDoLlH5lpaMfXDjcWZOe0XRpY6bgQabrLs=;
	b=AaS8sKYw2Y96ZEeyGrEZIKqpnnPG4jiXIxSEIlTK0e2tgW9r58Hhfdle5xO8wzFEygNU
	 rvgPxUM83sbZzeWqugwkEX6vxDnrmyN8BQWzqj6GMYN3uT4JXfk3XCx2DusNejHTEH6WR
	 8Kxd3v5d5CxHZHKKD6J/c7MyjJrBdInwbbLln6MHgy/K7W6byBtNlvwWrx9C8Z/TGRaTe
	 Ns+3ktomQB/Cy7jWHvId5ZOfcDzbz1BzNzm0+nG8nDjcceCCDAQpLQXDqbMcwUWqA1xh0
	 kpJ2gWCv4Kl02eG6l+KUKQYl4JoKBZVRTyultu1rHVj2GoP0c56lgByyEds0+qnO56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=RIphXbPS;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB9B606A320
	for <linux-renesas-soc@vger.kernel.org>; Mon, 30 Nov 2026 07:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB9B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=RIphXbPS
Received: from killaraus.ideasonboard.com (unknown [IPv6:2400:2411:160:2f00:6854:c2c9:122:442c])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id BA6C24B0;
	Mon, 30 Nov 2026 08:30:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796023847;
	bh=VQGK+664ZUKiqny4Z3IYa+A7yUpXsk2FRJmWORAQ/rU=;
	h=From:To:Cc:Subject:Date:From;
	b=RIphXbPSJoSr3aVYOC2AuOTQe8d2O5lWbXYn2ebL4pnACoormQEg82JGxeFViZuGx
	 LaRChP+MMoFaX3ZOIu3/1BCu9P2MeCoVeWZp6m3jvpN1zlVLwbWo3DL278nueEK0IG
	 XQPIbwMFwoWxIy4AAwc/rI1e1MgyI2LYRW/RJO5s=
From: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] MAINTAINERS: Retire Laurent Pinchart from shmobile-lcdc maintainership
Date: Mon, 30 Nov 2026 16:33:20 +0900
Message-ID: <20261130073320.64363-1-laurent.pinchart+renesas@ideasonboard.com>
X-Mailer: git-send-email 2.56.1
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

Geert has taken over shmobile-lcdc maintainership and I haven't worked
on the driver for a while. Update MAINTAINERS to reflect this.

Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0afa391498d0..d72996b3c0df 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9148,7 +9148,6 @@ F:	Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
 F:	drivers/gpu/drm/renesas/rz-du/
 
 DRM DRIVERS FOR RENESAS SHMOBILE
-M:	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
 M:	Geert Uytterhoeven <geert+renesas@glider.be>
 L:	dri-devel@lists.freedesktop.org
 L:	linux-renesas-soc@vger.kernel.org

base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
Regards,

Laurent Pinchart

