Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D77FB606A686
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=RuzWeK7q
Received: by kanga.kvack.org (Postfix)
	id 0278F6B05B7; Mon, 21 Dec 2026 06:56:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F42276B05B8; Mon, 21 Dec 2026 06:56:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E57786B05B9; Mon, 21 Dec 2026 06:56:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6A31E6B05B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:56:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B8CF8414D7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:11 +0000 (UTC)
X-FDA: 85567836942.04.1F3F1BD
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3B9A420004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:09 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=RuzWeK7q;
	spf=pass (imf13.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854169;
	b=7EXpx6+gVOasJIlu6lT2WAgFyenej0P+VusSZ3VpYKZg0BAK9Wj7hlszod8LAU9yVDnzxX
	yYcwa/cU44n7kOeXm4RzDniy2S0qch9yndvK/yf0EMS6DZT9hIePg6REIxSaY2spK2C1nP
	+MGlCC8rM9jtPo6GsjP4CFnjsL2uO0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854169;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=neiAyDBBxsnne6HH5UVemLsIpqd6YAi2zF/xez26oP8=;
	b=7NXv0KwTBco4/bOou+Q6Qfo19muRojJL47U4ChVweQO6xdlWxmKk8tR+MRUSwpzrUXWZHo
	gskdcSo1Eo5e4BvQrQCDO6hJ2+eqzkVDTL8VW0CKh9TZOfvyLiIq1jROjHfMOIDL6bz1U2
	yulQ41DKqWvKx6+1N/pgxmu5Dg7F3cs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=RuzWeK7q;
	spf=pass (imf13.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854169; x=1829390169;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=neiAyDBBxsnne6HH5UVemLsIpqd6YAi2zF/xez26oP8=;
  b=RuzWeK7qyuajxkCQsG9naEbjcOweLkFCOt9ZvH9v221qjAW1S/oXDcIL
   DKYEnrztoga1Yz8b7tjjS2bLLmsY2JSZNLgmDF0qY7RMySfMn55LHYD8D
   sgbzOTpuR/1E8VZld38hY/wflPhrYdUGDqTpyjBoafuEHb79AZgbO6Q0n
   lor2KfcuUS6TamF6L0jG01FteZEosalflXzhT9PYHUJSaQHPaAaQmj+QY
   QDj7RtepApX68eEuguWx+2gTuNabeO5Eddoqt2TK/+7WTgXfgCHs1bTec
   Ht8+u3t5e/xuan5YxxhTb+dToAINt/iwigFsrQHnYih+1fepXh8pfw42W
   w==;
X-CSE-ConnectionGUID: SLamol90Qai5nH19W7tOQw==
X-CSE-MsgGUID: Pdj91aeATBOhlvf7CNRxQQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37573175"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:04 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:23459]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id d1d569c1-6be0-41e7-a20d-2b1fc7844f36; Mon, 21 Dec 2026 11:56:03 +0000 (UTC)
X-Farcaster-Flow-ID: d1d569c1-6be0-41e7-a20d-2b1fc7844f36
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:03 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:02 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>, "Jose A.
 Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, "Pedro
 Falcato" <pfalcato@suse.de>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 1/6] mm: limit pagecache folio refcount when mapping pages
Date: Mon, 21 Dec 2026 11:55:39 +0000
Message-ID: <20261221115544.3245732-2-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3B9A420004
X-Rspam-User:
X-Stat-Signature: dkjnz1fgnfytrunuapywpyh67w6ootgr
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797854169-561400
X-HE-Meta: U2FsdGVkX19kqvqmiS6DYml7mEgRLWwzhnUb4Ted3D7scy8EatyWs43BVWWm8c1IyT7Qx+eTe5NALVuL+YuKHIjD/R2mvk7FONuYieODvY4y5vh0LmyaTm9btoqhAxuS0yKOPY1AcfV5GEN2e2EI6PZgKdht9/mIaLFhRhwJZr/mGjvkQVsSZMdQZwulKJmIiMh3z7FvsAHKLyFxnNHe7RvHZh2gbC7RvP2GxV3HR/IfLKG8iJ1mwjhsUDzmbbb29Za29knXlKi0ZixBoAaYDQxo5DniTBlqfQRlOj0Pv7/z9U5v88zg3axkhclr4K123/E27fhg564NJcTFsKtPuyGp3Ed5jTk9/bY7lKtZGeAa4dkrXMEvWrIjzCXD4ChhotRmbEMj1ml471Cp+KVwjSplHTOoOTEg1hC04T/cuidtc9BpSnmZDzmO7PyxHfCmcXIcdR6DoEN5ChtnhXr2RS5yY0IYQpGbZvkeZ5tV++/EaxpUqaLcOFCv/NIiwJp0EXMAMvTwDbkQD2G9GmPXu43bRBJR1zPCFkiGAfh9tkDrNUqWUKvKOX9Hj8SrSn6WL9jHWNLLk3sCqaD1YzIuIWQBUulJ2w6y7kLA2YtRuRnMgUuMr5oNZzG6rWJBWX5rJLzGSe2jaE8klWMuDIt/e5dE2VhbuETlgsA7GdZ8ukYtFsHLv1dsI7wW+jco7cHy8a8ptLARzOnnwinoVmongrIYBH9JfeZzvz36F5KL+ShDAt5nSFDn/+On7/rbae0Zlhzrq0tt/9WIgzsVBWW6emyX2fNHM+7dsyylTrdE1TV+45k/7VtY1MF120rnV8LpaoYy1+0Qk975j2t+cL7uParCSscIH+OurvZOLIrrSb6VxEbGZkt/c2mFNhu4UFfDYomC7+LWkMUHTOp1wymD++aDalEaX6+4P5l8DQ3v3e/CHQXBgo6pUVOLR2DOdbc6XmZ5OHzIHU7RITUvA1W
 pW6piXhz
 dqIFu+bY/d26PJsJJySohkFvS1C51LhWADw8+iWiL+7rHi4JgkYd1UEPpQSck6q6MelTtPO6m9hjVbWTaSbR1cEe+6ym19dcwocdiWzd6jbw3CyvXxLXojBFqejNCbfzMtdKXV9KmB1XIHVRlHwNoExWeONe7aD+pvA10hvWoTQNYtNtmCRpv/x0xJ0TKqrlfpDg8WTgE8R4aP1RQHcE5paLYwHNWVU3gp+LqOHeumc3omBE947DoXjFXWUJTyXwzxPDT+15ENPlpHSFMkhSw2voy6+CwSQvoRqE2kjwTWxJs0/7h2oteFF6kwU+5CA8dQUbSno5ZPaQZe0P7/BlecphwGpxO6L/Zz6o4J7JMFH8Gql8jb2mFcTKG6C6bv5IEYuoUpuyKqroMp8E9XGbq3oRRyH3kgI1HNzEfVEJImheWiV6A44tJETnoNTdD9OjwSjgl/eVi+GTPsoo3PpBSlvo8vEE7cuFEsxWdqMMMXXRjO2TVCJYCllWfvvdXYp8w0a2F+zaUYbBY4QrN3wLqIFGwC5DoWe6DJGh3GjMBHBKYl4KM5TPYCZcetKsHkzREhGmmfoj2etWa6zWjD7Zl42HD5wFQ1MatMs4RkP/mrWqpzu0NCg2t/Go7k7ip94vI9q4zb3Ue4wOvSIINXRRpgzBGkG0jix3fZ/HBnELOL+ISCCZ2RBRG/nnawSUM3fWS4AvJ74+XH7PdDClByrdHnQCY6XR03gRMaFSCTGzxQPWU+2cMHHZpiH+NFiut8FTWthnMsbhjgAs5L3uy7u/5ojHOhm0HEEj0Ssf7ZT9bzCsRj3GSyvkH2ZRbxmjkzzbx3M3VbGyAU+gi8xznwuzv8eA37Ghqvbrg/iApNSsyHOOGt8Lj4cKgzkP+/+uXiu6OnshIQSAl5O7FLtU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit 26b8f029ce5224dd5c5f45a4bc964a209c259914 ]

With large file folios, overflowing the folio mapcount and refcount
became possible more easily. For anon folios it is currently not really
an issue: each large anon folio can only be mapped once into a process; on
4k kernels it would be more processes than usually allowed on a system,
and on 16k or 64k kernels the processes alone would consume hundreds of
GiB. Something to be sorted out at some point, but it's not as urgent.

Being able to overflow the refcount is not really big news, but it's about
time that we do something about it because some modern technology might
find ways to abuse it :)

