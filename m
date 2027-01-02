Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F927606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4QFybeH
Received: by kanga.kvack.org (Postfix)
	id 89F266B00EF; Sat,  2 Jan 2027 09:54:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 850336B05B1; Sat,  2 Jan 2027 09:54:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73E2B6B05B2; Sat,  2 Jan 2027 09:54:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4BD116B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 09:54:24 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 376FC1A0612
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 14:54:23 +0000 (UTC)
X-FDA: 85611831606.25.8EED54F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 164C710000F
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 14:54:20 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k4QFybeH;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+ftruncev.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ftruncev.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798901661;
	b=NmIgIWbOCE/sF4kUBRYDOTm/KxZwp6n2wWjF1EJBuPcFXhCZjaajhIBt619nnW6Bpm9mdV
	cs8EVlUtX1+exLSZB7cMQeY93JQys4l3RjUdcKCM4cnclMK5S5VMcQZVcsFTvmA+QHXvsX
	RitgUoWo7cuudpDoxC5Bz1NIosRrMGY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798901661;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=gul3inQ+1+hR/4aQ3drm4U8ONrPMjeVpjPtjB15gRcQ=;
	b=hntCx2U2QLU6mGj8glKPVNVVPfQkm0Rtj98AGFQWIpkyzjFTzjtg3tLDqoy1dsr7FBa5zQ
	kdwMRzEJVWzAClMUfYw1ZWUmv4cGIWILIu2XS3Fy2s86ohkvWegP3LUIZtrixHR+LqEy2F
	LvtuoHm8BrBbHrb0lqOS8RCehgcb+oI=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k4QFybeH;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+ftruncev.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ftruncev.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68E204012A;
	Sat,  2 Jan 2027 14:54:19 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798901659;
	b=ihpdOFEzb+rx1N8DxCykg/A/xhkmqz/qnS+VDsaQ1Jl5GaUVj1yb8mgb+vTeV5oO9hyJ
	 0cpn7z2YRArpKq9/AwAkubUV8tAaCU0ZVfj/v3T+Q7aYuEpo1DcYnL9OAKxAeA9LRBvN1
	 KryHzQwzqiuBT4bX8OLBued6MxE1Ng1ZAFuxMgTuSnYI1qfXz+2UH8MQyKO4MMTgWEvu9
	 oB3VIz//p3XamxkRWolDh/3PD6COpkrdijZZjdV7KPQBS006hLlVCnJYHtu/ArHCS/kgu
	 eld4nJe6w8K9fkehnl+TVjCQ8ZehhbGTVHB3UYRI7CODMQkpHPwB5XESnL2IWdL5l2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798901659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=gul3inQ+1+hR/4aQ3drm4U8ONrPMjeVpjPtjB15gRcQ=;
	b=QLdMMo6yAUbvN1jFfip1Ob8DOL47NI+MbH75yVkrkYDGSkfXzfBq7/SNyeAFDyZtqh8G
	 FI722roZyd8npnF2sKJapo04kh/B09AxkB4zxEIsnEE0xieP7+FQiB9a/hdBd2bGsDUot
	 EzwEWic0/fyqYiy5cxWi1pSAirVcEK7b9wfG3k+4FBYjcpeVMPlesHlW4cXnplPqOIlJz
	 fGdaOCp8QlDo0aOSonseNPgLbc7aXuyevaOR14o9ebZSd15di9VQuqtfiiEB3c0pq89WI
	 bKTRPBHL0OO04vbns0PvPm5OA8rhm72Ei8q1vJxfg6H6a6HKfKrVmTwnN7Yp0Ft8QVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE1471F000C4;
	Sat,  2 Jan 2027 14:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901659;
	bh=gul3inQ+1+hR/4aQ3drm4U8ONrPMjeVpjPtjB15gRcQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k4QFybeHuKYAeVlpn8flehLJMSS7yEz7Gm8XvfMrrlBvjayzjpIR9C0u6+tww6NT4
	 D7LNjEqv7EjsIWyZtLQPRHLlBIKWq9E6q+RvCr8JZX06gml1DBOiuTcvAM8RcAqsuo
	 e8rlXJF7qqUHadJuLiFDTer0Y2f7adfyhxDogHb1QJ0xPYGO+vIFn61pZ4gUbVIjmq
	 QXXx8yj98JYHYeBDR5Z85e2ZAXl2z0JtSVc/U3s8W1wadp6qeEI8jGwWvUs1hnmwWa
	 VxVQSfFGoX+wYVOaPDpJ8tWINTmT0L2l77qZeGLJ3Yk40oPqRvi62vbf0bsXQjsoZx
	 poLBcNRj/B1MQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BF19595E0;
	Sat,  2 Jan 2027 14:54:18 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 08:54:18 -0600
