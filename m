Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 559A1606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cq9AxsHZ
Received: by kanga.kvack.org (Postfix)
	id 8789C6B05C5; Thu,  3 Dec 2026 09:24:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 850956B05C6; Thu,  3 Dec 2026 09:24:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 765F76B05C7; Thu,  3 Dec 2026 09:24:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 50FCD6B05C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:24:23 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9413912071E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:22 +0000 (UTC)
X-FDA: 85502891964.12.BF5F0C5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf19.hostedemail.com (Postfix) with ESMTP id D37FE1A0018
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=cq9AxsHZ;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf19.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=wsw9603@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307861;
	b=rR4lSwTGnLkkOXMnpf/hKltTRT2OuK9RVexWJLdKPAg/8GE5ZRHj0PVz7ixWBnTiutFee5
	ue/iqcnBoesij3b5SngcEQYPMNg5vv5GyDon62X6R+d5VWicz9R3WA0cKYkvzFGvSbvMmu
	PmIH8BSGW++YFPsOrpENz7qKHvWrgiI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307861;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l+gJAoWZBbyB4eXYYo7aLSksZY83NtOOBd6WiG0Gckw=;
	b=WOFlIVjhsTr38yZg/WGGLjRwSwjdh0BJ/HWXJgngWnbMZmoytrjPT5xcbT7T83Z7gG33CH
	bSjXLDLjlMvbIKUbBCxLf4n4jwWUI0Rq9RV3sdIyzIaY71ZnlGEbqhWMljwWndisxJf3Dz
	FcsJVIeWfifLQHx45hUvAdTMwH/Vdzs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=cq9AxsHZ;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf19.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=wsw9603@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l+
	gJAoWZBbyB4eXYYo7aLSksZY83NtOOBd6WiG0Gckw=; b=cq9AxsHZchiHMJtKFv
	3/4kFBB7KS75/jYadeCKIJSQk88dMvVF/1bM0xYDAQHt/yU3WcPd+4l7tsGKYvnu
	/zd0CzQk65oTzN3txFOkxRucLH3odHqbFp0xi44herr8tureHOFUz47OT3KLVLSo
	CkP6iKf1feIq6TBUbSd2x9PJs=
Received: from wang-MACHR-WX9.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3Ps5mexFrJSl9Lw--.28678S4;
	Thu, 03 Dec 2026 22:23:49 +0800 (CST)
From: Wang Wensheng <wsw9603@163.com>
To: vbabka@kernel.org,
	hannes@cmpxchg.org,
	surenb@google.com,
	mhocko@suse.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	david@kernel.org,
	linux-mm@kvack.org
Cc: wsw9603@163.com
Subject: [PATCH 2/2] mm/page_alloc: Move PF_MEMALLOC warning to nopage tag in the slowpath
Date: Thu,  3 Dec 2026 22:23:06 +0800
Message-ID: <20261203142306.468748-3-wsw9603@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203142306.468748-1-wsw9603@163.com>
References: <20261203142306.468748-1-wsw9603@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB3Ps5mexFrJSl9Lw--.28678S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF47GFWkCFyfArykXry7KFg_yoW5Cw1UpF
	ZrAr97Aa95ZF13Grs3Za1v9F15C3y7WrWrGFy2gry8Z3W3ZFyUKF12ka4j9Fy8Xr95Aa43
	XFZYy395XF17ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piku4UUUUUU=
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC+RYbI2sRe3ZRNgAA3H
X-Stat-Signature: wt46zmbxteag51smi1cjkrtmwwwnjam6
X-Rspamd-Queue-Id: D37FE1A0018
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796307857-554076
X-HE-Meta: U2FsdGVkX1/DtJY0C0IT6XtBxmaowtf43ZaG1Zj7LSkHrFV2ycv44peRt1WJqEa0d/DOZCQw/ibwcYOk/Ba4gGelWcgNLKr890vsXNuCKIwvSxX2dtdXFsdo+fplGbUdV0xFpsib309Om6PKLWzXUM3GHfWmTiseIcGA0k3a3QlTe4mvk9uvMZbWV0VrSKCxlh0/9RgMYgPLQNpBZEmLnn/DPpAD0jQWjQHtsOcn2hD4ebE3zBBrtAt8t/F/WGq3DvpW66UCKselHT5ngM8Oy76dvpQNeEXrE9ztdtM8zxuC6mjAXGwg840vCHS/VVgQamgLMnUPGDFuRQdpdemg21+14JriJmtgwDgbRJUuQMogzhodka+vdeKSzTQOOWmcR62cmfZ+pgSRucwB8s7L/62Q3gT4uG3s5stkiawcn6VfAqXLi4xa+L9BOiBA1b1/MWvFNQsllf8NKjZu28IL66yQXdJ7ul+iJa7vbHTxWydw0zmFkS0Fid76zd0e4Cu0cdEfgaVHZQvETC9rB5G9MIvicjHax2h/IM+tWzPjdLRLs8jsFvo62RRzUtbpeuyr0pQ+u6JL3osohA1/XHzprPPL8uTFi8bUmYgaFU/f8E6wvniLIVHJVD6LdZLbM4fy/pnjwZCaanHh6IfABeZCfW6br8u2raB+W1w1NaPXcfd5UdeDl/TXK2ILJHWrMMmbH3B5Wtj4hYSWBPPBjlTFoIuGTb6DM8lWzaSkWZFJK7Biwa8TlF9ZVHvsB1pGpNaAwDh7cu0rzL2vmWyd5P6zfICeYBNdfWR1cvVatY4FyVh/GgEs2IVvmtS5s+ggo6ixgiV69WhwDGVqt+qM4o+0Gq1P4et7dvK3k0/c/9Is1fp2EuXQNBf4V5DtoWZEcHEMSSR3sOho7q4QZTfy31i7zcHMpVQQqwcvPudC+m1a6VrsHFRSR5YCGKi8tet99bcBDJwHpDuErzyKOB7FHMT
 RfNcI/KB
 h0IUeck/4NS8QRkG4ogrwY2NJlkDmWZQH4uGP/8QmXipeA8EWUWdv36oNiTXRqYPRYljPd7oMma1w4lwj9J+7mScHFC/Fatg+5yrJUTo83m+pd48HWuGvJeRgvSGcZLWjHQAM8vdKUUYdn0ZCzd2aXIZ9GevkrU95QgDJLSAlzVZ1Hsg04qUAlUEsvDvFrg/7ci1ak5aUPDfNrqlNy4Y+Hg4IHTQ9cerBp7jQ+8oxhXM7ZZYg9RTjKeOYEi/J0ftmoXsl61bC8n8j+6ILKtP1JCuiPJPN/zVEdU+P8ZWHsRdxKeKXi6DXmNpUcwYYrCb6ykU8Ezxx/IPbRXfcLGN2fHofRNITI3vSjEXw1hNurIGjuszJaOwpYuf84GYs66hG3tRn8raP+oXraGvrguyVKAvyLU0JmxY47E9BpwcUNNvtR27GL2Fje7z6hp9D3D3ZPn4d6RvnXtr0eN1cw6zHzBrhVq0PnyN8/B3WD0MZRuD+xHpA6YZ1Ud2fbGuqYaP64jrzyPvpnZeBdjHejSVByTE31tyL3Rrg8ENOjOtJDwVSPhEvcfQL3q7T19D2eL/3L5ro/GMmBeJ6Qgm8h161ZApABmbRa0BHAACt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is not uncommon to enter __alloc_pages_slowpath() with both
