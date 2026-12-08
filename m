Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B733A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuvHpbIy
Received: by kanga.kvack.org (Postfix)
	id CF5756B0624; Tue,  8 Dec 2026 09:57:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCCA76B0625; Tue,  8 Dec 2026 09:57:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE2E46B0626; Tue,  8 Dec 2026 09:57:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D5016B0624
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:57:07 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A3CF01C47A9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:06 +0000 (UTC)
X-FDA: 85521118452.25.BE11DB7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id A8857C001D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:04 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cuvHpbIy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741824;
	b=hmyu295wD1cgz0gOSAWHSkQBnIcTFiPlvyTu36wFObTlFPDGtpAwB4QXHr/Jq/WLisE1Jo
	Zz+67F7cjzCC35J6M44hiX9ybx0rfpUX6/IilIge0BaQ6KxIJmtxv870nbZVZcdCGgSAo9
	SgX3bC4FjZUzniJw9HHgVkCdYTXlO2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J0MgTaP509DYwv3q1/QQDEJyDZ1V3VuHX5ITgsPQEvo=;
	b=DmW3Xuq9kwd8a7tF4ox9KL0NbBjhKiyy/A6yWIPs/pDACZ0caA8Tva38B3y+0rRXiaLnQk
	l1tyGM1e6wdcGC6ZmXJ/H7eOoyw8gWAEyOVtn3qTeVsAO5FuZgdkWTbsJSqhHfHZtKgoA0
	48WhjfaAjtaLW3GGiFLDSyBaw85vZP0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cuvHpbIy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E375542D7C;
	Tue,  8 Dec 2026 14:57:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134F61F0092B;
	Tue,  8 Dec 2026 14:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741823;
	bh=J0MgTaP509DYwv3q1/QQDEJyDZ1V3VuHX5ITgsPQEvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cuvHpbIytDfHaonGK0dAnG6y6TJhw0bhzRb5IkXZByBWAfNP7lKoGxXN7zy2xeU43
	 0tdkqygGfgc0FirEiv7ARkJyZVpRfx+4VedmjLUZGAQW0VnF4MHai25nmYEB9V7u56
	 fsdssimaNKPrF6FzOl4fArNzwD8/dhAcOSd+6zKvwOVHsb+K5HmLwm1bHNo0+O+k/h
	 LQUhu1f0dhLQIIw7OzanB2cEoueke7OdXp6LgoxgfQPBGi3VAuqiUI9t1AwCCGPPjt
	 ZgmOhrSHufySf2IbCuQW8DswTOOp1VrA8QrNVOOdeVH/N0Mt6xkqqCz5hrpVSc8aJa
	 sUXHWDSnEWB1Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:19 +0100