One of the enablers for that was commit ddc58f27f9ee ("mm: drop tail page
refcounting"), however, file thp support was added later.

File folios can be mapped multiple times into the same process, allowing
for processes to hold many references to the same folio.

As a short-term solution, let's introduce two folio refcount limits:
one for ordinary consumers and one for admins. Leave some headroom
before the refcount goes negative, which we really don't want (having
the mapcount go negative is also not expected).

Start reporting SIGBUS and a ratelimited warning if we run into limits.
When restoring mappings from migration entries, instead zap the pte/pmd
entry. We allow for slightly exceeding the limit to keep things simpler.

During fork(), prefer not copying page table entries over failing fork.
For fault-around, check in next_uptodate_folio() before trying to lock
the folio.

Export folio_ref_count_over_limit_slowpath() using EXPORT_SYMBOL_GPL
right away so modules can use it through try_get_page(), where we will
use it next.

Use has_capability_noaudit(current, CAP_SYS_RESOURCE),
so filesystem credential overrides do not affect access to the admin
reserve, and to not generate auditing messages simply because we access
optional reserves.

Don't grant access to the admin reserve from kernel threads, from
interrupt context, where "current" is just the interrupted task, or with
IRQs disabled, as even unaudited capability checks can take locks.

This is far from ideal, but better than all easy alternatives we can
backport comfortably. For now it fixes the big problem: letting
the refcount (+mapcount) go negative and cause trouble.

