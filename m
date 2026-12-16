Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDBC4606A6A3
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ianO/MyC
Received: by kanga.kvack.org (Postfix)
	id E743F6B0649; Wed, 16 Dec 2026 15:09:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E249D6B064B; Wed, 16 Dec 2026 15:09:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC5B46B064C; Wed, 16 Dec 2026 15:09:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9737A6B0649
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:09:29 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 33692C0B42
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:29 +0000 (UTC)
X-FDA: 85550936058.22.DF79311
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6E20AA000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ianO/MyC";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451767;
	b=Ky+UvKtt6cc5B+FdHhRWdZa7LePMNhg/CN8j4ewtjzXbidlVdDuKoM7SHoklLWtKKRLipg
	bUbEeD7fMAQwy5XbW+ibUTeATCi9xoUPLxZsbYmDbVtDgBMRd2OieA2ahDDWDB7Tti35th
	H+GTAQZE52+9D9DfZMCYoxd+rm1uyB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6rUJd6bJOC3I5zSbdaLc1O24YKQLUXp/WJfCS9NTqLc=;
	b=GZmM6yedGJhhD6J4xkMm/dG78muj3V/OAWcq9yKt5N489CkHBzImZ3/SXjrdRKzSpWihF+
	/HRpns2g3s+Z2ObKcIzljuR77olzt9HcxxJZef3u3W8khDe7DhWQwVZbz9GmdMdtvZyAOX
	m3XPV9BEFe5HSLSzDZ4McIn2p3oDCh0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ianO/MyC";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F5716111E;
	Wed, 16 Dec 2026 20:09:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D381F00936;
	Wed, 16 Dec 2026 20:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451766;
	bh=6rUJd6bJOC3I5zSbdaLc1O24YKQLUXp/WJfCS9NTqLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ianO/MyCaNQCB3mqnyLs6X9/i5VIayWPz4Fy1dkbpP3bI3EHkVSHTaJE48gC70rTk
	 PaCYS4HfUb8k61r15GYstP0/2b+f8pT+rFtuzHcNTxrN41ynKdnBIW+5yfHdfj7ZFR
	 eM1fOSLlj4k0cirNjjiM/hmiI7q3xUIIlF+HIQWfXHbaW9ETaVAkSRzolYXnd8wxYl
	 clIdQjByWh6XQS1/RsXF0YzJBT0bfA6b51zoCXnZ+geK+tu7ACsP+0o605NeunM6vz
	 L6vsUHEsMK+JcGocsFtOGoGBguI7MMRi9mF54T9ahUswJMtLYyYdkvCaiQNo4xhc81
	 k7cfSwKvp2AwQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:24 +0100
