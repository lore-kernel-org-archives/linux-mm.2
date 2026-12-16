Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A052D606A6A9
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUlqB6+A
Received: by kanga.kvack.org (Postfix)
	id 4EFB66B0624; Wed, 16 Dec 2026 15:04:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E8056B0625; Wed, 16 Dec 2026 15:04:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BDEF6B0626; Wed, 16 Dec 2026 15:04:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E43C76B0624
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:43 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 618FFA094B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:43 +0000 (UTC)
X-FDA: 85550924046.04.2929482
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9B80480002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:41 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TUlqB6+A;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451481;
	b=1iEHRjWN3yseI62EA/FmQPPmGxpIZu2Zru9C3NJbO6qUPJHRZPE3TfA3KChrvkl0YxJaKW
	44rLnHkY+76YxJwxSWZSP+wILUUhwDIElZiBgp7sRjINxDAJmK/6ixss3v/ydblGQJ0vjk
	WLJ6Z6JhDerl/XYF+wIC7s/kJ4vO3H0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451481;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=03Rsmu1LLR0qv2O0ygkv+V6fTKo958cpAhcmmS1i4Fw=;
	b=Jy4qtNQjWAfjH1E7MrueCyXaa2UwY6N3kFv6bF4KuntJdFobxemadVWpQ/lonvTfYLJaQ5
	iSeee58DIg6UkTLCgRqgdenNq4IFwC1uZ0ZCdTkt13tKOiM+No4BgDoOSCg6WAp1PIoNnn
	bj0bOx2AmM8M7RL5rzc46s70TKyyc6k=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TUlqB6+A;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C90C6186C;
	Wed, 16 Dec 2026 20:04:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDC61F01562;
	Wed, 16 Dec 2026 20:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451480;
	bh=03Rsmu1LLR0qv2O0ygkv+V6fTKo958cpAhcmmS1i4Fw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TUlqB6+APk/c5fieoZWcuUaBEWTDRIzRzZng9wHTt6HaMHImcgxpWlJwUHhYFGSKp
	 QDUpavBrpu1TdlSs1JEvGv+DvPjnD5VnFTxYbOyDHRSu2f4j9hlMXAV7Z4pyXT0Mgg
	 kczTyGUdl+hUsftpry5yyyAswhhn+8YVMoef5c5LlEgVU6F5MbMZjGtE/nUZtvhyb8
	 pmSV6TBS9MK2rJF++/29wur7P0sxPSCD98jqJA2USy83pSl6UbLWQgPT1dTgibQLlr
	 qMjTil1EqQ8FjFmNRQFN1CRr/vH7YcvyTMeyUny6pMXs7kalVzYtZPuZ2OV77fxZBa
	 pzifCmUzByEAw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:05 +0100
Subject: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get
 replaced
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371; i=david@kernel.org;
 h=from:subject:message-id; bh=7W/r5WzXjqUCcfv7SvlAIxI4fAq9APHg2Og3Q7KREQw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXfqpsX4p4jcpVhYWjE+tV5bvzpAcuWWPKr2No29
 bietc3sKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCJSzxkZOiTD3N88bJ+mP8M2
 RfuUmrOx/eLdyi6BNQJiN9eEnp8XzMiwOdfQxO3mnP9lq7df/rZNqMn/y9nFaYdM3fzXV+av6T3
 BBQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9B80480002
