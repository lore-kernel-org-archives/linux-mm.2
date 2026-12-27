Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F33F2606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 14:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUEhg5fS
Received: by kanga.kvack.org (Postfix)
	id 7CE856B05B0; Sun, 27 Dec 2026 09:56:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77E2C6B05B2; Sun, 27 Dec 2026 09:56:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 646B36B05B3; Sun, 27 Dec 2026 09:56:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F16286B05B0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 09:56:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 89D2D120456
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:56:39 +0000 (UTC)
X-FDA: 85590064518.19.E9FFE40
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5E2141C0003
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:56:37 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kUEhg5fS;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+linux.how.dk@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+linux.how.dk@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798383397;
	b=T947gbVOzYf+wMQzdmsySq6Isq4xSjuHj3t3OQh4osI3D+7eauHR/8oTd3sRVvCTqCitSv
	ZdrEq9U0dt5dVmn6QH7nCORCSSif7Dn4IRpcytqsgNlivZTLB3NOrhOqYMM0lCx+MzqZxj
	97RPD7wLUIQLUD7xhwMnNcXNb2s6ko4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798383397;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=I++U3sxX+YkfNcNKJZLOirlEYQQEumlSDzufYbb8bjA=;
	b=UVC3lYhFVPeTghPlwNwFWSj1k/sBod4U6H73aZ37Ga0kGy66MxOeZQBJNLFCaYhE2UnSUW
	dnIVYKlIL95toFt+KtOh1sNw+GNEP4DWgsU2DeqreNNMQLzFBH/cIUoNhKozB2dHY5TCwe
	+TZgFOtVAMHDjuGSRSVRJhirNm6oqLA=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kUEhg5fS;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+linux.how.dk@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+linux.how.dk@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E8B743BCA;
	Sun, 27 Dec 2026 14:56:36 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383396;
	b=ZrgqN7i11pm37+oBG6eTSAOgiyiy8jjC6uZNs6cSXyDTZV6aPyyfVQySdSgdTtdM3O0G
	 E2v5bAEdTuPiSsUq32ZjRHX2D8Q+D99pQBtCgTbfKyMlPzoOKY2R9x+iJI+zx/sBgj94N
	 zduuNmmlhE/bOAYNQ6PL344IalusesrXB1w8kN7jo+znovwFYwJfHtYVav3JdycYr90Jt
	 nJzdoB2fL8O0HfgwADv31Obbv7ijv9y156x+x/GzAYuFHG3liq6YxDUWX2de5E9Vbkt9W
	 Z2l4NvLpjL45UuruEzw31KYSXYbqfNtknzKCQv4094hCcnTJ8QG36x+1emcLaR4vc8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I++U3sxX+YkfNcNKJZLOirlEYQQEumlSDzufYbb8bjA=;
	b=SC1X2YM4xOvtgJodGsYB/hE/Ux8rRM3e2LdI+gLRF2mnsPPqVzO4BD4wyNqY4feK7OF5
	 QcC+gJ1UqwRj/nvHmWK4XI6ktnPxhr6dbXOjdgOB6y4+G5+Uzi8GuT/xQ+Ch2q0OArOZw
	 Dgr8g1YBChoptKCYe4aQYZWmEJk5SA6w1Reaxw+ATvbN6Ob2KcIrr3gjHrjOhfhpkHamr
	 7COJ+t0H0vE3wvIGg7SEKffWR3bN15tKI99GZ9QI9kfbFW7akQDnomnhuUTTaaZbFJiCX
	 LtMMgDM5l2Ai5o93R+RzX4tdJGe1pCxdhq4aLm+IS7qinMtksLIQF8uELUJgGReFycQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CB821F000DA;
	Sun, 27 Dec 2026 14:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383396;
	bh=I++U3sxX+YkfNcNKJZLOirlEYQQEumlSDzufYbb8bjA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kUEhg5fSwgvVG4sUTenGF4iMh/p0DyWmwr//di8TNHlX1Pl9EV2+Fx9HifCPc4DFZ
	 5tfSyG/JM0tHc7+3e65nJaVII4+GEqO28WtMSHSPvJxeutVb25cgZyVPlATpNWBYYb
	 IoUKcwZzcM5MhhLaRMcHvpNLS2w4l/eDKj8rJT9gWhNuIdcfhBIOg57cxEddsh97M0
	 uRFccIRk9adWUQ72TgbuQEayzkF6mwvItbMEUI+MgyyXCmW73s5rzKaod95IhD5Mzo
	 2LJBa7LzUNmdtZp92NflXtGLo5gR+Qay6v2LHcenJW/6yxXHNX0NlNqCiBXYflZP/q
	 1M3ulA4arcMcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07AD1580ED;
	Sun, 27 Dec 2026 14:56:35 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 15:56:35 +0100
