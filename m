Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DE20606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EsqfC4ts
Received: by kanga.kvack.org (Postfix)
	id F40696B0903; Thu, 10 Dec 2026 12:52:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC9C96B0905; Thu, 10 Dec 2026 12:52:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB9156B0906; Thu, 10 Dec 2026 12:52:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B7CD6B0903
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:31 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3A0451C41A3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
X-FDA: 85528818102.15.D8F598E
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	by imf11.hostedemail.com (Postfix) with ESMTP id 808CD40009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EsqfC4ts;
	spf=pass (imf11.hostedemail.com: domain of 33OYaawoKCHUoWhggXYhkmZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--vdonnefort.bounces.google.com designates 209.85.128.70 as permitted sender) smtp.mailfrom=33OYaawoKCHUoWhggXYhkmZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925149;
	b=Mo1XcZAJXNMpYZc7L1U+CqOL1ecUqCcdJ+O71m/rwoRXyteBOem7Ap0VelvbrL4Wvb+ZDF
	CqQ0HWUU7FaVaYVwcK+aWyenW8PRX3j6hFXtObKN6Ip7W9/d0Z6CL4XEQl+cgKJ7GGGcmY
	+NKvLUquVVP8c+yNSPDzQElU24ULFwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925149;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
	b=xnWcpVnZ+qWW4hwRQoXZOB2U6BrUy/zkiKMKMClt0oHitzU+0K5oLBvhDE8HkbmsADXfcP
	t6+WIl6w3fGlm9qEp/eTIBbEAkP8A7U40gId1JpmisgrxdoXoG/6SN3xoe1djOs9RGjCsJ
	5G9/KcMAMXxUvnjHyugqo4kBCq+jupE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EsqfC4ts;
	spf=pass (imf11.hostedemail.com: domain of 33OYaawoKCHUoWhggXYhkmZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--vdonnefort.bounces.google.com designates 209.85.128.70 as permitted sender) smtp.mailfrom=33OYaawoKCHUoWhggXYhkmZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso549945e9.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925148; x=1797529948; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=EsqfC4tsQl4tOWAGNtMXYDBmCs/7ub6nzP/xMuq3j92Z1JEI8i8nrMQD+grk0S/Apo
         VrHEkq37C7g4mNfIGXCgid5p4eZD634Bm224KwEmiaRPXS8vi0/LBlK/f38oHVsUk32w
         QV9RjUfmBjQ2ioWF7SdklPbD1l2H4CFVYOV7ELLPvEaIUhwiSruMHsUdv10xq+1KgCLA
         QpVTOp6aVjQs+cnQ7C/+netuUYlIRnCc39QE3DujnPcuI8bWOBcWflIakatfYv1+pJZM
         /UANm3tHNwPaYfKW1Ab/Io1onbgLpRjxusNE8ZHaXdHfRPWNZZv/rtIR0+ExxU4kGMmV
         Jhpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925148; x=1797529948;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=ZlONqqVoqta2Prr6mCk5lLWTIeaOWnMSkvX2AKaP/eskBUWlvzIN8HqjD5n3AOU7JM
         PDPdkM6r8nMOLpB3QRl83RcLewoZAxOYJIcvC4neQPvT+rgcl4FD1Wh4DPvkUbvxWIPD
         1jLX+e7tA7cCBL9Y5vkMCQjz7hk82xmkpBhd3W4rQoDRCQrHbMiAC3zefA1gDNb6jzeV
         ztA8uSSw+iwH1m85JHyz+qUES2mb+WODhIz2F7A+7U7a4GtmlxY81kmxNYmn6rH77bMj
         9QI2oRO6LniYzrbBHGxRxAUAkKOOqTofeeQaOUQR6cG7pQBojO/vYWoVIRDbdQdD32JW
         F5eg==
X-Forwarded-Encrypted: i=1; AL+hErEDptg+xDv/O+hQX+sroZmi2fkYGy6rTH7/yzcO/wQBLrMLkIAxxKL344xEE186r+E48bCw4F8hfA==@kvack.org
X-Gm-Message-State: APuU4Z/eLvxlk+JGRyc4BsfNmwyzaMO14boxSSQrx3v85zDVQ/w6XEiL
	5S9exBmbRmY4a3PGSfInfh5pdmVNZeOO/ZXzl6rvYrRN2BAuAfymuc70uf5XiiOVLZxce+hXsuN
	8+xSRYxegiHrzI29/+ff8RQ==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr1452485e9.30.1796925148095;
 Thu, 10 Dec 2026 09:52:28 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:05 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-6-vdonnefort@google.com>
