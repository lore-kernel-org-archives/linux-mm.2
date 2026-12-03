Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20F86606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUeHTNpT
Received: by kanga.kvack.org (Postfix)
	id CEF166B05D1; Thu,  3 Dec 2026 12:03:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC59E6B05D2; Thu,  3 Dec 2026 12:03:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8E326B05D3; Thu,  3 Dec 2026 12:03:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8E2AC6B05D1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 793891C4070
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:44 +0000 (UTC)
X-FDA: 85503293568.13.6E17FA3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0FCF11C0019
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:41 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUeHTNpT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf18.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317422;
	b=76MKNeq8fe52jm4GZTbgn1ur2M3Ao69bgWmLAUuwAT+w2J20vDeg2ncq1A1ljr5BnY8TC2
	0mr06oBgnLGRC1Q3UU4NCZqZBXPCOp7boSw2Io6dPMgEuiUrk1obnIj7QLzBo8RwWgFjro
	4GrNuOdNMmKGrCf3YWUVQpTmPGKep6E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317422;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eKZukQMASEKBvJyefHLfKV5I41XytZXUu4QV84LX1fw=;
	b=wnsrn6wZD6VYaeXxMAWs96qt8TCl3O+74Okms+gPccpu8jjUykSGEJoKXSFQ2dWWj8U9/s
	v3XkF3EzFa7BwKKG9EhlpsA/ZfOhektL6SV8txa+Ms/mk5qCGeYRdZlpUYgmFM/0pdMhYT
	mYqNNLBQ49bA9busmxzzIg2o8eQN3pk=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUeHTNpT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf18.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 375904029F;
	Thu,  3 Dec 2026 17:03:41 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317421;
	b=bbLEnNSMGOTp1A6urZM0AJsj6qDA1YDZC0OaNfP0wXuJ2IITUwh02bcVMCAia7PwgxIR
	 Vrsei/6Wn3KIltIlWvvfXrmAHbkxF/ZyTbAae6wkuaSuCE6z7AJhL++5ip2z2DnDLilUY
	 rlmlrgvodyL+RrimIp7tTAmWejqtnnRTlNajqDTS2bv/b6Mh/Sv+ViAsU5SWg39sugYyj
	 tExpfcr5FUt4RV2oCXD1C0SAuLqTDu7EDQCmE8fgcJk+D2OG8FSf7NCjjhLkgouZqQD0K
	 lrt1Bg3wiNDUC/0iOsW7v8olIR1R7jdnv2g4tZ/+4QNomksoQSJ8tNBOegdOlFlv6bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317421;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eKZukQMASEKBvJyefHLfKV5I41XytZXUu4QV84LX1fw=;
	b=XdN5N6ZzhKAEgi1LHYWbG6gM9omYs2863+dlQR9JIfyarLqtzB6Yt8yqTacMublJHOP1
	 AjbWV6G0IypMrNXeX1xOZarq8m7Zj1d7BZycF8J5jFd8Kd5Yas62ZhrCKtYOEKZ1Z5Wjh
	 m+81E0QO3ABsD5A2vB9gsIaoR5EqQtNrbejDNbzA3kFLLFszCKpAMO1U51NGu41rhYwxj
	 33Rwt2JmbohhLP+c0TslAMu8j3qpfRzqvmoVRSaI5Lt8gyRu/9qWwIAqKDB8hOr3L4bpl
	 9CzxoKAlTQ6UqaqqOCAyaAccorTK/Fu/RLHg/zd7WAykt1ycBOof4c32ZUiL7dowxqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83C071F00A18;
	Thu,  3 Dec 2026 17:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317421;
	bh=eKZukQMASEKBvJyefHLfKV5I41XytZXUu4QV84LX1fw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QUeHTNpTixWaH0wP0NzW9bhaH5M93YOe9ipYlUT4/NdF83bb/k5lx3TBCmeLQwwke
	 7+f66pt5UGEhBJskrotAtr4ixA5tXMYwnWmowFQqNQUpfjDCd5I+xU052zrPOJVaKt
	 lTWFePNLgrGjE+0m1P6nW3kchhY37x540P+e/dnE9Js0ZzQ/INVYGhOSyGJE/MD+9K
	 3k/ys2vIhEzAOrfT9YaQ1HpZQN+PeWA/73wWSSYZuXAzX9YtbKWIGmDDpAmqYE1Rxj
	 VE8seiVUWBQ5l5VNBkD+ScrwqD/jvWzocPJ+l6E8i7yRTd6z8NIh2hTh0XJEk10Xn2
	 AW13mfVNDaNGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA2A44FA7B;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:48 +0800
