Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8A66606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OyZsqCL5
Received: by kanga.kvack.org (Postfix)
	id 26F166B0908; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21F966B090B; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E7886B090C; Thu, 10 Dec 2026 12:52:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D306E6B0908
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:34 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1F2F71C41B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:34 +0000 (UTC)
X-FDA: 85528818228.22.B9D35E0
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	by imf19.hostedemail.com (Postfix) with ESMTP id 54F491A0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:32 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OyZsqCL5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 33uYaawoKCHcqYjiiZajmobjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--vdonnefort.bounces.google.com designates 209.85.221.72 as permitted sender) smtp.mailfrom=33uYaawoKCHcqYjiiZajmobjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--vdonnefort.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925152;
	b=I7CWlYfx1cgpV5dZgZ1NdEsxL9dB0qjQf/+97/q4o2acZINuRfMT7RGwe4emIS5em6B7KD
	1pe1lEFIH1SN60D+MksP46nJ+8er8YSaTt2SQlZKkGr8JuJRX8qdXDWx0oG2LWtd+G7ZeH
	9DLoSNNURp69SIgit5J1/5zRk+HGbMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
	b=1YowDqpZFkmv4i+FfFpWsFfnGXz8LRyU+kNwjFPRoHOkrOYlbhcIuU3nD9nEmwzIgLBJBR
	eHgto7bUQRIcBIZ1zefGNMDFpWdmvWip3Vu69haxnFiz+zazMb5yxaAitRiZaccXz75/Qo
	I1j9Ph2lqF6RO57jAkF6nhhYqJPkEGs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OyZsqCL5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 33uYaawoKCHcqYjiiZajmobjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--vdonnefort.bounces.google.com designates 209.85.221.72 as permitted sender) smtp.mailfrom=33uYaawoKCHcqYjiiZajmobjjbgZ.Xjhgdips-hhfqVXf.jmb@flex--vdonnefort.bounces.google.com
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4d16be33341so11689f8f.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925151; x=1797529951; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=OyZsqCL5+3VDPHfwg1ufR6nQTTdRocKHWAbSiq7jniQr2U+QNapRRf2WFfnGsYA2TH
         6btlM13/RlW8Vexxfy0mbRQAU4gpM03RilV+it1WzjpTJQN/FZBm7ZkQ9JdO14Jkqvs/
         UEFYl4RQVPMRl2YMZZ5pctHuOk6OJR4eE14r4qbud8YYtj2q1JJap2a5czg5/sumdSO4
         9WloBWkyp9el6PXppfZISHhvJq6rjkI3NXLsOTWKbt0TO87StVtC25ZyT5gGge6eTvZz
         hBMgbj5Q4KzbuqSdzIHie0BzUvdSaIyBkS9xdnMb7fuIwKD1pegP6cd3RcdWYZG5d51W
         8n+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925151; x=1797529951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=BK1HW2NOarSwG2RLIWQ6qot0Z7nMhLq5RPpSXkTqBucE7iBBGyuCGVe7mqI2JnWUks
         YlD2ujUqKU2Z2TMVf3VJ9JCMeugDjoJAdiOqyhfhJwuEqkZ7PK2ZNGjkPXatSQjt/D2r
         9x5ROmwl1ki/p2013gsKW8JXgC8wMM/ZrmfH5BGzf3zC5TLUhl35XF1TAceCLmbN58mv
         ofVgkR0/2u06aYEoKWPcvA+05saaCki/emmh22xqMX+FZeWFdlQNzRc9YrAnnoQ+QSPU
         nwodjI5hcL7Fj+pLWLvIgYq5BtomhkQEfxLR2LSU2ZBK98MFQVI1yMuNYByqjQkgP4C4
         XASg==
X-Forwarded-Encrypted: i=1; AL+hErHcx782xLktm+YcDDGbrySZPFDbYBtOEIKV1zyT28dD0CaFoqFPhtUHUDF9E8l0HwQH5RZgm2chAg==@kvack.org
X-Gm-Message-State: APuU4Z9E4cRLPeb1ijyUiDr/bnv0kYIPBNTzgiTsADxmuVOWAs+0oEdd
	7KXKU7BG9EQenreaWLWtlp06MX4ulQpBZjWNVVU1wht8sFLN06QLlOe0Rzy6DiCAoIKZnYBtztQ
	/N4mSrnV9ZPG2S2wH9ySjtQ==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr1514815e9.31.1796925150787;
 Thu, 10 Dec 2026 09:52:30 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:08 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-9-vdonnefort@google.com>
