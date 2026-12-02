Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AF27606A339
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W1AvLOFW
Received: by kanga.kvack.org (Postfix)
	id 67DBA6B0643; Wed,  2 Dec 2026 09:25:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 606296B0644; Wed,  2 Dec 2026 09:25:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CEF96B0646; Wed,  2 Dec 2026 09:25:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D57BD6B0643
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:25:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6FE5580319
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:44 +0000 (UTC)
X-FDA: 85499266608.29.C2CD90B
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6BD0310000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:42 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W1AvLOFW;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.44 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221542;
	b=u2c+6Mq0M/mJA0foQfG9pf1hne4rVggvaU6jw3z3AlqGdgEWw2Cr2WZkVyje44umtX/GqU
	cef5RigfDfwhpVEDFubXMNTfN2Kp0XvC2WcFKnhxbWENevHswmz29+9f7KsYJeIfFrAVIs
	TeYQcxzU39Kfu+/pKUFEkDmxQS23ibI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HRfatLCKeaord6vvLJ2MJ+p9LfkukCu/PKlRSbwxpT0=;
	b=6v0VycyoHHMs4uaMXHk3Wmknt7wURHG59uTfnhhNY1oMLE0enIbl5hgZgJa9/fGn1GfdJE
	vyzE1u4SVgd0+S7KW4bAAsrFCDwV7Iqsc5UG4wAIZV1AXY6i6+TdAKgrq2YZAPYlkK6zY6
	x8njpSFrxzjBY9DvIlVF6NM3oVLZxQ0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W1AvLOFW;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.44 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=wex8nF26VAdpiiaL6kzLe5HxY1XdrBT42bg3ljN0tOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221541; v=1; x=1796826341;
 b=W1AvLOFWBAH7A+TQmnIqWzg3bPKnbV+P2uwyloULyrqmaF3SUeTqh9MtWZO5y8H8fh/mSWpm
 6e+xLHdEcS9iL9PPZlsap2oTQKiEApJT7Sy3+M53zirIvyh/dKzsN/vrjeVmQG7+RDSEhmpAi+c
 nvhbm2h97QL/JdjXslS4cOeE=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 4ec764b2c7dfde32;
	Wed, 02 Dec 2026 14:25:33 +0000
