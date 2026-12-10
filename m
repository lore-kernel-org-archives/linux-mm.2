Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7C35606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8dqkULV
Received: by kanga.kvack.org (Postfix)
	id 926456B0902; Thu, 10 Dec 2026 12:52:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FE266B0903; Thu, 10 Dec 2026 12:52:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 813856B0904; Thu, 10 Dec 2026 12:52:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C3426B0902
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:30 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CBAF814060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:29 +0000 (UTC)
X-FDA: 85528818018.12.0FA0C23
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0878B1C0015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:27 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W8dqkULV;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 32uYaawoKCHMmUfeeVWfikXffXcV.TfdcZelo-ddbmRTb.fiX@flex--vdonnefort.bounces.google.com designates 209.85.128.72 as permitted sender) smtp.mailfrom=32uYaawoKCHMmUfeeVWfikXffXcV.TfdcZelo-ddbmRTb.fiX@flex--vdonnefort.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925148;
	b=jVl7zwg+yly8uDIyWyVl6bTfEHB3BOQAwv8pBi/ubhJFi/ZAVG+gDGCpWWUX5fasgQF+94
	hFwm1TINR9+LgPATZ+BTHfyfgA128UPS5+ZYgV8Rolw7J1QSxyo29E2OkAnIxwfsP2CS/n
	oNC3aN80NVBbkgwbh04wTYbArTgqh+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
	b=KE+bNEXa/sOlsfB3qysJW2+pJipihK2/thKOJR/qhL50cUPA4pmB2cxEMLHV/eR4StNy56
	3g7n5jZ7hl25BgdM7OhhOWxbvSWm/q4aGGJcGo7DEpWOMh9NGjas4mrjWYh/HFLt5K6CwT
	2wHelulyIWdwTx8GOG5KFndNBKmfYP8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W8dqkULV;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 32uYaawoKCHMmUfeeVWfikXffXcV.TfdcZelo-ddbmRTb.fiX@flex--vdonnefort.bounces.google.com designates 209.85.128.72 as permitted sender) smtp.mailfrom=32uYaawoKCHMmUfeeVWfikXffXcV.TfdcZelo-ddbmRTb.fiX@flex--vdonnefort.bounces.google.com
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so8469675e9.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=W8dqkULVQCm7aLYQ4LemAx+J3J0Mc0NzJbKKd/IK4DBhGXXiW80N8yl2B2ydYGXpPS
         LpSAwnW8146Cspo/SQXuc7slvDrPjLLWOUXZxm3Bx/A1CFpxHu+Am74FHeeNib8zgZ2d
         /RcQrXc/xDAXWAvusDvr4xVNDgY8Cn9IMJwfJmHIAPJ6SNya0S209pMGptELxtLzygA+
         aBlAhML6gUtpI+w6PqFAezso5WwY9m7R3wUAUYeLnGn9+Pd7cuTXvaPbMVyi7WcYUZrW
         Tlm6iODB5ThAT8uRQLrgoSm/HbrakHRy8LlcTwHxY9kgktBnAcLGDHi1Vv4iX+U5RywZ
         FSNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=kO4wrnUVemvPZsXR8lY+mVsGTKHKqM/JDDiNaQTbZWHOj2g+lJC9aUHQUjSd+umbU7
         xgyVFloXxi0VT0B7IdbyZkkXRkNy/e8SFdROAkc1D2pvBxdMdJmDVJKDD7pg7i74nBwz
         s1E83rTptyZ5o5NVaR76yVH4XWN4Xt4jDR112NIieZIHGSq/2TByPRcPq9LXpRcl6+IT
         pjZZnm7HlOSMiLBTqlzOC/nqPFQ72dKBc9RBv4DMMNGIA0vY1bvRe7mFPDIcafAmMz/m
         RcG0Vz8smT5ijoI4VQX5VL/DSXTWU+di8X9vGBclIQmhuviCuhedyCizdHlAHbtlU1tf
         8egA==
X-Forwarded-Encrypted: i=1; AL+hErF/7rUjm8sPBCgqGyGgc/qAOQTC2Qru2P4eJ9NVHJHlEgvQEWL16Z4wLZv00H2KEz8UqKkcw99xVw==@kvack.org
X-Gm-Message-State: APuU4Z+KSgguWTO+tratQoFTpRg1V922mdN7cUI1pBL9nyGE9PUgqMJl
	R8Iks0vuV7+741dee1/VjXfOLGFM5UT6TlgG9gqJEh0AcKqyRnCinS7GDcN1aFRIs+vK8ikRhHt
	pN0yA41N7NOIQZ1Dq5DdUyw==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6c8f:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc27a2e318mr1394465e9.14.1796925146457;
 Thu, 10 Dec 2026 09:52:26 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:03 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-4-vdonnefort@google.com>
