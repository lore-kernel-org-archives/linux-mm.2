Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE4AD606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPTNq12h
Received: by kanga.kvack.org (Postfix)
	id AFB846B05E6; Thu, 17 Dec 2026 13:15:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAB326B05E7; Thu, 17 Dec 2026 13:15:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 972CE6B05E8; Thu, 17 Dec 2026 13:15:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 70EBC6B05E6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:15:12 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F009B803FB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:15:11 +0000 (UTC)
X-FDA: 85554276822.06.9CD29FB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2BC9720015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:15:09 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jPTNq12h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531310;
	b=G+LPS/4gz6TlieIVV35txjVfPt0dbgCR+eA3Yt57O9zDtaDy707TAe2WxhWkBOAgXRmMzf
	U9d7NmnVcaCpT6fj2eLr3R9TjCo2pyPDhsKcDTNyQj29sKjNZ7GpYiru9O+9vIM6tATBLW
	r8TK1gC5D1/3PSwSmG36PuAPGazZAKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0GmAm13s7nfWabQhpdGsrWu45q/Z4A2C1VncLpfHRds=;
	b=QeVlOBEemA40/zYZP5FjyNheaaJ1N5zu0w2/8YMw/EUUsSzgXqAGZxvKFauA5wfruiL5XJ
	cXkGerC33EFz5RW6Th0+XB29tZa3jBoIwV8IYz0b/FJ6Bo5VOH4NICHscFhdTpv4OjNUiq
	1mlBlYpF/IvHqp5CJJEM/uhNY92f3bM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jPTNq12h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4DDA6404E7;
	Thu, 17 Dec 2026 18:14:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38EE31F000DB;
	Thu, 17 Dec 2026 18:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531279;
	bh=0GmAm13s7nfWabQhpdGsrWu45q/Z4A2C1VncLpfHRds=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jPTNq12h2lMYDEY255KrSKakcwkci4PrfH5MGCrAyfIsvM2jQOAJxBpRBNGVpXFxA
	 mwYKO5CUAibP/KsZhkv2EWgAwYxArwTe6Uyt128Mei9TRAmfqLl6qIAt1j/tT/Fr8Z
	 TUkgYm130XqcguVCcErKYDxqNAnCxXU/OW+bdUwYImM+X5VO/RB1P/sqOUn6NGfVk9
	 GM4KsUnPbplR9/5BwvRFtTUVv2362im68ZaJGXxu8KaRGLRUrLjXqlVBu0x393pB4k
	 3wDmbz19PT2yRIU+mHw1igAT6HAYM8B8XKLXAhemuZENq+NMlG46J2f+ENulBdkrT+
	 urkMLWg98shcA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:16 +0000
