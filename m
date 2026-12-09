Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7534F606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 00:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iZdVn4su
Received: by kanga.kvack.org (Postfix)
	id 05CDA6B00EF; Tue,  8 Dec 2026 19:37:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00E7C6B05B0; Tue,  8 Dec 2026 19:37:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8CD66B05B1; Tue,  8 Dec 2026 19:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 736326B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:37:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E6D37A7843
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:37:16 +0000 (UTC)
X-FDA: 85522580472.05.1CFA1D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 24008180006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:37:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=iZdVn4su;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796776635;
	b=tn0uHpJp0fZDOJRSX3qeWBaQPNK2hpgTMmeCrJiRhWbaQdQ2xyuGQVyOCW9djWu/sKd8lh
	CHO4qIKkBzzEQ+w5p63wd5LBklaonokZ8JO/oSFy//Y1teUSoJgvvQD2P3HO+T+63iRUke
	6RKlAfMKAUmCYgOugWcMjU81QNq2fgM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796776635;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KxRa0pCK6xEE9y71VzZUmsV2smTYOM/MK2csQ/5y6MM=;
	b=71269ei5SFjjl/lFq1RWYS2YZ+e7nQJHYWfTFlJpLpq/oJD2ugYJKYIAWWg3B6CgASKliT
	E+wSjVFqPvCnmvLWDHiRsXFgG4bpE1Blo8T91NPd4+lzt47KfseaCJO1gO8wClFREp9o1f
	AbSwjHFavhirwxxP2On6pNmsnWiEQA4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=iZdVn4su;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7572A60E1B;
	Wed,  9 Dec 2026 00:37:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF821F0092B;
	Wed,  9 Dec 2026 00:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796776634;
	bh=KxRa0pCK6xEE9y71VzZUmsV2smTYOM/MK2csQ/5y6MM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iZdVn4suEHjhjN+VNbIoheeV2o+KXW+hk+fF5kmjqNbZTRx3eHFoxzC3KMLldwlIP
	 Ne5GmzJtBXkPUUg2XwT6Y5fMHdlQpthLTkrqzoLDLeiZBfBO2q7Ggjm8mHbWTQBpr+
	 9QD1FC34sahjvqOcnpFiWKY2h0/Z1TWZa6ntBYhs=
Date: Tue, 8 Dec 2026 16:37:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Enze Li <enze.li@linux.dev>
Cc: muchun.song@linux.dev, osalvador@suse.de, david@kernel.org,
 linux-mm@kvack.org, Enze Li <lienze@kylinos.cn>
Subject: Re: [PATCH v2] mm/hugetlb: use account_new_hugetlb_folio() in
 add_hugetlb_folio()
Message-Id: <20261208163713.224fbc6c28005e3de8d6bb93@linux-foundation.org>
In-Reply-To: <20261128133954.87349-1-enze.li@linux.dev>
References: <20261128133954.87349-1-enze.li@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 24008180006
X-Rspam-User:
X-Stat-Signature: j4gques4soy7jpjpqakuxh9sgqur4cbw
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796776634-261581
X-HE-Meta: U2FsdGVkX19wsuxxomC6d92lERpDL7wW0cOfyzw8/YfbDuonqHW5M+wmoQSkfXMVnmon3qP8E9xL90CzTI4wBngYkwyts7xTn7SIb5PctRuRz8ABiHr9YT1kTF9H8SSl9ZDMdOowuFwe5RJqRUzqCrHcHjVTEtBJFqOuGI5THodWZ90i/BnvKCaOkn61r6TOPGAA8gcfh4b8WtO7SKDjMEVGtWPjD9JLmH2ZSATWxaMqcrJmVvQuhYWq3FvbG3Lf2nvF1YyX4FdjqOrhcvSxBitEoXk9qaoOMTYZPvFuujcAkf367q58Uef1ug9i0aobb5nK7Z6Qd/QPNIh3a5wrnSfvFsu1pFmxAo3ZqjW1f1lnk4GPcb+Xp7lKooNmQElS9KxY1OP3D8shJTBgoauXVoe7y43nT6bzSYx6JoJXYqRVUmcn4Pg/tEH21M4g0fNJi3TBqEXhaBHHW694aaTDRZDxyjer5FsD+YLKDPJbhKX1339iPTyG6Q/uxkD5/4U6c0otCsBuURdYlw82QwWnSPW7FPF6E8V2E6phaoFJe74gNk1113P6i5xZPr7Hh6+5TZmNJ4PsZf0WKwPJJ8upBzEbxYsRKBaEfLpFr8BfkjqZ9lSPYGfkELf8KUSN6nzNa3I2bfUfjAmhEHLAMUofwPy9Rk1aozXxBBF01/kX5D8tqmnNTjZ7kZk6vbyhjnO4dbZ+gX2ObtHCGbhS394dkhZPo3WGChJDJeFua/cBcYMfYX4IwvVIH1l4YNBUZZiUeusAIHBpyZa+kX0ne2AvheGR3ckdevzk5jD6DX+iNGKwlRgb28btUb+f6BzojDKDMAPLLplo+1GtK6RorwLan9p10p7z3xY0BqQTJfW2SLT7OKIT29UA/FAHy3V/AUWOlfv/z/tirQJrMu3vWQ65y95XE+gj5RoWVSTqhJIGKvOwiz+tpq6C8v+DLv1LdUcfutXwUH8btZzgC159mF9
 4l/RHQDk
 KoO/NJAujkgSQDB+1XdpTwWzKm9mKNxMatWCADrA49UGFhpJ2bCOpkjIirOZ6OQ5NGCnTonL5Kgd40DJqjYMsyrXiE8yS2Ohu8tWBDqRzCS/rB+4iXE+6gko8wU+n+StnqmhCaFWpAn0ftK3e+CD9db9sl0FdJjnpxc0rf2mOWt6yn0sbj3eDkttjmqJyzx6POwUwV20BtUvsae72MPd8F67rzhkSD2JW6Ep2sxkGsOnQUoqYmQexy/4qAAjJpbkjGWhJ8qE1fOfOM9093s9yuCJAsVNBvUpDy+CJHwSakuRJ+SsM+ni/BOHw55VCu24inK6spMrMehnqEjUg/dTZ8ml1eEfbpbrstky/g5AI0bYU579AMbJeJq3dDgzzAcKXooPjh4aU2THz70v6Xx4zBxidCYwm21j7/iKpCNktc3TAP1AM5lcNbDChH7SY1PZej18BVt2+zFOequb8ntJE1sMkdIu2BFP2vmoxpRiI3W5dnfrg+aV0wURDnM7/l99XPgRjQesX8uMWa0D/oi7OMaeL2q2MdaV4FvLoHPvAv9Qw1p9/g75spebayxS3ZU7PdpOTGh3HV+VzNJ+8n9Ip/maIf0ZzUEfbL9LUeQyWQUFk0zQ4PXszTqCcZvcab6hkuZ3Dps++luVgHJQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 21:39:54 +0800 Enze Li <enze.li@linux.dev> wrote:

