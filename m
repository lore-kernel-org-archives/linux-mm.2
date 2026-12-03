Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2F1C606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi4nG7QS
Received: by kanga.kvack.org (Postfix)
	id D01956B05DB; Thu,  3 Dec 2026 06:44:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD8CA6B05DC; Thu,  3 Dec 2026 06:44:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC7D56B05DD; Thu,  3 Dec 2026 06:44:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 965AB6B05DB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:44:05 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EF5DF1A020C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:04 +0000 (UTC)
X-FDA: 85502488008.29.6A1A2A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 247C2100013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pi4nG7QS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298243;
	b=SNobrlvN6Ji42apmsVnJnsR6oA+WD8JFHLUlTE0bRT4XRaCvDNnd+LKBJZPIn8S1V0Zmb2
	2E7C6KJ8srUY+465mXOQEv2qXxG0Df3L7QOYIdn8Pv3sQ0pzj25sN+1P9DDr4AOYHI58og
	kU6DgChPXRhLWdHPACIDZRz4RvQtC40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8Tgf1pN8sfn1efLgV+7U6ilVJ/caH+tEHVo6KH+bBr4=;
	b=O3npmrWI1F2l1dgJM7H7ctI/TVbxwQevriKoNV+JLhrlSiKYDbA2NsZ00DUoRyLMrtHd6b
	2oZIqtL75ayL2tCSA35FdeTXWw07I9Bb157s5zYuNuuhOVqi8DIT1jzPYVKLqgRYFdhYdR
	GGtc9DXdYYFknhu3I2F9ZygHVvkeeMo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pi4nG7QS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EC494536E;
	Thu,  3 Dec 2026 11:44:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3711F00893;
	Thu,  3 Dec 2026 11:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298242;
	bh=8Tgf1pN8sfn1efLgV+7U6ilVJ/caH+tEHVo6KH+bBr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pi4nG7QSzbwqXhWgsXMgUMDyEoMVip5B1cCnEbrOoBum/eNKSoXDphFgAi9gzj7w/
	 tIFK4kqQCKssM/h5mWHs7KuHL+DeG4x1je4lQeDL64WgN8yhmJZnDhS1sOsi7H3re6
	 nWWAACHTRwbi+8Uqj7eJau4r8F639tophTjbo7EoOM1mn/fyKFG6Nqy4cWP842Pb+C
	 pksCiRbyDGDIJfVzUDIXQE2ATAfdcxei+jBvTqtnGMqZRB/IFV7LOR2ljNYF6HRUjn
	 7iYz8N2s/wtZlXI65FhViYc7e1YC+BJeYaUsJTVtZ6oFaWlT9jB5lZEvRP0DVWjz+j
	 T4G8PWB2gdbuA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:48 +0100
Subject: [PATCH v2 25/35] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1988; i=david@kernel.org;
 h=from:subject:message-id; bh=L3FmtTp0eA4pMgQte1kfYXPqhWGjJkywd8IBkd8UGzE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2oO+y3Uyz085ZSN1fWXSnnP7XzCPZZMUDtj+mDXw
 u07Pyx43lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEkuUZGc4eac6VC2k98/HH
 2T3z5Pqsvrleyn825wxP+RneORJC6Q2MDO/mFrzs6eMsZWL70On9ptf0RsLKvx8CDujEnt6vYy0
 vxQMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: k61bax66skt3wdzscjikoqn1px1ii7mx
