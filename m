Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A5EE606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfIYbePj
Received: by kanga.kvack.org (Postfix)
	id 64D1D6B05B2; Tue, 15 Dec 2026 10:47:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 622D56B05B4; Tue, 15 Dec 2026 10:47:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5601D6B05B5; Tue, 15 Dec 2026 10:47:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2411E6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:47:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 77793A0833
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:47:58 +0000 (UTC)
X-FDA: 85546648236.01.7C65B4A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9E9468000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PfIYbePj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797349676;
	b=w63TK0clgcA8T5HHlayiup3rRzps6KqQ/RKOId8eONv/jyCQlKOFWiRngAymottl/uLwx0
	7YEMkd+/3ZeM4ScZQy3PiIusfxUr8h6qDrsdUjmfyMnm7qvGLFTA5jbTFX/O0lspXfUVX2
	ui2a4UXdVV24VNYXWfe5dIGnnef2yvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k/yNeX8uOLdDJ0AAQ4U5SAhw3heK2gxLVohWrYgVCPw=;
	b=jATc8yCJYAj3NE19t3gczFDz9xgeJGnLviYl5kGPMbZB0m2j4Pmdzy3Lav1+KNtTiZoFq/
	Fj/4htCE13qREdWLlqWoJpRilxq0Ck6vyh1/LLCYhTdt66BYaJBpz6MG3xl0QjU1YjCUw0
	3G8a2CIQff7P9UvKsKQNBcwgzSNELio=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PfIYbePj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8941840580;
	Tue, 15 Dec 2026 15:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4DA1F01564;
	Tue, 15 Dec 2026 15:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349675;
	bh=k/yNeX8uOLdDJ0AAQ4U5SAhw3heK2gxLVohWrYgVCPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PfIYbePjHKoObTIwhgqI9Pf4hZLeIvdUBcAIml/jywAF3CKBhKOx/lbfGedJGql9n
	 e19bkhLe1PKiVT14I2XUam04wv62+d8dYSEsVxRwWGFOM9h0+V8j4dHEEcL9tPQrek
	 RYIgD1YLW4bMBTRsBKY06VC2QRQDQQOm6v0bZ8br0xPCXYJWyTN6XyvUwbC8yUA09K
	 0VwXUMCb3/l/HFaf5cmx09QgPIljokxt31p0hHIuIgh0OVuxbqzuZi3ukYcpBB2aS0
	 /QFu4xLFH9oV4RXrqmDiVWWy34PsgKROFRm5m+DSOTWlXEERrDZA2dgqn6+2v0HWUo
	 3MhHEGXuyeaZg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:35 +0000