This is only a temporary fix. Keep the mapping checks explicit and
separate from reference acquisition: most are expected to disappear when
we rework the underlying refcounting.

Check order 0 folios as well for consistency: each
folio_add_file_rmap*() and folio_dup_file_rmap*() needs a prior check.

Adjust the check in folio_get() to just check for invalid refcounts and
drop folio_ref_zero_or_close_to_overflow(): we really don't want
negative refcounts or negative mapcounts. Convert to VM_WARN_ON_FOLIO as
we touch it.

Also, just document -EHWPOISON for copy_present_ptes() while at it.

Note: When zapping file migration entries, uffd-wp is preserved using PTE
markers, but uffd-rwp protection is lost because there is no corresponding
marker. try_to_unmap() already has the same problem when unmapping file
folios, so we'll happily ignore it.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-1-ad3deef0bd23@kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[ Backport to 6.6.y: adapted to 6.6, which predates the fork PTE-copy
  batching rework and the folio_or_pfn insert paths:

  - copy_present_pte(): the check lands in the file branch of the
    un-batched function; uffd-wp is preserved with
    pte_install_uffd_wp_if_needed() (6.6 has no cond_install_uffd_wp_ptes()
    and no uffd-rwp); copy_pte_range() aborts on any negative return and
    the -EBUSY error chain gained -ENOMEM. 6.6 has no -EHWPOISON in the
    fork copy path (that came with 658be46520ce4 upstream), so the
    EHWPOISON documentation line and chain term are dropped.
  - finish_fault(): the check sits inside the !vmf_pte_changed() block,
    guarded by page == vmf->page (6.6 predates the is_cow rework), with
    a new unlock: label.
  - insert_page_into_pte_locked(), do_set_pmd() and remove_migration_pmd()
    are still page-based: the checks use page_folio().
  - remove_migration_pte(): reads the old PTE explicitly for
    pte_install_uffd_wp_if_needed(), as 6.6 assigns old_pte only later.
  - huge_memory.c: the insert_pmd()/insert_pud()/copy_huge_pud() hunks
    have no counterpart - 6.6 has no file-folio PMD/PUD insert path (only
    pfn/devmap), so only remove_migration_pmd() is changed, like the
    linux-6.12.y backport.
  - folio_ref_count_over_limit[_slowpath]() take a non-const folio:
    6.6's folio_mapcount()/folio_mapping() have no const variants; the
    slowpath lives in mm/swap.c (mm/folio.c does not exist yet).
  - FOLIO_REF_COUNT_FLUSH_LIMIT is already in 6.6.y via the mmu_gather
    backport; this patch carries the folio_get() adjustment itself. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/mm.h | 36 ++++++++++++++++++++++++++++++++----
 mm/filemap.c       |  2 ++
 mm/huge_memory.c   | 11 +++++++++++
 mm/memory.c        | 31 +++++++++++++++++++++++++++++--
 mm/migrate.c       | 12 ++++++++++++
 mm/swap.c          | 26 ++++++++++++++++++++++++++
 mm/userfaultfd.c   |  4 ++++
 7 files changed, 116 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index edd6e52e85ee2..8cf942948971f 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1440,9 +1440,37 @@ static inline bool put_devmap_managed_page(struct page *page)
 	return put_devmap_managed_page_refs(page, 1);
 }
 