Subject: [PATCH] mm/rmap: batch TLB flushes in page_vma_mkclean_one()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mm-rmap-mkclean-batch-tlb-v1-1-c41dd0132d1a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJkPOWsC/x3MwQqEIBCA4VeJOTegbmzaq8QezB1rKC00loXw3
 ZOO3+H/L8iUmDIMzQWJfpx5jxWybcAtNs6E/K0GJVQvpFAYAqZgDwyr28hGnOzpFjy3CTsjvXb
 m9TZaQ+2PRJ7/z3v8lHIDixQsPGsAAAA=
To: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org
Cc: lance.yang@linux.dev, linux-mm@kvack.org, riel@surriel.com, 
 vbabka@kernel.org, harry@kernel.org, willy@infradead.org, 
 liam@infradead.org, linux-kernel@vger.kernel.org, 
 Fedor Truntsev <ftruncev@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798901657; l=5642;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=GRts7LAwE1crk2HAJKhMo0Qdy/sNrjfw8/er05kUj1g=;
 b=ndQaC7AUqYE0sgJgyrJa/J2o3BbdYbrmT8U20oJn11jkauxDz6BPZNUr0qpKbkQbvMoI8/n5A
 ya+XHxZUO5MAunepUnw1JBTqvs9Crmm9Ox83EFCBWrgFto/jZ5+3+Dt
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 164C710000F
X-Rspam-User:
X-Stat-Signature: hd9ynw1xzqtqn58gn79mr3cmwx47o3r5
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798901660-336896
X-HE-Meta: U2FsdGVkX1+xVTyFuWirxdb+FhbGE06NUNiQOgtZ/rNGkTD44rxIFvIIaAshx50d1erKNwcSjccSG2RTevzUeonC4H2hCoFA7sQPOOWkN8OPr2lSIhIzQ6G+XJFBFBpDOgXszczsyops5Yg0deVMKDFvrfgsIZt0BaVXptCWNuohMosZBMGO6sjOGdGpXJ2vwyJQ0ieXbz91NOpbHyulYZKgzazY4ZILuPZ0zHC512ppiLxJ/Yysu49rrMDkqzy3fYYPOMAsYZA8CM91bHIaEOWeek3KWM/xuAiy1KwAG7imbYdOEkUr6GlUA2YkzC+oC7nGZtPWhhQG0RxoW4iJccn/hFoTa8cArc+mnhKWL0vN59lNXmpRRPQd8VFz8p/zjP/H0KY0izXEkCD83P7mt6t7/xy9UccNdyMmkZflc60bTeYAt85hMJFvtGO7RgW2flJr9W7HwPZzoPyzz7ccURPAZPGPv1peYRBr7yp7ZPVuqi6qEtu/UmlgHmgZKL/A8jiDtnoZ9OD8aW/eQ4MiLCc7roJEi7lIEyEdL5mGoRhfs/zgIQ0bEZ97qrcQwd63Fz1uVaCNFezSFCASSW9SwNQA7TYLCJH6Js+lr8rV7Y3NhOIb563ySKz6Mf5n0VPzI8LwO5s6Prg8gBQj+crhgHiUAB6E8RfZXRC3WnxtbmlvIO0E2CXLdJCde7VrnkKdTDfqLn5U9Q45qOatpg6NkOMj33nuz3niQ2rev2YOr/j7w5k73K4+E2s8Cj9OEaXP1OrIHe3g9y/933HqnLUuHvkghlXfCE7H+ZNCWA5LUfuI8taSPZNr10lbX551YdsVbQsp5N71Ocs+Dg1QmukhZ67/FRaeejSDIVpIoswEk+oh0eskv+BwlMQUbFR5gG5GGGKnOFiKY39xhy16McIO4DhhpCqAixnvHWReb82UwaL8SjZVFYshnKm5ouic0dIhmQ3evdYqTkA/FERSJaC
 aYdkf9W1
 DyOuFXnYX65C6b13u43+BNBqT3Pq9WE1be+WKdFj+IY7TFXVMn+pi00hxn+uRC98FU2mcce5aOVOYLBKUb0ZakjFSpB6w4F1sPeLOgt55QBcHqnkpjvTerOOacHOSFtJnGKR4jtMPloSRg2zvzZ1BA7vIZZt0IfOWdNqjwQV9hePWP9jyB1JZRiaC+kJGFqnYogqLtgxWxAzxkSuYNWuTDb+250DmyjqUjg8Dyp22Gcln91DVhHd6xCJaj3xh8NxnI0/SXAAbD418UM/Bj9nK/G3oueYZymFeEgA8nCy45t13l6E+mXPaWquQKDIRH3Pey7CdNFxVi7azQRbaSOGQ1mw7iRMPuMcNN74S+CCvXPs2NlEG/GvkfSFVdf9BT91cTEn01QfWOgnLfga8siVhQ0m9i9DSJjE2rPrcGcAhVSqOLYjUWaL6P6U/Mp3osv12SJM+eDGp2UPqkROucC4KfZc70o5BG0I2UtTWWQcPIDtOrEpJucOorSWy2zgBg5V8EFrHHs0NYSqsseT4FvIAgxlLPgGA1gbV9QFggIBgJ5HsX7Z32KPlp1fza30HD//64HmljPBjNJ7Ir/KvvS3NinJAFVuzOi11RqpDe0+f+EjpTiQz9zsiGARMuMfc8gCoSbGeOLBtDTNFf9hRA9TZapVXl4utqc7QbUjy9fxqSl6rCqP0jAtydkyJLQsjBusA252jXueHKpnmr3k/GSpA85drV4sBozb4IEjOQ3sAf83NUzReZpR5FPIAwaJrnl2BXBTGSW7DurucWa1f8aAwIm9NQT/cmkmTMw09ubz87/6SzEbGHkyVYKhPko74/kbfMTvc1d8V1FDJGV80o/fWmdKerLLj2WUFgMxr8xtOxQxz24Yn0EyMzLnssu6ThqqIrXUsjqlYiAl1s0YhKZjKBxuU2RI05vAhc1rMaPCW4V69/2GrDBfmxkOA+fimWvce6U+W/6P2xa/8jzaHalMK8isZknOA
 /66yJx3g
 i4+G6xgwk40w3ri4ghGMP6Z114ouNdtWEr+G7A7OmFgny8k1If5SZVmoe8nqDlng
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fedor Truntsev <ftruncev@gmail.com>

