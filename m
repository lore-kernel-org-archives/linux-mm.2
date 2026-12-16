Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58877606A698
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4y9KX4r
Received: by kanga.kvack.org (Postfix)
	id 6DB616B064B; Wed, 16 Dec 2026 15:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 684516B064D; Wed, 16 Dec 2026 15:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 573B16B064E; Wed, 16 Dec 2026 15:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 88EFF6B064B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:09:44 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0E553140991
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:44 +0000 (UTC)
X-FDA: 85550936688.04.E280719
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4A4BC14000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J4y9KX4r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451782;
	b=Y+PmeYN3TZuU38Pr6mEi3XPm6EJG1sU4fMyVq3Ms9cgdUoKKfAsErYudkeQofNmH+P/s5V
	9Hf1jJ+h1zzEXPmnawQEDRelCBujxAu8CpQUrH22hcFSznXhmX8l226+zNMO+BuYpXSrF9
	ZP6mMlrRriFdUicdNFNsLfmTL2HFcXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gJjVBs3jAbDg5V3SsqFomWMxk4fpfAiW2MxIOAZpqy0=;
	b=FsmxEhIfYWim84hokz+8XnE4XD/+sBB4IIto9HcuIFGEmGrQGuJISNjuXDRVTBfF0mI+gv
	4EYTwP5VdIKv4y0qkhWsAm7C7VdwKEmLtGi4hwxyGN2G7dzFaihnCvB+w9KpLaLKPFi1EG
	3OqiPgOp37GhWc+YyvGZ80hehNcYt3U=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J4y9KX4r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB9B161D3D;
	Wed, 16 Dec 2026 20:09:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4141F0156B;
	Wed, 16 Dec 2026 20:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451781;
	bh=gJjVBs3jAbDg5V3SsqFomWMxk4fpfAiW2MxIOAZpqy0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J4y9KX4r+W3PDTHViJikGloi3+IPOIZxJI4hjupCaREoRMph1YDZKSxJzdzd+ZaV9
	 0rzzNx13QV040o+xLQ96rXZuvQiVNdHcLzqNYJDYJFyVrSU160wpbAqD7Rd9knUdEa
	 D0sa0bCNPsc9+yXe7k5VYelB+xS4c1GpBjG1WEzZk0BEe2CAAsLWR3SwJg1bBI+BMk
	 rsIugORTZlIL8BIC8UBSa6xu+fWN3asKnH9chxZaPLU14w3uDHyrOaM9DIORTolfY4
	 hMO3YjtHQi8MmYJWNOBFV+z3WPHi4zQIdItj3ezeSH42jgh3YqTQinvnD0+Yzn1EOM
	 no3TnuYAJ/2zw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:25 +0100