Subject: [PATCH] arm64: hibernate: clean and invalidate pages to PoC across
 snapshot and restore
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-arm64-hibernate-poc-v1-1-244055d0b6b0@how.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgJm2kvUpxkaSjjmCUiS2Ce
 HfTdvkW/++QWYUzPKodlD+SZU4F5lJBHHzqGeVVDFSTM0QNep3cFQcJrMmvjMscsaE6OOusvd0
 NlHJR7mT7XZ/t3/kdRo7rdwXHcQIpJ5JAdwAAAA==
X-Change-ID: 20261227-arm64-hibernate-poc-720b63633591
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Len Brown <lenb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 linux-pm@vger.kernel.org, James Morse <james.morse@arm.com>, 
 Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383394; l=4981;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=xqfWxk5mndqKYhNlQL8yQFkgRtFENJ7nzL5CE6DcdQ4=;
 b=gp9HHrucZhyOJp1yJhKsqa7xPgJJz66xahdUEDs5PEBEAyDpCxUXz6igDZb61hA70AMuOpwP0
 m+OzDkq7Cb3DFKt3hco3QVLEffjubE1TdrhgVWYoqzes/XM20dLZV/h
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bg4jzjcmunhtoi8ztpin989r6nadqxxx
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5E2141C0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1798383397-665836
X-HE-Meta: U2FsdGVkX19wogQRL+BJKL1/1h8DBzaqBdckrz+LyWaX5rHYqzM2PDzv9hZHG83sMObCTaur6uxoJwdG4dOHMDIHFBakFY9cTR9MfV6UEQ+oE8vW2p+J+7PP0sRp5MXJ5HgGTkN/x1rmzZLYZXACqApp8OJ/DvrrIonJeHSCVj8aHKskoBY7FbU5hxm4VBT/4Xo8DU1/y/ARWi9zn+oe5dEZxHkji5UAdhZ/KZufNcm/fnQNu25sUqFSaUcdA5mjIwWAXErwDI9wVIR29pS5HsP/pFMZgW9YbBmlVP3z3xSxMusBLS2HZRA6qgfnH9J4k1R0F8yGUYs4XM/Maj3G88+fuJ56SZRW+Xlb+0SfpMb0KqIcd1it2h9GvrX0agYd3V8Sb6TXy1qVLTmY4pZCC3BpnoTjWw7wIRNbvSZ4in9zT+qmgHodU0iyZBiKh0lcT7Vi7xsS/nV8Ctij9Hy2vE64GTrPFMx4LtYfg+0zvLddQqz15OZrS6bxh41raIxNVO2i4pHFZLMfvDgYXhULMsZi7zou4MtsnKh+wlz+Tz8/jEqrsbbn3lVErjXtLqntKQkQcNtIV+LVFvf9zP0UinH95Jb/N3ZKCTczbcXZ6mbOPeoQ6kf2L241GPjYE3IYl+Ws//s0gNMA14okgBPKPNwovx0/Rrj042//bxOkHSNIoWs0j9nYadXOWt7y3cklYwNCsitTKlTWDQBKFrbsVJPxz3+BqBa7dJYw0LI8fTnZkBTALwqikmK12fecTlhVoGGKzTZkd0fPx4MNKmIDzqiVojXwn2qULg3Cj266BRniOH5BHn4u5It3IXP8sNOIIZlaKh3y0zPJjE3KjD2pvts8lz7YNYiikMy8aP78QPiwyniIq/Y3azJ4EeCDFRGC7AvVRfq5P+p65HkXOtvOBJhWrDL9+48PVBZvr7IyvuZ8Tp1UQHIeFWQLhKnDajGl2l4c4ycpTw5T3aqd311
 kfN40k6w
 CynXzX53fOQy9phGDFAj6Ec3VNVICqLWkvzCnvZWK5RZJMnLJYfJfK5x35lAwQAqXRyn25ybfgDGJZh7vLV6IQxFqcKF1rM2PFUb4Iko1aqYL2YyLaenhdmi84hbaZggl5KMfKGgvXIhk0aYeooptBGLi/t4GASBaJrYTBYbcpPwfua4GqIXsSHxUf1QGn0JvzoEfbXWeBOLSgdND56uAYsVBAo0APqFgiC6xlalLbIOc94OcNUYqvzbQ44G4eQFcz+Sv9QolXRNpv0la6sBQpDzk8r57r2ORhrTZeXE+PDUMfC2uiz3D+fu3RvnjB50b1Oxqi59mVYaiLOOY5Oq6NIJA0DJdOQ/+iCnTnSN+nt0IdItL7ZQotTEEglIEPVwAgrwZcBtdTuSyhS76vcFM+u+PgJZ0UPkYOe1SrCWIRbSGAgbk5NPQXFMKA9RKCQ7rTenpsEoh/fshfJC6ZR6GdsEJ4141X00563ymObkEO3q/2i3RyH7o/XOzZrp446QJGY3bHZzyS5AuZnQUDa8emYDG9WWv7899XceKoJfy7JcznSJx204A488203wbCfNp2JyxIrjE/DTzpkGL3Q1vDyCRkz2YmYAXHE57RFhLOsKClC27K1/Ybdr4iN/RYoES4gX4ovdVjYm65wslowsHgsFIEkUBk7XOjbPTR5v13PHLf07NIPn4xOlQwA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Favrholdt <linux@how.dk>

