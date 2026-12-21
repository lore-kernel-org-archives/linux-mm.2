Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FAE3606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 01:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I9/azZVu
Received: by kanga.kvack.org (Postfix)
	id E45826B05B0; Sun, 20 Dec 2026 20:01:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF5F06B05B1; Sun, 20 Dec 2026 20:01:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE5376B05B2; Sun, 20 Dec 2026 20:01:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EA8C6B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 20:01:56 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 04F7AA90B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:01:55 +0000 (UTC)
X-FDA: 85566188232.28.4DBEF14
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf27.hostedemail.com (Postfix) with ESMTP id 925BB40013
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:01:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="I9/azZVu";
	spf=pass (imf27.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797814914;
	b=IH1mVXmal8FFClj/wJuuab5baZ5eML6lGclDLnqHidb3/xaVQ1fBbGlqiWN/rxmK42uZ0/
	pk+MEOhLd+3LATbtBg0htMvak/C2fgOwxhGwBHS6JAFS+CEyHM5uuU6mdX5HrSvfwwWRV5
	68n3GOV483hr1ctGTSN/qOd/M/wuHUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797814914;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ZE0z1dT/qYNEc+4JDYmGP0OfP+MNCKh56Uh1a3h2iIo=;
	b=4Ky2aHQPNBqZbsOYYw8ZS34sLYaYALrN2mRoLEikayTqj8UyWDRGw3sy+Ip+qYkrhXZMuR
	dhni0bGgbGpdEqnWCAAD4MHNi3EkddLV0qyAv/hEurJ2cy24swLkQSRM5Yh0SDsMX8WpW7
	H3O51zT8OnEIDfSi5EAvNsDAXXQWbo0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="I9/azZVu";
	spf=pass (imf27.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797814913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZE0z1dT/qYNEc+4JDYmGP0OfP+MNCKh56Uh1a3h2iIo=;
	b=I9/azZVuDbhgPXwPtBm0sHIYIRpOzuLLvpfY8ZmykU3YOB6umMoOWM7TdIdIXE3fepB52e
	OPZ4SmdpPhhzBwbV2X5v1UtAm3eIUQxygUOoVgfwffq3xYtT/PuAmnE7IJlTLZo8b7/0Zc
	Jh7oMcwx9V0SPzyKE2rWcGG9xNvh7rI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-357-TodJLsBvNuivr-C74Zkfgg-1; Mon,
 21 Dec 2026 01:01:48 +0000
X-MC-Unique: TodJLsBvNuivr-C74Zkfgg-1
X-Mimecast-MFC-AGG-ID: TodJLsBvNuivr-C74Zkfgg_1797814905
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EEFD419560AD;
	Mon, 21 Dec 2026 01:01:44 +0000 (UTC)
Received: from gshan-thinkpadx1nanogen2.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E8FCE30000E7;
	Mon, 21 Dec 2026 01:01:36 +0000 (UTC)
From: Gavin Shan <gshan@redhat.com>
To: linux-mm@kvack.org
Cc: david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	peterx@redhat.com,
	fdeutsch@redhat.com,
	shan.gavin@gmail.com
Subject: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
Date: Mon, 21 Dec 2026 11:01:21 +1000
Message-ID: <20261221010121.157247-1-gshan@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6uLI8C7Uun-QfLd8RaM0vxDpFHce35Xzax__UGJvZes_1797814905
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 925BB40013
X-Rspam-User:
X-Stat-Signature: qehd9kqnxgut9s1gasmtrr13u8ksoeip
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797814913-212587
X-HE-Meta: U2FsdGVkX19CGcOcboVWuDYW9uK41tNvj6r0lmEmkVa7qTmPGBbrzajwSkg0HYZQ2kkCJgqtLzLaxNnFaljHZ0/sGfsFvpA7adW5UmF8BsFHYrpchqSiRU+J6z25x+Cr1nuJNUy78X2ExBhttGn4h6psxIgf5cwhtgWiBiALv6UkrLPL3EvE7N3x/utgFP+MkzhxBZTl3WekVJ82KdwrT4hWH9w9Sxq882H1EmL9GDAYHL+i1AN0HGaYtPXwZ1+D/mtBnsPu6OWGkQMI+jVp9epsjSWj7RpvEWevcDLNZ+iQTLtIxEqqf0WNDNyh4Iu6gq/Yi2yugQdc0NneEvFFTFUAQgaslruBN8LPsuIxK9hueWXZcnXC5PEmvzVtGPwcVGfcuclve3OVm8C7dTIFzIAmh4OxT5GtijhhCpTNUEFKeG02SDqLHk45W4cXwZ8XKVvu4uM24Tskqin4ZYdpDvrUCjTR7DnGWAj0XJoCNN1bEt9/H6u8fUZRi/JEj1cWzQWdNv7CNhbKybPzwDpW7QN2Std9jI2NL0vtAMXdZEY2v4NHEl20NAgDbdQn7UQObETytWE41yjgxGMOF1FuzZywf1cNdTiEyVddgWEz6qjvSlhoSi600X6kWUySunGmn8LTWX9QXJSa34FnTqOuH/BgQLPd2QsHkn01H3eYXOFGonZBPJwR04/yUX6gOcqkZJw7mgvB7wEN5XNtF+HZbsTvgn79esogNKkqZjzkEJRdS/Mw27M/C83RNE/KERBaJUvAxaflPFiaf3xVMpcNfaC4w7BhXxd+XAS22v23zvfIetnKv62BTPbEozRO8uHKaOOCFfedDnFJmfWhQreuEZFGsjhc0906z6bmpdCmLufbGKwdr8wjhrkm9EgdLiDZhR3jHicMcP2IoYf3bqG9Drz2LlWqd1vEne7po6HBSuXwpjI6KSKoN1P6GfjB6BvmdGGVBygfpqdzcN8JISC
 D4k17N04
 e3iK9C5Gtf5AV3XrcI9xELVH+RIQB5N4qKNqY0d+M+/yFMEEpTV+zfCdTIdISueilwWamVKC1Q4Yjax6OhPIN0hWM/3WcLxhtmryPsd0Hzfh7X6Nw1ADiOwlNXWluF0jNgB5zKV6wsadU97fr6S6C3RqbnlYwT7S5CKEpGfV3Y3lDfOt2m4wisqfAWP//QfSYBGfKv5It5mWQsiL97IXcO7ed/k6S18t3+KqcxuMxUvzAV5zM7AMqNz0wHal1KTeokl8juWBFyxFqeeG95WD4hRluMRomwpz6I9UUGGxk1bo13uNqjJ0Z504x4UO5sGy/Oy8E1fd+qDHaOBi9vpkkTnACYgzjTFQxuJ2mL9/LYhTK7+6mgoGOGQbrBqWfRgS7qgvXEQvirdS2Swvp0SQErf4/DQUAnQDbb+71WJqmrwCpxKZtHiOpu9pZCpWqQu1tJG9Qrl8/ZLmNmYRMoY5NBWxzoZ1rKXQfCWKyDCAAsa6u1dqKkujCambufUDLdM1bsJe/cLrVxNMH6Nx4UKdOc2ig6EIWVSIYhEwim37Vtn/fY4/vPAqUPTRvsn+a5m0iVA0JcfjpZ7HCcOgCE1BAvLVjb/Ck4TqGr2K5R2qlXICbHMCZ8QYlzDW5MBY4hO3N5rwGES50rG27MNDYR6ANIhXeHew7DmC15yFL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is performance regression between linux v7.1-rc7 and v7.2-rc1 on the
workload, which compiles upstream linux kernel (v7.4-rc7) using 70 parallel
threads on NVidia's grace-hopper (arm64) machine. The workload is put into
a memory group whose memory capacity is limited to 4GB by 'memory.max'. The
commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
folio_set_active") is identified by the git-bisect. The 'time.sys' bumps from
17m42s to 43m20s due to this commit, as the following statistics show.

grace-hopper          prev(6cbdd9726fb5)  post(6cbdd9726fb5)
============================================================
time.real                  1m42s           1m54s
time.user                 20m15s          20m23s
time.sys                  17m42s          43m20s
pgfault                   88,639163       86,123877
pgmajfault                14,122409       13,282367
pgscan                    79,976508       88,642151
pgactivate                19,406347       59,429531
pgdeactivate                   1973               0
pgrefill                  20,281314       73,771169
pgsteal                   39,485398       37,409181
pswpin                    16,405654       15,037986
pswpout                   27,364492       25,034661
workingset_refault_anon   16,684391       15,284005
workingset_refault_file    1,575057        1,789412
workingset_activate_anon   3,703734        1,172488
workingset_activate_file     375772           38907
workingset_restore_anon      802809        1,172488
workingset_restore_file      197765          360263
workingset_nodereclaim         7097           30323

The above statistics are matching with the changes introduced by the commit
6cbdd9726fb5 where all the prefaulted folios are tagged with PG_referenced
by folio_mark_accessed() in folio_add_lru(). This causes a true returned
from folio_check_references() in the reclaim path and it avoids them from
being reclaimed. Besides, the PG_workingset and PG_referenced has been
wrongly treated as being equal by the commit in lru_gen_folio_seq(). They
shouldn't be equal as extra accesses or references are needed to promote
PG_referenced to PG_workingset as we're doing in lru_gen_inc_refs() or
lru_gen_set_refs(). It means PG_workingset has much stronger syntax than
PG_referenced in the MGLRU design.

Fix it by putting the prefaulted folio to the most inactive so that they
become eligible for reclaim from the beginning, unless they are really
active (hot) and promoted due to it. With this patch applied on top of
v7.4-rc7, the 'time.sys' drops from 31m09s to 15m26s on grace-hopper
(arm64) machine. No significant improvement of 'time.sys' on x86_64
machine from the similar workload (compiling x86_64 upstream kernel with
60 parallel threads with 4GB memory limit) is observed.

                          |---    x86_64     ---|  |--  grace-hopper   --|
                          v7.4-rc7   w/ the patch  v7.4-rc7   w/ the patch
==========================================================================
time.real                  2m15s      2m17s         1m44s       1m30s
time.user                 46m29s     46m12s        20m43s      19m56s
time.sys                   5m39s      5m20s        31m09s      15m26s
pgfault                   69,862879  69,962103     86,337818   85,336517
pgmajfault                   879259   1,028847     13,219104   13,114315
pgscan                    12,269202  11,241585     86,592992   65,297162
pgactivate                 7,417443   2,684173     52,727864   18,494109
pgdeactivate                      0          0             0           0
pgrefill                  12,162582     560835     38,834787    8,387390
pgsteal                    5,890211   6,059571     37,967408   32,216680
pswpin                     1,099748   1,270668     15,062860   14,756183
pswpout                    3,366730   3,557115     24,863093   19,671482
workingset_refault_anon      761392     887002     15,306522   14,944730
workingset_refault_file      911354     910008      2,943197    2,004202
workingset_activate_anon     149325       7698      1,039350      324700
workingset_activate_file       9640      12457         46911       25996
workingset_restore_anon      149325       7698      1,039350      324700
workingset_restore_file       34005      46964        296825      180914
workingset_nodereclaim         3712       2176             0           0

Fixes: 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace folio_set_active")
Cc: stable@vger.kernel.org  # v7.2+
Signed-off-by: Gavin Shan <gshan@redhat.com>
---
Hesitated to post it for review since the deliberate tagging the prefaulted
folios with PG_referenced is dropped by Kairui's (v9) MGLRU-FG series, which
is being merged to v7.5.rc1.
---
 include/linux/mm_inline.h |  4 ++--
 mm/folio.c                | 18 +++++++-----------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 71fa0596ff6f7..fd10b03a19e15 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 	 * +-----------------------------------+-----------------------------------+
 	 * | PG_active (set while isolated)    |                                   |
 	 * +-----------------+-----------------+-----------------+-----------------+
-	 * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
+	 * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
 	 * +-----------------------------------+-----------------------------------+
 	 * |<---------- MIN_NR_GENS ---------->|                                   |
 	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
@@ -327,7 +327,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
 		gen = MIN_NR_GENS;
 	else
-		gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
+		gen = MAX_NR_GENS - folio_test_workingset(folio);
 
 	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
 }
diff --git a/mm/folio.c b/mm/folio.c
index 7a3394e7c5dca..7d37ddaa32c27 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
 	VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
 
 	/*
-	 * For refaulted workingset folios, set PG_active so they
-	 * can be added to active generations.
-	 * For prefaulted file folios, folio_mark_accessed() sets
-	 * PG_referenced so lru_gen_folio_seq() places them into
-	 * the second oldest generation.
+	 * For refaulted workingset folios, set PG_active so they will be
+	 * added to the most active generation. For prefaulted folios, they
+	 * will be added to the most inactive generation, waiting to be
+	 * promoted if they're really active enough.
 	 */
 	if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
-	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
-		if (folio_test_workingset(folio))
-			folio_set_active(folio);
-		else if (!folio_test_referenced(folio))
-			folio_mark_accessed(folio);
-	}
+	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
+	    folio_test_workingset(folio))
+		folio_set_active(folio);
 
 	folio_batch_add_and_move(folio, lru_add);
 }

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1