Subject: [PATCH v8 17/19] mm/mglru: make PG_workingset helpers work based
 on folio LRU refs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-17-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=6339;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=i4t3pOoUalbM1D8cNHsDKlCybe/6xL37YDHZLzX6IVc=;
 b=J3o3XRjEkqGg3V2mVpzVz5s7UQKZq1NBxLSiLm4oijpqMTuVDuTZgnsX9iUZvbVtXSPT6++N+
 68lBwumM6YHC6ti2QubxHWjbAXIbjooGOGvqgX8oaz7m5ubjAHKyoAM
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0FCF11C0019
X-Stat-Signature: es3iggxfi7qqgknrxptabwj6zg4cwqsj
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317421-721901
X-HE-Meta: U2FsdGVkX19hD66k+rW0kajWr83pP8wl8m3qrJBnoU8gZZldUGJmr9xCOcW/KOID/IlxnFaIF+Et5yPQuToFWuneCApPP8gK/H1/MSjXrxLTlGBpyvXrlRLAqQbCDTrqHnUll01KHXPT5vtK4+EA3ANGrkOueOO5plp8TZpiPDQ2GS3G65sg0vLGH8FLTGR22sDJ2aCjgUtzBpQ8l6jl3kawQNGBq/WNnhg4GcTphDGWy9vrKAxG0xXlno0QMbNMOLPfTJWyBY1HK63JiqBImjvjBfvh0IDrKudJ8UkcH4A3PMWYkUUxwUPknvCW3h/V2YhsY2qYTiGDAtAQiNbKxr+cwN+dCO5UmSebayPbRgMk0ZTWeTDcF4aOEG1pagp+zhsiWMWVmHqitaSo3LowPKEtVqdr0fMTxaFLiBayci6hxJvcEy8l6L/bhdw0dKmXbMLN/bINKh48sBFGl4lqJZ0XGxFkJgi8+wusjHVGqeaTpux6a5Y8b7CB5UpL3rF+jEbOZPiP5yE+IGJfNlZXzo1YF/3Mpkagll8VhL6wlH0ZmKC0PtijhlIvk6IADQ5WUe+LSx7YuqzrhbQ1L8KCN8uJSojBQgmASAo51SXjnkXhjwHMwyArxdWQlcDrxFK2tIHzjeW6jL0xTEmRfPtEaUavT0AQpXi0pdG52GQRYKuyu/SphlOW4SISpHJ3jC6hj+eWF53BoekRAg+A/nvAWrcv+EBBoHEKrIgvqtfiShe6YMQngkYL1ZG6/Oit0dXBV2AUrjbghCtuMvY27L1PeD+UrFKUv1S2ra+xo7g/HLWJ8KBdNLre4+KJmsp95yuWRc/tVLvMFSG60vJYFZ/ZJ1WaI6NtberGa3AR2SazPAxNEQoHbEMqe8zxGbX8CttlqPNKwLQyVn2WoPMh2UXeKFL+HL0yzHWapVJA6iiF1Z8473nUlzML/DAU/l0cdeAaRORBforGiAFQ4RKZHxJ
 ajbPOEee
 Kl2RoN8LCxkQYxfQLe2QoUBGhS+jzvO6LIh1QnKhFhCEHSrxh96E/eHsCRSU73c9S82LrPynwtljxTEysXHGglng56i7YiWo0p6wKEXAc1h/rniyFoTIRx8vIsuPjJtBLBYhuj5ZX92MoNAqc1ii65vUwJZQnAOmwnNPC1/Qzwdrn3gnF073KFVKertdlsASw+mMdCOUAzm24o0DyWtBnzlZznKyScCy0gIWpB4hIqzna8Cdy0PpMesoljEkqZmEBSWnt+X4syDxckEyvgkP9dm0Pas05LceABK8WnPhH3zKGdPqYStYxZd+E0GZAAPi2kaobHGgwTT1miLbNZ5OYS2QGxpfDeVLpGn/WFidx9z+T4Cs0e3ApsCZWXABxae+zujPe7jddxDbNOQWwDqk/vXAwN9QWJnlmOZ1k799jKXUbDQhPj777RN0vufASBzMLAp5c4uX/aeQKJ2eGjd5nYnzyMbzh4UiPh+1kTdFGk2D2mLIFKLQip6+AaK5YVG+UtAu8YJe5/kwdvaMpsF3v/pzaeN28SBXVaEUTLZLykflfMIbGsitd0uU8WI1Io2BdPdQ7w3/UNuOiWJ1PWEj/h2IrEots97epdWdt9HTfVhEJtfWrxYr5lRpGfW8ZrLtcHG0zeN6O5spND+oQxRFNHgGG1CeulmWqcmTTub+7LlR4YgF5VMgOjEc1P+7WCuIWHYp00wQIkGiEbHTzkd6L2v5BzY7pxDj4hdKYIDlpMvoSHMTGRr4lxgYrWE3HOMHmzT8NZ5nrFr2RqBAVynpyq1N6YgKP/DHUQytiVypB/oZrFWtsw+Zyqtkimx3PSsUHqiz+MOPBai9g6qNh58W+Pl8sxhmOICh0RaCAdiMKRITGXnknENUm/PLKed2S88WttVHV2psu6/IUU0nhFSGil0cKgxuXWfjF9hvEWErFzYXpIrM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

