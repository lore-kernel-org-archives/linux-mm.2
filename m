Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E828606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjC0KQHE
Received: by kanga.kvack.org (Postfix)
	id 0D1506B05F3; Wed, 16 Dec 2026 15:03:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F29646B05F4; Wed, 16 Dec 2026 15:03:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E179B6B05F1; Wed, 16 Dec 2026 15:03:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A30336B05F2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E9EAF140B0E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:46 +0000 (UTC)
X-FDA: 85550921652.01.25C55C2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 06FD640017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:44 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VjC0KQHE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451425;
	b=x2r/fulLO5UYsCnUJZ+JKV8TtczVnpdVW4MSCYMcmh9Bi+FfqStMdn3FQZkZrw4vuaM8Xn
	NBzv0T/SJ+RQLlXoGYEENipxwxRL7Ogr4ZsLiya3/zDXBkacK0eF833yP7P5TKYfEh/L6a
	XHFvsmOnh5k4DY/0We1PnCXg52uKxVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XiAjU6zfBtkv1YcM4FxN984pTp1fxpbjUpmKTmaR19s=;
	b=REj6gyUwVHcN4O/gdkWrrpNVjD2tG0RmFIW9kD1F7ddwwpMhuQ96gvemxzYOF83PGr03Px
	1yVEIzpsPDSJtKgvgP67vY6oX3KBD1z20+YADSxoe8j09qOF60ibroVmZxlzi8OITdiTLv
	P+UqUW4EucmIyid3dFqg9YOR9a1OzVw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VjC0KQHE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EADA459DE;
	Wed, 16 Dec 2026 20:03:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0931F01569;
	Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451424;
	bh=XiAjU6zfBtkv1YcM4FxN984pTp1fxpbjUpmKTmaR19s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VjC0KQHEQgm0pvXhylcxFBkhREnyA2AJRAkiiIS/wkVG5uoCq7tDcXsWDlS78WMZK
	 8D+ntuSOQ80eUZ6XcCvWqoTSR9nPYALfdulgQnR43LvmH0tTTVTK1eIAzblXyaxRCX
	 tZBomlOFrcJtGSh/8PFH0VELvrf516FAnAAHE3aLoJG01aN/uAM6EP1fh395xEmSQm
	 3U/T0vl+bxhUEifTPXeiNDZT2t5enspF2LCeh/9Fcw+15YhldBy22PFTqBsmev5exH
	 E9RolV5L7naSD2yXGnw8uDJUpfyl/4avY9iF/nuS45RyqaUyIWtIXQmekOk3Xqs0G5
	 o7XtMUbn3P9ww==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:01 +0100
