Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 646C6606A33D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pBpFexMd
Received: by kanga.kvack.org (Postfix)
	id 6898A6B00EF; Sat,  5 Dec 2026 00:20:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63A336B05B1; Sat,  5 Dec 2026 00:20:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 550DD6B05B2; Sat,  5 Dec 2026 00:20:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D57486B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:20:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 53D5AA02D0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:20:55 +0000 (UTC)
X-FDA: 85508780070.25.525D1E4
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3AA604000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:20:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pBpFexMd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.27 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796448053;
	b=nqRIddQxF16/p3iMMPfKKhn75s3lVrRLkK7G9RmG2UhrhIMLpPv2Lwwm5r/iPw1rwUJ/tD
	KkDK8fApVzyFVI3zpdkL8R1G7TiCy5L2KLM0AdW0v6uW64DMRH4/BkX+4GM5cElH8zWlS6
	ClM4TalgPg5zAirRoTKywKw60OoaU4w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796448053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2lm5eAIK2m1tYYfc5eHecS5d5ZNEKOLRd1PIdcb3WfQ=;
	b=H0EbaaX+bY3evwqtIuOop5vS5GYy8osAqLBNw+hjA9YJ6oaLxADRExrfKEFN5KELHiTsjw
	E03YvsON+7ubyyaWCCmWcqlIauWQJeV/IW32Zp3kx5mCDBnF06O9yiHyD0Iili2dvzEHcE
	gnf2vieDHlNyr0+NBczmWr3HeHFuZTQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pBpFexMd;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.27 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Qbe/ZMF34tkshDN1Vky7+cMH/dHjb8egCPgbBqN7No0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796448051; v=1; x=1797052851;
 b=pBpFexMd4SWsHh5vlLrEoU7bLvGvxjIssxM9ToIr/ypyuzJQ0lksliOzR7de/bcW2T07Xqj0
 Sis4/NqNBMdD4wlTnnhvFQFv6CQ0yLOe08ehECz+coX3uwp3N8/l22362cbJE5mZwQnHjrbMIfO
 MbwPbdBY0kA/ro3NufI0kO7g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id edbc8357e93f9753;
	Sat, 05 Dec 2026 05:20:39 +0000
X-Mizu-Trace-ID: edbc8357e93f9753
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com,
	kylebot@openai.com