folio_test_workingset() currently tests the PG_workingset bit, which
is only the second lowest access bit of the folio LRU refs count now.
Folios with refs 4 or 5 carry it in the LRU_REFS_MASK field
and no longer have PG_workingset set, so the bit test misses them.

folio_set_workingset() currently sets the PG_workingset bit with a
plain set_bit(), which also over-promotes folios at a higher refs
count: e.g. a folio at refs 4 is bumped to refs 6, advancing it
toward LRU_REFS_MAX and an earlier generation promotion.

Move both helpers into mm_inline.h, the test as an inline helper based
on folio_lru_refs(), checking refs >= LRU_REFS_WORKINGSET.

The set stays reserved for the classical LRU, as under MGLRU the refs
count is maintained by folio_inc_lru_refs(): it now warns when the folio
is on a gen list, where the raw bit would corrupt its refs count.

MADV_COLD, the one caller that runs on an on-list folio, sets the
count with folio_set_lru_refs() instead. The one PageWorkingset() user
in erofs is converted to the folio helper.

There is no behavior change for the classical LRU: it does not maintain
the refs count, so for a folio that was never on a gen list the test is
equivalent to the PG_workingset bit test.

This prepares the convention for follow up MGLRU change.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 fs/btrfs/compression.c     |  1 +
 fs/erofs/zdata.c           |  3 ++-
 include/linux/mm_inline.h  | 30 ++++++++++++++++++++++++++++++
 include/linux/page-flags.h |  2 --
 mm/filemap.c               |  1 +
 mm/madvise.c               |  2 +-
 mm/page_io.c               |  1 +
 7 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index ad90e14032db..127c5ee38979 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -8,6 +8,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/pagemap.h>
+#include <linux/mm_inline.h>
 #include <linux/folio_batch.h>
 #include <linux/highmem.h>
 #include <linux/kthread.h>
diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index e981e371d6c2..34ee41e1ccdc 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -6,6 +6,7 @@
  */
 #include "compress.h"
 #include <linux/psi.h>
+#include <linux/mm_inline.h>
 #include <linux/cpuhotplug.h>
 #include <trace/events/erofs.h>
 
