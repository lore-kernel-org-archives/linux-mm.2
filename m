Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FBB6606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ke0xKUzU
Received: by kanga.kvack.org (Postfix)
	id B728F6B05C4; Thu,  3 Dec 2026 06:39:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B221E6B05C5; Thu,  3 Dec 2026 06:39:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A11566B05C6; Thu,  3 Dec 2026 06:39:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 78BD76B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:39:51 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 255641A05FD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:51 +0000 (UTC)
X-FDA: 85502477382.12.4A333BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 518A0100006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:49 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ke0xKUzU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297989;
	b=y7GwgYPVvXi3w1g4BZDM8MjB89qzpNJcwMOcr/K7DNN6+UwjzKkj2Bb8CwrnwDYhdMEBHJ
	6fTy8pDB+5aQiL5jBSGZWQoEGzpsdkQEbYqjxCPRzOIS0zZ737ybEAPTiyYB8gu3uk/ouW
	VoT4UGaumqNOLom37UfQD8lfADKz/f0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MPnnrqGJhlXg7P1iqmmF3gG9tQL8F7o5KFhZKLkg+qQ=;
	b=5q4eZ3JT8hkFpDgetdUdVbHugRbxWbJBRtYgovhO65cSO5wNf3UHUCQM4P0UvbW3qRz82y
	7fX8bPyfWJVpA6xx4cjMgdAhHuK/lbmUhZ7/Y5eBd1thCasrl2K0d1kHBk/PWvF/j4OQ1L
	d0gzpqarqpdw9eWgBjcMMU+Vn9rQk2U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ke0xKUzU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BE4342E00;
	Thu,  3 Dec 2026 11:39:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4351F00919;
	Thu,  3 Dec 2026 11:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297988;
	bh=MPnnrqGJhlXg7P1iqmmF3gG9tQL8F7o5KFhZKLkg+qQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ke0xKUzU3S/BBJKwgea3WDITsegC7JA8k6hDR6TMaOy/TAkwxD+lcLacdIdR3NN4X
	 phQlSq0i7Vun/dlo//VC4d9KTXoon88EExq2CeP9r6PwnMdOv9oWkNZc2oe1FLCykc
	 YU+5hjZSnE+Qwm9WlGnENU+9l4b+YnBa80wgssz7wWL01dGaom8LNRuVHZV+ZLQVjE
	 9trSBOqwDmlthZ0nmXL6xD2JAlQmzt4MoD4ZthGroTYrZXrkwTlzPEXZDNZygwxkK7
	 Hz6MpzApJ3zptcaGydF+nQhbJSOiWtKwboivl883b/PsKiFb2mpOHPlBQoVviY1QYn
	 ZZV6ooYMuRufg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:31 +0100
Subject: [PATCH v2 08/35] mm/memfd: mark new hugetlb folios migratable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1382; i=david@kernel.org;
 h=from:subject:message-id; bh=QmXHPJVr6Ke3nVaRfJTX+tAot9y4q/mkItVsxYV22AE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6raV6VfC1vZuaV+woPpz6UL60s2+8vJ6J9ZVi7Fy
 30k5q9tRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABP53MXwV2D+zKdzD+4W2PpN
 4lz63Y5/Hxf1OJ3a+08taVauxJQrZ8sZ/mcefao9k2tRxS5DpcxLLBMDLsdfnLbMNiFkt8zHbf+
 E1jMDAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 518A0100006
