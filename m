Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74655606A691
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9c46crm
Received: by kanga.kvack.org (Postfix)
	id 91B696B0641; Wed, 16 Dec 2026 15:08:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CC226B0643; Wed, 16 Dec 2026 15:08:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BB496B0644; Wed, 16 Dec 2026 15:08:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 53DA06B0641
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:08:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DB24AC0B40
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:26 +0000 (UTC)
X-FDA: 85550933412.18.E9E628E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1784140012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9c46crm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451705;
	b=VSAefGXk3YEgXvGBP4RZsJZIcUg0KPYBKkmWTYbbiJ0cNsFSbESChBGaQgv1M+gE9t+Yja
	mHk8RtGkVlUYikoSrfSfKLbBzEzSIx6RcjIHHGeEwehTYUm4QX6qj6fmVPU/wEVLkxusle
	qEjpSD+GpH4+Y88I0bwPjJNGDyDbKus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yaZmvjSNR9BlBQHCxIXsB1Mx5pIEuJ5KNHOn8PAHMaU=;
	b=RjM3vjmkMYJqZr22uMTHU4ZhMs0/IAtWr/ONr0L237+U20JWhImBqK5q7WGZ2na/LR4om4
	rxkWOBAcdTdPF6BltOmM/ZGnfBbiNBeTngzzJhz5uJkRzWCINQu/nJa6Y6RDRnBf2/va6Y
	XpSHjzrcXTAsFYWTaLVYhm7qhv86sVw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9c46crm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A8F1260F91;
	Wed, 16 Dec 2026 20:08:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AAC1F00936;
	Wed, 16 Dec 2026 20:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451704;
	bh=yaZmvjSNR9BlBQHCxIXsB1Mx5pIEuJ5KNHOn8PAHMaU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a9c46crmTYrnzWah/ZlXJDtLYA2rUtXtUCUaFnu1YavHMMAv5WUaLusc5lhlkZ7U9
	 HkE3eM6LLk0+wEeok9U62URFI/Jb673EbEBaAPvhBuwWPxm+tadi4j0SVCN5871xjD
	 c9RfDoOsX0tiBiWA1HudwxHvd++gsiVCbImbSeD4zopz0oo/+LRQhdMfay/ik4F7eY
	 7D/6MnSY0jkpim/QEJRsK4kQ1+ADKbmMBysEJbfD+18fKyjqV7JlIq1btaP8upRbm2
	 C8jCb8sKoCmjfpm8wEQmOanCtTXGtf2wbDLB4OJVd8nfJgvG0Wo0SrUdJyD4iJH/yH
	 A1Wurp7KjS/yg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:20 +0100
Subject: [PATCH 20/28] mm/shmem: don't read zeros for a hole filled by a
 racing write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744; i=david@kernel.org;
 h=from:subject:message-id; bh=1xLmD7S3/uY+larLCh8HdlhwZqOy6+KWUwOShUCxziU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jU2n79/ceW5XrEbFm/vb+YPn5/Heuro/n/TC+tq9
 KXerxL/0FHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBE8gMZ/ooueiW0dWaUfk7L
 jUNZHyYxPT2asXX2jRV2qXwe7iab3csYGf6mBl3U4vHnaYnaf/nK1iVaL7x5/7C/OftIKuKt48b
 pJlwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 1784140012