PF_MEMALLOC and __GFP_NOFAIL set during memory reclaim. The original
warning was placed where an allocation attempt had failed, intended to
alert about a potential silent stall: with PF_MEMALLOC, direct reclaim
cannot be performed, while __GFP_NOFAIL forces the allocation to keep
retrying.

Commit 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in
a more appropriate location and manner") moved this warning to the
very start of __alloc_pages_slowpath(), before any allocation attempt.
This causes frequent false positives: PF_MEMALLOC allows allocations
to ignore watermarks, and the fastpath only checks the low watermark,
so the first allocation attempt inside the slowpath is likely to
succeed.

Move the warning to the nopage label to suppress these false warnings.
The following calltrace triggers the spurious warning:
        __alloc_pages_slowpath
        __alloc_frozen_pages_noprof
        __folio_alloc_noprof
        __filemap_get_folio
        ext4_mb_load_buddy_gfp
        ext4_free_blocks
        ext4_ext_remove_space
        ext4_ext_truncate
        ext4_truncate
        ext4_evict_inode
        evict
        iput
        dentry_unlink_inode
        __dentry_kill
        shrink_dentry_list
        prune_dcache_sb
        super_cache_scan
        do_shrink_slab
        shrink_slab
        shrink_node
        do_try_to_free_pages
        try_to_free_pages
        __alloc_pages_direct_reclaim
        __alloc_pages_slowpath
        __alloc_frozen_pages_noprof
        __folio_alloc_noprof
        vma_alloc_zeroed_movable_folio

Fixes: 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in a more appropriate location and manner")
Signed-off-by: Wang Wensheng <wsw9603@163.com>
---
 mm/page_alloc.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..abdf4ba3f757 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4823,19 +4823,11 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 	can_compact = can_direct_reclaim && gfp_compaction_allowed(gfp_mask);
 	nofail = gfp_mask & __GFP_NOFAIL;
 
-	if (unlikely(nofail)) {
-		/*
-		 * We don't support __GFP_NOFAIL without __GFP_DIRECT_RECLAIM,
-		 * otherwise, we may result in lockup.
-		 */
-		WARN_ON_ONCE(!can_direct_reclaim);
-		/*
-		 * PF_MEMALLOC request from this context is rather bizarre
-		 * because we cannot reclaim anything and only can loop waiting
-		 * for somebody to do a work for us.
-		 */
-		WARN_ON_ONCE(current->flags & PF_MEMALLOC);
-	}
+	/*
+	 * We don't support __GFP_NOFAIL without __GFP_DIRECT_RECLAIM,
+	 * otherwise, we may result in lockup.
+	 */
+	WARN_ON_ONCE(unlikely(nofail) && !can_direct_reclaim);
 
 restart:
 	compaction_retries = 0;
@@ -5124,6 +5116,13 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
 		if (page)
 			goto got_pg;
 
+		/*
+		 * PF_MEMALLOC request from this context is rather bizarre
+		 * because we cannot reclaim anything and only can loop waiting
+		 * for somebody to do a work for us.
+		 */
+		WARN_ON_ONCE(current->flags & PF_MEMALLOC);
+
 		cond_resched();
 		goto retry;
 	}
-- 
2.43.0