Subject: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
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
X-Stat-Signature: z46o4q5rwnu3zr6bp4sbkgnt6e7s5a59
X-Rspam-User:
X-Rspamd-Queue-Id: 808CD40009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925149-408904
X-HE-Meta: U2FsdGVkX1/YmbKsjWXN3E1gtE88NP/+SATPAbJAhite2i1KNDHew8pMtxwd3XDzOvTZtFY1PvRNgLzyBKY5CKfNS0sVsNwSsGtzq4bi1H4mmy1/RYPY7IKveMw35xhLW+0JOHPhLRpto7U24hBk52OUGoqhhPS0yj0eyeFeCUuMPY70hmama5Wf3R7iXRLVF8f7+aBqCqq9gcfBqRtHeE0EbYcvyeO/C66Jiyxs8Ev+CJ0UnQeeyYxsck+Plja4n6qysA4b7Uh+v+UXb/4tXEoMCOftUq3yPpab4Ux/oQy5oBWbvrdk41yKJdY4hYvBrpWFLy5JBjzIk0PgzWwOyL1CoEmGYCVcCiejGBUix/39TXT3TDrfeAvEGcxBSRm6pCvHPNqjEU8ce1rHGEySQfu+wPhEUCERNRgufQD3yCGphRoFHEUNKR8Zrri+J0lOcOpFSD1UulOQJ4CQdnSYfbjmEZKeetveWAGnm22ELIAnZsn448d3oRJRZ84ujvW0ai++eHv/yQIb6JRxQHyg7oaZz/qZflKWKRjSP+1T6CLYiABIsVyQuhZvVnQ3EG43JpJvWCxvp4eWRgl9sv5zpSN3lh9tQz6H2j8imGdv1CgUszKpWObf/KGmQRWUMU4uxsELyh5LW1bwrCOpZQrhn1iFkF5VGrEcb8lSKNnchuRaLoFnFvisBdBCMfmIHAboOYTVeeUDWYkkyzjyneeiD/vJ9qM1pMo5StvmRDMTsF6ROKt43HjhlzAiyvjzJ3eq6r+nCX8QlIRPNMTLX3Ynypddy4Qd5PM67ieHgt7SZLH1YTiy9E+/tHulhTt9sezSg68ejjyoexCuK6nHCVf5eKomYl0/kj0kQHE+aI8RcyqRI0acKVGh/FKVXNQWiXOJrdLeDjSHN7ERHnRtJidr1BgkRo7BKuFNP10mOsfWUpsXfNGkdSZPQ0fS5x3AVZf0vJZNRfWFYGHb6Dxnh3T
 WHWw+so6
 s6+qnAuR42Zosjd8USkm7fBZr93wDVG8W0w2RKQnc17A+TPLpGA+VSmuPRS8MgL2bXGweJ5HWj0cwXKU1EyCzAmKEEQrfYOOdWxDn8zOPTdGmgSWFJ9A/Oe5/rVNTLb+6Jr9ladt4k9Cth8IIiw/jEpSnRz9J4HGBEAp05GHG1mH8ql95+lBn8jfyJCgG/4EnhjCDrO/wY+Sg1yGfriDuJYgTN8yAcU8V6G7HvlXSXwwAcAVqhaOqd6LaACcyRqFPfUzWqTYaBAPxBaLAHHbqlRO25G8OliNDIBiKW9q+dPNtdJlrxJ4zsE3N/NYptVc151DOq59Q95ij3Ggue+5nEbtvghBkh4++iA3nN7SNMjQ90APma9+Z4oJWVQ+5Cvm08NZcgEbWSL0eCYDW3tPpvpQpT/8d6PBg44UwtruoVOF+Y4KTys3+80YMzd44sEhT9B6nH5Avt1a/+pVX+Gz0LuDwPFEVlrGy1DCGLh0Q78KEeV0KTm5QXK8qjXAfa9m+MOnt+PfdcaJOgKf8vBaBygLN2wqm3LF//r+bQ3Jg84e5KwTPFEZHfUKYUliIxT4RhrUFVFHGIJz2Cm/kRomrTssq2WG3T0P4OSpQ6y8e9dVOkhEkritPZ2VXq0kwf3v4QAFqY7YivT6EqCyiRBpMkrUm81tKcoz4LGhK0HPaoGiNOXPqmutTTtke/y9nGtvKM2Lwmhw4WX5esfcO2o8uSMnwVIvczMVUht2yFgPZWQMKAgRvA42KlSDY1xStjRGKU4kxGxPVvRmiPcWirbS2PWFhwfCp77CO+ePml6Gb6DTMhllBKQFqquZS+SfbDtaG9bBqtwj0F8W0QHHQIn6lieIJf5D8bsZgHz0006CIaPaOOXU81g6zCWqRpVqsPt02n4rNTkS5WbcQ73z0Zuh5/L0gEwuTQw/Stx7feWUJ5AsKWoF6/2zGmqyQqXDRzs1TYNlO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
CPU speculative reads can still occur while it retains a cacheable
direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
region instead of having to split the entire direct map to PTE-level.

