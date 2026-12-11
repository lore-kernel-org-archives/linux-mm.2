Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C411606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nOKilt0e
Received: by kanga.kvack.org (Postfix)
	id 6797F6B05F9; Fri, 11 Dec 2026 14:45:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B57D6B05FB; Fri, 11 Dec 2026 14:45:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47D816B05FC; Fri, 11 Dec 2026 14:45:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 783666B05F9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:33 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9B296160B45
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:32 +0000 (UTC)
X-FDA: 85532731704.12.F74860C
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by imf22.hostedemail.com (Postfix) with ESMTP id C5B0CC000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nOKilt0e;
	spf=pass (imf22.hostedemail.com: domain of 32VIcawUKCFA7B6A0y66y3w.u64305CF-442Dsu2.69y@flex--ptosi.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=32VIcawUKCFA7B6A0y66y3w.u64305CF-442Dsu2.69y@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018330;
	b=x10WDcU1R7pAgHpKUBXDtdfw9OoebM/o/bCQKY6kAa3E/h2ivCZMIv7eAzmiiZsYt/FzwF
	I5Y6ULNbBsRzcKiMSjccgFBITlVQLU4+VnZRl53/OiWgIo0Dzy7Wnyv2Mipniab1E7T1RK
	B+hLzqxl1kPygWC+dq/oBa6q8l7ZleQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
	b=nv/pw1yMzXO8+nKpA1heyCQnO1+b8yPjCJ0SQC1SoX52I8cqijTEXcRLfk1DshdFz4JsLq
	gMBA/m/009VzYuZLVC8QvFyZkuGkotk3uHhXMih3dQ36m0T+/iIlXoGmVvqR9RdhdzT7D7
	NPLQpvslcwKTVuHeADYoOUqH1cV8fKI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nOKilt0e;
	spf=pass (imf22.hostedemail.com: domain of 32VIcawUKCFA7B6A0y66y3w.u64305CF-442Dsu2.69y@flex--ptosi.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=32VIcawUKCFA7B6A0y66y3w.u64305CF-442Dsu2.69y@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b706aec674so1200133a12.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018329; x=1797623129; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
        b=nOKilt0epamPPut7LyyAsCZCR3FiKAH3JmaxRaw06FIKtAPpqc+QzP1czOXQMjWGFL
         cde1S5ljDG2m+QOjcvfu0pIG+dccH4n3qRbRsZDs5T7cxHENv0TKcPaM62EF/HH6kjjK
         kpGOwdvAF4D7NP/OkDTkXYNolbUD41Z0pmbHDZBXGEz8wyOS8E5I6o5RjWY60obT71tB
         /DvaY7IskW1FrFNm9RVbE9WCi9Uq8dTwtPRMAInsodwyjwkG2kertO3If2ScZjexsUY0
         pTqCYJtFYPMbMOG+g51qsOmXsMEzg+vXR106NFaPw/YWDpDTFLO1miAReDl/AVRIxzcE
         6e1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018329; x=1797623129;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
        b=ndEK6Kjf6AFpWR9ZIXaYbFDkoEsSGOP/UvZKPqSTBAo/+rW5AEJV4GHL1RaaEfZk85
         tgkXC2PRbye4baGWHZK7ORs8sAcXe23t3WVaBbZHwU3TItUzTNNLvvM/ElH5sxW0ZU5Q
         NJ+IqR2CxVFJfW8RW3L1lWVIEFU2ockZ3fSSyekz0HaA4+VderBpTvZ1nenmxIWyE9cr
         Ykwfj1tEHBtWdadZRL99ERw75SydUNhb23vcdZiU3d4v1kUEw+L6YBJ9Y0IPTVt5c9Wi
         Byu7ljD892mTHg2hmXHJ+SlVAmLPhb8EgBFIeSTsn74YU4C9RJe+jqlSRfXuZ28373JI
         OZPg==
X-Forwarded-Encrypted: i=1; AL+hErGydxyRtR1fBWLWyy/YCGAx5LjPf0R75V8ow56/KYMCidfQ7eR1ehqYL0kSMbh3WKVkPgnSpgD3rg==@kvack.org
X-Gm-Message-State: AB4q+uHv90GPgCrdx3+TLmrmneedHv4O2oUzhncsjhKsmQ9FnBJvbnZj
	jB00U/utzAYCommcTfpvvL4c8LZshwGS1+zSsMez1KTACzggPK7tefvRkGWMRPiXNs3HTyjl7fS
	TSQ==
X-Received: from edgi3-n2.prod.google.com ([2002:a05:6402:a583:20b0:6bb:eae5:a95f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:3554:b0:6bb:3e3f:2cc5
 with SMTP id 4fb4d7f45d1cf-6c168f555bdmr2526752a12.3.1797018329140; Fri, 11
 Dec 2026 11:45:29 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:10 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-1-7503207c0d31@google.com>
Subject: [PATCH 1/4] mm: Pass gfp to user_alloc_needs_zeroing()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C5B0CC000F
X-Rspam-User:
X-Stat-Signature: 3tyr4g4eiufmgtu8s1t74jaem5df3a1o
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797018330-713893
X-HE-Meta: U2FsdGVkX1/7hWKeIyZAmy0A6IPJL8+hDlD/MbEEdS+8Ll3efu70kiETRAhXBfYeBS9Kt4ioWqpoQo9Hz3dJMO8n00QdOTcdDUFSId4PAWPUu+Fu5x5ugCuokqdGNLp5bC1TT+IHWFZJlw3ljJYUczoAgm85LFWIxbk5yE3lkRQO7LdUfl9cZuZrdGodVKRit6A9c3EBJYHF6wNcXW231sSuw/czuMhVNnJyZMHOX+t6j3gMUyBBZ/W1bNMnfR4UEj2qmKin0MncZEpYYa5zyqiQjY6angPOwHzsRSC5zE36C8D6vgP6nvtNizkbe4XG/LC2ekIsnQAZKssEJ82DnNKl2l+lcuVysM3UcS8MabXDdCki1HDY2uRjLUVSLNUiBIgVrga9p+CA23T8J/2x4qwvCnTs8tlc25tYPi0wxNCzDuSYesYNODfEp7mkZtyMJnqE9AiIfqHZKJW/k2zZGDaXLdfL4AUyMibfG4F+CMDN8+P+OF+AQiAwlfNsmkRTQJIg0ge6UubUZHoU/6h5YYqCwD+vPiApU0PctjSXt1zJB4D8ar/zGRJa86kDttUHaRfcGQIzW+n9LiZGVlCAazNNL9v6GUbIBNACWjAv+Xyhhi/esyBIe6sfKXJfu245lChrsiiLQj07jc8teE3Z+RqxGeVbQcVoWAMAZCbjskbeQAgIq2pPvnY8iDkOX1Z3+oGM5STSIZe3xzugtLoKGoabVBBz5tzKqI34t2xIFulRNx6Toek37jIZ9ZUGNI8Z/k8o39WELgHhVB2kFKswV74M43B22njKlU/chEqN2jtlJ3koyVVmJMkaXQRZvc551MJ6ioxQ/HRRkNJ2vRm+oTxtUlCG0Hmtn9gZuaJdZldVbXJgA1cJE/uHJwn3Kg96c718FgzG2DxSy8RU+pJPhaSx0WO3gYYzFYGY3arhJwXj6+zupSkVjVjPXgwBqIJca2d1BsuhZJazPCq2rnQ
 UHAVU884
 4le/NB9FAnsRilUb/dQdW5t8gwpshNfBobzxPc/eSX9a4q5Vx4N/fOTGeKYUnq0RQn7QRJlCKjE4M/StxD6i2z7asWWmWMjGMnnNaMocj8R2Mqto2QtdrOWKkh1WXenQAvLYxkvQICactIjala10ZrJT9a7TVoblKxQhXcxQHrrOCriOak+yLFbRGNnl/Ab9WZ275hyfhJ4TjoVZwf3EaemcgqHIm5IOY1lmeMob3BU47zdEIbQ1MRqPd3AKgg6WqY098nRDuBXZwCW4ssb6FQp/1sMJaV0Nn64s5Hx6/UMtpoqCEm1egPqRM5ht6LGJPUkhkxAL5swN4N6Umcvzb3uPuyvH60cJGplbxv0OP41GGU+0UIckV9nyBusApw1ZicZD/Z9TkiZU6kmlJ/bo3JywXJ4q6cxrlhKupdxVCse1kgCGIxqnq2Lb2YdUXB7fluolJViPU9iLv0LsVhtw+ISEI4QZHE4+H/wxH6cDVeTx4CLEO1IAUufZfqAwyqvHYhtO2G3LuSLAClICYntX4uT0ixOKCOTPGG7lFQR/FvyPoT5hT0hWTco5fAKMS2cfbgGfNISTWzFKua6Li7M4+inM0WcgracrcFYu8dZ0xGGMDSEboDQVUES2mGhKDLK4yBxQPI6lbGK5qFFQIwamyGWD9JG37kpGE3jnxft+5zymyIpTol3M4qXl3XjoCAk5RuC9PJ8Zp2Ipnyi3HlhYi4RgwjJYqnbVnohEfkxgIXTvwhVIPrlOKGvTIjb+lfJz2qK4dLzZeh4EVsAkzDsS7LPp68vt+pdpJ89Osrdd85D5JnMfDPEJ2OfuLyhpLNu0myttguMBiFj/qZiA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

user_alloc_needs_zeroing() controls whether user pages get zeroed and is
commonly called on pages that were just allocated. The allocator can
zero pages itself, in which case there is no need to zero them again.

Therefore, pass to it the GFP flags for the allocation it is being
called to evaluate, such that it can detect whenever the allocator
already zeroed the page and return false accordingly.

Note that it already covered the special case init_on_alloc=3D1, so this
only further extends this pattern. Architectures with aliasing caches
are not affected. It's also worth pointing out that the comments above
the calls to this helper from vma_alloc_anon_folio_pmd() and
alloc_anon_folio() were already describing what this change implements.

Update the callers, none of which currently allocates with __GFP_ZERO.

This enables the helper to adapt to future changes to the GFP flags.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/highmem.h | 5 +++--
 include/linux/mm.h      | 4 ++--
 mm/huge_memory.c        | 2 +-
 mm/memory.c             | 2 +-
 mm/shmem.c              | 5 ++++-
 5 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index c3240f70471d..17c3a588d619 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -321,9 +321,10 @@ struct folio *vma_alloc_zeroed_movable_folio(struct vm=
_area_struct *vma,
 				   unsigned long vaddr)
 {
 	struct folio *folio;
+	gfp_t gfp =3D GFP_HIGHUSER_MOVABLE;
=20
-	folio =3D vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
-	if (folio && user_alloc_needs_zeroing())
+	folio =3D vma_alloc_folio(gfp, 0, vma, vaddr);
+	if (folio && user_alloc_needs_zeroing(gfp))
 		clear_user_highpage(&folio->page, vaddr);
=20
 	return folio;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 5ed148df78c5..c7d4128102da 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5667,7 +5667,7 @@ static inline void mseal_mmap_page_zero(void) {}
  * user_alloc_needs_zeroing checks if a user folio from page allocator nee=
ds to
  * be zeroed or not.
  */
-static inline bool user_alloc_needs_zeroing(void)
+static inline bool user_alloc_needs_zeroing(gfp_t gfp)
 {
 	/*
 	 * for user folios, arch with cache aliasing requires cache flush and
@@ -5677,7 +5677,7 @@ static inline bool user_alloc_needs_zeroing(void)
 	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
 		return true;
=20
-	return !want_init_on_alloc(0) && !want_init_on_free();
+	return !want_init_on_alloc(gfp) && !want_init_on_free();
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c..5d3abfbbaa27 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1385,7 +1385,7 @@ static struct folio *vma_alloc_anon_folio_pmd(struct =
vm_area_struct *vma,
 	* make sure that the page corresponding to the faulting address will be
 	* hot in the cache after zeroing.
 	*/
-	if (user_alloc_needs_zeroing())
+	if (user_alloc_needs_zeroing(gfp))
 		folio_zero_user(folio, addr);
 	/*
 	 * The memory barrier inside __folio_mark_uptodate makes sure that
diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..19b689889455 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5519,7 +5519,7 @@ static struct folio *alloc_anon_folio(struct vm_fault=
 *vmf)
 		 * that the page corresponding to the faulting address
 		 * will be hot in the cache after zeroing.
 		 */
-		if (user_alloc_needs_zeroing())
+		if (user_alloc_needs_zeroing(gfp))
 			folio_zero_user(folio, vmf->address);
 		return folio;
 next:
diff --git a/mm/shmem.c b/mm/shmem.c
index 5f43bce205ff..09657868401d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2819,6 +2819,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 	struct folio *folio;
 	int error;
 	bool alloced;
+	gfp_t alloc_gfp;
 	unsigned long orders =3D 0;
=20
 	if (WARN_ON_ONCE(!shmem_mapping(inode->i_mapping)))
@@ -2904,6 +2905,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 			if (folio_test_pmd_mappable(folio))
 				count_vm_event(THP_FILE_ALLOC);
 			count_mthp_stat(folio_order(folio), MTHP_STAT_SHMEM_ALLOC);
+			alloc_gfp =3D huge_gfp;
 			goto alloced;
 		}
 		if (PTR_ERR(folio) =3D=3D -EEXIST)
@@ -2918,6 +2920,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 		folio =3D NULL;
 		goto unlock;
 	}
+	alloc_gfp =3D gfp;
=20
 alloced:
 	alloced =3D true;
@@ -2939,7 +2942,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 		long i, n =3D folio_nr_pages(folio);
=20
 		/* init_on_alloc already zeroed a new folio. */
-		if (!alloced || user_alloc_needs_zeroing()) {
+		if (!alloced || user_alloc_needs_zeroing(alloc_gfp)) {
 			for (i =3D 0; i < n; i++)
 				clear_highpage(folio_page(folio, i));
 			flush_dcache_folio(folio);

--=20
2.56.1.987.g2ec0ab4260-goog