Subject: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and restore_direct_map()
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 54F491A0012
X-Stat-Signature: 9midnsk9qucb7qo1px3tpf5t6ehn5dec
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925152-157120
X-HE-Meta: U2FsdGVkX1+KIbvfRUkyBcVMJPSUXGyJRN0/TmJN3+PGN3ALduHGACjBTQd4HH7ddSAERUqOvKeQfG998wc7oNvrOcFzBn5sL4fCxu49VSsSfp5TsCMkg1OJCbFe4ZKsf9LEcXMbYT9Hmv4Lf+SQKh6/X0pShhZpyA9EECG4jWn6CmzNOagWtpdSVo+Gd7QE/bRhdQF9KBDJ1DgfwzElrJBC4UKuGGr2AkEyTN0VjjO8Xh1O8/mn0/naoZ/hKgBgPi0OWqqyPFOZ3s549jEg4owitDJcHfyY/6yY+vVrMHH+SnSHoSc7VUZT5rLVAT7zA6pi7YxW8WUOtXnEcEnAOPf2ufBOaAwNvRkuGXD7EQO23GCzLERCgNMm+pYjxAsc7Rrr6XmEp16rNMkT7RZerahhiI8PJ5Z76KRiveiPRuAr9a4U4Ey4gNJpJVOZrYbcJcAqKTDRmdDdwc5jMIqok2OqQ+T8k3iWL0BSVYeWwmSFQ7ul7FZ//CR3nfxvRv+Wneh9mKmbHSV1zupXcw/MluE9OYqCZnMvHtJeTFwrpz09+Pyhk8y0gm8OMOgr4dzOOcQn6Fhx0UrwIoiksd1pfrrmf5/5bNZIhxRPRB5WhA89xYCMKsD0XhjeEWODAy/8nGcj+PjzntO67tq/0THBNYU5BB32Be0Fdv2F8euzNAwzjvfsGhxybSWvwq4tLfKJOclf5+LiMSUxBflLbmGX7GHIffprjpoyX7tmiza4y69iiWoQlACJGdJHSnG8S1oKbLKM/gdXL6qAtpmJSYtZgwEdbfGwo3cjndi++YCryMxlf4niJ+8mYBihI5LBEwMpfQgdv49Umb41NFRLL6rSshp9wmQM7t79SD/lDyw/4wl9jGsOu4wCYcq9r5mF/Gb/lP7a6z3NLw8ibov9dBb2vtkecjc0bCxyFNsuysqbZwPLmgf8sJuzV0b/MIvFDaV8daVzLX1pqsI9W/UuO6S
 3Toi2m/Q
 IqvFFx2XwhqAoV+fkHGntDJU9hwtSq08JMZ/W0fcyWKyn3xF0he90NyISE3b+IbrJ3jSQSymUfR0WkbbMvJwmMbcb3SpOpVpnPNrV+7rYuGTRBAA3qMnQkpjODT0KNsUj0TXlec39C6wLOFoA27lg1o15YZ4mFt5YSQ2Ym9fZyuwD3ho5TpV5aQH0ezkDOZbE8nTFtpnCWpQSWPEicq8GxumUrpKw5N9Iph+wb2DROWe5cDYCtpZU35yf1COhf+iB7JgEiszzXXwQe9YUg0m2F+3pLYydF26R84ItZaw15f4c6XEa8Egi781pTmTp77TYPIxwUHr+4IGeTRPUxetVANFGXSDI5evYMTZ7/uu7vilUt4LMi9GxjPtcwpYd0ZqjCVTgP+Xx45a4cNsK75nQ/m6UkH1DdgLFed1DnD21BmCz2AYnGwXZeUg/lFEHvuBBWOeG8vcfszG5EeYfOyMxBIre+3U0phiIN/CcsS8bfnhdHBaIXF/cMpB/Uu3Ubjs0HvUQwbO6WGoFB5NbC/gHapZzFOeoUVp3ZtPWN7iqcrM7XNI7dLbZcy18fmw7xAYFI9uu4QS5WV50yjssHxx5imyyRto77GBolhfc6cRJuouWUSC3p5pBefgthXp5VMGsr3GHajEZ4ecPt17w2ggB9QP5B+cv04tuqyoVmgdh2rb7b6rW5hDAIkRt0reCOVrWZJRdfMZO7mcF3JWhtyfA25nfweCrinNGSyzZOH1lxsEmgWAqziPyYD3LOyl4FTgXbWafRi1adhxvczPw8I42SAowqKS9lvHWc2K755sM5k8o+HxPAEqAedflGvA8QFcYXs2/8gfRNl9X1U17L6XsETQ9b6sCZQwmTiurLgWclKXCYb0CJrUakqeOiQ5zJEbE9Hd1+XBVqJZv/wNka0f3cKVwk0hijjxALdVKp9uqH2htTlY6t0rcFxZ8l/JaaBQhqONdWIU9ca1aK6QlHQyYMLTFNcal
 VBjECGwr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When memory is lent to secure world (e.g. via Arm FF-A), fatal CPU
