Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F123606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiZU+YPc
Received: by kanga.kvack.org (Postfix)
	id 49F0D6B05D0; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 455656B05D1; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EFFF6B05D1; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0C02E6B05CF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 00179140C4E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:43 +0000 (UTC)
X-FDA: 85601679366.29.B64D385
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5AFCA40012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:42 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XiZU+YPc;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659942;
	b=DaReWUX1Txme6LOJhx3qSz1sRVKaZc4rbpl8DwuoTgMcvY0GRhcynDIrFSEsMvnHPexiU/
	qd0R75uUlyNg0GaZdIFqeODkgA+lulqaD5YzW9GNxMPVc3hf+IHLatQWOCw0EADnuxuRXq
	j7IOhB6COba9qYfuczV7WNfMG6dyndg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PSyh/zCZ7NDa+9Tm71R/DG0twT4iE/7n7DwE0G5u58w=;
	b=uw67a+6nUPtZgEelXI5MZVNjlF9LUD6RDsRnEiKcYgVRVItqNAEAQFcCCLuIBIZHzwrZiY
	Ih5seXjBKwVI8sXm4jdzXiYwZEc2Y+7oX+RZGRs+6S8EYgzDbB2Kv6My3dwQQNVkP/3bsc
	al/313w5fzpIOzqU3Ph+aRrOGR0LQEM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XiZU+YPc;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEB49612DA;
	Wed, 30 Dec 2026 19:45:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E500D1F000DB;
	Wed, 30 Dec 2026 19:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659941;
	bh=PSyh/zCZ7NDa+9Tm71R/DG0twT4iE/7n7DwE0G5u58w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XiZU+YPcNlVb5ARTMfRw4rQbCX5PXPbfCaVMbFRyRGVJ24DYHckwSoZXZsOMXaPwD
	 lYP7sQ/7GC7GGT8FNcu0tZ/WKk87OfRTAOyBijeG2C6d653x7HbWn6a/Ba6h0G3tri
	 hCKFO3iVliCTrJQKq0fa2ACwgHHRhoRlqUYpTgaYOF5TixfVGNvnwfMbZtLo9SrT5y
	 LSDaDhbyvm3qEbbuibiNVxOmOEAqDv3qcSdSA/naPWE0OV0hB3Qt5q/AUtNNZ4nwT9
	 srMmoqKPKjGN/ArFY8HfSK0LeqPFhifKmLdO85BOnbWQc89ulbjYKAQ9JFVHbaodIC
	 zqKjsR492GQig==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:30 +0200
