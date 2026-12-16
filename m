Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A531F606AC6C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THAMY/6g
Received: by kanga.kvack.org (Postfix)
	id A72966B0625; Wed, 16 Dec 2026 15:04:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A226A6B0627; Wed, 16 Dec 2026 15:04:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89C596B0628; Wed, 16 Dec 2026 15:04:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 571306B0625
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:58 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DEA85C0756
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:57 +0000 (UTC)
X-FDA: 85550924634.11.A3FB327
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 134EA1C0019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:55 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="THAMY/6g";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451496;
	b=udCmOfwbTeJTk8o0RjFFcNU0oCsngBOoDUKqrO5ak42Pplzz7MM6Ymx45WgwFasojam0qp
	784jj10Rz7/XJLQul7zRQWNsG+qA3iQR2OwpcbRDkh8gdT7mwt/a/FYjQJmsrbWpPR1VJu
	IJDcr2qi2+G35vJRgLyVU7y27M7UHT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=najYKZnklPIcAwzmg7+LeZhVGjM2CCQvNSc3d6sDyc4=;
	b=OQNUuKLrrfnI2YjaeCRNt1fHPUEuCD+xxYxGZX8QieNMQevwXTfwopTKKdLf4+dLmz/wCq
	EQsVRHCuRm6iFS1TZp7jsf9FsGEY4jL7XdFY4pN6PjFNvY+qjcV0KcgoAHncJpkHE5h+ga
	H9EFhF8CkSRvujRABcSbucGrD2a1jUs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="THAMY/6g";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CBFA620AA;
	Wed, 16 Dec 2026 20:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698101F00936;
	Wed, 16 Dec 2026 20:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451495;
	bh=najYKZnklPIcAwzmg7+LeZhVGjM2CCQvNSc3d6sDyc4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=THAMY/6gTXjC5bZ6BMxbBJbijLkYooRf9akRD1aUs03FPROjVjoSXFRxeC5Jxxlg9
	 Ns2QfJn/6MXHqZxriBOrtK1kNps7cAP96pu+4dGJVKaGuzkRwO8GiSfCF4DZ4+dI+f
	 LPWs5fAPpJqAZ5TlvjuzS8lUpuYlf/nIpImAGFuwNDRQgQmWQgJZZaFb8+W+jh9xMh
	 x1RKfF852V3PWHxtTnjUo8k1JeugLO9l7qTmVAwkApjzr4hUeAIskjtSxaarq1YKVF
	 Z/0Iu5BRKb3c3SdgtKSxyTpxpziBtaiQD++FbmtqNeP8oV7OxGOR6/Rnvu596NS0Pd
	 jCu5jXkxK+iJg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:06 +0100