X-Stat-Signature: mjj6wyn1g3i1gp3r45wnmpdnypzqn51q
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796297989-7985
X-HE-Meta: U2FsdGVkX191teH+zjMU7O8mF4rBMBQ3dDbXtjCgBaXci0K16BWt6aJb+y/IKQ+njBq2SXKmKnsuzOFk9v/PmknrmbTIAjg8Wlf3LaS/hcqN0ea43FgvuKtqJprRav2oiexF4MXhiPsmRE445h4nv1ib+IOjAm/2gVo6JRsWxXOfF0o99jVZ27GKksYCObOo325a1QN/hZeU55BPJ2eYdKEzakCe8r2DPrIJ0HaKqndUQXan45Ptx/mnwP6UVO8oZ9imKcCGdap9roaf4qJdkno21RBDy7EQPsszYyuRQyJGeJBTupBG5Pq0rXp97bBEE8P4DQCqj12Y4oosLsB0xI+rUir3oFsrfCQMVtCK9vHshbdI8/XQqV6NEwfqWnaPwPvyGqC1Xj5Lb1dnBgNCVvfJBE3J49Up3qdSQ/CF+yYfAAPvSrqEQZd7mPVi87qAGbgn95diDkDCEa46LrAYMXapFdeNmr89ko/XpM8BKteWcegGGwiTQYbzgb5rGuEAm5A6qzfh9SGRZyycw8lNkOeVLghBxh0Q6LtptEWyicxLAZp2fFEZgcu61kAVFAga+JH1tXJDaBdq4wWTmRBdQAifdGv2O79kWIMKa9kE3d8/wu8dmRvyVR2rcf6HadDVwMTDfxPv4+opI/qdyX+uSM8LAVW32KVkoNzHT+TK65xmwzoxOnmhVhkuzwWj/B5P66DB1iXwDGGEkzZDlp4IwI2wBy/Ryfcm27f56Py/0N9bOQHBqCfdjIEteLfUc4QolvdnMWfwG2fOaSsz/imoJKEXDIIYjxATVkQaUUznBgXyvcnjv60m09v1OSFkD35hBbi1SvSdPCKQRjFU46ru9wIIVQ2QyketjJm6msZXhBbhWEDJOvvj1VzZUtIB231n+E8tuW1wxJK0Xs/hmJwX19b9Lk6AvWL4wMRoLMJPUeEEmfqYe+BDkjoZLCL6t1G9sT+JSFNrIEuBqJrvgb4
 xMfgH3tP
 jAT2DTh0jgFJskPLwM3bU+Eipdzqc90jfMaPKcnjpefm8gk/gAVZ6to4UGmR7fFIhepja2xnppXtjzSq5YzFWSF19kljZKNNK+gysyWTDgh6khtBaiZIY+UoPhsm1Rm20xEDuNOWHP91OyBKsQeDrzVHe8pDoQJ+lzjWw87gQJNwtgkh9BliHtxp5o6FR4U3Rn1LR0DqTO8hJ0p3lvtnusgm7L9VlaVqAIOq0VYyn7KzVfhMyjC+nSEinYpWDybpwWYrTag5Jm/P5+e+UbJvQPNNNt4HFzldfNzDu/iK38W3GRZVpGWoLdCpr1T2b781IvRepi5aca8uqYg/YNXwIrBHU2OkbissZjswaVDtVKzTerAyf0RtgUtUs9kQeM6VPL0s3B5g28aaMHGvOxX9WNJ66aEuBHi2KlLZtb68+5GHFuyHo6geEMB2PH0aKS1iKxtZnnQqxwyxoZuxduuxxZY09NHI+R96kWI2pLeYcK3fD8HtGD9UHMMNmSfhRJifBQ/x+P3DRfMpW6SF3e2h8xYaCFtn1NIx5M6krjnXujcehr5k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
never sets it migratable, unlike hugetlb_no_page() and
hugetlbfs_fallocate().

Later faults will find it as an existing folio and never set the
migratable flag.

Such a folio can never be isolated for migration, even once it is no
longer pinned, which breaks memory offlining, alloc_contig_range() and
memory failure handling.

Let's fix it by setting the new folio migratable after adding it to the
page cache, like hugetlbfs_fallocate() already does.

This has low urgency.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Cc: stable@vger.kernel.org
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memfd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/memfd.c b/mm/memfd.c
index 0e02ca69d27cb..6340e8a7c4355 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -152,6 +152,7 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
 			}
 
 			hugetlb_set_folio_subpool(folio, subpool_inode(inode));
+			folio_set_hugetlb_migratable(folio);
 			folio_unlock(folio);
 			filemap_invalidate_unlock_shared(memfd->f_mapping);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);

-- 
2.56.1