On arm64, pages allocated by drivers and mapped as Normal Non-Cacheable
(MT_NORMAL_NC / pgprot_writecombine) or accessed by non-coherent DMA
remain mapped as Normal Cacheable (MT_NORMAL) in the kernel linear map.

This causes two cache-aliasing hazards across hibernation:

1. During snapshot creation, safe_copy_page() reads pages through the
   MT_NORMAL linear map, which can hit stale speculative cache lines
   instead of recent non-cacheable or device writes in DRAM.
2. During image restore, swsusp_arch_suspend_exit() copies pages through
   the linear map and only cleans them to the Point of Unification (dc
   cvau), leaving restored data above the Point of Coherence (PoC) and
   leaving valid cacheable lines allocated in D-cache over MT_NORMAL_NC
   buffers.

Add a flush_dcache_hibernate_page() hook implemented on arm64 via
dcache_clean_inval_poc() before safe_copy_page() reads each page, and
use dc civac + dsb sy in swsusp_arch_suspend_exit() so every restored
page is cleaned and invalidated to PoC.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 arch/arm64/include/asm/cacheflush.h |  8 ++++++++
 arch/arm64/kernel/hibernate-asm.S   | 17 +++++++++++------
 include/linux/cacheflush.h          |  6 ++++++
 kernel/power/snapshot.c             |  1 +
 4 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/cacheflush.h b/arch/arm64/include/asm/cacheflush.h
index 382b4ac373..6132309a3a 100644
--- a/arch/arm64/include/asm/cacheflush.h
+++ b/arch/arm64/include/asm/cacheflush.h
@@ -141,6 +141,14 @@ static __always_inline void icache_inval_all_pou(void)
 	dsb(ish);
 }
 
