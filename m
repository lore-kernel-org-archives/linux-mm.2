Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E8E9606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V/Yf1E8b
Received: by kanga.kvack.org (Postfix)
	id 390856B00EF; Mon, 30 Nov 2026 23:35:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 367F76B05B1; Mon, 30 Nov 2026 23:35:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A5146B05B2; Mon, 30 Nov 2026 23:35:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD4A46B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:35:19 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3D862140D16
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:35:19 +0000 (UTC)
X-FDA: 85494149958.12.571A8C2
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1EC334000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:35:16 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="V/Yf1E8b";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.89 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796099717;
	b=Ytx/E4j3/4zMlFOoM/6xBHS9Ii1fzEkJEpkE/UzSpqq7oX5N1B2CZ65IE14m7KhQvmSvBt
	vxUc+07ukir2aUzRZ8piOEc875dfSnxHMu8QzqSL3yh0HrAcKESY+zLQldRjhxZBDBuYsV
	iU54jASWoQLZ/Zm2P30j7GDK9As2oaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796099717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lvm8c/7f3rJNOA6nFEJaHGxexsgaBrgEoiALQ11I8xo=;
	b=tiH4iTDuzNHo938pSEMZmZM/P1ZcDtt7O96+yVTkBzjUgf1HhIppbLDUy6TCZbdjVlgbTh
	1cWiDuGXKIxmZmYGjfQaxk2g58PV7e8dS76Ak/dsI2F4XMEZcS2qJVu7rRHVNpQMhLIKHD
	A2y70kpFstvArUSmuUekuQh4bgeQ/qs=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="V/Yf1E8b";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.89 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dojBsMUrpiGxxYwXrgjcL382r5RmamJaul7E7jKVTLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796099715; v=1; x=1796704515;
 b=V/Yf1E8bpELZJochv2eH6porJKh/L6eE4dOuZpEErE6ahJwiECK00/6p5BbbWMO+BJml1wLi
 l8q9DbTeUvjuq5QMHyIXZte56UOTHhRAfR/34ysFubhbmitCg3C8we+3krp0x5J/Yyk7IIbFUUK
 25y7FM1q+4NJdHnolY7SpJaY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4608cb2ca5db80ee;
	Tue, 01 Dec 2026 04:35:13 +0000