Subject: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1976; i=david@kernel.org;
 h=from:subject:message-id; bh=CuAF2MbMCLQo5dmBT+wXec18SpUsRdfCKzjx/aWGhd0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXuYP5S+lJB3VHDwPxGhUD/hpA+a0NWpqndq/95h
 LS+4z3bUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwET+f2NkmHOzaK7GPp3tYopP
 Tn9SDOmPc5LrOFfxVuSqyO81vC3F5xj+R+X99lqw6+IRgTZpDvuJuw7+DZcMMO0oLHM10di+Xiy
 aBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: ja8brgz9exk5ufsddyn4ob31hsw7grfp
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6E20AA000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451767-176939
X-HE-Meta: U2FsdGVkX18LmSN1CpsW1UkVYIyl5EGIAmH3EDg3/hzFlDMy/LDjrw3Gt8kFMX2Wu9zZQ4zbSSl9FfZnb1DjRWX/gva1ckO5tfKRVd4+WbZJi5I76x94tWGTzKEOjF7fM5qEFid8qDhIDVSUHNdhvTsB4L5RCaaKi67pXYYemMXCj6RZzjvtMQKr++G9NO/nmIIBZECGj7ZksKeHxxb5+qLl/EBJtvXbhYcA9pIueNPiIWyXIlDuyKjKgqCk6AiqhaN1B2hmqocNxGWa+zjVnsvEvK4n6w9rTkoUv0LiUr/xn/7W4nR+8d6/cANLjtjMWhUgAbgQYVXEoCCGNTmK40wq8JfdpKRILCT4UTdZSGtReDtZAhkOS33dA44m2FlBymxNbpTO18KmoOxzad4mUqpGcv3Kl/hlNqmrEVVOWn/vw8xl8EPuJfzDreZ4fwMhBtF6tBWvTO68mkIDXbyMmff/P7rf8XeqiWkINDX2f/k0XMC/pc/qhn29E0phGxvQKUfcfuB/mZviHRjXaPzla0pw5fgVzG3LHXvWT1NLQiffVedjkU+MrV3ICW4XjnWqxsAEdN/WL4lSJTQ6NUhwKVjY9sdQ93jvtdIyGjZ+EviDQAMjtX9aDSpxxS4YiahVAqGQ2Zq+K7FPjLiB+Qjj41MrAgR7Dzg+EkOggIw/Vfx1SsHgWAOIlwR6r1VhW7jVwekRtqj8hLpcmaaZx+NlWi9s5k5kOX25xHhWbE9lSc11BgzOL1mJhmn5nTTU3A2Cgl91SKkB/PejchP8gOTScXfAgNjB7V5g77Sjlh5Uckum7wOHWn0NyQ4Eko6bvuPrg512KjXo+NZUoyXy6gie4e/h/XQ2aRFraE11tODi4koJSu3oYxFGi+YU7I4GUgfWWWX8PT6yM5xidUIj5m6d6EXWXrLSrDXHZie7MiRgC3cHFRlQfsWZuCRKsp4HKJwt9STgSagOqGYpzDtA5JE
 hZhOs3IB
 vpq83Q2TflSR4NQosxMgx8agx3opIgeexi1uUvi3zMGBUJSbcZbA03n5y5lEfXMAUKPpy0E+46SaxzsjyJf7sSTKZeuC//xHARxwr5YcN1WVL8BvB2Vxw47t7Xijr52++4txOfiU1RrWK+qL+/QbVFSYLR1Yq2R/0ecxwzXAbDQDdN2fUeJpHUn4zG5vtsnRbvClC6hP49zQP76rWXINahf0ABcs1QOLMGBV01v9UCg1Xnc/QOA++T3a7XBEhOj2VgLOF1TIL9XGiCPH3PGUk5cOLWIhq7xDqWad05+rsweeyvwPEXs8jJYgojyM5+P11IyrOJvsrdGLIcstUJrknrBwiWU6GYjnmjYIN7DNFaXXyk/LpjmZb6P9zw1UR4f+/D0rococIIwsglko4MPYq1aWRJsiKjiVMsq6s6OkiUHEvuh7xMp4Fi/Tbk7uhqZGsTuAe7MLFDvNTT2qPHWVZMRpVicxNH7/Y07ic8cSCfjmbzgeyuZAImGa5Ds85oNGbwrt9kGk0RZbuudG0cnS6ZjOcT9MpeyCYcG/xzluqoqvvjQY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
and we only afterwards check through pud_trans_unstable() whether the PUD
entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
fix a huge pud insertion race during faulting") added the check, but only
after computing vmf.pmd.

However, as page faults and some other operations (e.g., MADV_DONTNEED)
only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
table, for example, through a racing page fault, before we call
pud_trans_unstable(). Consequently, we would treat memory mapped by the
PUD leaf as a PMD table.

Let's fix it by computing vmf.pmd only after pud_trans_unstable()
observed a PMD table, which cannot go away while we hold the VMA or mmap
lock.

This has low urgency, as it is very hard to trigger and requires PUD
leaves. Still CC stable, as the fix is simple.

Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify code and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 94d9ef5135690..917dfcd041132 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6886,14 +6886,15 @@ static vm_fault_t __handle_mm_fault(struct vm_area_struct *vma,
 		}
 	}
 
-	vmf.pmd = pmd_alloc(mm, vmf.pud, address);
-	if (!vmf.pmd)
+	if (!pmd_alloc(mm, vmf.pud, address))
 		return VM_FAULT_OOM;
 
 	/* Huge pud page fault raced with pmd_alloc? */
 	if (pud_trans_unstable(vmf.pud))
 		goto retry_pud;
 
+	vmf.pmd = pmd_offset(vmf.pud, address);
+
 	if (pmd_none(*vmf.pmd) &&
 	    thp_vma_allowable_order(vma, vm_flags, TVA_PAGEFAULT, PMD_ORDER)) {
 		ret = create_huge_pmd(&vmf);

-- 
2.56.1


