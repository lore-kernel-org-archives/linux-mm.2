Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F638606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 00:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljZyLK3r
Received: by kanga.kvack.org (Postfix)
	id 107CB6B05B0; Sun, 20 Dec 2026 19:47:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B83C6B05B1; Sun, 20 Dec 2026 19:47:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE8576B05B2; Sun, 20 Dec 2026 19:47:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B101D6B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:47:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 15F3841293
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:47:18 +0000 (UTC)
X-FDA: 85566151356.12.6F5AD90
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1D81614000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:47:15 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ljZyLK3r;
	spf=pass (imf23.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797814036;
	b=wYA4fOWJv3hJWWgqSxRYhoaRyF27PUhREI6EAEe9v9vqTsQZhGLtJxrNRaLdxI5XmdShG9
	4PlOHnNQPU6pq9Wc8wEVHDCSHrw0fIydxQ6CoA05ri1bplf6EtUypYRjIsMk6+ckNA6xOO
	+q3PGo+TMIL4uET7r9SMTWpyskbbKXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797814036;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
	b=Q209NvIk6mHTUNdiF7VejBFI6kYPriQv5NqTHHZ4durnKBaGJg2XbUEdwAcax1Ayy/vl9o
	YLOMhfA0wfzrF0YMtE1kjOz7onLkWtDi/XgHACw9zBSbgNzdj5HNH3Nv9/Gt0hwV3Dc66E
	UKvMLHUOr4GFFDZ+1CdGvj/QRNs4Du0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ljZyLK3r;
	spf=pass (imf23.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bb8e6d04f8so49389a91.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797814035; x=1798418835; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
        b=ljZyLK3reSIFEsRz9mHVDvtOKhctUL81oIoyyK2zLzrgiEqrFrMYd9VlcE0upsTgl3
         mAi0kIH29GY/Dg3ou3TmmazsEHzag310eLQpLwKRXblDkx6pPp43QDYHIb/zKdKie4cN
         33Rz0rhR61IH4IAvl+SHZdaW1kv5j8doMWhDCh8WvzFCtugWPC9j+rYVTTC9ja2iIX+A
         20D+1wGbJ3KP/CcRGGbzDw3RvFGAULxIzDY2qpzw9OsvHHA9LrlfrZpFubjYEVWYpi5R
         7oGAGg9R2TZ/msuPJEtfvTCaAyLFst5cgI/4apEihM+YiE5ueraM+9gr/UaR7KyRY4B2
         YXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797814035; x=1798418835;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
        b=wBNVgHAwdlXpAH7dx5jtq/9zOKSKNctr7Dg9+7l6Bu3Y+FFU41hgrGIi+pM8SKwqcD
         RztYFQq2R/PlDiaqJrvpewFYfFU6eby09wvZCaG+rZwHA9ZszRIYggYlIxbUMIuIsX8Q
         uSOHv1jl/HcRlZSZXpAzLXI63ozkwL96BKdA6r3WcGVqzFfIJKgPgX45UNfAmC/4FlVj
         2DmS6kf0p3cktpLAAj+EdytMHKRjfNeEPJIsMbKi+tqKnVdJn5ViABjo+aXcexFqReIT
         AwL+pFmdVbSUDpgqkZwSjjK9lZjZPJlr2PS8pQOZbFTwlLnwwwytVpj/T0Y/HUWcDA9d
         k2Ng==
X-Forwarded-Encrypted: i=1; AL+hErHv6jPrsVCf3b+5ur591n2YkPm6FfXhABPVIa4XqCgNKEYi+do1pc7Vot/ml4tNcbpXnzm/vubrUw==@kvack.org
X-Gm-Message-State: AB4q+uG3p0IAPYxCNWMiSSTmDsl4zOwnhPplWD9a9m+hrpjAnLuEcsw+
	yEGIeEuml2scvvL6Zkof+FnOLBr41cZqZcYo9ZSEMiQfs5+FHJNMS/+F
X-Gm-Gg: AZFdTZem23up4GCSwEKjjZRLk2a30DTLnN7Bn5c4dSCtMrxIu4RTE1dQTXld+dBQtEo
	SrlqWrQIvx0oZTWa8cz7Xm8belEWarlpVYbm5IaL2TWn2BVU9EkA3vrLETbBuJ9VyHCiMlAEr3V
	ELmDEdps9AnyXieHTdIYcX5kcQD6DJU0llx2wAWfoQAFEW+Dsc/Zb3KgdJ6FkIOx+xf6hHyUw+t
	PlSJxW6SjbuT8IsEZ2JGNHVHqMKy8KG2wkY4KP6uCHUHAA/Xt8K3Sz2rPfIVhpXIkpMu/TOJokO
	jGAgKESWo2RsXeg+cE5HilBO05z3YQQnOpSWs2909l2kxAUds3fOJiTkiV25RwLMNTP0V9otviH
	pYAuyJFiFDpEzLmaid4AL8ykq/wKfDM+Jo6C5Nf7b97nlUgdzelFE0F72uhiGx4Z1zjOAGo0PQ0
	vZBv0xn43+29Aao0pXCxVa0cSY1XSuAl3Ohuoe7T52RFIKhqsyCjSQ9BK3iSlmxnwir/MaoZrnZ
	5ULN9c+nVftGOGxbEfNHE8FfWkqNZHR+K5mIPNqwrHeHjbqafn96WeZnTiWhxhWP0p7LRArK1bJ
	pTal0XgYriSDsxjZ6EbQ/RXme4vGd5JHDbxnGQPXkNFhyATaEzzfcgC2wyrG5BoIcLRIqO7Gk5b
	5UccpxGphpHg6F/eLCHgHvGfyxA2yMwovbx8Tsi7aAbE7B+prrGMILgU3YIt4dlhUuZZ8anPXZc
	OMStNU8Pw1
X-Received: by 2002:a17:90b:4c4d:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bb66938bfdmr2502772a91.61.1797814034753;
        Sun, 20 Dec 2026 16:47:14 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm3897343b3a.0.2026.12.20.16.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:47:14 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:58:05 +1100
Subject: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+JAcIqY6MbQEuvaZ8ZhnyDEGY8C0vZ1B9SSs//YEHM+
 NLFCUaV4z33xYavRzt96qT3azvJOagioQUjgCacWgunAy5vQjDUhAO+2m0b72hQsG5XcM/h2zI
 CCUSVrwtE5EmeXX1gjdH9VoWLVt2xupbruT8wAAAA==
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, 
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1D81614000E
X-Rspam-User:
X-Stat-Signature: tqhtskp6d34777fwxj4nn8ro8nh73ok7
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797814035-649521
X-HE-Meta: U2FsdGVkX1+ceRTM/2oPcgFaMXulRWD6eYMg71aKOoMCEHm6GMgoambql7qdjkcLlylTpGhjSbEHYpwMnlnazmILdbpGDfDs1ZZEfnrkog6EXHQsgIlqpgZtCiK9BMC2gdbWXkgG4+E5KCmXKl59IWKtYMKGV93l3/fsCshN51bJ1iRWXWJXrzG/QpP++LpPF3Wdpnsq3EM6jGddJlXK2Cysfzrfz/ScaVfdwSPE7fqg0xsaiHnP52TGb/194Rpl9ZSt2n5H9zTUhW0IgdRPvy7mIZA9zPLsFmRRpqlYFAfRSeooD6nwMjj019T0Is5RyNImxEtfL551gL2u+IVAvFAQ/XwvU/P8AuX+zpKbkOSXUUf3IFL0ZhnWLTbhgtuUJPnZm4hWOKYA8Njrjy9T6UnejxL++rf6MPv/EbZC/a35ThLWGKBaRUgRRwsWfkGrKrWrTNxdm7Tov3JB/l4Wg2vLcAD3IHMQQvecD9qoML0EKXrMHxNlqlS6uNuT9C+ecBHkHuBwXavOUhfn9mjozfJ8YFJKXfD7AL5DGTuHU2jaiF9jQ+S4ZUbsNUSArqhgEgtcxSoK7Go2WgsSydxn1mqdkGgo2Wr7BjCtCGf3EVfjS336Le+32RZdjRd/5iOGqn+lfiggKhMVvyoTgd152pIeCHjE7HVQPNjGHJMEr1ltknZYTo9nzBGRGUvPsHGDZxiB30CwlKQWG8C5MZALx5ZhDx50nx0GCdYug0PSVijQGh++toH0345nEXhXa8+fzR38uGh7SyLuuLn29KO1Sn/QBEjagh3uhHAN5OEFafGENWPAR33bDy3J1v/uYH33laSqWrxsfrJUhWTv1i/fNUgwPON9+glvOBOQW+TiCaLFNq9jr3GBvvvB9XET6TaR2B5bwoIhlcjoPqnZlDkkfcTR7z7Iu1hhqK/sqFV/chAnEXKWEltg2Gd3G0sCPFb0cNL1YoAn0G20v13upkx
 tDeYcXS1
 YT7bK1c4eH/1C1q9/jMwme6fhRp9fWA/nCishnGI1NIDHLuKDsumPt2QZpU5ApwT6n+WQGDWrGY7XJ9ihmscSY9sS8vd8qp8mLK7XkU7wyWUBt+FhBa4rEchz+pj9qoVWNVIrM3z0oSUXXyYSiILKV3krXdemSJ7SeVXG/lKVym9P+7c0YcnPB59FFGbFZIGIV37Kh1ISTC6H1VnfLe051dF14VwAstTo98SkCNlEtidsGiNi+fitFe6OFeieL0TGIzXgyjQw/MtKWpN1ncDhowFcrC7Lx/aa2iECQ4WkoT8id7mxIS1HW3gw+vFG+3cqRtwJ+7El45JkwPKdJUHPjxgp7RbnNbmN5u/GC3XTu85uq/NH3MiwtCe/ew3Dxjh2Z+x6x0rMlry6YgXLpOdPxH7rnZmUFI94YNVARR81FxHfRyNeJg5MBxLk9tgjMiMmpV4MY6lcWOWpgds7TR6nf2BDbjo8YNJK6bqU4UPSmyHh3GSidDcsqNIESIeBYn7YQ4vP7cn57xbZTOh4v5Xgo3KBy6Zr8hMI/OY7TAuEFWACN1uqI3jEG8Npd1LO+D4GHbWXl2uEElRhu26zwKnGDkZK8VN7gHavTe+t1Fdu5tI8LwduTU4lz1l72J9uENiVZjBfl2PsaHm2xtWWTFzZKyc2br9/9ciw1xF+liXH9gVYg/iahypHAYkIsF4Q4V5XN44tCGnjkQi28THbg/SFTb9gHBZQiZ4HVa0mdtZnK9cGmz8issO/U5EYs0gr72HyFsR4pzUIKAW8sNc5cKfZNaXXbjMpOwcAfgyl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

The page table walker and look-around also clear the young bit in PTEs
without clearing the idle flag. Clear it in folio_inc_lru_refs() and
folio_inc_lru_refs_walk() to cover them all, and in
folio_mark_accessed() for unevictable folios, which skip the refs update.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v3:
- Clear the 32-bit page_ext idle flag outside the cmpxchg loops, as
  pointed out by Sashiko.
- Add Fixes tags for the look-around and the page table walker, as
  suggested by Ridong.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v2:
https://lore.kernel.org/linux-mm/20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com/

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 23 ++++++++++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..38f66f67b2ed 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,6 +396,8 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
+		else if (folio_test_idle(folio))
+			folio_clear_idle(folio);
 		return;
 	}
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..62e7f9cdc070 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,22 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#endif
+}
+
+/* On 32-bit, the idle bit is stored in page_ext, so clear it separately. */
+static inline void lru_clear_idle_page_ext(struct folio *folio)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && !defined(CONFIG_64BIT)
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -882,6 +898,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	BUILD_BUG_ON(LRU_REFS_ACTIVATED < LRU_REFS_WORKINGSET);
 	BUILD_BUG_ON(LRU_REFS_WORKINGSET <= LRU_REFS_REFERENCED);
 
+	lru_clear_idle_page_ext(folio);
 retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
@@ -929,6 +946,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(&new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1041,11 +1059,13 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 				   const vma_flags_t *vma_flags, int *new_gen,
 				   int *old_refs, int *new_refs, int *type)
 {
-	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
+	unsigned long new_flags, old_flags;
 	unsigned int refs;
 	int old_gen, max_gen;
 	unsigned long max_seq;
 
+	lru_clear_idle_page_ext(folio);
+	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
@@ -1071,6 +1091,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(&new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>