Subject: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1893; i=david@kernel.org;
 h=from:subject:message-id; bh=I8PzJG1XDh7AZliLOhDam3U01Yly8oES3NP4V+XxMV0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX5yeieSQ5ZbqFx/VTSBrlt96Jq97EXHC74+lhm9
 6n5k7eldpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARg02MDO2rpe39fKffWVCX
 JXgq4mv4ah33y7MiHJyX6M4LOJ7qnc7wP7pZLeGeZcOxudGSz+t+ui4QFjUXbAlZ/8zP5diJeHd
 XHgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x3y1xad6g54db1ie5picheeyw7dq8cth
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 4A4BC14000B
X-HE-Tag: 1797451782-60289
X-HE-Meta: U2FsdGVkX18PmjA7FUAOfC7qhnP6OplmjWvDeSPg6hBw0f4NQeLrrweFZHuzNdSWBpGZjlVL0oEckPhZyhJ5V0KZNqt8JCRsXG+FaMpAecZkTytFuIJH9iKJX/UdjTv8D7ALDlFVpUrwWfKQaQ3tfoOTlC6XlKaPVh5uo0VIR7wYB6pgNTkHm1XueWe87phM78tcpBOZ+Gz3zXeyn3LZZSuK5r0A6A6EuUB+HopwTbCE+t6M0IxuEDx14o5QqUbF7N+jT4hHl40s6Rhl5RpAcOrrM3i3dEr2k/rYsSkN+wMrZK1g0Pe1HUxydLxGET3EhIP+/XVanV1gGS8bq3h8rUX65ihjXUYF/XthQPQy8k128Zt3Oc3j43+Oms1QVkFkw5MANBgOrAKSeZCxOlOgPuOKtPGProQyb+Ic8esBfRAAlDuHwcyqUvtPA9HJLEzWnz57FoqqWZgUzPqDUdfdTioRjIv42BTb4TDja/ZQ5bu5xi9AA3Hq+OK7ePmY02Vy2K7EWTNcqyfiTWeMYcQarDtjODjmnCLx/ULhvt9ty+7i7p2ovaEfR5V+XGl229Z2Hr+1nD+OPnUuHEuLVcUKMbK6BgFxCKOa2LEYi0zoEMFc10Ob3jl9oF9muKVtLIFBXjqCDSYcPE8160/mjSxXzs9BXeLmgF2ASvygM3ufqWTqsBuD0D0m7M/EPJqtrNuxnoi8e+RhPXwy3sJBtmHtlRtqOGSKIH7oxUJ9nz25ikvuJka0qrOccBTwJJG+VRVyOXY5YWRXPxG1SYoBxDBlbi8IOgd2JoJMcClDs/ph1HCgciOp5RGZv8Jxh4yzG6LkGGpQS/rEILUXVE9DueSKR0WG0tBnyEsZRJ4V4rCgNzAwsGAVALuQHHG7BRnuxWPn9iNaqLqPK52+RwiH4PTVXTz0H5Hu5WZBGZ2ZDgQ58m0oWXwrIPC1tMMfVNCqGz0Ry+rNiKJC/a9rtoHdEOm
 ZCPFkrIT
 MWoT2RJInmg65SOyQtPs1nG7csd/yw0N4fDbTROgQadPciQYfUqOUJlVlH+/+WTmvysnLqYChxrsKkYqd2rhkqzSjPhNbCIc8vHCLWKFWpEHYibVEDFWq01dOVaL11c7Rqx5lAqVJJxahdCh5tnn5EiGc0z04/9lWXzszN9JbM1l/ARfhGlktGTbPIc5rOei2ORFkHttJtq5/owkocnK5Eu2i2SN6uR6DLVBU+pKJunarnSt8xBBclySfshmfCEaZNPwyPSadD6MwXh8x0/Ag5J+1w5Lufd2dGum1O0HPSjvXAfubEBjj7117P8mt1zLkZjC28a1qaNfCFWGO1k2LptW+mQ4g5QaDgDOKb5FbtCkNMZh49d5TNd4Z7cA7TvQ6gBWapY/lx4zIa/p0g7rU3iqHlOpqc6SHgwWgXIOoxxbdDQIfijvHmtGmBONybS1hzcEJ3ZVdOrRueIHCxQaVioUtsnPWYaqdk8wcy1fC/kcIPfVWsNgoGpQle5TzLIyXmymxCUvYborou+K6Uf88tPydpZAo+h9NkhSG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a VMA, walk_pmd_range() reads the PMD multiple times to check
whether it points to a page table, and walk_pte_range() then reads it
again to walk that page table.

However, ptdump only excludes page table freeing, not vmalloc clearing a
huge PMD and installing a new one. So the PMD can turn from none into a
huge mapping in between, and we walk the huge mapping, such as an
ioremap'ed PCI BAR, as a PTE table.

Let's fix it by reading the PMD only once when walking kernel page
tables, and retrying if it does not point to a page table, like
pte_offset_map() does.

This has low urgency, as it requires ptdump racing with vunmap and vmap
of huge mappings. No need to CC stable.

Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/pagewalk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/pagewalk.c b/mm/pagewalk.c
index e6493bbe6919e..b7b85f2221c7e 100644
--- a/mm/pagewalk.c
+++ b/mm/pagewalk.c
@@ -72,10 +72,16 @@ static int walk_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
 		 * fit its pmd_bad() check (_PAGE_NX set and _PAGE_RW clear),
 		 * and CONFIG_EFI_PGT_DUMP efi_mm goes so far as to walk them.
 		 */
-		if (walk->mm == &init_mm || addr >= TASK_SIZE)
-			pte = pte_offset_kernel(pmd, addr);
-		else
+		if (walk->mm == &init_mm || addr >= TASK_SIZE) {
+			/* The PMD might change concurrently: read it once. */
+			pmd_t pmdval = pmdp_get(pmd);
+
+			pte = NULL;
+			if (pmd_present(pmdval) && !pmd_leaf(pmdval))
+				pte = pte_offset_kernel(&pmdval, addr);
+		} else {
 			pte = pte_offset_map(pmd, addr);
+		}
 		if (pte) {
 			err = walk_pte_range_inner(pte, addr, end, walk);
 			if (walk->mm != &init_mm && addr < TASK_SIZE)

-- 
2.56.1