X-Rspam-User:
X-Stat-Signature: mz3859856j68dkgqeoitxy1qb1gfcw8c
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797451481-819192
X-HE-Meta: U2FsdGVkX18KQ/tW3I3yj6g1ar8uxTNbBpesS2jfXqNKPRXoqQIYTzPiDZ39y8MAMYFmRATbj5KjqGflt80ntsJozx3Um6ZrTmL58qxyIy4h028UjKB7w3CUHLw0LczpN2o5c/Rb204/1O2gxE8kovWcUtv9oWwcETLOuxwRj17MSP9H8tXYgtMyr8FfxK5lZRrABYxCZPCQSFwhnuZjXksKirgiRetOdIJReL0ha5NtrtbbEq3POMUd4QsQFceG5Som3MbCgVZfCbBXm8KsZ9rElR8GM8g6js9wPGfyZiZcUsWdgI/bQxRD5wYxzWDUUp1q5P79yIh1y/rHNt2MA5DDeW0w+hKqmyaPybawHu2akF/EL8NIhm24ja+EO7ESGtxW0owEPW44XEgvt60u7uo5e+lp8OsMsrxoWkePW8sPkX08Gy1NKckmqNfWlkNh/iplOEGP/+37asDOdUfoYeR5qIiFErvJBZu/WldxDwOR+aWiflnJHjDS4Ppa4B0JVnrttot+dOfVUP3dazumAM/JBv87j7+E8kOi1nZAROjXFiv+txCD6bQ1tVG992VaGwK1Q7461MzeTVOW8TFmyzYSsb3VklXjPBX+jnqi80wH1W6NrPiLvSZOjVHHYZeINRBHpk/DlpnTUctrW3k5au2Thez+OwZCUlUSIXo4cyelKYEGpqq6T8WDC2fbMb/x3Kw/cschYvnJwAIiKKnb3PetQO/vzKNc1DtcG9HFGhkPIdVMvPXLiDNJ9Pw1hF+oNwL627lCD0IUdmYQv2FvAth54TsQKbq/mu30g/oOueiCerJ9moTKrkzIuOcJTEL8G/Kua9SXoSGpyAyPRK4REWeWa9j5r7k4OTKdnIpZJneSrOCw77G3+DR38MacWbB+7hQdjT1ShR1dfp1TKNsEo8RuVKB5m0+NK60E4Ktejk4HI7CrShkJkgd7JpD9aRteBY59KCIReloC6I4vOpd
 qzir5nST
 iSWeZ/lsFUNUWOqc16pZaLH3yffcgiqPI/fyMCfy4cLIDxmdHRZWlcBG9ZsYq3mvUK3E0v3h2KEyAslpzw5uNUGAjz1FJ52jtnXugKZ92kuvdjhDFwyca7rE0LojcJ7ru6lwivCQrOZv+NGaaNK0VzZsVnyl/kNBNR6sS6h7o04czTZaCUW1AcB+xmQBYGRkf1yx4fIj8qlNZ9KiEtHhr+GKugSSKTVX3eT1PEhFitdOz1PuzqZxm6hPR0qOXxZ53FPNhYv40xX0bbhUhQoeRG4mksffHDuWfKIANigmvdFfCA8TZzIeXZ1b13mtN6HWeEVIBAptscvYtdgYA1OaUzDyaFuFhPtdjeETXBCa/fMij+GVNH8KXPF/AGUoAYTzuVOMMkZ3I7GXNYPPtZNGFOZ54rWViIcYrRHqDCL5D0T5fIKjpk6OfWXZEJaD0/dL9VmZ3rpBPaaY6H+Zxxp1sRd6ODnhm/ricuQvKQJqO4KrLMfU5MR5yS1NmBj5TrZontrgp6PbiKSAC1Z3FCVr1F2PNoLi9KOMEjjFp1yP4mohDN+wekXHI+KWrgse6aAWTGaZsTCri8z9YSLpfV3XsdyS80rOhNv7p6VF4ZgHz7DKOXeT8VtjomAANMyyZtHgGNGDOnt/GE1wSwn4RxogwIhCrPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_vma_insert_page() can replace a PTE that maps the shared
zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
page counters.

Let's fix it by calling ksm_might_unmap_zero_page(), like other code
unmapping / replacing such PTEs does.

It's a shame that migrate_device code duplicates core-mm code in broken
ways ...

This has very low urgency, as only statistics are affected. No need to
CC stable.

Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 07bf84f6a8f38..e5841f5a3c39c 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -5,6 +5,7 @@
  * Originally written by Jérôme Glisse.
  */
 #include <linux/export.h>
+#include <linux/ksm.h>
 #include <linux/memremap.h>
 #include <linux/migrate.h>
 #include <linux/mm.h>
@@ -1180,6 +1181,7 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
 	if (flush) {
 		flush_cache_page(vma, addr, pte_pfn(orig_pte));
 		ptep_clear_flush(vma, addr, ptep);
+		ksm_might_unmap_zero_page(mm, orig_pte);
 	}
 	set_pte_at(mm, addr, ptep, entry);
 	update_mmu_cache(vma, addr, ptep);

-- 
2.56.1