Cc: david@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	vbabka@kernel.org,
	harry@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	jgg@ziepe.ca
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during lazyfree reclaim
Date: Sat,  5 Dec 2026 13:20:29 +0800
Message-ID: <20261205052029.86370-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261205043547.70919-1-lance.yang@linux.dev>
References: <20261205043547.70919-1-lance.yang@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3AA604000C
X-Stat-Signature: 4jx77a8y6do19irn1wnotw45sd371ht7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796448052-218397
X-HE-Meta: U2FsdGVkX19CNAdhILkvFUtHBSjHiz6lUSukfXTA4hSU4MteBahdBD7hCWoP0K6KmdyDAuf8MqVmJukyW9Eknw2Hn+z/UwCZtHz5pIwF076ip55U/+7iABU71hq6hSzx/JPJpUWXlzp9buxOfvLLpWWMcCgjT2gcjdcAH9+l8Zki5fZXk7w9+NQvH0M6G1h5Msc71PIDyCm4ngJBQLCNgTuWYeaf+yjhqIqSwu+qqvB9FsDaLXFEiao6BMAoAdG15x+/XUs5foh35LI4jWmc+pb3kMvwaAumaTc7w4QC/u8pv8vABq9fvjwfneonBS5ftx3zfIAfY+I+zYqPK0hxOL9zgCT5b7vpErTPo0SuLzeejHsTuy26SO2fs+w+vdOU3I/qjOsP18EzyyEcRndwk55Fy4IY+veXE3L9nzqOrsbT66b4Gl67h9uYyV7xTU9ZqJzi9qdSz9SPLfeWMDeNsC+brXO9mULrkdxign78UDpdmDmfIA9qEXDASRCvmhgBUtxuaqDaluZwO3RCwFfQBv2EfZvTzCTtymQw/2/FOgMwdDRW2zKdr08qmbi6offD43umonA6uJgB/keoKgr6I2a9HfnDjB8vbQZiJsSRR6B7Q2c4z9hf7WlzGN7WeQg/h8tPOkcxnlpTe1WUdJPnL/jaEjfMiLq4I85AK0wEmik5cW2PKcECgEIGQqkeE9o6PxRtR8eUiDcAPn1/zV/rB3yy+Wk1W4jqu30P4qhp+MSvuPsLpv3QJ95X5l1a5a8j5ku2IhlYxJm7U/IalEP/2cFofTC9tJ0NMntaWw1+gxTocC36Uxxnl4p/12SGazLrw5m/rOFkH4+P5zXB5Go18udUDgpo+hQgU2a7nbpuWcNQRgfTkaVYzG+B6/pz5avRsSSAgkQFYDic0FTf2wrOH2RUBv6GZZwrXUmk7hLgx3sBfJSf7YvkOQ3jKr4fzg2vsYjIHRacv7386JcVUTR
 sMgzAWsd
 FSBrKgFi7SDWSEuAoobi1EscKxshQQyK++tSuipjbwd6AzQ20c66w9QW5FeYQiPSdAO7eqVKFVpEkZ0gSr/RDn+J0A7iS0JtI2idL22ZVF3gS/OM2T2wOUFdP6FPZ1jfTQy4rN9RnUpYUI1o8/OcN8TgFcO8e1F7QB68QaJXpRKLz1umOKY9b7ng2dE8+BdJ3G2iWVWHVdRfQt7eeDEb7DZwkkZKksl6zJz5fl7BBCfw6dQ/hHtqlu6MTKixMGgsjfoxSkLi1EfrZYqowDYv/nk1iax7gPH6YkBDBGpI/NUy9rTBOzJBlSFjZvEF+q4Wl/w/fcG4cqBJVttzwV/Jt3V9pJvN5Q1lAszdq0fBkijv8IBrnQArGU0XZPhpQFzV8m1JB5MITqXpN9SJBadr2dQ5ZR4kxljjsGmD61YG5BX8oEFJK0BdNVLADCigXnJa9hvd74z22IrR4kpP5Ooi5s44XkIk3SAIOP2CDlH7HAb5VnL01yitl0Qh8/JCeYcY4oKflaSrbE1TEgFmC2JReQrPrC3goVUe5CUgkX2t+puBzxmufta7M32bLW8F56BSZSc/1Ap2MmpHIfLfBkT6nIUfbcNeWfljtfKWkt1muKducQ7lWdtTORMfA4l43RSijW/5bEZpmEG/lRizeqk1mrm7318IJM4qQ3tZLjsNJv727vCr8vJ8Y3IQQeopDAX2yBAzozFgly2ojhlTUozScU3rwDFt+YB5DHYeHC1BEyALiZPPTeRI7Egs7PkG73a/JlfbGJWx75gMquMwXzQG7qkLC0KIGdanMAjhQin0zHrjTSy93kZFBwT81MJ9sXxbBikx6MCFqxAGttnqK8NM596rJbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, Dec 05, 2026 at 12:35:47PM +0800, Lance Yang wrote:
