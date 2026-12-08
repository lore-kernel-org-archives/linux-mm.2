Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC834606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTEREhFf
Received: by kanga.kvack.org (Postfix)
	id DB5666B0619; Tue,  8 Dec 2026 09:55:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8DA26B061A; Tue,  8 Dec 2026 09:55:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA3356B061B; Tue,  8 Dec 2026 09:55:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A6C006B0619
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:55:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3F284160C2E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:51 +0000 (UTC)
X-FDA: 85521115302.05.3AC0C8E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7313F100014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:49 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XTEREhFf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741749;
	b=qTAhJK7ulpUGIlUbCyKrKGWHsYhBCD9UUSQOcVMgA9hG/gQHSCeDifx09jkajBurIBKzoa
	oOGAov8w8uKvXdYjV773pk8psX3y3A8moMbU+JICrlA0dc5ReZ/h1McGMNbbpsYOJPkjpV
	qE3slEjG1fyXq19ZibdMB8U1cU+HtlA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8YcIU3xTc6iNTUsNBzZJhwiH+5R6kvCt130BWZRUiMY=;
	b=t8TK8lq+F9jxjJOASExhJPot2vic7wnqMB93n0jUAErJG8lUHhNevsnNjONTIJ0haaLtnz
	6TfkTpuhYUTis92QjuPYP4myYT3PTpS13U9Do6K9KpiNWtVK/WvMOgS5Pj82r5OgYeGfIV
	J9hZ5fZgh9e5Tb290HzgVeeso9PD3v4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XTEREhFf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F5B762643;
	Tue,  8 Dec 2026 14:55:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06A61F00936;
	Tue,  8 Dec 2026 14:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741748;
	bh=8YcIU3xTc6iNTUsNBzZJhwiH+5R6kvCt130BWZRUiMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XTEREhFfseF1Pbo3ULSNT6Ys7X3HJtRqI9x59ocTOJKVNcLJ+xAeZ/pU2dKRnTXAj
	 v5QQLyq1uaU1cLtlg/2hvprWmMa+OxS/sfKWWhoLnBdba0BnkSeEXHDQYoEX3QxpDW
	 fNWSjt/J4ULGEPcAiSyPQJ8aLwR0koa7chVkHnZtouqCx3xDoTJeWh3a074fanddH1
	 p42yImFi51/zBR1nTjjeCot7ClC51VNiORKpKBYieuHoGL6WFpBLws2ZWE1LSnHS3L
	 G/hdmLRbh8uXAxQjA3iMf8YfB2CQ/CfolcyycVpa4QY2Z4DW90PhOOfA+CPr6i2EWq
	 xDUWH+kVsLBwA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:14 +0100