Subject: [PATCH 1/4] mm/mlock: cap mlock_count at 1 for batched mlocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-some-more-ai-fixes-v1-1-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5951; i=ljs@kernel.org;
 h=from:subject:message-id; bh=+jMjDCNMgZuIFwDRzbQuxKPGg8i2pu9X2kg8o4GMPyc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2W2T7q8KftTlKVE0QztoE+eE/5c0+7O22AYrLFve
 rZ7VcTKjhIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEzkeiYjw4tEhw89S6bFGi7z
 ZizyU/47dWqG/IqQBw+8q4NsD7Auz2f4XlvgUnNu4rbHvddrp/BFBec7aImrdnMtusHc+FOoI44
 XAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: 1ab3egu3m6gxr4kj4yn76353bbowbnss
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9E9468000F
X-HE-Tag: 1797349676-448622
X-HE-Meta: U2FsdGVkX19tRWn2sYpKV2hP8vHhHaP8Rd0fjYhYoiYIhw+HD/HfTTwaplwCUEmzJYSywKolRjqDz4eR6+aPZWtXxt3Wlye8nqFc5N5L5X0E14FgvYChiSEqgboT92Il8DfmeLpJXJQ7kv/6Yu4k/oA3VM651dDv5BvUiGNAcL9zcKNcE5+I25GPmahHZRnYIe8x2JbdFjOI6spDEP/uKAHInilMGIIUm4SJNjUKMZ4Uai8G7K7jtIIeQ7vkkbbzUG8OIjEClMHkCNbJu03KYR5lMNdeX8HqK7wn+5qQaNYUCpMlhWDvJktwiYKsFTNfPtA/DN2epj7K7hoNV/BnA2Hj0wPscicrPKhPh9LUfn04I634t4Scvh5PJfrimEJOC8n5U5ghFi9z7fGVMxQHj0ZAg/aeUvfVCGF/kx0msGZjtrSC55SB4GwiUCDpKxhmY82ikkNSNVPtsv5YrpGA4y4cv9ICMg/wPdSYY0XTZufo89TXxbeMs1haDa5tfgccNolO40guEpF96bQg+SSPYGlcOr4ITmJNigefZSUzqRTkkoYwfbjuczykpTstRbb5dJdI1bW2n4jPm7+uEAazGYMkkw0SgICUR9ob5tXWrk/xijJ4o28J8zgOjAgNb3FQCZ4DENuWIrUZGTZhT6zbq/jNfdRSa7ipqmhruWMN0kTCfdBEwZgfexhldiwpZ5gHh6Q4ShbxArd2zy8ZInVJPMykbFclLGn5ZrdOw4mwYfUk0eNd34X+S/7lGwtuFcc1SdBH4QRZcVvRwAO2lOlY61/G1pYKLH7YujI4h02Rp6r1PXMlD3fODe3t7hWHDudWWnZQfTRQoxCwvPSSOdOMxDVxBID18Kmdz73uOjTgtzAW4atBzCj4MSBHPWhCMts9gUkHJWxzQqs3JoJUi6ScJeKvPa6+YjA3gfvLjsoGynPGkZL0GcPHFeVmaJwX6nFZ+QReba+xGAp1RdjkKXE
 skSv3P64
 oJom7EA01JF+dZRFPt5IzXz6DSe8h1z1X7KgoGNB5qbot2qJFY5aZ69K2y9zf2IFCimSwN9aDNpicHSU5obyxSb2tKuFuyrqlE2ia/e0IvwfGunEh89qucnBDOmOd0jUu4NcHk5atIKIRw2D/wgbYEo9fMprOb8hpzwkOi8FV19Nu1qLZkd/KI8LbOzAygEVLKCuvhYInIe6FqFyuPfOYuC88jjY7P+uqEQnoOPho+JMSKiqWg0PZhJ9RuD4SGH5rJJYeQ1ys4gRLUR6k+JeWZUsFA3H3YWuJ4u75VUW/81bOeiLg1kl1qaJ43igP6GMYBDXGTdv9yMZS8pxWURC/7rXexIPGkJ/bP6oUusdch15G5yykLETHMHSpfjQa5ZoggpVDg9UF0vHQsJ3KETdDzgGsTeknLovCSVoEg1j+FkE0tBREsMFtJz3FlcraiT1xvND0E1VLzfViiwUgHKglzVc/ZXOe3uethdvZMVgHWDro9vw+4OYJ1jL1vhpY0TNzLCWltzSVRSet3BE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mlock_folio() and munlock_folio() batch per-CPU, and nothing orders the
batches of two CPUs, so a batched mlock can run after the munlock which
pairs with it:

    CPU 0                          CPU 1
    =====                          =====
    fault in a locked VMA
      mlock_folio()                /* queued */
                                   zap the pte
                                     munlock_folio()
                                   mlock_folio_batch()
                                     __munlock_folio()
                                       clear PG_mlocked
                                   fault again
                                     mlock_folio()
                                   mlock_folio_batch()
                                     __mlock_folio()
                                       mlock_count = 1
    mlock_folio_batch()
      __mlock_folio()
        mlock_count++              /* 2, for one mapping */

The last munlock then leaves the folio mlocked and unevictable until it
is freed.

Don't let a batched mlock add to a non-zero mlock_count. So that further
mappings are still counted, mlock an already unevictable folio directly
rather than batching it, as well as any folio whose batch would be
drained immediately anyway.

Fixes: 2fbb0c10d1e8 ("mm/munlock: mlock_page() munlock_page() batch by pagevec")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/mm/unevictable-lru.rst |  5 ++--
 mm/mlock.c                           | 53 ++++++++++++++++++++++++++----------
 2 files changed, 41 insertions(+), 17 deletions(-)