> From: Enze Li <lienze@kylinos.cn>
> 
> Every other place that accounts a new huge page already calls
> account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one
> out, still open-coding the same two increments.  Swap it over.
> 
> The helper is defined further down the file, so add a forward
> declaration for it.
> 
> No functional change intended.
> 
> Reviewed-by: Muchun Song <muchun.song@linux.dev>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Thanks.

> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -142,6 +142,7 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
>  				unsigned long end, struct folio *folio,
>  				zap_flags_t zap_flags);
>  static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
> +static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio);
>  
>  static inline bool subpool_is_free(struct hugepage_subpool *spool)
>  {

I think it's better to just move the function when it makes sense to do
so, So I queued the below.  It also zaps that redundant comment while
in there.



From: Enze Li <lienze@kylinos.cn>
Subject: mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
Date: Sat, 28 Nov 2026 21:39:54 +0800

Every other place that accounts a new huge page already calls
account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one out,
still open-coding the same two increments.  Swap it over.

No functional change intended.

Link: https://patch.msgid.link/20261128133954.87349-1-enze.li@linux.dev
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |   32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio
+++ a/mm/hugetlb.c
@@ -1251,6 +1251,19 @@ bool __vma_private_lock(struct vm_area_s
 		is_vma_resv_set(vma, HPAGE_RESV_OWNER);
 }
 
+static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio)
+{
+	const int nid = folio_nid(folio);
+
+	lockdep_assert_held(&hugetlb_lock);
+	h->nr_huge_pages++;
+	h->nr_huge_pages_node[nid]++;
+	if (folio_test_hugetlb_temporary(folio)) {
+		h->temporary_huge_pages++;
+		h->temporary_huge_pages_node[nid]++;
+	}
+}
+
 void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 {
 	VM_WARN_ON_ONCE_VMA(!vma_is_hugetlb(vma), vma);
@@ -1532,8 +1545,7 @@ void add_hugetlb_folio(struct hstate *h,
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
+	account_new_hugetlb_folio(h, folio);
 
 	if (adjust_surplus) {
 		h->surplus_huge_pages++;
@@ -1902,22 +1914,6 @@ void free_huge_folio(struct folio *folio
 		kfree(spool);
 }
 
-/*
- * Must be called with the hugetlb lock held
- */
-static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio)
-{
-	const int nid = folio_nid(folio);
-
-	lockdep_assert_held(&hugetlb_lock);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
-	if (folio_test_hugetlb_temporary(folio)) {
-		h->temporary_huge_pages++;
-		h->temporary_huge_pages_node[nid]++;
-	}
-}
-
 void init_new_hugetlb_folio(struct folio *folio)
 {
 	__folio_set_hugetlb(folio);
_


