Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4942B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VsQRiZW1
Received: by kanga.kvack.org (Postfix)
	id 588FB6B05B4; Fri,  4 Dec 2026 07:21:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5609F6B05BB; Fri,  4 Dec 2026 07:21:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4765D6B05BC; Fri,  4 Dec 2026 07:21:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1D2646B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:21:11 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B82211C2390
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:21:10 +0000 (UTC)
X-FDA: 85506210300.28.A425FBC
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf16.hostedemail.com (Postfix) with ESMTP id 12B8318000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:21:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=VsQRiZW1;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796386869;
	b=R1Jp+T1g1F0P9j/MuFTeavqa4IBcJXNPhR81XK1U1Kcy6iw+mtAK5/vAyoKNUwHzBylVwK
	aa+qZutPMm6S7cvAjG/fK+5lrL1V0T9HC55ImUfCQkgpIqUAXSsFQQu+17c96DS3fUtM5W
	K843Wz1FcRtcDqDPb+7SwY59QfsLY8A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796386869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=vJfh0wTn5hHcaWJ+l39LgI/x4Rsqt+us+n458JjoNa4=;
	b=Kxz/67fCHLlJK+rsH3jWtBxCFSC72e0ai8hjwmrvbWB0KyunSk3KfSNmpXliDtZmPV7wMe
	ZCUt1bk81Lhwpmn8zwqSJJ6utLVbAqccGKR9yX4JwpoZYm51RyM58qInaleTmnv8tfmwMM
	MzO0j3wOia48X3Kp9pCze6xjVFEky38=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=VsQRiZW1;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso516617c88.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 04:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796386866; x=1796991666; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJfh0wTn5hHcaWJ+l39LgI/x4Rsqt+us+n458JjoNa4=;
        b=VsQRiZW1n4OxEGtIy047aF5EvIlsorjFuokZYJwVkZVO+COoRrddS5anrHzNTOAhJ4
         6aEIakMAm2FFhOxT/F516jzT0ASghxt5tTn/sdUFRU5Yc/dq7ydh2DMuYSoIQLbeygNC
         t14iBW5kaOBM5WhWjSFnxv6y5N9cO0k7tBd+wbsUxwUbSOklAX/rYhX07lq0wNDWz5Tw
         /OxlKfEz/7koluEH1Pr849RuySQ4BhtxhgnP8FBMjtFQZxpd4qFzeQDU5xVFMY6zSPoE
         ihGYIVSqGlmYPNgrD0v5kFm7TBV56TCt3Vxo6jl7nZrZ4khXNVPyEnNB2N+JgKfL+Lzm
         PLFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386866; x=1796991666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJfh0wTn5hHcaWJ+l39LgI/x4Rsqt+us+n458JjoNa4=;
        b=u3MWD1df6TMG3s3HTbhtF+U/G7+yJ4HmX3rAnUl3iimVOOpHo8WeIp4DAraO0zHpDv
         5xIGzjkjqBC1NqveAIXgO+qYJi9ofwr+Z8m0g8uPACvdodxjtpzSorPnqwxzbeNvPdYQ
         nt7ecldlr3q82WI91iJQmIrnWd7tIlx/qby7cO1/ozGAzPTcesj7viO85pa+1PKt1zej
         Zia3937aUKnTBWc+7N9nwVrJJyNAxyI+aidzA9t05CZynqSBFInbne+MpcfKEPpzLJq8
         enCqrmq/NWpnCmU7kfI4z/mxHqN9gWm0z5DtwWoKRD9Y8+jA2bxxGlISiiokdpUuVlEn
         4Bnw==
X-Forwarded-Encrypted: i=1; AL+hErHFXJG0Wj6gZwTh2hqp01ot8DqfQ9M+xdlYnXcK6I1sKTGPlKMKEq8TAKN7062KPWr+LpU+svqOsw==@kvack.org
X-Gm-Message-State: APuU4Z91k4iJGGVg7G8MeAH/iPvQyuCWIEjDE3TNsMHRPhCxuEAEQVWo
	kcMJwYrExUJqUatyKn7cqIcp+dqIdxC7+7KoM1TRNP+fmv6JhmqL6HCHAXwnknSqU0Y=