Subject: [PATCH 16/39] mm/gup: make fault_in_writeable() static
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-16-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: tt8qnpuu89ryme1kdgotya5hxufrpuhw
X-Rspam-User:
X-Rspamd-Queue-Id: 5AFCA40012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659942-370713
X-HE-Meta: U2FsdGVkX1/sBZYr9aM0BScUdkSFYt2q8pxu1ET6Un1w+ZxcddfppDrSVau3zczzFIYSMk/+8CnnKXRB97Ok/WXg8snPbj5YV0+hJecmJ+t+uBQzbKcYNB+eV5Cdq3VdWWvOefkNW+vBv3xduO9PjZ7OsJl8kAgnN4guVR0oslrguVOReJD8BRYYd5IIwAjl8mggKjZApccK+yv0KgkUMa+PZ4s+w5Z40Q4QThQ5bCDnvtK4TmvADH2AnJTNX+4gjvWACSAzjeLH7CRLs6mAlWvf0wysxEN2KPnrW3ZCzFMhBhgEUDrGySAz4dWvtseBRccoaFkutNsqt1Lq39cKTlQHvF3OUKbT+oXThE6WwZ76FaQ2fBMXwMZZns+2toe/7MQ69JhKLzbuvyl1lNQrbht6bDqsPnKdhbObtpfhPpbEHflYibejh0GoVdEnIc/AJZ/qKcrMrs3EfrzZRrjCPqxfdkSywDwouV5cdqRmkDnmd2+CLGWEMkfvdqi8aHGXhnY4hISylJLUO0srELpSYNnlNXeOfROwfCnxRjmrleepcFjpPtnR6nv++JQYXBYycAvAtHcYl3dmWSm+yEoJCsOcO78T4eEOcBEqQogBBFzxwhWOUWUe38s0dCXoyndoUdkhoD2KMPRkWMlGY1wOaWlLNoVPiqU+Hr8ae7uY6Yr2cuwBt9DGw1rlEmUi7epsn+DitZPdb7q5vXaWYFdLP6l5T2mnZh++VZ3xMDIcjvuJf+IjXcW7f8/sJdvTi2oLLgcgvBsjVkfogJlQLTAlfPh/Ik4gYAOYS2K2jTHdB2fPkXgKKp+l61inKQqGoyEs3v9VliyGWMutYSFgDfQV7fXv+FZk1IgxjOrsvD8TsF7RF9bP003qz7572eL+wm2nOgi6ma3rqY9j2V334AFhpUChHTE/3fedPPPwqbiHThsikJq2UfH6GKGa8V3VyDi4jShhztzNlx6cbImSR6i
 tuHKbsQ9
 5ImBnUiQLEa3qtO7FIta4xG2iWdDA2HWqjxNQNNaQxYFTE5p7LrUAHDnCHyhmwYy1w/50DNFLJqmvYNAnz74EQLJgbY6TmE3IVA5bKSa7awRKKCWFAe5NCn/5zZdtKbbUJ9f8EjKZ4qgFtRu1VMHOTpRujC/cWtrP0LOZiyl4b5/M4rmFeLQTTphoWYYQ3lInXON7JeeImnq5f8fEhuwrCt5XfG1FjldBIRF5tmOYkTxwBmYNgc7V0uAOQtrkZwNWXOIbZuEwwhcr6oTkjlL83T3APehstrZjTZ2KlU0lchjJ4djV9VB/Z4gFdcJDVcuozWGG3VimG0eu/JoJlvYSTD0pac/D2lfPD+BrsOePNYlpGy9t6yZP/PZvjIbuN0lFHajOqq307hjLN4F9zLoKpVpgoW5pjVSpwwQ6mJA4nP9yI5UgKeD1OXCphU23RCtnr4W2QJ4BQlSCLWoF2bbYe1isUzRD9JNHBs4rHb6P/rgopK5tnerPXdOGZszGQHCrtyFzMTFVLEQ0kuhlZqntbSvz5xHKk6gLdFySi6HbLrMASEdm+1cAoWlWhpnBZpe12L/vt8R5W+qdopr9vSKKLlYxNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit f2c61db29f277 ("Remove bcachefs core code") removed the last
modular user of fault_in_writeable().

Its only caller now is fault_in_subpage_writeable() in mm/gup.c.

Make fault_in_writeable() static and remove its export and public
declaration.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/pagemap.h | 1 -
 mm/gup.c                | 3 +--
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index ce9e56454bbf9..725be392781dd 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1282,7 +1282,6 @@ int folio_wait_private_2_killable(struct folio *folio);
 /*
  * Fault in userspace address range.
  */
-size_t fault_in_writeable(char __user *uaddr, size_t size);
 size_t fault_in_subpage_writeable(char __user *uaddr, size_t size);
 size_t fault_in_safe_writeable(const char __user *uaddr, size_t size);
 size_t fault_in_readable(const char __user *uaddr, size_t size);
diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a397..841c300b7d200 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2157,7 +2157,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
  * Returns the number of bytes not faulted in (like copy_to_user() and
  * copy_from_user()).
  */
-size_t fault_in_writeable(char __user *uaddr, size_t size)
+static size_t fault_in_writeable(char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
 	unsigned long end, cur;
@@ -2181,7 +2181,6 @@ size_t fault_in_writeable(char __user *uaddr, size_t size)
 		return size - (cur - start);
 	return 0;
 }
-EXPORT_SYMBOL(fault_in_writeable);
 
 /**
  * fault_in_subpage_writeable - fault in an address range for writing

-- 
2.53.0