Devices may use the pool via "memory-region" or "linux,cma-default":

  reserved-memory {
      #address-cells = <0x2>;
      #size-cells = <0x2>;
      ranges;

      linux,cma {
          compatible = "lendable-dma-pool";
          reusable;
          linux,cma-default;
          size = <0x0 0x4000000>;
      };
  };

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/Kconfig    |  4 +++
 kernel/dma/Makefile   |  1 +
 kernel/dma/lendable.c | 78 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+)
 create mode 100644 kernel/dma/lendable.c

diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index 3830a63ae032..4139d9755571 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -192,6 +192,10 @@ config DMA_CMA
 
 if  DMA_CMA
 
+config DMA_LENDABLE
+	def_bool y
+	depends on OF_RESERVED_MEM
+
 config DMA_NUMA_CMA
 	bool "Enable separate DMA Contiguous Memory Area for NUMA Node"
 	depends on NUMA
diff --git a/kernel/dma/Makefile b/kernel/dma/Makefile
index 6977033444a3..6b257d82bd9b 100644
--- a/kernel/dma/Makefile
+++ b/kernel/dma/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_HAS_DMA)			+= mapping.o direct.o
 obj-$(CONFIG_DMA_OPS_HELPERS)		+= ops_helpers.o
 obj-$(CONFIG_ARCH_HAS_DMA_OPS)		+= dummy.o
 obj-$(CONFIG_DMA_CMA)			+= contiguous.o
+obj-$(CONFIG_DMA_LENDABLE)		+= lendable.o
 obj-$(CONFIG_DMA_DECLARE_COHERENT)	+= coherent.o
 obj-$(CONFIG_DMA_API_DEBUG)		+= debug.o
 obj-$(CONFIG_SWIOTLB)			+= swiotlb.o
diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
new file mode 100644
index 000000000000..2e93a0b673c1
--- /dev/null
+++ b/kernel/dma/lendable.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Lendable DMA Contiguous Memory Pool
+ *
+ * Reserved-memory CMA pool compatible with "lendable-dma-pool" backed by
+ * MEMBLOCK_PTEMAP so its pages can be unmapped from the kernel direct map.
+ *
+ * Copyright (C) 2026 Google LLC
+ * Author: Vincent Donnefort <vdonnefort@google.com>
+ */
+
+#include <linux/cma.h>
+#include <linux/init.h>
+#include <linux/memblock.h>
+#include <linux/mm.h>
+#include <linux/of_reserved_mem.h>
+
+#include "contiguous.h"
+
+/*
+ * rmem_cma_ops returns -ENODEV on invalid DT properties so "shared-dma-pool"
+ * can fall back to rmem_dma_ops. "lendable-dma-pool" has no fallback, and
+ * of_reserved_mem treats -ENODEV as non-fatal (leaving the region reserved),
+ * so translate it to -EINVAL.
+ */
+static int __init rmem_lendable_err(int ret)
+{
+	return ret == -ENODEV ? -EINVAL : ret;
+}
+
+static int __init rmem_lendable_validate(unsigned long node, phys_addr_t *align)
+{
+	return rmem_lendable_err(rmem_cma_ops.node_validate(node, align));
+}
+
+static int __init rmem_lendable_fixup(unsigned long node, phys_addr_t base, phys_addr_t size)
+{
+	int ret;
+
+	if (!IS_ALIGNED(base | size, CMA_MIN_ALIGNMENT_BYTES))
+		return -EINVAL;
+
+	ret = rmem_lendable_err(rmem_cma_ops.node_fixup(node, base, size));
+	if (ret)
+		return ret;
+
+	return memblock_mark_ptemap(base, size);
+}
+
+static int __init rmem_lendable_setup(unsigned long node, struct reserved_mem *rmem)
+{
+	int ret = rmem_lendable_err(rmem_cma_ops.node_init(node, rmem));
+
+	if (ret)
+		memblock_clear_ptemap(rmem->base, rmem->size);
+
+	return ret;
+}
+
+static int rmem_lendable_device_init(struct reserved_mem *rmem, struct device *dev)
+{
+	return rmem_cma_ops.device_init(rmem, dev);
+}
+
+static void rmem_lendable_device_release(struct reserved_mem *rmem, struct device *dev)
+{
+	rmem_cma_ops.device_release(rmem, dev);
+}
+
+static const struct reserved_mem_ops rmem_lendable_ops = {
+	.node_validate	= rmem_lendable_validate,
+	.node_fixup	= rmem_lendable_fixup,
+	.node_init	= rmem_lendable_setup,
+	.device_init	= rmem_lendable_device_init,
+	.device_release	= rmem_lendable_device_release,
+};
+
+RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable_ops);
-- 
2.56.1.987.g2ec0ab4260-goog