-/* 127: arbitrary random number, small enough to assemble well */
-#define folio_ref_zero_or_close_to_overflow(folio) \
-	((unsigned int) folio_ref_count(folio) + 127u <= 127u)
+/* Leave separate reserves for administrators and concurrent reference gains. */
+#define FOLIO_REF_COUNT_LIMIT		(INT_MAX - (1U << 26))
+#define FOLIO_REF_COUNT_ADMIN_LIMIT	(INT_MAX - (1U << 25))
+
+bool folio_ref_count_over_limit_slowpath(struct folio *folio,
+		unsigned int ref_count);
+
+/**
+ * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * @folio: The folio.
+ *
+ * Check before adding page table mappings or other significant refcount users
+ * to pagecache folios (!hugetlb), either before acquiring references or
+ * afterwards with rollback if the operation is refused.
+ *
+ * Checking other folios does no harm.
+ *
+ * This check is an approximation; we leave some headroom such that concurrent
+ * increments, batches, temporary references, or other bounded refcount
+ * consumers are not a problem.
+ *
+ * Return: True if the caller should refuse the operation, false otherwise.
+ */
+static inline bool folio_ref_count_over_limit(struct folio *folio)
+{
+	const unsigned int ref_count = folio_ref_count(folio);
+
+	if (likely(ref_count < FOLIO_REF_COUNT_LIMIT))
+		return false;
+	return folio_ref_count_over_limit_slowpath(folio, ref_count);
+}
 
 #define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
 
@@ -1456,7 +1484,7 @@ static inline bool put_devmap_managed_page(struct page *page)
  */
 static inline void folio_get(struct folio *folio)
 {
-	VM_BUG_ON_FOLIO(folio_ref_zero_or_close_to_overflow(folio), folio);
+	VM_WARN_ON_FOLIO(folio_ref_count(folio) <= 0, folio);
 	folio_ref_inc(folio);
 }
 