>
>On Thu, Dec 03, 2026 at 11:17:55PM -0500, Zi Yan wrote:
>>From: Kyle Zeng <kylebot@openai.com>
>>
>>__discard_anon_folio_pmd_locked() clears and flushes a huge PMD before
>>checking whether the folio can be discarded. If the folio was redirtied
>>or has unexpected references, it restores the original PMD. Reclaim holds
>>the PMD lock and the anon_vma read lock, but not the owning mmap_lock.
>>
>>Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
>>without taking its lock. A concurrent munmap() or whole-VMA
>>MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the source
>>VMA from its anon_vma, leaving a restored mapping behind. The anon_vma
>>write lock taken by unlink_anon_vmas() waits for reclaim to finish, but
>>does not repeat the skipped page-table walk. Once the remaining VMA
>>links are removed, the folio's positive mapcount no longer guarantees a
>>live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
>>unprivileged user reproduces a KASAN use-after-free in
>>folio_lock_anon_vma_read().
>>
>>Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
>>the discard can still fail. Concurrent unmap and move operations then
>>have to synchronize on the PMD lock instead of skipping the mapping.
>>Clear the invalidated PMD only after the dirty and reference checks have
>>succeeded, before removing the rmap and withdrawing the deposited page
>>table. The full invalidation retains the TLB flush required for the
>>dirty and GUP-fast checks.
>>
>>Signed-off-by: Kyle Zeng <kylebot@openai.com>
>>Signed-off-by: Zi Yan <ziy@nvidia.com>
>>To: Andrew Morton <akpm@linux-foundation.org>
>>To: David Hildenbrand <david@kernel.org>
>>To: Lance Yang <lance.yang@linux.dev>
>>Cc: Zi Yan <ziy@nvidia.com>
>>Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>Cc: "Liam R. Howlett" <liam@infradead.org>
>>Cc: Nico Pache <nico.pache@linux.dev>
>>Cc: Ryan Roberts <ryan.roberts@arm.com>
>>Cc: Dev Jain <dev.jain@arm.com>
>>Cc: Barry Song <baohua@kernel.org>
>>Cc: Usama Arif <usama.arif@linux.dev>
>>Cc: Kiryl Shutsemau <kas@kernel.org>
>>Cc: Jason Gunthorpe <jgg@nvidia.com>
>>Cc: John Hubbard <jhubbard@nvidia.com>
>>Cc: Peter Xu <peterx@redhat.com>
>>Cc: linux-mm@kvack.org
>>Cc: linux-kernel@vger.kernel.org
>>---
>> mm/huge_memory.c | 5 +++--
>> 1 file changed, 3 insertions(+), 2 deletions(-)
>>
>>diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>index 716bcf6873656..72322bb86ff4f 100644
>>--- a/mm/huge_memory.c
>>+++ b/mm/huge_memory.c
>>@@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
>> 		return false;
>> 	}
>> 
>>-	orig_pmd = pmdp_huge_clear_flush(vma, addr, pmdp);
>>+	orig_pmd = pmdp_invalidate(vma, addr, pmdp);

Ouch ... Sashiko has a point on flush_cache_range() in patch #08 [1].

Just like set_pmd_migration_entry(), we should call flush_cache_range()
before pmdp_invalidate() in __discard_anon_folio_pmd_locked() so caches
get flushed while the mapping is still valid (on archs where it isn't a
no-op) ...

Something like:

-	orig_pmd = pmdp_huge_clear_flush(vma, addr, pmdp);
+	flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE);
+	orig_pmd = pmdp_invalidate(vma, addr, pmdp);

[1] https://lore.kernel.org/all/sashiko-outbox-251076@kernel.org/

>> 
>> 	/*
>> 	 * Syncing against concurrent GUP-fast:
>>-	 * - clear PMD; barrier; read refcount
>>+	 * - invalidate PMD; barrier; read refcount
>> 	 * - inc refcount; barrier; read PMD
>> 	 */
>> 	smp_mb();
>>@@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
>> 		return false;
>> 	}
>> 
>>+	pmdp_huge_get_and_clear(mm, addr, pmdp);
>
>Right. Clearing the PMD while we could still bail out was kinda asking for
>trouble without mmap_lock (that one's on me ...) ;) Thanks!
>
>I would assume the arch issues Sashiko flagged [1] aren't hard to fix :P
>
>Invalidate first, then clear once we're sure. That's how it should work
>anyway.
>
>[1] https://lore.kernel.org/all/sashiko-outbox-251076@kernel.org/
>
>Reviewed-by: Lance Yang <lance.yang@linux.dev>
>