@@ -1713,7 +1714,7 @@ static void z_erofs_submit_queue(struct z_erofs_frontend *f,
 				DBG_BUGON(bvec.bv_len < sb->s_blocksize);
 			}
 
-			if (unlikely(PageWorkingset(bvec.bv_page)) &&
+			if (unlikely(folio_test_workingset(page_folio(bvec.bv_page))) &&
 			    !memstall) {
 				psi_memstall_enter(&pflags);
 				memstall = 1;
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 11fb6001d795..51e896d4e07b 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -306,6 +306,21 @@ static inline void folio_migrate_lru_refs(struct folio *new, const struct folio
 	folio_set_lru_refs(new, folio_lru_refs(old));
 }
 
+/**
+ * folio_test_workingset - Test if a folio is in the workingset.
+ * @folio: the folio
+ *
+ * A folio is workingset when its LRU refs count reaches
+ * LRU_REFS_WORKINGSET. Under the classical LRU flag encoding,
+ * this is just testing the PG_workingset bit.
+ *
+ * Return: true if the folio is workingset.
+ */
+static __always_inline bool folio_test_workingset(const struct folio *folio)
+{
+	return lru_refs_is_workingset(folio_lru_refs(folio));
+}
+
 #ifdef CONFIG_LRU_GEN
 static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 {
@@ -554,6 +569,21 @@ static inline void folio_clear_lru_refs(struct folio *folio)
 		folio_clear_referenced(folio);
 }
 
+/*
+ * For the classical LRU or isolated folios only: with MGLRU the PG_workingset
+ * bit is part of the folio refs count maintained by folio_inc_lru_refs(),
+ * a raw set would corrupt it.  The warning below catches folios still on a
+ * gen list, the classical paths in the switching window only see off-list ones.
+ */
+static __always_inline void folio_set_workingset(struct folio *folio)
+{
+	unsigned long flags;
+
+	flags = set_mask_bits(folio_flags(folio, 0), BIT(PG_workingset),
+			      BIT(PG_workingset));
+	VM_WARN_ON_ONCE(lru_get_gen_flags(flags) != -1);
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 6133966ba292..2b8582838a4e 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -551,8 +551,6 @@ PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
 FOLIO_FLAG(active, FOLIO_HEAD_PAGE)
 	__FOLIO_CLEAR_FLAG(active, FOLIO_HEAD_PAGE)
 	FOLIO_TEST_CLEAR_FLAG(active, FOLIO_HEAD_PAGE)
-PAGEFLAG(Workingset, workingset, PF_HEAD)
-	TESTCLEARFLAG(Workingset, workingset, PF_HEAD)
 PAGEFLAG(Checked, checked, PF_NO_COMPOUND)	   /* Used by some filesystems */
 
 /* Xen */
diff --git a/mm/filemap.c b/mm/filemap.c
index 64eefcdb24b3..b529d7511cbd 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -21,6 +21,7 @@
 #include <linux/gfp.h>
 #include <linux/mm.h>
 #include <linux/swap.h>
+#include <linux/mm_inline.h>
 #include <linux/leafops.h>
 #include <linux/syscalls.h>
 #include <linux/mman.h>
diff --git a/mm/madvise.c b/mm/madvise.c
index 28ffaf921e9f..27a038652e99 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -380,7 +380,7 @@ static void madvise_cold_prep_folio(struct folio *folio)
 	if (!lru_gen_enabled()) {
 		folio_clear_lru_refs(folio);
 		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+			folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
 	} else {
 		folio_test_clear_young(folio);
 	}
diff --git a/mm/page_io.c b/mm/page_io.c
index a57cdcf2892d..12deab296718 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -16,6 +16,7 @@
 #include <linux/gfp.h>
 #include <linux/pagemap.h>
 #include <linux/swap.h>
+#include <linux/mm_inline.h>
 #include <linux/bio.h>
 #include <linux/swapops.h>
 #include <linux/writeback.h>

-- 
2.56.1