X-Gm-Gg: AZFdTZdD8+5Feo3y9+zH1c9xJ179pCwAq8ueX20mN7Sx1xMdK9Tmm2JFCH1if5Bf0V9
	EbWfiiykeDZj60zOXLrvWZq6i6nulnBWfJWnu35edm34cWhuH9IDtmEjIxD90DOZAchs2bViol3
	VADyaWU/AVhxKNE9tLgmXb/RlnRibevBVm8s2Ops5P0l9D/264/NF+Z9WtxALN7m+FR78/pJxOL
	thUXLJEuTXRLyO/mSx+kDXF63bYQh97ZrE/ivkcaBPMaYwiYksmKNeUNGAJGq69peS910NTATcr
	JUEq2LlyD6h9An1v46wXXhNzrx0Ay+ma6g9UrMjLW5yYnE52fVSRvuGuqY18Cj5MCJEKuXB7djE
	NDttHvNMRcL/f8goDwOxDCwYT0W70tadB/icA2Xws/5K9vRk11+vWeFVWHCfEcZFl5VFppF30up
	A2KqIT41VPkdH9+PlJTjNcnDmUz2QcyM08+IGPV6HNSlggPja19Fw0o3p0/u2wbJ2ORNNe/UWHe
	3O5dsBcfmwKgkrusIgtNZBMY9ojFmqd2/jP7w4/mKMcRGqmH1i6ytLAzbYerW1PetV9L8b9ftFS
	TRiGXXRAEGOXrYtmTbOsqg1YSMm/VvwACp+/AjSPNtBgkzMfYrlLTveScJ8UVE3mLus=
X-Received: by 2002:a05:7022:b1e1:10b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5d706822bmr1672578c88.1.1796386866245;
        Fri, 04 Dec 2026 04:21:06 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm7111979c88.2.2026.12.04.04.21.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:21:05 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Joao Martins <joao.m.martins@oracle.com>,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore
Date: Fri,  4 Dec 2026 20:20:56 +0800
Message-ID: <20261204122056.85384-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 76o7zcdi6pcq4pac8r4ha8aqwxbhfrb6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 12B8318000F
X-HE-Tag: 1796386867-689083
X-HE-Meta: U2FsdGVkX1/0d0gud9kUDnuG9Tg+GCylKn+JDR4dSBG6zsiIgX7y+z6U8cM0y7m46eDUB1ORLW4p3GzLMXCDlz75LF3c8XkJK+lwv4OQi0llqhHTdG+re1Lx/uO16YCUVLE3YIkN5lGspuK4ZINuyNA3PXfJEPLmaVKZaXndpsnJqkKe0SV0h2x87pnmdKzo45/xRf22PAUJf5hzvVRHRUklFgrW8miV1Jtu3rOQyquSkI/i/Z9Q7Jn1HLoGU+1FEDvHWNZxkoMIqFqFjucca1esjs4zO1ScPjdwXfPCFZkzsb9oAarEfN8owA1GvmYd7KyWKH+iJvX4po9GX6BVui3NntqztwJqCabYO0Ev2eNqG8hTUzOlX8Q+XKmdD6XLRl0j2aUsqCqnoykxAHESwivp0xQvmdMXH5aMebUO+alqkjU6y8GfCmBGjnN00fq2SB+o67STvrFLOjeppIc0fA82XpcC71EUtV28Ak/k8DKlEjQpGsvVEEuVG6wpqLx768/c85wbyJzQavBWESj5uU+2Rdqk+eunC2KJSw6/4OeCZz+OBx3kMJbfIdk9TYrF+ad0RSzOx0QUQpn/dqf6c07/dUKG/6RTyXoxUsYFwoac/ldiw780SJMztZVdL895aRvzFWDgMUq01ZACgeG8bbxIQP5BrDdoH6ClgY2WeqAo26UbweBFU7yG7CL6gYym/OuMug96dVPsalHD8PaXaC4B0qgm5k7UlN07prEw0o3TqztsMziTK9t53KEboeaDGUr2y/pxBugouvPGHOgQMNjlsY04TvN0/oH2xYSXTNYb2bNPOvmshY0G5kXUHvMEFJj76K+QTlb+v2KYWokdyRG0ypSfPuOhkCDLVmb6bvT38DvKxjFALQD2jwTZiWVIxl8K0qmjnhREQ4WnPa2Ibhe8rXv6wr2SfpRS3citL2Np3UI5juiskH5RV5f9A4CG+SBRLQQun90y8IlNni9
 s4SJH74+
 xTq0JcyoLSMqKhyd6B6dSwnRSp5qkPPfJIMbB5MNFWQvlIBDR89T8vS2yZE8O4Vs8lHyq1RaY4RNPwxeuXx6g2aByLOq+bFsUMxyLGjWZ3S0TPp5jtqqgymo/CdbfD9SRWrEKndGjhdfSlLwqSirKynpiKTSDKakQ4YirSsFCZVVYIE8ZGCAV4yGIvmORKlfoTH7XdKSSrFLqzO6otGe6pRCtOaV6lF5zAUXYL9BgrhYeQftQrGb6qxHxaM39fzUUA0AnQJF+i04ZxzMliLxZyn3bt6WkqeJaUh9fevXcj9ldVwfHcR0EWVGYEn5ciSFlMKYMBKl7pRTBHluSEstZT6QW552ld0fi7J1twp7Bz+XtzDXbaAqMbgIZnNEFCW6BFPO4QH1uw+J6V7DDREd2gXcxu1zFxA8WcdEDJ3NBdG6TDuFZ/QyM8cJzqHvWyKkBGM9TMxQO9k8pzdLox1miyyEREu8ieq4q7D3lozoOveqRWyj6stq6i+Gmu9uhZRVIwNzMRWCsJuzDWeDofxdeb97hauh6jIof+cubCWmXPKqm8zfFgRZyHhUIB0KJwuOP/gMCCZyZDadtDwrUXtW/VTp3BHuKsfbunjYD2yP9uWcxg59tKfGZIJzyOlqdYrqr10OlSmSxD5C7b1/+Wo+QEMoZxWNeOyxnjxZhLOAPm+Xk4Mc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_clear_hugetlb_hwpoison() skips moving HWPoison state from the head
