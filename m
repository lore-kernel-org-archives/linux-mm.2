Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 586B4606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdQrTZIF
Received: by kanga.kvack.org (Postfix)
	id B9E336B05D5; Tue,  1 Dec 2026 15:20:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B76116B0662; Tue,  1 Dec 2026 15:20:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A64FE6B0672; Tue,  1 Dec 2026 15:20:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 663A86B05D5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:20:03 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1F5A7A9069
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:20:01 +0000 (UTC)
X-FDA: 85496530602.14.C15607A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 06F3D4000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:58 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AdQrTZIF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156399;
	b=abQ9Rxp0NRplP9A/uNEga0D/Ms5HM8Wrbiv/30Fe9m0UVt9gXTGny9lswU4X1e9nkTkze/
	SiOl0weG+BptQmwKOyNnQE3tnGlx8aswIPC2Ce9CsngSPyKx1KfKcYjZo1xEI+Sl9KuydD
	s3MPZrySaC0dsf2TSMMsyjqis5QHGSU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156399;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lGbBq3KmRkuJOhF1SkH9uL6EyD+gpX2wc4rtnrcEcFc=;
	b=LaV6Z1h9tLVCTR38zJZzKupej1JJj/DO4ukXUWFqjnnirEzmNAr0rUEX/8QeO/wJmh44Bz
	Tlsk3tWEtYEePPy/S2KW9AqQDSLBt45RWBwHyNDUnUJQDk2t+yxXUCUOCFuQTiUPpakESW
	/c4JzB4WrSRLrewUYH5vy0gr7vKcMNo=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AdQrTZIF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84AE762645;
	Tue,  1 Dec 2026 20:19:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156398;
	b=GmMUyceBsrxSaHFF+lzFHHr9niQbeT0jQ0ARu+D4hMiR0bIP8xlK2g3q7Y8xKMKahds/
	 zAf2XmOH+rhIAnt+Y/toUeICkUfWbrTQHgUkwrOqujx6krQrLeEnW5zQs6XdgUezNydKx
	 5p/TWwluC9aTFQr+T0AnNOKXEV7yl9yKN5SFFcYNdYfqUQLcYTKvc25+i3Qp80y8L0kkT
	 KhiZhgAHGRsTYBuK5Yb0wnjI57k7Q5Hz0JnRIpr/8gIyN2fEkKJRlSw/mlQjSJwgMmOGY
	 6ixkufpF/xFMFE9cRepcMwbZixq25Du8TfTolUkNU59xUO9qTLL9/JShEFJmW0TQhKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156398;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lGbBq3KmRkuJOhF1SkH9uL6EyD+gpX2wc4rtnrcEcFc=;
	b=x6AfJWJ3CUHyFB2zXMsiiAxWwEMeUlU2kjF57wd7gOUWJwPECxdF8btmgZCu88yhlw7r
	 vF69tCgh42OUSaPmwu2UGj56wyp8Xr7FA5umuYvvhmEE9S5w2OuVRAwujt1IhxXH/RwLF
	 KrIKRcTLgcb8xDhtdu4jY8ApIopQXwjfpiieSxEqm2TIcxI3DzvLLTxotAfC+wbKNBamT
	 aNfZq0Q+ahasTVjvPPPrxSr0qfbnGSGBLjOS2ZmQrbJrC6zjI8ww+yz/QaoQosfEFiSV7
	 vhxH8g/vAAxAzCRr0WB+3DWPT6KRx9UBjf9KYI0/Ru4eHmcOFyfEoCR/Spe29K8fR0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 403631F00927;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156398;
	bh=lGbBq3KmRkuJOhF1SkH9uL6EyD+gpX2wc4rtnrcEcFc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AdQrTZIFeBA8kO+Sna7YDbdnlt3N6tFWYU28AGhbbNesh9s1gPdt/zNyfDvRpiN9g
	 iYfkrLSwk6teURGVSnXpzK0TSQrAgBpW7SNCmbKRZvFBZn4LMpmseH5Uz+QmxlWLNc
	 QsnNSZzihI2W2fL2gWfeXs9oJL4ei6urmCJZZuAfthQR/L7eLtrjZdNbWcxMHTeWCe
	 CI8vha+XqO2YsWzlPCgc+XPXfrV4Mewt7bjxbepAzz5XoObdRJh7IjkU1X4MK3srKD
	 STuDPpo+VMmaGB//mzVACpld/YWXKQunqLHJK339brmB3io91ompCWS1XhBGuOtLv+
	 CB+cYBiQeUzAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6EEE4F0D5;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:57 +0800