X-Mizu-Trace-ID: 4608cb2ca5db80ee
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 4/6] mm/hugetlb_vmemmap: open-code free_vmemmap_page()
Date: Tue,  1 Dec 2026 12:35:08 +0800
Message-ID: <20261201043508.24503-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-5-songmuchun@bytedance.com>
References: <20261124110530.3004071-5-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ykojiwa8jnkq8d5c914u7p7hnb8mujhi
X-Rspamd-Queue-Id: 1EC334000A
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796099716-962377
X-HE-Meta: U2FsdGVkX1/rg/yRvSA7OGXpWCmyvQMrKT3KF+1KomELF0wag8USkyJ1KNWwmUf+sJBpGdrqszlfvv+8hgYdrTAGkXr+5+630qMHEsx8AlWwGqt72Ej8RtQwJyfXn3hMZTAu4Ai6zaoUrH1JJNC5J8YXHa3OHVDnhAIPLEmt3VlKETzEUKcjaiGXu0Me46N9xi0NzdzwtV9OLtkNA2MVp5TWPaG8YgDtXdwVb8PeKLXtGK2BS9bsWS7/rW9a2NDShHV2Bg6xN/fMi8sBEoXAXKpaYOJy6RWhUFuW/8KWtypcF0v0qx8uNxd5Nk54msU5AfoFNkP5oF/dLLBSgUeAgkTw9fXOiGuhdcOvrhEzSisDmT8kNoKmbtWK2OXBlkUsRAqH2fyhudSyyf8x9FPh50+yE+yKoomkv8b/sovt8S0lfPkx0P9oMlBp47I3cVSs3nO90+Dk0XO8b9oPgpM31iAQbwF6sqWPSYd7K1KuXbYUkwEwhOCCxYo72g56g79jC/L9oubin8Nt865s9wIFK2PhEK0IL0jl8/QAPHEUu7DRbbe/b2hqJmt3ipGBhm6zfj3b7vI81XudBDcQ3LuHlSjv/T05P1si++iNO1V1rB/+0idFz8Gv+3XXlBSfcgjQCpRLqoyvB6n/DKJUPUwSlx24eetk5zwUg9yfb+jJir39KFuIZBdPLrmR2Mbpd7dE4B5xqp9/0eiSZimFjMJKaayC/Tsq8DgXasNgp8nl7xkCO6XwuMEdt/O2FbBbf4B6dCNr1og5FoDacZW+hkGxKkOuRs3LmMHiGs5l44ev1v6nYi7qGfi/Te4k/60FpKQUo9KBRDxHKgMIZz8UoQ0v8THq8BIXmmmjg39CW2xfnIUM71bM5sQpjz9M6pwgulEIIFK2H7EkYpnJUkiVkEDUnmlhzKBDGTtnb8fUgvVLAWkfZQOUCbDnitw67UFBTZPzjrQ9hVslwfTm6O3VROX
 X2LkRC5U
 SMhNz56/9vO2GZasvR8QkVJeKKUnopdwJTAfmIjNZ5LCuVKp700HI91xIrDVUy5vAqZnpQnlUSlpIGpitj2sS01UTxgJT3vRLxHX46xzH2t+LQY7ko6eG5QZ3K674VHka37uRiZedVw0COQlOfyJTWBCZA0sDKhdfED5PRf5s8gJh88V+ZoLWf8rYlEtRH7AaPnTlENTA+BcRNKK2CXIBPCUd9MvUtnKKd4KVZZ/nTZBdcqCnQXAaElo3EHyXSHslHrxF7+N9V0YOMj1yOTuGLrKQSgY9DSk5+LkSf5YpG/HZIGONMAjDGw6aAskV78Cmn325gPIRuNLfb06a1tHnOAHNuhzwaUxeTciUz/O8/mgrUDdYZFjTX7txfrO+1zOpK2wZ91SBHPvZx0jqve3TMBzO85iHIQiqRdpB19pnLuVBTPiHAOg/AkeHMhf4KbQy/n7XO+XQW6CeKXVOVblqD5P7imZIEmPzufXpCd/jVnp5WzxlTMvlNtza0p2akJd5SyAi0fIHccxRz2U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:28PM +0800, Muchun Song wrote:
>free_vmemmap_page() has a single caller. Open-code it in
>free_vmemmap_page_list() and remove the helper.
>
>No functional change.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/hugetlb_vmemmap.c | 29 +++++++++--------------------
> 1 file changed, 9 insertions(+), 20 deletions(-)
>
>diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>index 4ed2db189f59..7ede6b6fb4eb 100644
>--- a/mm/hugetlb_vmemmap.c
>+++ b/mm/hugetlb_vmemmap.c
>@@ -172,30 +172,19 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
> 	return 0;
> }
> 
>-/*
>- * Free a vmemmap page. A vmemmap page can be allocated from the memblock
>- * allocator or buddy allocator. If the PG_reserved flag is set, it means
>- * that it allocated from the memblock allocator, just free it via the
>- * free_reserved_page(). Otherwise, use __free_page().
>- */
>-static inline void free_vmemmap_page(struct page *page)
>-{
>-	if (PageReserved(page)) {
>-		memmap_boot_pages_add(-1);
>-		free_reserved_page(page);
>-	} else {
>-		memmap_pages_add(-1);
>-		__free_page(page);
>-	}
>-}
>-
>-/* Free a list of the vmemmap pages */
> static void free_vmemmap_page_list(struct list_head *list)
> {
> 	struct page *page, *next;
> 
>-	list_for_each_entry_safe(page, next, list, lru)
>-		free_vmemmap_page(page);
>+	list_for_each_entry_safe(page, next, list, lru) {
>+		if (PageReserved(page)) {
>+			memmap_boot_pages_add(-1);
>+			free_reserved_page(page);

Might be worth keeping a short comment explaining that the reserved
vmemmap pages here came from memblock. That's why we free them with
free_reserved_page() ;)

>+		} else {
>+			memmap_pages_add(-1);
>+			__free_page(page);
>+		}
>+	}
> }
> 
> static int alloc_vmemmap_page_list(struct list_head *head,
>-- 

Reviewed-by: Lance Yang <lance.yang@linux.dev>