X-Stat-Signature: 85ajq1hf5d4qk4gad5hxrekpme1fr39u
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797451704-100627
X-HE-Meta: U2FsdGVkX1/gLshPnG43V2QK5u3gPviE4cheXEdSVLP+fea+/ttP09brGW8beqUlizdyuvvK6g1F7KpSyFzyFSiARDvRkLGT/FEp9x05cHpmS12r+loF0Qse9YSCD1fZiGhZQlgerlrFX78NY/fLqZ777w8fwjE8zgusaduER+EZxD0vWuyOVsIc7RPXx5MFPPaLcS7u9veuMs3ckiI0E0ZmaKO1r5wsUAIXbRDimb4mbJpybW5hrsBcFc7t3orNmH/tsbINiopdMOl2BGcU+7qXlS96v063HA2B18Achyw4kaIcfxJACUL+HjE7S5GLuv5HWzSNV5EpNBRL6Zacs8wVYBK8zsiJ9uHpBoIQwPtRn18iELGMwyApbap2x+cH0GWG5r3Q9e+exkjO4WVtkvYVNiDIUgRkj5lXopyr4p5w9GeXTOA4+J5n7jk/q8Rw5Xar4kmuwuLuCa9wbALDnfjTHe8U+dtz1Yq0zGsoJAJQU5CwOVWuP0UBamFkiR1Ws3oM0HwzFfz8AksRdHDWfq9SvxPmCS5NaybzZY07Ev7HTxoznKaYocn43tH3oeAndzeELndXnNzfxBlgfbbyKW0/7Z1z+l+r3pHOOabh/ngjc6xKkPiwt0/NOdOo3vAkiEKPiI0bAx+uHO3rIsMC8O/yjxjl+X0+PnRJsZgggOEmEMCy+yLDem+yJEVqBbjIg089u7Pt8DeBRkAn4KtxJcH4c6msDN+eaOBJ2XR2jClJfg8sF/cHfoX2adft2Fa5Laut2XLCXCSDmEHOb1PDf5kGRTodRXUtbIAmZUHLu9G2sWs0IhDPPt9fBzAtkHvPrVqW0plvaDEF+zazt9yJhXfKeNVcXV5K8ZO0mJHwn+PgNOst8+FrGNBb5TErG3NWOEEnlhZBFjofILwey57XVletuMY+X1R1P/JxoHBUR8h5pHT9FEtpCb3ukGsj/JnEH59vzyyrwytXylnlKP9
 dKX5pUrs
 VQvKkanVB5kBsvxhl8XWLSsBF9jLx4diuXJOz7Sv+vOhBcPUuFOjjqtTii8gPvrVEE6FSYkKiXky15M35WHqojvDWwA9EB0AoGD4diBKjZFDK7bC+KVquZ8fqeAAe+/inioM78Idc7tCrN42OrHoS0Nd0TVMjb4YeIwaK59A8UBdIYzn+pm1+1zTbHluKbT/cPasZVB69jgbgjqs6xuAXkwAossY80tbubFZYEOO+UlZx9GBD5ToEuwHZuh3+66JDe+7YZBKkWo9pBFUGC+dtTpH6FpXBlCilBSVIMtbepx3MVQkTkJAlQk2j4TwozEItNhZIXRUmtjYniG6gIZICsfeUkVupngs4shAkmdSa4AWJG6TCnLJ7Okfyn5rJry7hdVh8+yZ2YbEB4kL8/bHfwL4B6fFBYXWoOCFTBnawoOTOipTp0NgXy1MX5lDYHbv+WyfQiHc4O2WoLydn+WH7MeXIVgf3y8x/CXpAV6vCDpKFPqyeCSQjWDtztza3ChdfaUBUo4gSmSUyblzeJjW1Tagpx9i7oYCqLBqi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When shmem_file_read_iter() finds a hole, it zero-fills the buffer up to
i_size. It runs without i_rwsem; therefore, it re-reads i_size after
looking up the folio. If the file was truncated concurrently, it will
not return zeros beyond EOF.

However, a concurrent write can fill the hole and grow the file after
the folio lookup. Consequently, we return zeros up to the new i_size,
within the hole's page, instead of the data that was just written,
although these bytes were never zero: they were either beyond EOF or
contained the new data.

For example, if a file was grown using ftruncate(), a reader racing
with a write that crosses the old end of the file can end up with zeros
instead of the written data.

Let's fix it by limiting the zeros for a hole to the i_size we read
before the lookup, using shmem_reread_isize() like splice does.

This has low urgency, as it requires racing with a write that both
fills a hole and grows the file. No need to CC stable.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index be722b480f7ed..8b0bd5ae8804c 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3787,7 +3787,7 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		 * We must evaluate after, since reads (unlike writes)
 		 * are called without i_rwsem protection against truncate
 		 */
-		i_size = i_size_read(inode);
+		i_size = shmem_reread_isize(inode, folio, i_size);
 		if (unlikely(iocb->ki_pos >= i_size)) {
 			if (folio)
 				folio_put(folio);

-- 
2.56.1