speculative reads can still occur while it retains a cacheable direct
mapping. Add zap_direct_map() and restore_direct_map() to allow modules
to unmap and remap lent memory. To zap the direct map, either the entire
direct map is at PTE-level (e.g. rodata=on) or the range lies in a
MEMBLOCK_PTEMAP region (e.g. "lendable-dma-pool").

zap_direct_map() guarantees no CPU access from non-secure is possible by
invalidating the lent memory and the TLB. It also protects against
hibernation until all pages are accessible again.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/Kconfig               |   5 +
 arch/arm64/Kconfig         |   1 +
 arch/arm64/mm/pageattr.c   | 232 +++++++++++++++++++++++++++++++++++++
 include/linux/set_memory.h |  18 +++
 4 files changed, 256 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..b466ae33e569 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -359,6 +359,11 @@ config ARCH_HAS_SET_MEMORY
 config ARCH_HAS_SET_DIRECT_MAP
 	bool
 
+# Select if arch provides zap_direct_map() and restore_direct_map()
+config ARCH_HAS_ZAP_DIRECT_MAP
+	bool
+	depends on ARCH_HAS_SET_DIRECT_MAP
+
 #
 # Select if the architecture provides the arch_dma_set_uncached symbol to
 # either provide an uncached segment alias for a DMA allocation, or
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..b551c8d5effa 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -47,6 +47,7 @@ config ARM64
 	select ARCH_HAS_HW_PTE_YOUNG
 	select ARCH_HAS_SETUP_DMA_OPS
 	select ARCH_HAS_SET_DIRECT_MAP
+	select ARCH_HAS_ZAP_DIRECT_MAP
 	select ARCH_HAS_SET_MEMORY
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_STACKWALK
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 07d3dd932459..697e77cbb2bf 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -2,11 +2,17 @@
 /*
  * Copyright (c) 2014, The Linux Foundation. All rights reserved.
  */
+#include <linux/atomic.h>
+#include <linux/bsearch.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/mem_encrypt.h>
 #include <linux/sched.h>
+#include <linux/set_memory.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/vmalloc.h>
 #include <linux/pagewalk.h>
 
@@ -374,6 +380,232 @@ int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
 	return __set_direct_map_default_noflush(page, numpages);
 }
 