When cleaning a PTE-mapped large folio (via folio_mkclean()) or a
multi-page range (via mapping_wrprotect_range()), page_vma_mkclean_one()
currently calls ptep_clear_flush() on every single PTE inside the
page_vma_mapped_walk() loop while holding the PTE spinlock.

On multi-CPU processes with shared file mappings, writeback / fsync() /
msync() of a single 2 MiB large folio fires up to 512 synchronous
cross-CPU TLB shootdown IPIs under the PTE lock.

On architectures that use the generic ptep_clear_flush()
(!defined(__HAVE_ARCH_PTEP_CLEAR_FLUSH)), batch PTE TLB invalidations
when pvmw->nr_pages > 1 following the same pattern as
mm/mapping_dirty_helpers.c:

- Bracket the walk with inc_tlb_flush_pending(mm) /
  dec_tlb_flush_pending(mm) so concurrent walkers observe the pending
  flush.
- Use ptep_get_and_clear() + set_pte_at() inside the loop and track the
  dirty/writable virtual address span [flush_start, flush_end).
- Perform a single flush_tlb_range() after releasing the PTE lock and
  before mmu_notifier_invalidate_range_end(&range) (flushing the full
  range if mm_tlb_flush_nested(mm) is set; single-page walkers also
  check mm_tlb_flush_pending(mm)).
- Preserve single-page (pvmw->nr_pages == 1) and arch-specific
  ptep_clear_flush() behavior unchanged.

Tested on Linux 7.4.0 x86_64 KVM (AMD Ryzen 9 7950X, 16 vCPU,
CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_LOCKDEP=y, 0 warnings) with 16
threads sharing an mm, dirtying a 32 MiB MAP_SHARED file on Btrfs and
running msync(MS_SYNC) across 5 rounds (2 interleaved pairs):

  Pair 1:
    Before: 21684.56 ms (4336.91 ms/rnd) | TLB IPIs: 289,909 (57,981/rnd)
    After:    441.66 ms (  88.33 ms/rnd) | TLB IPIs:   3,883 (   776/rnd)
            (49.1x faster msync, 74.7x fewer TLB shootdown IPIs)

  Pair 2:
    Before: 15359.04 ms (3071.81 ms/rnd) | TLB IPIs: 310,851 (62,170/rnd)
    After:    524.41 ms ( 104.88 ms/rnd) | TLB IPIs:   4,120 (   824/rnd)
            (29.3x faster msync, 75.4x fewer TLB shootdown IPIs)