diff --git a/mm/filemap.c b/mm/filemap.c
index ebac2fb355b65..8f37f16039422 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3488,6 +3488,8 @@ static struct folio *next_uptodate_folio(struct xa_state *xas,
 			continue;
 		if (!folio_try_get(folio))
 			continue;
+		if (unlikely(folio_ref_count_over_limit(folio)))
+			goto skip;
 		/* Has the page moved or been split? */
 		if (unlikely(folio != xas_reload(xas)))
 			goto skip;
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index c9b40d69ff1fd..1acb9aaaddba1 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3349,10 +3349,21 @@ void remove_migration_pmd(struct page_vma_mapped_walk *pvmw, struct page *new)
 	unsigned long haddr = address & HPAGE_PMD_MASK;
 	pmd_t pmde;
 	swp_entry_t entry;
+	struct folio *folio = page_folio(new);
 
 	if (!(pvmw->pmd && !pvmw->pte))
 		return;
 
+	if (!folio_test_anon(folio) && unlikely(folio_ref_count_over_limit(folio))) {
+		/* Leave the file mapping absent so it can be faulted in. */
+		pmd_clear(pvmw->pmd);
+		if (arch_needs_pgtable_deposit())
+			zap_deposited_table(mm, pvmw->pmd);
+		update_hiwater_rss(mm);
+		add_mm_counter(mm, mm_counter_file(&folio->page), -HPAGE_PMD_NR);
+		return;
+	}
+
 	entry = pmd_to_swp_entry(*pvmw->pmd);
 	get_page(new);
 	pmde = mk_huge_pmd(new, READ_ONCE(vma->vm_page_prot));
diff --git a/mm/memory.c b/mm/memory.c
index 35a9457042bad..697a0a019c479 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -919,6 +919,8 @@ copy_present_page(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 /*
  * Copy one pte.  Returns 0 if succeeded, or -EAGAIN if one preallocated page
  * is required to copy this pte.
+ * Returns -ENOMEM if the file folio refcount is too high and the PTE must
+ * not be copied.
  */
 static inline int
 copy_present_pte(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
@@ -950,6 +952,17 @@ copy_present_pte(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 		}
 		rss[MM_ANONPAGES]++;
 	} else if (page) {
+		if (unlikely(folio_ref_count_over_limit(folio))) {
+			/*
+			 * VM_MIXEDMAP may contain pages inserted by a driver at mmap
+			 * time, with no fault handler to restore a missing PTE.
+			 */
+			if (dst_vma->vm_flags & VM_MIXEDMAP)
+				return -ENOMEM;
+			/* Preserve uffd-wp protection when faulting the page back in. */
+			pte_install_uffd_wp_if_needed(dst_vma, addr, dst_pte, pte);
+			return 0;
+		}
 		folio_get(folio);
 		page_dup_file_rmap(page, false);
 		rss[mm_counter_file(page)]++;
@@ -1085,8 +1098,9 @@ copy_pte_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 		/*
 		 * If we need a pre-allocated page for this pte, drop the
 		 * locks, allocate, and try again.
+		 * Other errors abort the copy after releasing the page table locks.
 		 */
-		if (unlikely(ret == -EAGAIN))
+		if (unlikely(ret < 0))
 			break;
 		if (unlikely(prealloc)) {
 			/*
@@ -1114,7 +1128,7 @@ copy_pte_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 			goto out;
 		}
 		entry.val = 0;
-	} else if (ret == -EBUSY) {
+	} else if (ret == -EBUSY || ret == -ENOMEM) {
 		goto out;
 	} else if (ret ==  -EAGAIN) {
 		prealloc = page_copy_prealloc(src_mm, src_vma, addr);
@@ -1837,6 +1851,8 @@ static int insert_page_into_pte_locked(struct vm_area_struct *vma, pte_t *pte,
 	if (!pte_none(ptep_get(pte)))
 		return -EBUSY;
 	/* Ok, finally just insert the thing.. */
+	if (unlikely(folio_ref_count_over_limit(page_folio(page))))
+		return -EOVERFLOW;
 	get_page(page);
 	inc_mm_counter(vma->vm_mm, mm_counter_file(page));
 	page_add_file_rmap(page, vma, false);
@@ -4340,6 +4356,9 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct page *page)
 	if (unlikely(PageHasHWPoisoned(page)))
 		return ret;
 
+	if (unlikely(folio_ref_count_over_limit(page_folio(page))))
+		return VM_FAULT_SIGBUS;
+
 	/*
 	 * Archs like ppc64 need additional space to store information
 	 * related to pte entry. Use the preallocated table for that.
@@ -4394,6 +4413,9 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct page *page)
  * @page: The first page to create a PTE for.
  * @nr: The number of PTEs to create.
  * @addr: The first address to create a PTE for.
+ *
+ * For file mappings, the caller must check folio_ref_count_over_limit()
+ * before installing PTEs.
  */
 void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		struct page *page, unsigned int nr, unsigned long addr)
@@ -4520,6 +4542,10 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 	if (likely(!vmf_pte_changed(vmf))) {
 		struct folio *folio = page_folio(page);
 
+		if (page == vmf->page && unlikely(folio_ref_count_over_limit(folio))) {
+			ret = VM_FAULT_SIGBUS;
+			goto unlock;
+		}
 		set_pte_range(vmf, folio, page, 1, vmf->address);
 		ret = 0;
 	} else {
@@ -4527,6 +4553,7 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 		ret = VM_FAULT_NOPAGE;
 	}
 
+unlock:
 	pte_unmap_unlock(vmf->pte, vmf->ptl);
 	return ret;
 }
diff --git a/mm/migrate.c b/mm/migrate.c
index ec2960712170c..45e875137dc1d 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -208,6 +208,18 @@ static bool remove_migration_pte(struct folio *folio,
 		}
 #endif
 
+		if (!folio_test_anon(folio) && !folio_test_hugetlb(folio) &&
+		    unlikely(folio_ref_count_over_limit(folio))) {
+			/* File contents remain available for a later fault. */
+			pte_t old_migration_pte = ptep_get(pvmw.pte);
+			pte_clear(vma->vm_mm, pvmw.address, pvmw.pte);
+			pte_install_uffd_wp_if_needed(vma, pvmw.address,
+						      pvmw.pte, old_migration_pte);
+			update_hiwater_rss(vma->vm_mm);
+			dec_mm_counter(vma->vm_mm, mm_counter_file(&folio->page));
+			continue;
+		}
+
 		folio_get(folio);
 		pte = mk_pte(new, READ_ONCE(vma->vm_page_prot));
 		if (folio_test_hugetlb(folio))
diff --git a/mm/swap.c b/mm/swap.c
index 8fde1a27aa482..7be7f87fc08e0 100644
--- a/mm/swap.c
+++ b/mm/swap.c
@@ -150,6 +150,32 @@ void put_pages_list(struct list_head *pages)
 }
 EXPORT_SYMBOL(put_pages_list);
 