Subject: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2011; i=david@kernel.org;
 h=from:subject:message-id; bh=f0mYkmIkqJJaDgyZ3tJbFGU6LDM+K2iMPpgw2heAUOE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKXc1oQaN7o1r3l8YdGq6RcP8GSf2/XRIn/5i8gjc
 1eUVdfrd5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRNw8YGeaWvnI5clX3WuW2
 kMUsitnbI4rfzLjO9Nr23YezHx1+Ctxl+MNfJmQRmcwjZb8kpfNtWJvUjcgLE+3VLbg63wRXLMy
 LYgEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: axo9gdapycy488apzkbd6ptk6n1ofdk5
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A8857C001D
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741824-179734
X-HE-Meta: U2FsdGVkX1/50iiqui/6lhAkx7WXwYmoosgbHEkQeDu96a2BOoIGk0wrjwiFasPjdGSaE+id4nawFdUxWqnf1iQxG4zg6fHXInTfQ7mPElfT381dZGW8alFc72cdG8PQvm+Y5vGukzxV500FcxBJlZPcW1EN/ZiadqU6u59VMIa//B1eAw6BMg6mQTpBrV4v9wGnp1qTG+Zy+Zksbx7VYtgAss5lGON31Hx9KKxTFk72qHaIlAib5j8jCEQAZXlbCzpYt1H74zSQAPPozv0mkjZx6B2s9Qmi+y+nWmSCl/5WwwKqeKtVDVGX901+TzCby0SrGl38482aWHWrdGRscE3eh7xqaCuL1rlhhiOtShHMvGg/9ZRCR+UdLQ0ecENvUVn08E1oc4L3kNQ1QkBZk4V1sH5pdA6OLZdLupWJRijE1b7GJr0PnalP9i8ZpYgFsAhq2j1NFORYi61pRdDYsxhTh7QXWwEq5g+ii30TdeJ8umSY0UEqJZbRkLkh8KFRNtSTTlinnOls5zetyzqcKadZs7rz9FOTTuZEKlyZfdanBPAqsa2j4B5ZhQ41cnStycJ9pGO6LzkcDcX7rWTtFwad5kp67b/gifjYlEyVt6Q9FDScSaIpnhmQJ6+XGC4J6u68oUtzrMmsh6IBIKmmU6RfTP5+npy79dymZqiU8pr17cksNy0JiQ8VSETyyWphOMBAfTWkGAn1agFMgwYIIv/cR0uQHCmVyY1wXDhn/0ChqRyNxTf5AsIf960e9cnfDqrABe0aHrcZWNvMdBKAyi7y5VQ3ycDycPEOh3o11mmi6EH445gYurF6tRsxhFONp77fT2qARvXmH+XpPNbQXiNUZ0+umwOMhf8ZQOgkuZL+WO8woiumR0i3SUq8WF/cz7kxfJcx12Yfeh8yutRmTprw65vf1YHG3cuKZX196DSUayIk6mq2tR6pvV/Mh9nW1WGHR6GDHZKzUlJvoXe
 0mUNHAEh
 poMRrf2csM2SKdudlH1rS0iLaEeWPsz3L2FtXN6x0JObg+hiyLdSeXiQLPs8b/p9o0Q1HEPnkFd60vv2mJ88hiSL728xZBreJtmVl8iTmVB/GPLZIvyqm0AOMw3/umMVbDD9RaG3Idg06a0pyhOUQvMcQ85PwMPbhLzU4MGAR88nGV6M02Ruo6oouNriJOhoUX9HGZnmoNCfX2oPcysdIWS0c60jNg36Pir6RhWI3Wt0MUUl9UdLPJneRCCGKLvATOUgZopWtRlkQcZt9ktmuth/hSK9MZJlfAAzfaZPDhhv8jYP5q13bXadHQGwE0F9dNCfOLlljjwiIdClA0hokVGAoEhFGWbUo1WBNJAVkxsYLmDWxbGNVpRKOACeXZ+QwDjrNDwHQ6T/L/w0ij1z7EedKr2PyKIKPrkLHy0+LP06hrE6dS7vyXP8UoD0jukI9sYM7zTSSV8AGCh6GEuV52Ee6Ea6F4dffOEsPHLG3EN2Y6FzSWnkobvGfttP4F7rqWxTbCQYV2+qxUs6186TGZkSoE7tKF825Sjc5ljsNvuhgrGI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
between vma_prepare() and vma_complete(), and hugetlb_split() unshares
PMD tables in the PUD_SIZE interval surrounding the split address. When
we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.

However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
overflow to 0.

None of these architectures supports PMD table sharing, so there is
nothing to unshare in the first place.

Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
might sleep in atomic context, and registering a hugetlb VMA in the
topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
time with locks held. It doesn't make any sense to try unsharing.

Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
sharing is not supported.

This has medium urgency, as unprivileged user space can stall the system
for a long time on s390x.

Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 67b33d732e136..71916cb21a75f 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -7719,6 +7719,9 @@ static void hugetlb_unshare_pmds(struct vm_area_struct *vma,
 	spinlock_t *ptl;
 	pte_t *ptep;
 
+	if (!IS_ENABLED(CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING))
+		return;
+
 	if (!(vma->vm_flags & VM_MAYSHARE))
 		return;
 

-- 
2.56.1