Subject: [PATCH v2 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
 hugetlb page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Kvd8b+uAj0/pyTDvLwYzm3YnkTSx7qsSj2eM89SIf7A=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1Gpeqop+k034xuV8nFN22vJvIa1noh/IXjHl0/1/f
 9083lnyHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZiI03pGhuP7spPSf4oasxnP
 bVjIGr3cZfqxXyJt2SvmuRzva/srLcDw3/uYec3DaZftdz17LfPzYiPLPuna7PMtflqbUv8XrHw
 mxAYA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Queue-Id: 2BC9720015
X-Stat-Signature: 7t16ifqan75k7t5s4fkrcpsf6faz77dd
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797531309-269404
X-HE-Meta: U2FsdGVkX187MqJ0FQyV0KDuV4U2ABtMJtk0IAKw5bkz4xWjO4GyIIpMg+wjKnYpXrq5YhzuNiHka1OX9Pe8dTT03ENVKA3CehFSrqU18+mcRwtgmD18/pckuQlqPfxD4t4MuRFDvrfCCp/HRzQRL1JA8pM7fhZon7PxKU2T9n9VIawP0+Y7usgymkkrWryoH+SKItxt5ulQAFC5E1QjD+2sYunEoPd1XwUVPu3teLm1ZIwzNmRooQG9P/kYZIc8QfEnIehvziD1rYj9N9Eis+n85pjoExj/zIQxWO+dYO98MwcofwKueMX0G+6JM0Qvg9F9uOn11DRfgodLt5V0PAApmQIqUUIOYBez594IPkcwS8WmvnwsjJ7ZllubxW+CV7R5F6iSdgK24Bz41FTcMYqOQi4lpswpEqWNAw6dmJ7xtNIpT9zSAuyb1AAqg9pYIKh5BAMgNTK68g76MPlYz+3Rfbz/lF7UtSGAA+NYDbuMNkRpdeWOoS1labTK9en3iju4Q7jkaBiARVer2JKP5RIElqFKTVshNCjL+3gPZQTX9cO8u4bs7JLFmQRQl6+efFz+mEZkVfb1qObnbgljxxX5fDUVO+/bmSWJoCrp0xwprhUc+dqGFnjx/puD/MF0QRGXx18r3KVk9EHZdy634y5naE3+1aV4+/1mAB2e2xQ9GUGe74EXJxJilivKeMcgjjG30M+YG4PbB06rIlW0jFVS9mDvNpMkdez9lFYAb+mDfCw0wUCZ7/E0U104LqF9843cMFvRtaGpOSIDsyuttGi3e/OkmJ2CGLGgSgXimQWWFqVkk5/cE4u7t3okaG8w4b05+fGuLfwJ7u6FEtFziaF8s35o9bjO7clVuk+eaZmqFcI3bQVSgMX1S/I+HYndd7n4B22Utx45sMMBzvQhw6vN2EIFXIgj9ckkYo3M78jha62zmc1h7U9sykFH8ZGN0LeHYKHGe8jtBrWSz0Y
 F4rrwCqa
 5pbmIzfYuHaIu83fJxQsKj1QKRIxL5sFVYOmkTm/RIx2wRfo9knr9MacmRlA4Ig9nR8qgNhU7+nQHUcIqksWoCz4feZa+Cwg5+VVZnEHDgRCwnirzlzyyhuBlWCoTLtDB7pm4ne1u6+LEhRUfOWa4tw2n4eAz5nWFXikHyaoDlHQofMNXvMXT4QDPKLhjMahCW1wZrX3m7KFiXlINaXWMR9+IBMxXqqlMTXIfnyrFWZFVoD/7OXJF3E+cOK4y0P/twUNhMcK+uLOrhz/YodXnXTtCxID//EUzpmBW1Q3AdLfskzIb5vLGnZafbkPW128PYoHVyvxcRhMWWIQJqP6i6U4z0LqcyB/YpzjVVBEhRuzVv37Ttoviu+BcuLeaEc5AnAQr2zQjyQeh+2dUVfmHL1DtP/q6gtkqb5VLs/KmJc7rhFtc6ps3qB3aqnX520yresJCs/SfZTiC6a9vKLLxsW3E2R0hjzpj3FvUyQd4z7A8xDpzmxRDL31J0Z2frgbaKRKSygjVLAqvgHKp3GQDnX5oaHG6XDZWiJNt3jyODnBO5YQK7FjDPaSVxqARzYiMLEyen/phcycOKtLm78MG8+PsVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
pages cause a bit of a headache in do_pagemap_scan().

This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
and if a written hugetlb page does not fit within the remaining
max_pages budget (i.e. a partial hugetlb page), it skips the range by
resetting walk_end to the start of the page.

However, when it does this, it still returns 0, so the walk continues.

Subsequent smaller entries may still fit, meaning that pages beyond
walk_end are reported and write-protected, and walk_end may then be
overwritten such that the hugetlb page is skipped altogether.

Fix this by returning -ENOSPC to stop the walk.

Since the range was reset, do_pagemap_scan() would then retry from the
same hugetlb page indefinitely.

To avoid this, introduce a stop field in struct pagemap_scan_private, set
it at this point, and terminate the loop there, if set.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index e3d894ed2b91..3c44997b0644 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -2318,6 +2318,7 @@ struct pagemap_scan_private {
 	struct page_region *vec_buf;
 	unsigned long vec_buf_len, vec_buf_index, found_pages;
 	struct page_region __user *vec_out;
+	bool stop;
 };
 
 static unsigned long pagemap_page_category(struct pagemap_scan_private *p,
@@ -2896,7 +2897,8 @@ static int pagemap_scan_hugetlb_entry(pte_t *ptep, unsigned long hmask,
 		/* Partial HugeTLB page WP isn't possible. */
 		pagemap_scan_backout_range(p, start, end);
 		p->arg.walk_end = start;
-		ret = 0;
+		p->stop = true;
+		ret = -ENOSPC;
 		goto out_unlock;
 	}
 
@@ -3178,7 +3180,8 @@ static long do_pagemap_scan(struct mm_struct *mm, unsigned long uarg)
 		if (ret != -ENOSPC)
 			break;
 
-		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages)
+		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages ||
+		    p.stop)
 			break;
 	}
 

-- 
2.56.1