Subject: [PATCH v4 3/9] dma-contiguous: Expose rmem_cma_ops
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tm3hmzejzi16pwwpuyxaxyxg9rgcssrk
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0878B1C0015
X-HE-Tag: 1796925147-968070
X-HE-Meta: U2FsdGVkX1/vVJoubPdUbmzJ6fAQDBZ5t/oTljz5SN8PGxMGjIR9sYU6Z/86TN+bT3lhOvLB6jE1uneZo07TSimYNwI2fl/ZNR15VHNbAkc0bzRCVfF8JLO6fhdpHWGOFNX2X5GPI5mb/g28IfU3OBchNr0xlLDsdEYSPyLZI7vdT5rTY56mFg2/Tcqe6kNYo93dakisj2P10S+T2rZvV/R8WklEhVBoHBY3L/+tqVtCm1u2NEhR4cfmiEe2jVIvbPLstkotzmS1PDSC4THJ1Y3Am/I6KPNBfxDMmPldcsQnHCnD5yxwN/nSL8Pq0rnnnVQpO4lld6on6lXKA109ISC3WFhf5Sn53W2P8L7kJHO0I4ufI815MjRZsxaVurDgNQqdIpmyF3fBr0o8yfzsDVFkXhVYXohHfOic3Gc16gdkWgmTnsJAwE8XlN35gUBw3jibPefN5HyeR5+PS8HnJtrHh1SRg0IBKfThp31ZIxuUqQLlI++kPubcFvu4JtTUkFdlsCaM4oEcISGCQAH8p2UFJVG/6GSlEuoL3GgDpgp1RpT+ATptplbbt+pWYR5gwNuEf1TlK/QSvUVuWAZem2BcbGYoKGaKkQc63MDnVhioR4tpHEf5Kl8Dpi3gO7myuvJYEHp7btJtWoBXHHrry5YEwLcjyeA+kcTWPeL3V12RcXqdRgxAlmQyRQHINOgujm0LGfhuuyFr4TkMP3InNaSU4ef773fuwi7scbbx/kiVMHOhmDmoBo8GO3TpKecD4ND7PAT6F0tHrDFk8jswN2FW7oX1QuoxIIH2H9lbjUBMHNylI9LNz6STAT173fZWXq+5WRW/jXOTCNQss4yXS57TuwERYACuPHhHs4J9JAVMvS+n9OSUYuvkqIV55orRJ9LyzLRpYWt/NDaFWrOw4/3UM2xB+oLIz9/iLmNiEMdYdstpZT+NLwEDX5F88u5WKn/dL+eiky4HM5BxXg4
 piu9cFmA
 jnA5cO63ZVc9vPVh9Q5n9Y5YVSHhgl6hL4XkQYNGiRkzhqjLAYc7Mt9kQESXPMhhxzDiXKBNR1ThCxJdk/36sZuN6NVJsms85LWu0pbmuJiJJf3QMcJmn+YV4s3mmjws2d0vGfTYTJEXus81oMXw6o3GpsCSATJ1YacT3evHGqdDyqCtlDlBnYvpY/MK87MhiS+z+Yeto0OX5Y8Nzx52HWKe8N9Jsjw2wC5fPmnRXrwcEON52sZ15DOXw9n/Zrwqq86Tr4CI4tHzwizLsJM2HQeSN8fL47FsezolAlklJwguoHF2sYXFOMY329K+wu1tRm8R1ckuhl3dAEHPxRuqrvlMbea34PpXIOC0NoTI5cFAiVUkKUwMw7eh2VTMxvdOoFxJIRFDuTE3ETzlwpXeNAQcqgLLn1FKg4v+txtQPE/cWv4j7kac+0IgjEstxkg3T0hZ4o8gLt+pG/Xxekblfslwq5Q7Vy1eF7qHjTZQyxlmeo9xbHfz7//rSRBzMZhMLmIqHvUUNIRbIHZTf8GkjV1fvyBbEyeD2dnJnfJKJGGfWId5P1ztq8ZB44am2taXQWkMnOFo2K3aMH40zG82D1DRg0PC+oskpgvejVJk0SuKlNqg4T+WH2Qndzcgh4oSNFI6dq9EuMCyWqHjZxbxMnJ2tv3sJWaONU/WcjR0p2lFXGA+3y72XShSuag/RDwJl5yWe5uNTZ9j0gC7GtN30AQAQAG79Px17kxE+LMCLpHxod8gvvUpvflDjZqMZVr9oYsBvtqDsLXXzxQvSHZjTyIaQf2TPxtiJdePWrj1EWNRUn+JXFkNT9a/kJt3q9UerZH4/KdxhWuWB2XVOS6iRIe4hzinv0yeJ6VY8sfFmdAVVx5OxABY4GHS/Hmk5JLj8Mda9yDh8CnDtwcYrKYGAbPMklAy3VVRKTFGRb4No5gBuhKrBWPajYxvjKx9vFA5J9pWiGKk/mbar2JU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose rmem_cma_ops via a kernel/dma-private header so the upcoming
lendable-dma-pool reserved-memory handler can wrap the CMA callbacks
instead of duplicating them.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/contiguous.c |  4 +++-
 kernel/dma/contiguous.h | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 kernel/dma/contiguous.h

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..22d6e54aea35 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -46,6 +46,8 @@
 #include <linux/cma.h>
 #include <linux/nospec.h>
 
+#include "contiguous.h"
+
 #ifdef CONFIG_CMA_SIZE_MBYTES
 #define CMA_SIZE_MBYTES CONFIG_CMA_SIZE_MBYTES
 #else
@@ -578,7 +580,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 	return 0;
 }
 
-static const struct reserved_mem_ops rmem_cma_ops = {
+const struct reserved_mem_ops rmem_cma_ops = {
 	.node_validate  = rmem_cma_validate,
 	.node_fixup	= rmem_cma_fixup,
 	.node_init	= rmem_cma_setup,
diff --git a/kernel/dma/contiguous.h b/kernel/dma/contiguous.h
new file mode 100644
index 000000000000..9b1fdbfc794f
--- /dev/null
+++ b/kernel/dma/contiguous.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_DMA_CONTIGUOUS_H
+#define _KERNEL_DMA_CONTIGUOUS_H
+
+#ifdef CONFIG_OF_RESERVED_MEM
+struct reserved_mem_ops;
+extern const struct reserved_mem_ops rmem_cma_ops;
+#endif
+
+#endif /* _KERNEL_DMA_CONTIGUOUS_H */
-- 
2.56.1.987.g2ec0ab4260-goog