diff --git a/Documentation/mm/unevictable-lru.rst b/Documentation/mm/unevictable-lru.rst
index 8d11fe6a0854..816bffd0bb17 100644
--- a/Documentation/mm/unevictable-lru.rst
+++ b/Documentation/mm/unevictable-lru.rst
@@ -321,8 +321,9 @@ mlock_folio() sets PG_mlocked immediately, then places the page on the CPU's
 mlock folio batch, to batch up the rest of the work to be done under lru_lock by
 __mlock_folio().  __mlock_folio() sets PG_unevictable, initializes mlock_count
 and moves the page to unevictable state ("the unevictable LRU", but with
-mlock_count in place of LRU threading).  Or if the page was already PG_lru
-and PG_unevictable and PG_mlocked, it simply increments the mlock_count.
+mlock_count in place of LRU threading).  If the page was already PG_unevictable,
+mlock_folio() skips the batch and increments mlock_count directly; a batched
+mlock which finds it so only raises an mlock_count of 0 to 1.
 
 But in practice that may not work ideally: the page may not yet be on an LRU, or
 it may have been temporarily isolated from LRU.  In such cases the mlock_count
diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..819ba0466b57 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -58,7 +58,8 @@ EXPORT_SYMBOL(can_do_mlock);
  * indicate the unevictable state.
  */
 
-static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
+static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec,
+				    bool batched)
 {
 	/* There is nothing more we can do while it's off LRU */
 	if (!folio_test_clear_lru(folio))
@@ -83,18 +84,26 @@ static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
 		goto out;
 	}
 
-	if (folio_test_unevictable(folio)) {
-		if (folio_test_mlocked(folio))
+	if (!folio_test_unevictable(folio)) {
+		lruvec_del_folio(lruvec, folio);
+		folio_clear_active(folio);
+		folio_set_unevictable(folio);
+		folio->mlock_count = !!folio_test_mlocked(folio);
+		lruvec_add_folio(lruvec, folio);
+		__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
+	} else if (folio_test_mlocked(folio)) {
+		/*
+		 * It is always safe to raise an mlock_count of 0 to 1.
+		 *
+		 * Otherwise a batched mlock may run after its own munlock, so
+		 * undercount rather than double-count.
+		 */
+		if (!folio->mlock_count)
+			folio->mlock_count = 1;
+		else if (!batched)
 			folio->mlock_count++;
-		goto out;
 	}
 
-	lruvec_del_folio(lruvec, folio);
-	folio_clear_active(folio);
-	folio_set_unevictable(folio);
-	folio->mlock_count = !!folio_test_mlocked(folio);
-	lruvec_add_folio(lruvec, folio);
-	__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
 out:
 	folio_set_lru(folio);
 	return lruvec;
@@ -197,7 +206,7 @@ static void mlock_folio_batch(struct folio_batch *fbatch)
 		fbatch->folios[i] = folio;
 
 		if (mlock & LRU_FOLIO)
-			lruvec = __mlock_folio(folio, lruvec);
+			lruvec = __mlock_folio(folio, lruvec, true);
 		else if (mlock & NEW_FOLIO)
 			lruvec = __mlock_new_folio(folio, lruvec);
 		else
@@ -235,6 +244,14 @@ bool need_mlock_drain(int cpu)
 	return folio_batch_count(&per_cpu(mlock_fbatch.fbatch, cpu));
 }
 
+/* Can this mlock wait in the per-CPU batch? */
+static bool mlock_may_batch(struct folio *folio)
+{
+	/* If unevictable, mlock_count is maintained so update it directly. */
+	return !folio_test_unevictable(folio) &&
+	       folio_may_be_lru_cached(folio) && !lru_cache_disabled();
+}
+
 /**
  * mlock_folio - mlock a folio already on (or temporarily off) LRU
  * @folio: folio to be mlocked.
@@ -253,10 +270,16 @@ void mlock_folio(struct folio *folio)
 		__count_vm_events(UNEVICTABLE_PGMLOCKED, nr_pages);
 	}
 
-	folio_get(folio);
-	if (!folio_batch_add(fbatch, mlock_lru(folio)) ||
-	    !folio_may_be_lru_cached(folio) || lru_cache_disabled())
-		mlock_folio_batch(fbatch);
+	if (mlock_may_batch(folio)) {
+		folio_get(folio);
+		if (!folio_batch_add(fbatch, mlock_lru(folio)))
+			mlock_folio_batch(fbatch);
+	} else {
+		struct lruvec *lruvec = __mlock_folio(folio, NULL, false);
+
+		if (lruvec)
+			lruvec_unlock_irq(lruvec);
+	}
 	local_unlock(&mlock_fbatch.lock);
 }
 

-- 
2.56.1


