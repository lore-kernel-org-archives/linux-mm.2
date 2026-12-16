Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21F4A606B56C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDCCfgLZ
Received: by kanga.kvack.org (Postfix)
	id 371DB6B0635; Wed, 16 Dec 2026 15:06:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 322826B0637; Wed, 16 Dec 2026 15:06:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 238B26B0638; Wed, 16 Dec 2026 15:06:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA2246B0635
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:06:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8D325A824C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:56 +0000 (UTC)
X-FDA: 85550929632.20.22FC15C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id C19602000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FDCCfgLZ;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451614;
	b=L49+Rau/xgkcYpZf8Ufjklo/OHNuA1+5znjBBXHXHqU1vqAZz6F3wCcqeIgFsQ3/L7RSIf
	AAI0Rxb+s5oXDPSA3hkR0zZMT/rIrSJ3KFRDZWhbsuRewL5WqWDHDvyrBR2AUUuSH2Ba0O
	w2E90iA8LaLTPH013CYxTDk/dEmbtFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7N2xJLXzoqmSvjvZ0Bc3VSVnQi6dvF78VzUf+W7rkcM=;
	b=3fX/xeLYH68BU3nYe+/46HYTg8LGDgtLry4RBDL96cFTcSv8/c+GxEWLQSch5XfYuwT46w
	skgCjCHuU8olw4QdAIcuCLUUlknuoOxWJQuhAuzlB1tgUGqMLsHy88Ywyh6swMs+vqwcdn
	p1dCdAuKPrLTlWwhClIkZWE6wIpsUro=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FDCCfgLZ;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18CEB43315;
	Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEB1B1F0156B;
	Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451614;
	bh=7N2xJLXzoqmSvjvZ0Bc3VSVnQi6dvF78VzUf+W7rkcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FDCCfgLZVhfAKVUaXxJfYqvXlbdCOpAlpxw+GS/64W1GBqsIl6oypWl+AqY2b6XqT
	 AcezhnkTbtcc2NN7uQB8Y/1vwqRGRsJx5YqTXHE8axkyqB/0F0mT19bVpXaR0RFaaW
	 h7FzX04S1jFMSI9XoYU+p7nP/3nCTx514eyQPNC7GhU+dvH/04gCzOaomrW4FEBNF5
	 o7YszJVzPoS3LPuptM1xZp/G/X72aSd/aMOlLLhfd+6wsP3dB01vGh2pL31I6qEEhy
	 qfZL+CiJ09ZWwCmDkz30hvYYW760gs3S8+vwu4+Kr5RRVicW6bHq9qa0RxHVRQCe5i
	 ij09w9UaQqzqA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:14 +0100
Subject: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=david@kernel.org;
 h=from:subject:message-id; bh=gA1Rt/0maGgSDGz7C39t0WyRACv6Ca3u39pSulNV8eM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX432Tnl94550Dqu5SnaxWZSowv7ZpzhVHd84bmh
 aV2fxbodZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCR1t0MfwUuW77PSozKN/e+
 +kDwwXwWro8GU/ujrI68t5aZv9Rsdhkjw9xFkvOPN31On8By/egfx7czeFb12iY6nGJnWnRnJkf
 bKR4A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C19602000A