to raw tail pages while HPG_vmemmap_optimized is set.  Batched restore
clears that flag after updating each folio's page tables, but defers the
TLB flush until the entire batch has been processed.

A free folio can be selected for the batch before memory failure marks it
HWPoison.  If hwpoison_filter() later rejects the event after restore has
cleared HPG_vmemmap_optimized but before the final TLB flush, the cleanup
path can write a raw tail page through a stale shared mapping:

CPU 0                         CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    hugetlb_update_hwpoison()
                              hugetlb_vmemmap_restore_folios()
                                __hugetlb_vmemmap_restore_folio()
                                  /* Restore without a TLB flush. */
                                  folio_clear_hugetlb_vmemmap_optimized()
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_test_hugetlb_vmemmap_optimized() -> false
      folio_free_raw_hwp(..., true)
        /* May use a stale shared TLB mapping. */
        SetPageHWPoison(raw tail) <-- writes to shared tail page
                                flush_tlb_all()

The raw-tail write can fault on a read-only shared mapping or corrupt
metadata shared by other HugeTLB folios.

Serialize HWPoison cleanup against vmemmap restore with
vmemmap_remap_rwsem.  Hold the read side across both single-folio and
batched restore through the final TLB flush, and take the write side while
checking the optimized state and moving HWPoison to raw tail pages.  The
state can then become clear only after stale shared translations are gone.

Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
Cc: stable@vger.kernel.org
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/hugetlb_vmemmap.c | 8 +++++++-
 mm/memory-failure.c  | 2 ++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..66bfd46de289 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -382,6 +382,9 @@ static int vmemmap_optimize_folio(const struct folio *folio,
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
+ * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
+ * the lock must remain held until the final TLB flush.
+ *
  * Return: %0 on success, negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
@@ -391,13 +394,14 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	rwsem_assert_held(&vmemmap_remap_rwsem);
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
 	if (ret)
 		return ret;
 
-	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
 }
 
@@ -435,6 +439,7 @@ static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long fl
  */
 int hugetlb_vmemmap_restore_folio(struct folio *folio)
 {
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return __hugetlb_vmemmap_restore_folio(folio, 0);
 }
 
@@ -458,6 +463,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	long ret = 0;
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..32d13d216543 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2023,6 +2023,8 @@ static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 
 void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
+	guard(vmemmap_remap)();
+
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
 	if (folio_test_hugetlb_vmemmap_optimized(folio))

base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.54.0