X-Mizu-Trace-ID: 4ec764b2c7dfde32
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the folio lock
Date: Wed,  2 Dec 2026 06:24:37 -0800
Message-ID: <20261202142513.2951661-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a3cuh1szokp9ao8u1jqbgx6az76kk5qf
X-Rspam-User:
X-Rspamd-Queue-Id: 6BD0310000D
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796221542-66571
X-HE-Meta: U2FsdGVkX18CeC53/M7mVPmnxge65Tg4St8duXlb3IApQ2fZI+jaU4DX1xrNbwOi1oLhg3QYEJlgZVRES7Rn1HTK+ksVGKKEZgRPrD27XyupJsucbhOWdHPjOzZZxP7EKVp5o9VefBR03B/d8oukE5kZm2EIokWnqx7cF/NHrEZj15EYuhkeqHkOWCV2gK1YksowyIwDBmAe+idt5WOCgvrhW32VQ3GPb1rtZu9J48Zbza+6jx5dHHkbzJUIqzVFLaMUg/2gAwu7a2Rt2Amjd8X2GvEP3qbPAD3S5LcYsJ4kBUStHiE1D7Aq4W63zG7qa26k1iBZ7gxas0TibBs1TmM7lbjp0cFJJYuSKV1vd+OQrc9w3K0JGIkBZ534UT+BeFWx9vCXjg+EeDQmIrX2HlEmX6xKzEZbnSfAB/Kv5BRS5QRoHBgQlvy1hv+uwdU4W4kM9+h3X4VJQrRC60KvuKvvm9Hghr2qEF7K0Btreby6YWw7Hbp0nTaT4PqB4/IGe+U0KCEShO7fkXfKJML7ATfzWcseiXQw/kpnBjNnz2NtFqnydCZxe1riJWShMNyxHPomYKNwCozrLSR3gOG0cZZzSxVaIWY7vUVfAIbDbVomZJ6jGwLFREp9PRp97Qqhj/Y72JXn9/ttkdNc6IAhYZtaYFGNI0TxN4BrdIPx6/7iZgo7DIv3v+bySt7HMYaR6drkPe0rgD2Z3WA/PZBGxNpXoIG5JTbUXRPpx787Sh5OGIjBwbTKcOAUX/owa8vfgfvSDcxYBU/i78EXPjCyQdqspj2Mqsb9isZHTGMWGgjtO/Ir4lsunTxBGSlJ3m5rFuwvV6YSdd3SH+FQPVwLLZPGbi2JsZTfx14N+rqqF3ZqHTzKYbEelzU1FmaNf/JjhYTSzfjxcQiYHufoPNdeMgzEp68LholuQWFlbE8PImZJg9mV5q6LskUW1V/7UM+y2YTuXY5WlWY9Zc49oMH
 ewfAC56y
 /YZ00UP72r97ylx0a7lt5HCcUyjXb+BPy9FRkxYnAqdaCmkfWb+zvkIG0qnvSpcQaGlyECTqAYqpe8+38AVZ39v31hu/tqrp4Mv6TvxgpzIoVJVG+n2gBh9stR5BFy1MQta2zDVtXXGTW2KwgkBgu7nVm1wk95h4PYDr+yb/9N67y/ExRFgq4Xw4T3wC9mfhNix95bgnv9mJo8CWls96qyqtWt9J19W3cGwHKX2ql1KrAofvNBBcKI8yS6iMoEl44WBGzV4s50K7KxF1JfOB2G0vKB+Qgskic3n+L0ET9m66r1c2RmwV5alHpPe8DmE2E4cDhB2rGbIQiXBIGqlGh3ipX8KsmU+qEj0FGpkzivKappJ6l5B94uLe5Omts1/Va8R7cwSmD0QJWsl0JG2xNoRFdLWxWLf+73C1WycWv2E2zgvvsfC+JZmNXSFwtZZybijljadr9S3H1F7Mufr+evivM+spUjmvSDJ7WXEvfC/xlpiIeQZDj0pukUaAOCbr6ehLXmmCCVPAUKTYZgD3dr0xxznPBVhT2aCtO6gOv++RyjoL8MiEpXSWQM6gu6n9wHM2nB4vhuyKBpUo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lookups without FGP_LOCK clear PG_dropbehind and then test PG_dirty to
adjust WB_DONTCACHE_DIRTY without holding the folio lock, so they race
with dirtying and cleaning and the counter drifts. Do it under the folio
lock and inside the wb transaction, and leave the flag set if the lock
is contended.

With a 50us delay widening the race, the counter was left at 25 to 522
pages after sync in three five-minute runs; with this it was 0.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 64eefcdb24b393..a49cca600f8c3e 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2104,19 +2104,32 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 
 	if (!folio)
 		return ERR_PTR(-ENOENT);
-	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
+	/*
+	 * Not an uncached lookup, clear uncached if set. Dirtying and cleaning
+	 * normally hold the folio lock; take it to keep WB_DONTCACHE_DIRTY in
+	 * sync.
+	 */
+	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio)) {
+		bool locked = fgp_flags & FGP_LOCK;
+
+		if (!locked && !folio_trylock(folio))
+			return folio;
+		if (mapping_can_writeback(mapping)) {
 			struct inode *inode = mapping->host;
 			struct bdi_writeback *wb;
 			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
 
 			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
+			if (folio_test_clear_dropbehind(folio) &&
+			    folio_test_dirty(folio))
+				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
+					    -folio_nr_pages(folio));
 			unlocked_inode_to_wb_end(inode, &cookie);
+		} else {
+			folio_clear_dropbehind(folio);
 		}
+		if (!locked)
+			folio_unlock(folio);
 	}
 	return folio;
 }
-- 
2.53.1-Meta