X-Rspam-User:
X-Stat-Signature: hfejxj1fjtyqptu1c4tdfxtb6admaahy
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451614-633125
X-HE-Meta: U2FsdGVkX1+pP+d3vrvUNefZqNcDcZL2gK9uyBNUSNpCcJfsfm9B/6TPU2l9f+emtfqZG1AkNsTKkgwddn2jQHOeer88c9NFPgVRhjO/eQz7WXUGND0sGkihR35RqSzjJGuXf/rb4xpkh2OHUvW3roT1231KJbVp9rIcmzLhLihOUk66p9t92opU5ieQ742uvLY1xb4Wx/vNdOfUbKaVNwfzD5sxG2RwSq1Wa40+ZR72XDnAT1v/rYmXSvu7jtZaqWf8ZHkqcbk6hOhQA2C63NS3EjQxL9U0MEwFGGb6+er+bawEQquegrlfZef7vfd2H2Jm1AWr2phKAY6BfnBjmjKp+VpQiYjS3SdFGTeQ4ld4rHdJ75wTRzGAAL6uJesJngNAfnhOlSodjMTmvsGTty0Qqs1nQDbPJ0T3P0hJAIRlQAeawl8HTOaqccENyRHva7SrfOGET8gtdsTPSWO0gAJq5A1hAHkEe0FwOwuVOwZj54NBGKk4jEIOFaBJNC8UbiodxbAY2RU3dWzW7ErE48+nRWGP1JR9AgO9dSZZEw9mvWUtFgl76x/ZeGHcqrfw6KND0ugt1rqao2I7d8agzWf00ip51t7az5N7okwg6BN3Ji7usrwmP7LahTPQrMImk51xMnl1p0c+bjyaPvBlZUSGVxfAMhOnqZIpg+GZ17rG5YYZnPf8rZ5F1TYmu12KuDJQrkJRWN5EI1cvZoAgyoZLgEGo6gtpJsmAzJj2rBha/LfhmYNvjBe68IzXiRC+STkO9abAMKZHzx4dqUb9O3zdaeFYqubG8TpONCpRFckN4glxSuNyKVbDo9p/pIbU3GnV5E3+kH4ccQZFYlA46S0fJXU9ixd66e98h3dYff5mHv/O09JNbs9JGc+FTTrsSHLPo3AqhgK6Tf62riWqj+daTBWdN3NCBGKMHDmSSoAZR9LWb/dIGhL5ZzSlz/WiQFCXKjabjCtlrkuBOTK
 W7oBMvko
 Bl1cm6GGy53F0hTpQFKrA3SyqdQcy9rcZ4Bmlr8L9ZpYq6pdV8Id19/pua6lZ/dDLsi5HVPXG7hQMRAZSfSy4KBsxOI36kf/JYgV/7B5/93JWYklgiqd2e+6d8Nqe/RyGEcdOAvJZs8laOQdivg+MBZovEcBYJljImFObBPew4bYsoZdxAu1smCzdzZQIDMAYoA2zB00FmfxRMtCvL9frL9DYijHhInkrxK0ukj7b7LmyVrIqsKkcBa6kDQfFit1f+f0ofuQ/K8OJE7kn7lUdq3JGKCJNwd+WndIiina2oOpHdx8c1mbKHXU0Ml2QQXMhgJymlzpn59gJcBKsBwmR1PKEzkQF8jlCfEzmhxRoPLCCbXY2ZbnpSo8Gw5KUiZXg9PgvQh5qIe0uBHUzP8VOi2CXQti4NMc+FJudaNFlLtZX4V/zuhYnY8WAQC+25cmTV97eKnXHRxzmIQl5KGAr2PSuqsTdGGrRIiDuR95+TZXtPiLOiidIkR1qsbUB5qQrGv+Muik58DQqKnx06BFCE5RGNpLaL/vA1JXIvFLbl1HVUiFHLvUAQ3HdLobFLAwVC1Jn+bCHcR6BCoM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We recently taught various places to check for unstable address spaces
before populating empty page table entries in CoW mappings.

However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
MADV_COLLAPSE can currently collapse in a completely empty PTE table,
effectively placing a zeroed THP. Consequently, anybody still accessing the
MM reads zeroes instead of failing.

Let's fix it by checking vma_may_populate_pgtable() in
hugepage_vma_revalidate().

Note that checking under the mmap lock in write mode is sufficient.
Collapsing file mappings already checks under the PMD table lock in
do_set_pmd().

This has low urgency, as the target MM is about to go away anyway. No
need to CC stable.

Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 1c9fb79abd627..3a43063077ad5 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -26,6 +26,7 @@
 #include <linux/pgalloc.h>
 #include <linux/backing-dev.h>
 #include <linux/cleanup.h>
+#include <linux/oom.h>
 
 #include <asm/tlb.h>
 #include "collapse.h"
@@ -1053,6 +1054,8 @@ static enum scan_result hugepage_vma_revalidate(struct mm_struct *mm, unsigned l
 	*vmap = vma = find_vma(mm, address);
 	if (!vma)
 		return SCAN_VMA_NULL;
+	if (!vma_may_populate_pgtable(vma))
+		return SCAN_ANY_PROCESS;
 
 	/*
 	 * We cannot collapse VMA regions that do not span the full PMD. This is

-- 
2.56.1