+static inline void flush_dcache_hibernate_page(void *addr)
+{
+	dcache_clean_inval_poc((unsigned long)addr,
+			       (unsigned long)addr + PAGE_SIZE);
+}
+
+#define flush_dcache_hibernate_page flush_dcache_hibernate_page
+
 #include <asm-generic/cacheflush.h>
 
 #endif /* __ASM_CACHEFLUSH_H */
diff --git a/arch/arm64/kernel/hibernate-asm.S b/arch/arm64/kernel/hibernate-asm.S
index ef8c0b926d..00e13bf18e 100644
--- a/arch/arm64/kernel/hibernate-asm.S
+++ b/arch/arm64/kernel/hibernate-asm.S
@@ -37,8 +37,9 @@
  * All of memory gets written to, including code. We need to clean the kernel
  * text to the Point of Coherence (PoC) before secondary cores can be booted.
  * Because the kernel modules and executable pages mapped to user space are
- * also written as data, we clean all pages we touch to the Point of
- * Unification (PoU).
+ * also written as data, and non-cacheable DMA/driver allocations remain mapped
+ * as Normal Cacheable in the linear map, we clean and invalidate all pages we
+ * touch to the Point of Coherence (PoC).
  *
  * x0: physical address of temporary page tables
  * x1: physical address of swapper page tables
@@ -70,19 +71,23 @@ SYM_TYPED_FUNC_START(swsusp_arch_suspend_exit)
 	copy_page	x0, x1, x2, x3, x4, x5, x6, x7, x8, x9
 
 	add	x1, x10, #PAGE_SIZE
-	/* Clean the copied page to PoU - based on caches_clean_inval_pou() */
+	/*
+	 * Clean and invalidate the copied page to PoC so non-cacheable DMA and
+	 * driver mappings (MT_NORMAL_NC) see restored data in DRAM without
+	 * stale or dirty linear-map cache aliases.
+	 */
 	raw_dcache_line_size x2, x3
 	sub	x3, x2, #1
 	bic	x4, x10, x3
-2:	/* clean D line / unified line */
-alternative_insn "dc cvau, x4",  "dc civac, x4",  ARM64_WORKAROUND_CLEAN_CACHE
+2:	/* clean & invalidate D line / unified line to PoC */
+	dc	civac, x4
 	add	x4, x4, x2
 	cmp	x4, x1
 	b.lo	2b
 
 	ldr	x19, [x19, #HIBERN_PBE_NEXT]
 	cbnz	x19, 1b
-	dsb	ish		/* wait for PoU cleaning to finish */
+	dsb	sy		/* wait for PoC cleaning to finish */
 
 	/* switch to the restored kernels page tables */
 	break_before_make_ttbr_switch	x25, x21, x6, x8
diff --git a/include/linux/cacheflush.h b/include/linux/cacheflush.h
index 55f297b2c2..2c5c511631 100644
--- a/include/linux/cacheflush.h
+++ b/include/linux/cacheflush.h
@@ -26,4 +26,10 @@ static inline void flush_icache_pages(struct vm_area_struct *vma,
 
 #define flush_icache_page(vma, page)	flush_icache_pages(vma, page, 1)
 
+#ifndef flush_dcache_hibernate_page
+static inline void flush_dcache_hibernate_page(void *addr)
+{
+}
+#endif
+
 #endif /* _LINUX_CACHEFLUSH_H */
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 69e526319f..66bd534e6d 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1445,6 +1445,7 @@ static int safe_copy_page(void *dst, struct page *s_page, bool *zeros_only)
 	err = hibernate_map_page(s_page);
 	if (err)
 		return err;
+	flush_dcache_hibernate_page(page_address(s_page));
 	*zeros_only = do_copy_page(dst, page_address(s_page));
 	return hibernate_unmap_page(s_page);
 }

---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-arm64-hibernate-poc-720b63633591

Best regards,
--  
Peter Favrholdt <linux@how.dk>



