Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706537;
	b=GDnwGKBoYZ4cZND5lwok9dvIyuFWjkY2I2cVc64VjxBt36d8BqydZooVMszdfcxzZTmN
	 cJhb+BwyMNU29kT10KiyXfDWu49+Cr9bW10sE2OKt7uIC2F9SB4twUPmEo1bgORbH7Z3p
	 WSTgbS+bXXxjZQzRhsb+FLF3GPjWdsahGe1oNTdFzYgbBjMdLvmyXxeOhX0XYzl5ToQgh
	 2BqIamEyZhufmiBSeqpYgTTBG/Z6CYBXffv+oMQdO7cHuO/Ox11gX04FF8GWvGz4vXZlO
	 QlCJamDFtzOhtfPZveKGZO6j+mL0S6fUBtw/YgxqVPxNFbLNAQ6M6/SADYLLS86FdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
	b=um24FhZlDmtWBOOjaZqEJmd71NQpDl2zG+yCnDHmDoYhCcR/78rIj9YPwUn5D/jLFDOn
	 0Yg8sDU2BLXJKSh65wQmoGMnH4v0j9uzAgxC7IPoXXW8F5d++nvlz3slmx0sg54WL7Y9Z
	 ObgSdDYu5QYOOMLVBNgYAhpMmb8eFbxprjWKwEdB51ESaxtgcCDM9NNDOz8bURm/eyrnE
	 UEMtHpX/HkP3fr3GyPY2s6sQdY/mSLNiL6q1nIiDIDZ9RzcJgq0lkUF20sbsSf2yIlrFo
	 S5ABvUzM3e7hAvVeg72gROT7Yul4YH6so8UMKI8m3vcbqQGHiJlnDIvrCET/cto6HHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ax65SGE;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27075606A68D
	for <linux-renesas-soc@vger.kernel.org>; Thu, 31 Dec 2026 08:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27075606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ax65SGE
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f5a104417eso62394015ad.0
        for <linux-renesas-soc@vger.kernel.org>; Thu, 31 Dec 2026 00:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706536; x=1799311336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
        b=0Ax65SGEeSI18JaXUR1VJAb2XwqjjyFFuD4Xyoel2+jrW7aUHVPLtQqSGuhOSZLniW
         FceqO2//uC+hYF5iYlAnn0aCKa0fHQkcFTsGh4V1N2ZNt2I5/VXwROGwrzWpuHW10mxR
         l4dBPdS1QQrYAwUBPyUo18BMiuOrsVEOq44aXsH0hZJQUj3SQSWP8TY4jvY31U2LXb9+
         0MvPArQPQD27DFo4QpIjt8UX7P6oK+xjoeH9kK6BvUIfbrpaCgJkeqt1LVUloYs+PSmC
         DBxUjMW1AZ6eWUu8eg/G2gYEH6t7kVBo73g6mnfdh88T7U0f+TGdnS5qAchcH57Yc98R
         3ykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706536; x=1799311336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
        b=HU1YbH+IaWlM5V8mDiLFZAk6WtuY71GNNq4+XIIlyYvl6Rihh4wPl7p5Pts+DrXctm
         UnCAm/TOn3U9qUEQ3lmuDltVAcYNmp/Vk0zH4cEu3MZOMKnC3ycea/kVQcXCedxmxLN/
         1NOFrNWgSdga4o/3uyziBifKHgHly+c5KGW/G1J1uVDVIo7keSDYtRbrH+rHRpm81Mz+
         kpfTfzSjn4P+wgd7lJ56HIj5akvaouEu0xAf5jenBcU9gEv6Mo83D0CtJ6TP4xsMzAzq
         BUSAHkA3gT/gjRCuKbs+c3J5KUPVuC+/PzCUYPS0ZUB2J9liDH2PKW9vMYHLSBy/WdW1
         jGKA==
X-Forwarded-Encrypted: i=1; AL+hErGaRevxLFvswcgIPahUvEDT62Svh0qc4VoIje8hGByD/eB1P/3gtSUt/LFfxZc/fq6O8kLhjBI+pa/YBSWr/7MY9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK6rQTdh6gbYGOHDHmtMPi0ijV6hbHYtK0PPv4Ul24JrQBWcFE
	DYyrMK5SVnqSiH19XXYLwNx1Wh2QobErTNHTKOqKBc48ZB0HBm6vkw7y