+bool folio_ref_count_over_limit_slowpath(struct folio *folio,
+		unsigned int ref_count)
+{
+	if (ref_count >= FOLIO_REF_COUNT_ADMIN_LIMIT)
+		goto over_limit;
+	/* Background threads must not consume admin reserves. */
+	if (current->flags & PF_KTHREAD)
+		goto over_limit;
+	/* Neither must interrupt contexts on behalf of the interrupted task. */
+	if (!in_task())
+		goto over_limit;
+	/* Capability checks are not safe with IRQs disabled. */
+	if (irqs_disabled())
+		goto over_limit;
+	/* Use the task's credentials, which filesystem overrides cannot change. */
+	if (has_capability_noaudit(current, CAP_SYS_RESOURCE))
+		return false;
+
+over_limit:
+	pr_warn_ratelimited("folio:%p refcount:%d mapcount:%d mapping:%p index:%#lx reached refcount limit\n",
+			    folio, (int)ref_count, folio_mapcount(folio),
+			    folio_mapping(folio), folio->index);
+	return true;
+}
+EXPORT_SYMBOL_GPL(folio_ref_count_over_limit_slowpath);
+
 typedef void (*move_fn_t)(struct lruvec *lruvec, struct folio *folio);
 
 static void lru_add_fn(struct lruvec *lruvec, struct folio *folio)
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 0a5c1dc97f62a..3cc74edcc9965 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -111,6 +111,10 @@ int mfill_atomic_install_pte(pmd_t *dst_pmd,
 
 	folio = page_folio(page);
 	if (page_in_cache) {
+		if (unlikely(folio_ref_count_over_limit(folio))) {
+			ret = -ENOMEM;
+			goto out_unlock;
+		}
 		/* Usually, cache pages are already added to LRU */
 		if (newly_allocated)
 			folio_add_lru(folio);
-- 
2.50.1