X-Rspamd-Queue-Id: 247C2100013
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298242-707247
X-HE-Meta: U2FsdGVkX184kdO3fjjXlq2Ry0jZ0TYZ/c6LMgzTjIRP7obKBwVSgZ4lKLZQRmd7/jaCRilU8pFC5vkzollcVVoN7K5ajSULi9xjFSurgqNkkdHy2EiZ4r8MVSTit/NREYmTF/g7e+KWOfMC3pSZPJ8Y/g/ijmeqZRQMb6Oa4JGgdeBRW/iKKVLml2vRBJPrFtcur1MAX/hUB7DaTpfWn/FlkEmBkjmQbnAUf8ijnBPK+PEvva/Jg9kp/XfDQZZZhh3Sut9eVu9JjCOtjbf8niqEdKu61FZKsFrWGXUUg758mELJq6RY0u0QXbFAR8bLtf440XhWDdhIDQpU99yzJc2B8jRr+gEkJmwkRMwHM59dGh1VfSOZS6GsOEumPm0Pj9zCmNG16ImgU2/s+3ZYOe5A0+zTuBj6dPT/WUqZjmBnHKTxNDd4yqNGg9DbeHuSt45uRlOHHJxc3Vp8Oos8+dbr9CBySgb3NN0aBHYQmR8hXXwqF5mp0/c2QN9XpGDh6E+fT/AEXnk+ctt9+Hy7Y1nM92yN6/Pyg3/J5umiR04jOy/5837nVL6sm8KNOS4Sp97r6GmJYUwMNuIIXQROOfzeifF2oVYvzYhbdn9P93g2d9KgSoXvio4hz2j+lzllLBdl5La27CMl6k3PYF5M+MhEgqQPl4Eh0VU1EsnMC+4DxvmmtsyNQPhxF95jU4I7RVtW7/6wedxwLjV+ROIU3iwc1oCpC31gAaAVyIJhzAF+NyS9WLuT4x1fN6WgHgen0DhqmToHTcDjE9RdXxBULXa9Hcu4kxX8Q8sejZ6kTKhtj2Z3+1/nbPAbOxAXwh/O6Zv38cwr6oqFmMpl0IMzFK6z8Pb7ipD1UwPd4iKuEH454tfq0EOFgyXRI8kRsHc8bwiZUzJfsQgdG1TYMNnS/52tphtZNF4BTK1c/3hxRsHS+nXS1l2UMRYU2LHP+abtgwTbctp/lF2+9LwsDMf
 kyq9o4zv
 7Y2cJY7jMbtlCu/dhO9xkNalFXs+gBx3f6MoVvf9tFwPwggv35hx0P/4DMILqrFug4LzlyyymQLBaMZyN7t3XIWtlGaJBE320uokA7qHvvBH4alRqBKedQSxIZY/RejiVvXYeVqQ37itoeEq27hadMqnTjvyijHSrcFSZldUZqkB+0loktQV/Y2sNsOhFAgcMGHh+oK/DxqQ9qfBAtRWZIvKJC3VdXN/7Qufbfd+tg2o7h9fsiPpWMtR4KWY8uy6XXxLsb3dE5pfnH5tWJwb7D8whYh085QLd5RCkMAWkBu6/6WbTcT63Ueoh+esmdjM11BYgGCNmYB4P1/fZWFRCCJXDis12wmkJHj4RGozftMp3MdLAqKjS6oIn0GcERrBIj03cuYYed5nd/9m3sfONdH/LIydA4nHTbtDtr6Y6VImXgLV5cs+27OrCy2U1yFpW6zL6+GXweLy17JaI5vV9fiJLXNKScu5H6K86/8agY075tzq+XB8TQpJVxXBvjs/lFQqJLiVr6A2SDiBbPXEIir9wAPpTiEr0f/nYXQahxXK/pd0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
the hugetlbfs inode tracepoints record them.

However, we don't initialize the seals in two cases:

 (1) For the root inode through hugetlbfs_get_root()

 (2) For an inode that alloc_inode() destroys right away because
     inode_init_always() failed.

Consequently, when such an inode is evicted or destroyed with the
tracepoints enabled, we record stale seals, and KMSAN reports an
uninit-value.

Reproduced by closing a hugetlb memfd with seals, and mounting and
unmounting hugetlbfs with the hugetlbfs_evict_inode tracepoint enabled:
the root inode reports the seals of the memfd.

Let's fix it by zeroing all hugetlbfs-specific inode fields when
allocating the inode in hugetlbfs_alloc_inode().

We can now drop the manual initialization of resv_map in
hugetlbfs_get_root().

This has low urgency, as it only affects the tracepoints. No need to CC
stable.

Fixes: 318580ad7f28 ("hugetlbfs: support tracepoint")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 43d79c9ea8c1b..530c18430cbd0 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -905,7 +905,6 @@ static struct inode *hugetlbfs_get_root(struct super_block *sb,
 		simple_inode_init_ts(inode);
 		inode->i_op = &hugetlbfs_dir_inode_operations;
 		inode->i_fop = &simple_dir_operations;
-		HUGETLBFS_I(inode)->resv_map = NULL;
 		/* directory inodes start off with i_nlink == 2 (for "." entry) */
 		inc_nlink(inode);
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1207,6 +1206,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	memset_after(p, 0, vfs_inode);
 	return &p->vfs_inode;
 }
 

-- 
2.56.1