Subject: [PATCH v3 22/33] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2107; i=david@kernel.org;
 h=from:subject:message-id; bh=6RuAFvG2rZ33uwsbaiG3O9/NkQWAC222CCsp/VJaUHM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCVzWx677uxmf6posKRO9au5yJe9ZxlaXwf0KJ9lv
 LxI6TBrRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABPZdpaRoUFSwuef0YIMh6aV
 sikmjqnzRJYlNRtN+F2lXqDoWZwym5Hhau+1hEi20Cs1kbMYttlOmVKo78vs0qLOeNdmQUS/ZgQ
 LAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: bbcf8ybpbc9ebp9rpk3fsw44u9j67rm5
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7313F100014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741749-183345
X-HE-Meta: U2FsdGVkX18zZVuwlMsTNGKVXcLo6tqJl3lbkyrKcORtb13DZcyt7Ctp40HPJ4pModwS4mdE3EjCQ9wJhFCpXLn1OGFPPmDAU1D1X5R+Tv+81gs2xSNoxeN3pF5QOMYLLJqkFAYhQ7UuUyN2OPc1mDmUZbjXmUcQxHPqQepwG7T8btKbX4UcbciCEGKPJ8EE6lbDtbtwC95eOSVXh7448fzXZibx1enmRJf0cTM+ywJPjP4zo6brwSYCoG8EwqexrxRz3OCztYI2eQZKEOz21FIb5tf0tZPHUbvL0QVamR1HLc5XFnziwCMXD3frVOkQv4Aq4gFVr8GmyuLVUKm9gBc2BioFMyJyKozYEnzaLc5JfjWymwqDUq8PRFGexdxL6Z7isY2HeNYEH/frqipQxyVYYUP9tFYR9c4/OVypFmQr684mCb2JSMzZmBIx4iydwi68mvIPfDH7AoLTVMUQ0eB+9czNUJvLXw49pbNIGISxbDkMQHsggupGO9K8svyx4pxCTIhJym2ZzhXJpnb8o84p4zlmVAjpUdff0t5m55gi8qMB8PUmx1vbAS29B1Vc+CESlG0ErAtyxO73q8GkwgWE6cxQmKUht1OBPcLLo5h/XA4W20REbBWjd8MHfrU0Jv8cduazxXJvjRDHPQ3YLT5t96IpS7F0fkrI9mN7db80Mf4KxjywKnA7ilIykGUkuBcxLUcDNypYLs3UYFeApBmlVhCMtis/BdYJYZceMaUeTgTgHAopvIacYK+wvHSj8Nl+Qp3jg+PO32WBdpmh/foBXWf0Oi/PH5WVhhe9jJkei2GucywaJmf9arMvB5v3ocQnwxg6bqbEvfQEqIkQCqILi6Lep1XP/q+gCf3xUcagt2RX2F8NIqP0flgkun3eTy0rA1lM/C7l2P5G0AGyTvHg3qI4y1LMWKoQ9bi0vfgBGS/ptcWhCYKfO+7gkD3rDU9BPOz9ZRt6HWGhVc6
 6zOY+TQe
 xgDSA5oB2Y4h2ztmP38vnu/tLLbvLnCmR/JydmM81bWfVJmhXGJ5o8PLUtueJcLwBvKMtnI+7VGuQq8Ja0j26EVkbq9eZ7gLr9GhOpo/rReeugyfty219FGL8hy4F5iRjC1KdJcEwQbci0VuWpSlZBu46j3ZYizMOCvBvSBH2Bb3nWw11tuxLk9FdNMgzM3n83i5ukF6nJ8NqAI/fDxvKNXAwcmnND9YgOGnMSa7iygqt/ZQ3auIZvhYD5AAJohCd99iTpQwgQ+rA5HC6pfkR6zZR09IWa8Z/ZMYIDyknS/qkngmySMFzcvKr53pEBQjBl5cyWqvhps/ZMIBQVoxyPCC75OPNuJ2VenA+owOVQ/O4fFa1mFsiKxphsKZm9lJOmIpxF5PNLrygt4fQhRH7JsaQbBT6gN8Um3+fu893zg7yiQhdMt7UOWqrvdAOwM79H6GduczxYQHoENv9wMt42FB8dzslfne3Ygbwf0QAkYxMiJuVZtx8qSsiVaQLZCqAR3j/uzcIYGM1TbUEg8grsL83bIpkzKdLckfTNOg+VEabGfmzq67jETEkmw==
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index a63697bb43068..6cc41f77d45b8 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -903,7 +903,6 @@ static struct inode *hugetlbfs_get_root(struct super_block *sb,
 		simple_inode_init_ts(inode);
 		inode->i_op = &hugetlbfs_dir_inode_operations;
 		inode->i_fop = &simple_dir_operations;
-		HUGETLBFS_I(inode)->resv_map = NULL;
 		/* directory inodes start off with i_nlink == 2 (for "." entry) */
 		inc_nlink(inode);
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1205,6 +1204,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	memset_after(p, 0, vfs_inode);
 	return &p->vfs_inode;
 }
 

-- 
2.56.1