Subject: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460; i=david@kernel.org;
 h=from:subject:message-id; bh=e31dB30mnWbXpHT5eQp7NLLxdv+3xgkEkrLJBV1Piz0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tW1BP6ZMS9g6lF+DpEtLN/3u909WXgvPTvuyfPIm
 11Xp36a2lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEDngy/NPJeZ1y/+K0Scoc
 PpzeJvPnStskBmyYm6Uqf+3yhGKm/qWMDDdTz6xPmBT18+DJl+9FPnaEG634XzC1ZHWAzD7NVaf
 P3+YEAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: g11ethzgcau76sor6b5b861ij9u3wsx8
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 06FD640017
X-HE-Tag: 1797451424-159381
X-HE-Meta: U2FsdGVkX18S1q43iFmQKkFFgKC6Or8V4E8myv48rIQzaz59beQuoxNkH6Eqz7+guVlm8pD2kY9u5sK5yekLnUWozTvtNzQCom7c1Y+sV23GCwDeLHs5sw2ESGJyBQNBmBZUVfOmO2uoFNWNGEctWKq0xpxzJSobZakhgnW246+YjRLa9rkG2hRdu71xp5Qv7pu4E7juCY2TnsYqBKkJtQRmP71LdWFDZPH8fkRVbLBQRfgZe2Dyw+9/raxtetB6aWecr1RJiK3HrpMF8HN87/Tz/9Bmt6uZiVnbf57dIOKIIblSzVuu8Lh3dErImXWGZHq132Y/pzxtfk9NNtabKnrOzMIyqOdsAQ1McvYZC/W/X+IRYXjKR0DNl5YlAvSqD3oe6YQA1KEZgUrRHVNVVlFfev2I4xzyYO4l9BQukUYHbPY6jwKQ5XsLoFbS0EawxKqa5QCiBgUvg85V9GYypuT1va3By06dI2yROnuy4Tsu0NXL3PUZ6Ffkv3EIT+G7NbjRkWUKPDAPgW6emT6ZXdJx3Wl6eypoAEj1oSrmrnYFKAaP2uoKWP95nJG/QM/10Xnr1YViK9aLufleMs9cD0QmUeP/n7UYhk2RMxnk0e4ga3t0YnbYMK5Ua2MEdKZ4DsRgxD1htwCCPgkLJ9sN66i+okjL+vtNy9UuxDbPBBSEfW55i973e1O+lO2TDUoRjlztNw6Qrvy64fjm6y5g0EaG5yBEiC9S4LDgD/wt5Mlk7WxlTTyjYGNVq/5r+MZQrXtbjSWVlepUuJxUQP3HPqP+zEd8eBzrHb8aAD6rXg/aiHaqca18VgdASuKS54BuAAKZC6wOAYhFr4j+vpuAjMJGoj5n8x/LP/eFab0lvevIcWFrYBUKD3S2M9pta0hXigg/GT89KMzxn3J2/4YZTNdfdEdaouJ2tpDL/lF/G6BzphrG26P4AzBAtiMf1Jrz/OnnVfjjaxJ/pUVHCMr
 HJrvXAvz
 XJlbqFJJzFPnXD0uuBkf7w/gu8buZdaHD6Ql+lR/k6vmLt7M7XxaPKaCIIyqh6py28Rjgt8mXzki/3mxlXZ0Lxv0eUew/oNUaXVrAEhfR6gaMRayj+72JzX02wxSHNJQWHdhPsaNQpZC97XX3gmUaU4DRZVpiYzPlPTZMYZZfkJUQ9VIQqtN0WE7uFBTExaLyNu1T4vI5C82+jpQ0s8zErMsCX24ObyaLPEDd5DizLqt9fCYxdIzwtCVM390hhyREt/nYVFfd5Nzd7fhbpXv3rGJJCXsKb7jxlgSDEwaxCJ0NpVEFpGb/gSFTDAWds97m1EsK1VKFLvhv+9CJMw8KKUI22CFDgOe8aGq8eBXKMS+nlgRjbmf0grHc2Gsgfv5J65sm6vhecmiQW2WXaNqj+E2uvp0v7jC6VvfhWwcnjRueLu3SJj2eJGtS+myuEhpLVnHs782uR5+Ur+fZVPB/GcEH18MNAAw3GkeY9pon+G0cOMZcUeZZWFGx9Qt66TBO+nrYtle+aBssTe9RuiUegvaznXA2XFtypE8vnDczIl3REF7zFlEWi/ZqSZB9t3xnriYOBcfZuEuVpXM09yUh4Rl+vg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In migrate_vma_collect_pmd(), the fault handler still has the fault folio
locked, while the function collects and locks more folios.

To avoid deadlocks, it only trylocks folios it collects, similar to
other migration code that works in batches.

However, migrate_vma_split_folio() uses folio_lock() on any large
folio other than the fault folio. Therefore, a device-private page-fault
can deadlock with a migration that already collected a THP as a whole and
now wants to split the fault folio:

  CPU0                              CPU1
  do_swap_page()
    folio_trylock(folio_B)
                                    migrate_vma_collect_huge_pmd()
                                      folio_trylock(folio_A)
                                    migrate_vma_split_folio()
                                      folio_lock(folio_B)
    migrate_vma_split_folio()
      folio_lock(folio_A)

No in-tree driver can trigger this as is. But two page faults can deadlock
the same way if a third thread zaps folio_A using MADV_DONTNEED at the
right time.

Consequently, both tasks hang while holding the mmap lock in read mode.

Reproduced with a modified test_hmm that migrates larger ranges at once
and sleeps in the fault handler: after fork(), the child faults on a THP
while the parent migrates that THP and the one before it back to system
memory.

Let's fix it by only trylocking the folio, and failing the split if
trylocking fails. The callers then skip the remaining range, which is
fine as migration is only best effort.

This has low-medium urgency as we can trigger a deadlock, but the race is
hard to trigger.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 3e5bd8a2ee136..d59413d92b089 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
 	if (folio == fault_folio)
 		return split_huge_page(fault_page);
 
-	folio_lock(folio);
+	if (!folio_trylock(folio)) {
+		folio_put(folio);
+		return -EAGAIN;
+	}
 	ret = split_folio(folio);
 	folio_unlock(folio);
 	folio_put(folio);

-- 
2.56.1