Verified data integrity with a 12-thread concurrent dirty-write +
4-thread concurrent msync(MS_SYNC) stress test followed by post-msync
write-protect re-dirtying and drop_caches=3 disk read-back across 5
rounds (20,480/20,480 pages matched, 0 mismatches, 0 lockdep warnings).

Compiled with W=1 (0 warnings) for CONFIG_TRANSPARENT_HUGEPAGE=y/n and
CONFIG_MMU_NOTIFIER=y/n.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
mm/rmap: batch TLB flushes in page_vma_mkclean_one()
---
 mm/rmap.c | 44 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/mm/rmap.c b/mm/rmap.c
index 93355f076..e3fb9125e 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -1123,16 +1123,26 @@ static int page_vma_mkclean_one(struct page_vma_mapped_walk *pvmw)
 {
 	int cleaned = 0;
 	struct vm_area_struct *vma = pvmw->vma;
+	struct mm_struct *mm = vma->vm_mm;
 	struct mmu_notifier_range range;
 	unsigned long address = pvmw->address;
+#ifndef __HAVE_ARCH_PTEP_CLEAR_FLUSH
+	unsigned long flush_start = ULONG_MAX;
+	unsigned long flush_end = 0;
+	bool batch = pvmw->nr_pages > 1;
+#endif
 
 	/*
 	 * We have to assume the worse case ie pmd for invalidation. Note that
 	 * the folio can not be freed from this function.
 	 */
 	mmu_notifier_range_init(&range, MMU_NOTIFY_PROTECTION_PAGE, 0,
-				vma->vm_mm, address, vma_address_end(pvmw));
+				mm, address, vma_address_end(pvmw));
 	mmu_notifier_invalidate_range_start(&range);
+#ifndef __HAVE_ARCH_PTEP_CLEAR_FLUSH
+	if (batch)
+		inc_tlb_flush_pending(mm);
+#endif
 
 	while (page_vma_mapped_walk(pvmw)) {
 		int ret = 0;
@@ -1154,10 +1164,23 @@ static int page_vma_mkclean_one(struct page_vma_mapped_walk *pvmw)
 				continue;
 
 			flush_cache_page(vma, address, pte_pfn(entry));
+#ifndef __HAVE_ARCH_PTEP_CLEAR_FLUSH
+			if (batch) {
+				entry = ptep_get_and_clear(mm, address, pte);
+				if (pte_accessible(mm, entry)) {
+					flush_start = min(flush_start, address);
+					flush_end = max(flush_end,
+							address + PAGE_SIZE);
+				}
+			} else {
+				entry = ptep_clear_flush(vma, address, pte);
+			}
+#else
 			entry = ptep_clear_flush(vma, address, pte);
+#endif
 			entry = pte_wrprotect(entry);
 			entry = pte_mkclean(entry);
-			set_pte_at(vma->vm_mm, address, pte, entry);
+			set_pte_at(mm, address, pte, entry);
 			ret = 1;
 		} else {
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
@@ -1179,7 +1202,7 @@ static int page_vma_mkclean_one(struct page_vma_mapped_walk *pvmw)
 			entry = pmdp_invalidate(vma, address, pmd);
 			entry = pmd_wrprotect(entry);
 			entry = pmd_mkclean(entry);
-			set_pmd_at(vma->vm_mm, address, pmd, entry);
+			set_pmd_at(mm, address, pmd, entry);
 			ret = 1;
 #else
 			/* unexpected pmd-mapped folio? */
@@ -1191,7 +1214,22 @@ static int page_vma_mkclean_one(struct page_vma_mapped_walk *pvmw)
 			cleaned++;
 	}
 
+#ifndef __HAVE_ARCH_PTEP_CLEAR_FLUSH
+	if (batch) {
+		if (mm_tlb_flush_nested(mm))
+			flush_tlb_range(vma, range.start, range.end);
+		else if (flush_start < flush_end)
+			flush_tlb_range(vma, flush_start, flush_end);
+	} else if (mm_tlb_flush_pending(mm)) {
+		flush_tlb_range(vma, range.start, range.end);
+	}
+#endif
+
 	mmu_notifier_invalidate_range_end(&range);
+#ifndef __HAVE_ARCH_PTEP_CLEAR_FLUSH
+	if (batch)
+		dec_tlb_flush_pending(mm);
+#endif
 
 	return cleaned;
 }

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-mm-rmap-mkclean-batch-tlb-491f8c936988

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>