Subject: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2804; i=david@kernel.org;
 h=from:subject:message-id; bh=1XXiBZuzza4Ml3GMiqMz6VpmX9qay30+l2/S+miUVqA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUHR078t+RNy+3dZTcUZc7/2Pp0Z2/PCi8uWd8kz
 wnNr1R/d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRaRcYGaYteT3v+bLeP/8y
 z+pHmrDkKZRzr11gu/tdzi+xfXfXBS9kZLi06M6HpIsPjeZmTLsZ86tjo/LeTxG3YydU9T85ztu
 UepMFAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 989gfprzcngixubx5fuijxpszufw85cf
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 134EA1C0019
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451495-942298
X-HE-Meta: U2FsdGVkX186lvMTDs6/N5vZiSSm04vq6cY2016MpuN4hYeibxX9Hi6cCLDU4pyc0bEKZybcOm8Q3fiUurRtXK3vtyB1OJFOl3jl1inDhpFGmNXqIaTSEyWM2qmxV5al/9RO89SWc0AXVTUro32XVgDpxV3ELSKKdZ3isqjWaA++EXvXmOQ0te0eOuK4Xc4VCTaDOFA8n+TJkbB+dI5ND9hbTa+Ch7C9YxdKMXhqwkOXp+VWfFYvItm3Zm1uxsoDEJh4qKnT5uGA7XRwdwTWIWfQOwsNqIYQdnojquLvauAPDQU5FOuHCqu+EXhbMdTfFc7gnzyXOe53TsZadff1NqOKlv0DfmL12RCxfoUf+ajizCurLUHKyr2qDMbBEoHyRxBSW3eYjphWwXAnq+1ErRjT25hNz57Hcmkzv1vpYgc+Il1YrETEcDEsUzAFo9H+X5lmwoWbwbIR8twf1jziQknuTQaySnJdZZgRDze6a+5mY3R5qWyVxbxiNhhuhAF4jsiHkcoW0Z5kbb1kYvskcVyQlT7zlXkGxuiTjGIogq9+pvgN/whNZ3zxY2wK5F9SPlRS3OPbJ28T5/OWG1wWCtVZf4MteG8fBiXel+X7eSeMFFQf4T+8XFCgonUbNFpnEBAngRQZeIeHLK3fFMAYHKsHWHrPh3uNgdolbky/eDBBMFS0/5QrVr/XUj0qMwNDPJLYUMmuZvUNoc371ikGeEDgSxi1aZFpM3Q/7Mi48XAawKMrB0y07dEzfgxD3lAjqUDj0zk0NvnNfrrHNp0igu8Li3KVKy9Cp0VpFP85RUxR0FiEKcEmVsuPzuDgHJf+n2K4hKA3gK2F3bl5NyoR1Auwet1pgPzA0DOljPVUp2jT3tJqhKzH5uuDbo0RxQPrEqhb/xp2XY/3fyunvtCelr5BEMvD+N2jxVxpZ+pm8B9oVsaWppIgmuoBC/WDIJHpbtM013EHZFcKhGTNHro
 tQbvu7fc
 8RuRGpRJWRYQMuGpUYuhh/l4zafjW5WEjaqZ8iWRBQJFTqOHA23L9QOZ8/awSATRL//CRiGtkox/Kr3y5nMVMTJ11OQMFe17w2E0eqZ13HSdiTtjTkA0ng9Q5zlMCcIyQpfTFl5y+eZZb78YoIpVer2sM6hHsXGAX8RrOq6ZEbBu1k5V2o83MQS/wMEz7M6Jjz+1EmR9ID+iAYhdZ0uIUnF0vKEeyLmzTNbYlrU81MpyGi+EtfRl8l+nBGXHdZGSe9mP+mN0zCMXz67vNagFIcjmTUd1vPbvBjSuCmagvjCv0WW6E8YKXdvdiHeafovfYoRAeyXc4/OHmUSdx78VAOZZc+60d8oHXGXdzgK8ug7/YdfFALi1cRqks4e8xCEyOtKC5SeZX8yDjRDpo5pfF+TNMZdAQJQkxfWeKznBukJKiA/bqZK1Bs7GgljJwM7P2L+6NKz7Fw22Qzout8iUBzqnSYVORBHF8ZGfJvHZ5bmUhd4VO4NVJ44cDkJprh0W7qP6VwnX8DioeztJiwBvBCvGaLQV+kcGH2KHzOD4ruA5SkQZfsHPhQy/30oR14+CkG7l/gzwhxtcSOzQ57GaRNJNKTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

The page allocator clears the page flags when freeing a page.
For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
lowest flag bits when a driver reuses a page.

Consequently, some flags can survive. Even though ZONE_DEVICE folios
don't participate in LRU, we can still inherit some flags, for example,
during migration.

For example, migration only ever sets PG_swapbacked on the destination
folio. So if a device folio that was previously an ordinary anonymous folio
(PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
swapbacked when migrating it back, and reclaim swaps it out instead
of dropping it.

While setting some of these flags on ZONE_DEVICE folios is nonsensical
and should be cleaned up, let's fix it by just clearing the same flags as
the page allocator when reusing a page. Note that we have to keep
PG_reserved set.

Reproduced with test_hmm by migrating an anonymous page to device
memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
page is swapbacked afterwards.

This has low urgency, as it only affects device memory. No need to CC
stable.

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index a1e99a4c55c56..96e61b93469fb 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -491,6 +491,9 @@ void free_zone_device_folio(struct folio *folio)
 	}
 }
 
+#define ZONE_DEVICE_FLAGS_CLEAR_AT_INIT \
+	(PAGE_FLAGS_CHECK_AT_PREP & ~BIT(PG_reserved))
+
 void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 			   unsigned int order)
 {
@@ -503,12 +506,12 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 		struct folio *new_folio = (struct folio *)new_page;
 
 		/*
-		 * new_page could have been part of previous higher order folio
-		 * which encodes the order, in page + 1, in the flags bits. We
-		 * blindly clear bits which could have set my order field here,
-		 * including page head.
+		 * free_zone_device_folio() leaves most flags of the last use
+		 * set, so clear what the page allocator clears. new_page could
+		 * also have been part of previous higher order folio which
+		 * encodes the order, in page + 1, in the flags bits.
 		 */
-		new_page->flags.f &= ~0xffUL;	/* Clear possible order, page head */
+		new_page->flags.f &= ~ZONE_DEVICE_FLAGS_CLEAR_AT_INIT;
 
 #ifdef NR_PAGES_IN_LARGE_FOLIO
 		/*

-- 
2.56.1


