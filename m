Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE13C606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 05:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnovPeVG
Received: by kanga.kvack.org (Postfix)
	id CFC5F6B05B2; Wed, 23 Dec 2026 00:40:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAE7D6B05B3; Wed, 23 Dec 2026 00:40:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9B996B05B4; Wed, 23 Dec 2026 00:40:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4A0836B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:40:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B2FDE1A0618
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:40:00 +0000 (UTC)
X-FDA: 85574146560.19.6A716FB
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0DB3A180013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:39:58 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AnovPeVG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3rV4rawwKCHgvdajsajheWjcckkcha.Ykihejqt-iigrWYg.knc@flex--zhenwenliang.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3rV4rawwKCHgvdajsajheWjcckkcha.Ykihejqt-iigrWYg.knc@flex--zhenwenliang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798004399;
	b=VDZOACsm7/frq7CdR8hKMT58FJ6ecsERWlo3k5cWGy14JqYQQ9mc/2bnJ/wCkMtC2MeJV7
	K3qYSbdQoSVKLeIq2zbQaXV3jcfBafeEuDwIcBz138cB5UBK4rYI6BMx1Uma+yDh55l1tU
	DFmkk8DLQb2h0fwDLtJ+74YUdqLWLP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798004399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=jz2k18ZEBP8C4Y0GIR8zB/czB6Su7ptZ2RbpB6nS4qA=;
	b=XW7qL0tRBJo97GwJhfHx2a2nM5mneo+TiUYzuaIl0VW+vyJrRCou/MNegeZwkV/WwkVqg+
	BzKRIDqCkqHOnxgCzMARNkCIunnAHvj0Y5UPE+vkkz/zbLzf3FQrY3slinTD6FZIkZvRoZ
	MTF5088kPKBI3kMhlJCf36/l1pTdHhg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AnovPeVG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 3rV4rawwKCHgvdajsajheWjcckkcha.Ykihejqt-iigrWYg.knc@flex--zhenwenliang.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3rV4rawwKCHgvdajsajheWjcckkcha.Ykihejqt-iigrWYg.knc@flex--zhenwenliang.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e778acdbc6so1540463b6e.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798004397; x=1798609197; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jz2k18ZEBP8C4Y0GIR8zB/czB6Su7ptZ2RbpB6nS4qA=;
        b=AnovPeVGb7TIsk8AxYLHh8mviqngfWeXlf3X2r0CyuO245iwt1djOKvzGANJuxYc5l
         C2rj3TTj3VomBe1Su0wO7Fvm2kU8AhGHGkBtfcsjihGC+sdwWCkPZf++CI7cQbGhyIik
         vhfTXZqG0fM/QCs1liY7U1kzcxCTD9zFUKJwbAGRaLim7dFAvsFrrZZYyHUt19sqAMuJ
         a5kzLtaIIp8eZ43Bj/qzp8ka+rk06Zm1keDkQ/tXhyD8D9ZXPNw41bQBA/gxDZb6zkzK
         98pOD4OOl4UH+ifG1a8XIKIDdhxdzmqky/rdNMlpBIzMkvzB+ZrvASFOfKVl2btqdIdV
         ux1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004397; x=1798609197;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jz2k18ZEBP8C4Y0GIR8zB/czB6Su7ptZ2RbpB6nS4qA=;
        b=C7NBFEwSXyLCpMyvPBaPTSmhtlO+6cXQnqTzeY6yAKhZt7fLF86bJ+IYtkg1hpOlD/
         4jE4Lq7VEaVHRATdBDR01/BQs9PApFuxp9+hix3q5XOb6z16+ZkjKensj1Rj2EZO5l2/
         n39UvumNrsB+ZVOU3sMuWWMdoOZB3Z6Qr6hKcDn3quPZvg/hTPRHKE/Ozwt0hceKl86b
         G45k6qVK/brUUvT/IoKMByzYAqfqu1DL6pEYfJXVBsQpxgh10G6t8W4kfCiQ2c+Vg3GO
         q+w42n3IoSaIKrBoK6Mx9BQB9hTQRpVz8lx8E/9fOCtJPEu0RIb6i8oR4gFyrRfi3cpH
         grpw==