Subject: [PATCH v7 17/19] mm/mglru: make PG_workingset helpers work based
 on folio LRU refs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-17-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=5756;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=qQBip4wlvG2QycG1sExP6gtYB6m34x8a1MnklJ10Xgw=;
 b=yBlpIXmjUR3ttUCJYyiFdN25XUL8ktxQKDA6AVMJGSKNjj2WWMD0dDaRDRwBbnJnnCD6Vp2Ra
 R+I+vOERXHpBlmO/cUJNxn0N+RCGdMmplfepb/3Ke9+1wFu7P+GNQpV
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 06F3D4000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yric8xkuarr85r99ufjxp3z8h76nqb77
X-HE-Tag: 1796156398-45889
X-HE-Meta: U2FsdGVkX1+tWzxeyq0FHEEz1aooMWhdNDQpXrbzvZ/wC6z72/WgYrGcOJWgmwVlc4LYTKHQCcvvL9Ms+RZfZxoiGkM84/DRXaR8YFetr51Z+e+2SmrIRCu5Q+bjlO27nwmKxkimftQfbrR1cg9cCh7Khud+vfyCRa9TLXIGG6foW44afQ5D0VaHxzzWD7XdEB4r0DjmIzKya+RcLCFUpFEXVGPKWc+NrbMjvanGYbD6aX5fvJidtJinmIb563m8a3TAxCevzrObiR5ZlTIlQPrg2kKroRwaSyHMyyfSSQuBOS+NGD8WQqJh/7dWmok2gQHIf/ET5h1ynlpyws18aDcOLXPPrFjMVzbr3UYRqygbWsaFoOoSVAl5g6y1QZqjbiBRPlsbHrrWk3xUW5/xJc6MNKRNvxZpoDb8j+M4ZyoV7pGzehS7rjYhiwRspJ6MslxNJ7Nm06ligeu96s+bTFy662yX9x+P4g8+Gib2GgoPeny4FNlyaxTmp2MmckqnAEYtOOpnFOeVeqKHvK3SLMbK2b/wz6ai5BOYtkzHGzcOA2X0zRLJ2EOxyy7z47p/me+AFEp3Tdw0Eh2DRi0t0AQ1AITnmi62Q8AESA+c4xoptddN4SZxMCct8b8BqPGBlffo0U4VwwV8oLIPlGrYQ7VQH8snktKLjdt4ZAFd+ICnTCsGo9g9WtPc0WE2hbZ7hJ3Jr1y4y1jeXYkZ1YT0NvfInobWZMv5ADm3hAZvsrlhce6E3iQLABIW9PWd130AZEexf7/a7hoF5oBfBoy/1iafImvdJe19egeFqOwJzkKvMqXsO54LuCD2IR8AnlsFEDMfaGij6Ir+gLClgFbwEWRqg3YLzG2l1vxM05Ow71zNSAlqGn+WXpGMd8xCsPr32C+CDqkC1BwujPROyEMpwUKWygGttHf/QQ2kgJl7uoLFcroKZFcEDF9RdZ2V/qEZ2HlJbF21Ckwb4IW72Rw
 uTuuaZq1
 N/+Y8TObneKFKGbDcTG++5XzCwZMbeLOGVhJbj5OkDlMCcm2oKLGo/4bk3sPNVBG23wAma07dNhIdHN6kUgT2Bq4hCfPneP0dC54Xd/hkvXfW2DEgddFEifG98JQ1eK6ogUOlt/K7VMe+j9DA0F6kxf28Xphr5PCPiON0u/RyegYtIRc5eexhkCCriKKDyODJd9vCxh+gKnpYd98c1gLcLw+aMBrM68ojrkYrAJ93iNIyUzC3sXtXBGj4Gq1VDLCGDOK/TDx82A5vIBYHwmvlHcRol0eY9CxMHjSy/88YdjyNGJCS8P2wPMduM/oBvrjevRFzKDThnbDkib3MhsVQOM40eZsbyf+SWJQr2Dkuq/cO+bcGZ6rAn7f1bKPXmx3tZr4jyer8SEQ9scbX7mDCRvA0LFUgPJFnza6qZ6pXgIyxgpGgNzsUTcOery2EJWop863Z//cpDSmD3drkhW1i174oGBJdgUmsR8bf04ML2LRhLSYamVTu5HKJ4wG5Slqdmekce/wiAMaMKgehz2nxeP4y4NPK83sIh8DwGHCryhzoGvzfoWdiG5L494JjsafHlKS6Z46nV7wy1szUg9repopvC6gPw4NKjDpaWdAQMdpeXQEyq9vcAB96X0loheaAUMhqvl5sSMAocBFgPx0SXZrnOUZUZXr30sDbU2fefqEsq2FX/LK3YaXR61qxRcagABHPphz53qLO7hVHIzumQfoMdqwskqEXEEzALUYnkj0jmkCAqar8WN1kBktFDNQZ/+ZoMgx/fJYdw+FejjXdFKh83cgzi7z4I4SPhVV9C3zb1w9bSvyzlNI9pwIE8qzSIoCcYZpdK3mZxk2HDsTjf4fU4y0YWLIekw+QymSaI3rQ/tD8UwgBzLJO+hnNNbyXgwsuZMj8+KdWMj+cEHi0ts1uXfAZ31tfyAf3W16H/H5Tj9A=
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

The one PageWorkingset() user in erofs is converted to the folio helper.

There is no behavior change for the classical LRU: it does not maintain
the refs count, so for a folio that was never on a gen list the test is
equivalent to the PG_workingset bit test.

This prepares the convention for follow up MGLRU change.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 fs/btrfs/compression.c     |  1 +
 fs/erofs/zdata.c           |  3 ++-
 include/linux/mm_inline.h  | 30 ++++++++++++++++++++++++++++++
 include/linux/page-flags.h |  2 --
 mm/filemap.c               |  1 +
 mm/page_io.c               |  1 +
 6 files changed, 35 insertions(+), 3 deletions(-)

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
index 65bf16503b8b..4dac237f5f57 100644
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
@@ -559,6 +574,21 @@ static inline void folio_clear_lru_refs(struct folio *folio)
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
index b0ddc652e76c..f6625dc042da 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -549,8 +549,6 @@ PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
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