X-Gm-Gg: AZFdTZeDcaqUj84l2IK+stanYZl+l41DC28VQdeCPqYu5iARwkfl6Y6txSeQ+sui40w
	o9ELyIUTP94+BcSnPLT9zma40LVnPZruOGErEAKSV555kwb2alueak07HrmSPpSMfmvDkzjrmpl
	hvrD6DF2A+NxaX8v/kH3IDSqSYwXwEEt99NTyFmjzcwhDI5GIgvfmA4h9y0NmXkHih6tIZdYpWO
	Ce7AEAywJ3kBtRglhpVutJI8w17FNEpLekF6janma3wDQxblG8r3y4/fqJmFMRXehfFzNBKoMdK
	H+vTNBhPASHhNkWuT/0DbRoajN5GszW9ZYNcg51UAYksNi5UIH4J/AZhjzSr/U22Z/sdnh7g3Nb
	az+ksIvUL0F745wUxv+gDALHZAXDg1YaXuE1Cy/qJNblIMeatx6S4Ffan2/vmlu9c6fZVghr/bD
	qa2Baton7MgCR45GR+TF4CsaZCfO92F3ZnB1Xjpg2Rl02M06UNrcEJrzJrerGoJdlCG/i5lF9+1
	7d5RYMTEFZxPgx0Ggc4Ej5JWhQG9L8klX677YrNer+S7ZWzXuG7vgbSwqC4qt6/7OEHh8FhMdIc
	/7reRCXltiBGzB7Qp6J5WGSdi5TrFXp3DMrLxInLK2ki+DeVadp37er4JdvXQvB0eXk=
X-Received: by 2002:a17:902:e549:b0:2f7:1c79:bc6e with SMTP id d9443c01a7336-2f7659eba86mr179247055ad.37.1798706536317;
        Thu, 31 Dec 2026 00:42:16 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:16 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 1/2] dt-bindings: soc: renesas: Describe the MFIS write protection lock
Date: Thu, 31 Dec 2026 15:41:54 +0700
Message-Id: <20261231084155.39401-2-levietduc0712@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231084155.39401-1-levietduc0712@gmail.com>
References: <20261231084155.39401-1-levietduc0712@gmail.com>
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

The AP and real-time cores on R-Car V4H share a write authorization
register. Serializing updates requires all participants to agree on
one lock in the MFIS bank.

Describe that lock by its hardware index on the provider. Releasing
any MFIS lock also needs authorization. Advertising independent
locks to other consumers would allow them to change the selected
target while another core is writing a doorbell.

Keep the existing hardware lock provider binding when the platform
does not reserve a lock for this purpose.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Signed-off-by: Duc Viet Le <levietduc0712@gmail.com>
---
 .../soc/renesas/renesas,r8a78000-mfis.yaml    | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
index 72b9fa67d..5406ab814 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
@@ -59,7 +59,29 @@ properties:
       of the SoC. The second cell may specify flags as described in the file
       <dt-bindings/soc/renesas,r8a78000-mfis.h>.
 
+  renesas,write-protect-lock:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 63
+    description:
+      Index of the MFIS hardware lock reserved by the platform for all
+      writes authorized through the same MFISWACNTR register. All writers
+      must use this lock, including when acknowledging a doorbell.
+      Releasing any lock in the bank also uses MFISWACNTR, so the bank
+      cannot provide independent locks to other clients in this mode.
+
 allOf:
+  - if:
+      required:
+        - renesas,write-protect-lock
+    then:
+      properties:
+        compatible:
+          const: renesas,r8a779g0-mfis
+        "#hwlock-cells": false
+    else:
+      required:
+        - "#hwlock-cells"
+
   - if:
       properties:
         compatible:
@@ -124,7 +146,6 @@ required:
   - reg-names
   - interrupts
   - interrupt-names
-  - "#hwlock-cells"
   - "#mbox-cells"
 
 additionalProperties: false
-- 
2.34.1