X-Forwarded-Encrypted: i=1; AL+hErHoRB8ot+FMTSq0GXx/vNvK8YxvXcHve2x6N3vRgemvzXPkahV9rvNNok6HUIUMoT83C/WzjsOApw==@kvack.org
X-Gm-Message-State: AB4q+uFm8C+qtrhZGVDtSbrf8zLM2PHRIyqQ5IGfY5qHYV8f0qgyvKSd
	p+9CZJpO8r1SCe3CoZEsJm0VMSceEzH+8+RLjYpvWgoGiF0nmvS8KqDhcHii9HnUjoUjTrGtc7f
	SvR2VqZjZ4iD/RaRPJ0nUHqdtSa8xHA==
X-Received: from iozh5.prod.google.com ([2002:a05:6602:8c5:b0:9ee:36c6:871d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1302:b0:57f:c90:bbbf with SMTP id 5614622812f47-589a451eef4mr3773547b6e.34.1798004397435;
 Tue, 22 Dec 2026 21:39:57 -0800 (PST)
Date: Wed, 23 Dec 2026 05:39:56 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223053956.168184-1-zhenwenliang@google.com>
Subject: [PATCH] mm/hugetlb: mark boot-time gigantic folios as not tagged
From: Zhenwen Liang <zhenwenliang@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	David Hildenbrand <david@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 7jcresfmz7i555jruubu9i4k1fi1t6qr
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0DB3A180013
X-HE-Tag: 1798004398-834730
X-HE-Meta: U2FsdGVkX1/RkWwvnFsAqWtgGVUHJwi7Y8QY/rvTKq34PhALO01GlCE39BuvTJl5q4R5jwDpWwSvSYbhNPnpUL8ld7Ps7GIipoTq6FQznvDK5OC9/Hsm8POICOazTGv80sADhbYDH9udt5yz1Sd0iDa2jbtyZ5DBmqOZ0YfZYocVFHsuADUOONXXJRWqq6iPyF12ORuxKjbJgtfXUqHz8YRgiYuFGn9iIsyhnPEt2+F0AIuSMh5lfGPgMSwwPvRo70eSszYQo1gSp/1o2evD1KeoNKAAVcegr/qPDmO9ZdbOJ4i10If9cztujttJ3e+74VSBHqrYk1VEEdWEGA+vdb4b2HWpKx68UgiaoXJHhX/xAHil6BZLb63Co4UPzgLjy6XWnFY+R0nyvgM4Bwlzeg7mmsKbTeHa3gmkz+hzt87WWCP3ldp7jBA7Clz9VgsZylJJ+ZydqtrkgcDI32OeeHd7bJ8bWhBazSqc2ehFRprHNy7JfwwPc9WupkgGyltJPmfPj9rpCgoPEFLyN6Gtxy3kL8Jvd83gKlbX+o75x82SaxQDQytkDSB30brCX8sGfkJmDGbWLZ54Uor4yITe8XeZeQ8ZTB59s8RLC+Bbpyiem8EhQ0oCXqUAyKCt7IJIyTdku+jQiJEMhJpxGB9Sa42JeU5w3wbL+WVQTVOgWK/3OjYqMiAsxelJaSdO6MJlfv/kGqUWKX/C0yBst0wCuOM9piMEyEFWJGikijysBiXa+bKaWQlBBtUmjsIM0Q/ghVwNvOPuI3bMA36Y4W/g0QDwdJlDXv5g0ofP3aM6jdUv8vJjuXggmE+jggLABVIxQwDAJiJTeOLEosYRCpiwwOkatiOVwamQUyabvZhZl5J0L8bKcwe3U5YFxYP6cAlL7k6UtoHicpiGFVT2MitiQEWautNOdqC+Tjog6InCJqOC0BIpZ8fQS0eyZpgdlSw/wDuCes1iN7O+xATDFmb
 COABMIvU
 Qo3p6CuimSbuf/wLCG/AnSz0K1rZrwFNFK3E5Zhpl1WprVB4fVBFNU0sg8aMQv8mvYIhr+223xhtuP5d1uJarldcPZo7P1/kTqdUaAwQCyLEX1vawffJpt9/000G8g5kJjcW3sbiFj+vQ8tfPiuP5Cn+9++okhPhQkWUtWhgRbcINXC6QySWCJMKQk3m8mGFoRGFSZPpj8DnOL0MSevNYWyck+cDf8CrIDWzZtyEQKxa/i0lH0dQA2lDkyLIS2skwIu3HZIHJGrR7/L0rwLthgXW/mL51JtULAAN7h9q7ma79U6cwRxLkwC3U6HIvTNoWFxXwEQj1XtmBQBb9WPP+2LQDJMEldPFeKb/LgxZr+CCLakhKhPYkB0Q7fHLh8xbs6ok3fD1UCoIoWJ+pp3lNG71dB9DgZtgOYRra2BI+3mgnRChiL9zedJtD+/seXJTjDdvZaMZHKShV9NCUqUbuYWczWOU4d8WSGH49LdEK3ih+tBcRYf+yyEBoa6FdqN/dOVu0MUgBWxHQDV040nlCi4/XQBh6ztHizU64pbuKe/u4jM6dmILlnemlD2CIvWlGrhZidU0OiY+SFiDCOJdWHVn5N3sbcvRD46A5UNZpgI501OmCJReXPCiW7/TFEwZYhPkKMhFOVL2RigFdI/Jn2kHDagD3H5Jk62cWABZ7wm2UQyfUbJLeHtahyrbe8eUbKKffAXIO/bzJD6ltUPpRTg9UT2BOdauFvBfRzj77MaD9D3+z53TDpVQSF/7xVcPKkq/HLZerjqny/hJHXilP2tnaXciRuiUxlN0aZpL5C8sYbLHvoH8T0ZmO9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gigantic folios reserved from memblock at boot never come from the page
allocator, so their allocation tag references are never set. With
CONFIG_MEM_ALLOC_PROFILING_DEBUG, freeing such a folio warns "alloc_tag
was not set" in pgalloc_tag_sub(), and demoting it warns in
pgalloc_tag_split() and again when the smaller folios are freed.

Clear the tag reference of boot-time gigantic folios, as
__free_pages_core() and init_cma_reserved_pageblock() do for other
never-allocated pages, and clear it on each new folio when demote
splits an untagged folio. CONFIG_MEM_ALLOC_PROFILING_DEBUG enables
early page_ext, so the clear takes effect.

Reproduced on next-20261217 with hugepagesz=1G hugepages=2: shrinking
the 1G pool, and demoting a 1G folio and freeing the 2M pool, warn;
with this patch neither does.

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: dcfe378c81f7 ("lib: introduce support for page allocation tagging")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Tested in page_ext mode only; the compressed tag mode was not exercised.

 mm/hugetlb.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da0..639a0df 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3474,6 +3474,8 @@ static void __init gather_bootmem_prealloc_node(unsigned long nid)
 		VM_BUG_ON(!hstate_is_gigantic(h));
 		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
+		/* pages were never allocated from buddy */
+		clear_page_tag_ref(page);
 
 		section_set_compound_order_range(pfn, nr_pages, 0);
 
@@ -4105,7 +4107,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 
 	list_for_each_entry_safe(folio, next, src_list, lru) {
 		int i;
-		bool cma;
+		bool cma, untagged;
 
 		if (folio_test_vmemmap_optimized(folio))
 			continue;
@@ -4114,6 +4116,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 
 		list_del(&folio->lru);
 
+		untagged = !pgalloc_tag_get(&folio->page);
 		split_page_owner(&folio->page, huge_page_order(src), huge_page_order(dst));
 		pgalloc_tag_split(folio, huge_page_order(src), huge_page_order(dst));
 
@@ -4124,6 +4127,9 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 
 			clear_compound_head(page);
 			prep_compound_page(page, dst->order);
+			/* untagged folio: mark the new folios as untagged too */
+			if (untagged)
+				clear_page_tag_ref(page);
 
 			new_folio->mapping = NULL;
 			init_new_hugetlb_folio(new_folio);