+#define DIRECT_MAP_ZAP_DISABLED	-1
+
+struct ptemap_range {
+	phys_addr_t start;
+	phys_addr_t end;
+};
+
+static struct ptemap_range *ptemap_ranges __ro_after_init;
+static unsigned int nr_ptemap_ranges __ro_after_init;
+static atomic_t direct_map_zapped;
+
+static int ptemap_range_cmp(const void *key, const void *elem)
+{
+	const struct ptemap_range *req = key;
+	const struct ptemap_range *r = elem;
+
+	if (req->start < r->start)
+		return -1;
+	if (req->start >= r->end)
+		return 1;
+	return 0;
+}
+
+static bool is_ptemap_range(struct page *page, unsigned int nr)
+{
+	phys_addr_t start = page_to_phys(page);
+	phys_addr_t end = start + ((phys_addr_t)nr << PAGE_SHIFT);
+	struct ptemap_range key = { .start = start, .end = end };
+	const struct ptemap_range *r;
+
+	r = bsearch(&key, ptemap_ranges, nr_ptemap_ranges,
+		    sizeof(*ptemap_ranges), ptemap_range_cmp);
+	return r && end <= r->end;
+}
+
+/**
+ * zap_direct_map() - Remove a page range from the kernel direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Cleans and invalidates caches and removes the memory range from the kernel
+ * direct map to prevent speculative CPU accesses. Must be paired with
+ * restore_direct_map().
+ *
+ * Context: Process context. May sleep.
+ * Return:
+ * * 0		- Success.
+ * * -EINVAL	- Invalid @page or @nr is 0.
+ * * -ENODEV	- Direct map cannot be modified and no MEMBLOCK_PTEMAP regions.
+ * * -EFAULT	- MEMBLOCK_PTEMAP regions exist, but [@page, @page + @nr) is
+ *		  outside them.
+ * * -EBUSY	- Direct map zapping is temporarily disabled (hibernation).
+ */
+int zap_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+	bool in_ptemap;
+	int ret;
+
+	might_sleep();
+
+	if (!page || !nr)
+		return -EINVAL;
+
+	in_ptemap = is_ptemap_range(page, nr);
+	if (!in_ptemap && !can_set_direct_map())
+		return nr_ptemap_ranges ? -EFAULT : -ENODEV;
+
+	/* Provides full ordering */
+	if (!atomic_add_unless(&direct_map_zapped, 1, DIRECT_MAP_ZAP_DISABLED))
+		return -EBUSY;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/* Flush any lazy vmap TLB aliases left from a previous use */
+	vm_unmap_aliases();
+
+	dcache_clean_inval_poc(start, end);
+
+	if (in_ptemap)
+		ret = __set_direct_map_invalid_noflush(page, nr);
+	else
+		ret = set_direct_map_invalid_noflush(page, nr);
+
+	if (ret) {
+		atomic_dec(&direct_map_zapped);
+		return ret;
+	}
+
+	flush_tlb_kernel_range(start, end);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zap_direct_map);
+
+/**
+ * restore_direct_map() - Restore a zapped page range in the direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Restores the default kernel direct mapping and invalidates caches for a range
+ * previously zapped with zap_direct_map().
+ *
+ * Context: Any context.
+ */
+void restore_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+
+	if (WARN_ON_ONCE(!page || !nr))
+		return;
+
+	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
+		return;
+
+	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
+		return;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/*
+	 * In zap_direct_map(), between dcache_clean_inval_poc() and the TLBI,
+	 * CPUs still have valid cacheable mappings and can speculatively
+	 * allocate clean cache lines. Invalidate them before the memory is
+	 * reused.
+	 */
+	dcache_inval_poc(start, end);
+
+	WARN_ON_ONCE(atomic_dec_return_release(&direct_map_zapped) < 0);
+}
+EXPORT_SYMBOL_GPL(restore_direct_map);
+
+static int direct_map_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *data)
+{
+	/* Prevent hibernation while unmapped pages may be inaccessible */
+	switch (mode) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		if (atomic_cmpxchg_acquire(&direct_map_zapped, 0,
+					   DIRECT_MAP_ZAP_DISABLED))
+			return notifier_from_errno(-EBUSY);
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		atomic_cmpxchg(&direct_map_zapped, DIRECT_MAP_ZAP_DISABLED, 0);
+		break;
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block direct_map_pm_nb = {
+	.notifier_call	= direct_map_pm_notify,
+};
+
+static int __init zap_direct_map_init_ranges(void)
+{
+	struct memblock_region *r;
+	unsigned int nr = 0;
+
+	for_each_mem_region(r) {
+		if (memblock_is_ptemap(r))
+			nr++;
+	}
+
+	if (!nr)
+		return 0;
+
+	ptemap_ranges = kzalloc_objs(*ptemap_ranges, nr);
+	if (!ptemap_ranges)
+		return -ENOMEM;
+
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+
+		if (!memblock_is_ptemap(r))
+			continue;
+
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
+		if (start >= end)
+			continue;
+
+		if (!direct_map_is_ptemap(phys_to_page(start),
+					  (end - start) >> PAGE_SHIFT)) {
+			pr_warn("direct_map: ignoring %pa..%pa: not PTE-mapped\n",
+				&start, &end);
+			continue;
+		}
+
+		if (nr_ptemap_ranges &&
+		    ptemap_ranges[nr_ptemap_ranges - 1].end == start) {
+			ptemap_ranges[nr_ptemap_ranges - 1].end = end;
+		} else {
+			ptemap_ranges[nr_ptemap_ranges].start = start;
+			ptemap_ranges[nr_ptemap_ranges].end = end;
+			nr_ptemap_ranges++;
+		}
+	}
+
+	if (!nr_ptemap_ranges) {
+		kfree(ptemap_ranges);
+		ptemap_ranges = NULL;
+	}
+
+	return 0;
+}
+
+static int __init zap_direct_map_init(void)
+{
+	int ret;
+
+	ret = zap_direct_map_init_ranges();
+	if (ret)
+		pr_warn("direct_map: failed to initialize PTEMAP ranges: %d\n",
+			ret);
+
+	register_pm_notifier(&direct_map_pm_nb);
+
+	return 0;
+}
+early_initcall(zap_direct_map_init);
+
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 {
 	unsigned long set_prot = 0, clear_prot = 0;
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..202d90115864 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/errno.h>
+
+struct page;
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -164,6 +168,20 @@ static inline bool can_set_direct_map(void)
 #endif
 #endif /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 
+#ifdef CONFIG_ARCH_HAS_ZAP_DIRECT_MAP
+int zap_direct_map(struct page *page, unsigned int nr);
+void restore_direct_map(struct page *page, unsigned int nr);
+#else
+static inline int zap_direct_map(struct page *page, unsigned int nr)
+{
+	return -ENODEV;
+}
+
+static inline void restore_direct_map(struct page *page, unsigned int nr)
+{
+}
+#endif /* CONFIG_ARCH_HAS_ZAP_DIRECT_MAP */
+
 #ifdef CONFIG_X86_64
 int set_mce_nospec(unsigned long pfn);
 int clear_mce_nospec(unsigned long pfn);
-- 
2.56.1.987.g2ec0ab4260-goog


