Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72BBF606A6AE
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N00860aT
Received: by kanga.kvack.org (Postfix)
	id 9688C6B063E; Wed, 16 Dec 2026 15:08:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 919226B063F; Wed, 16 Dec 2026 15:08:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E06E6B0640; Wed, 16 Dec 2026 15:08:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 522716B063E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:08:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E8DFB14083F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:00 +0000 (UTC)
X-FDA: 85550932320.29.D36508F
Received: from relay.hostedemail.com (unirelay01 [10.200.18.64])
	by imf11.hostedemail.com (Postfix) with ESMTP id BBEE04000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:58 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451678;
	b=OsivrkotBIKziAKO0kJTEzS0GxZOTQJPpjcCtAjixGD+uOxAd0+pBJFjlRumcnILUGgrDy
	vMxk2cMkwFdHl98IL+gOobx/bIo0pCnKsmrUcMSP+B86aug6kp+8ZRr3EAzmnT7s2vazEb
	pSchjmzgZnbgkjLUoCDQ8HhWbdq00GY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rNSl27cPQflB7uI5TYJFgkuWqF64NlJggUMniQYY59Y=;
	b=j1JBVn/MThMY8CU9hibgIj1LXr3xngGa3Ep9Hyzc9CZBR4d+loLicxJ0XjdDc0Y8uIxgh+
	W8QvFTGeGth0SKQJPuhBicSmEKt449EwgXZyUzlM/2LuxudoIeVvzExP08v0UkG/yI0ZFI
	J2kedrsIBKI6TuFpSWVXIsOuXTtzM18=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
Received: from relay.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5FCEA1C40F8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:58 +0000 (UTC)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 32EFE40E94
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:58 +0000 (UTC)
X-FDA: 85550932236.08.0D3069A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4498F4000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:07:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451676;
	b=J98vGTUwIIaq79xlF04TXPonx6inX9TTJ+QCW7L6Q5b2H8d/QO64N9i4FFLPtImaLo2dwH
	84D6PSod9efRgoa4pbfhXdV39Yc7L5dB4hndCtqFgm9OhE7dLZv0S7iJWFydq6fp9Zqgpy
	LjFqS5iD5JjkMDGG8z5dLlrTT2uo1GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451676;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rNSl27cPQflB7uI5TYJFgkuWqF64NlJggUMniQYY59Y=;
	b=un+ucP2WWgczTfNTq4H49AS9urWL7SJFmUAiR45yxkERgRu6iI/xQvlQBpyTlX08VRTZFV
	mdh/eGddEv49FpfwfAK72L81s+QvUKs0IXbicwEYLfBWNktBi4rDnkt6roorwkBNdiWT+b
	OAgubYS5lcW8q7ilpzAqE7diOvQyjIw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N00860aT;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA71B60E64;
	Wed, 16 Dec 2026 20:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182E61F00936;
	Wed, 16 Dec 2026 20:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451675;
	bh=rNSl27cPQflB7uI5TYJFgkuWqF64NlJggUMniQYY59Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N00860aTvhE0h93QId1ooNUN/TzCuN98rgGY988KnHeDcmAeiXcgzpTEoBPm3GK+s
	 AeqJecRusUdiib88qI9LTdZvyNKr1Im+/hEfBmYcQL0XdABkseGNAXYUHfH0mNsj8p
	 4CiJCiVrKTGPZOGusLq6io26BZPlmbUDU6FxwOzNqunXRzo7/GmqGlIknj2D9llpjr
	 h7iBoxG/ja6C02Xuj+G0PFmFZoMdpitwZT/Sdhzw2Fv3kMHp5cMxVb2b9QLzffbz1u
	 nP2RL8BhWpKdOW+qrX2bwXCzPSlOCEoevoTyrX8wDGgjD3zpy8wGY+87bOt0nuYii2
	 aD4+e2iVsX+5g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:18 +0100
Subject: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4340; i=david@kernel.org;
 h=from:subject:message-id; bh=3f5KUZ1LSE/pwLcaWLmnKhT1F+DpyqPgcmCmYSWwmJ4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXm/kw7IMK+xj7pxZf3D6+o5V75P8nw91/VaXZLY
 62ORP7g7yhlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiu8sYGZ7kdMSfqDg5Sf7O
 PoPJJcfPf9v1//7zvTL3ElewdjoLn1ZnZOiNZP3W269+56THjmnNftm5xh21vkcYeqa2aMRvK16
 rzQkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-HE-Meta: U2FsdGVkX1+/8L8s/aAVXqEn0BINuOXx6XWuD+Si6Uyd0habhkegPKuDwHpzLBhncimr/rG3WdVZ0p3pBFN/gNeHg7m61CuTD6YECFRTq11eNAXBsPGVPBL9b5RJGlW7zV4PZu6tBxliHmeGhV0adeG7FEArD9medM5gIaknFD7Z3f9xnZLpLpiSnATeUAllnHW7In3x5eVC1lDTeRLtdyN4cN9zTZLH9KSGhjH85APQAl9YDiQyCrHNWIOPIEnTRjl8jjG4qb6546YqtrEmqUwyA1i2dtihL/YyZPKwWqsqwdRmVH4F6x9aT18kBNSRN28j4gw1OUx0kL8guNwLxAFqGSesd0tOG3Ug8z2PEdb5Gi99Y8eCFneB9LfXlJgU8tPTyAgAVX47IJz9+a1u9fm+ZOeJV0GZSVhkOVsBE1hZAY6n9VefsX3PYdbOpp96aGDTmIV8ok3mNumICXQmHPdU3IAQ5R6lochGbhOW3dDnUeuDPcNsiUdHNEzoagGNb2JHhrYaoJKANgnTV84uVuYOYSEZAVK+BtEkABLjiqZqSdYO9yh7REuGMOyL8or6HaW2pM2fZO6T8AEkXIEldtFVS6gHw8yh9itclkoieDQ0HBIi6sVLHu9K2+6Jy80MpuKgFm+ecJ3xr3uOYGxh4o6209Lj9d00MH2piDmHMsPi02Q5n2YPJWeWQtGGCmr7GryXOgibYmUbhCJXiyp57fzG/NMTMGQaaZQ4cJXi5G85EYSo+FYI1016BFz1OMvVBWmwKWTHnRDVxJtPqR0gV3/nRBfxx5ewCGd94I9/BsnExlhlvC7+h09pgyiS4/h9Eo7y9W5Ojlov2So/qxnu6P671rbxFrjxz83kIXyu2ZxnAMznr1MJ1P3EsujPHdfnceJzSxAg8XAujWCfqMXO+xUKjXC231xJDSAhSf9zQzjF96tHmbh0qx+cbkmhI45nhNkkiUHnGnXNYZiNGNe
 RCBejWgj
 JZJVWRoVCVbCoyzaGOSqGcZnH5Bpv9IKKJkDXBNzm4vVs94sbOengcSMaHEshq/eY3nmO3J6I6MQerS+yq9InQ6d6diH+eJLRRK/vr/OX60VP/4txGvgxpLRRnVma9abCK3D2Swjos6TuFOZtWdeoUlVfG5znwjSKo3hQFFO6I++J4SjJSDgpWw53nnxQtJijsVVRqI6T2d2AfD2Xd+m6kEUYM5EWXStwW7hRF3tGj0459WdqcTmqWM2HLaXf7JjPuhIN9deQtUJzdiCC9K3p5CJS2MTLRmY1QOHojoeIGs3rPCdIg6B4Ku7zyo446RmH5DdhRDhIfODZ9U+dJwu51G6AE0kjq/T/hiGqC7EBLyKzrS9xjZ6lk81p0oNMe1LNred0uYAOjVSRJMFbU0PIafTou0IxjWLTIizzUmrbVJJWDXthMzHsJNfxxg8+LaoU68FjSrHX5DUIMjaAtDkUYmvUFhVi3AqdRi4mzCf6t8aQbhFwyvUIMcSawFEA+TFPLdzl0K9OumJJ+NvLXIvzTw+0G71SNIJWEYaUSfXEcfBmvUrM007/Te9eekx2kBXc9hMOxIZ2guHo3VhFCYS0+MT+Zw==
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: BBEE04000C
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag-Orig: 1797451676-428172
X-Stat-Signature: xzuqs1ar8kowjzbpmpxhub3yhkyce5g1
X-HE-Tag: 1797451678-425562
X-HE-Meta: U2FsdGVkX19G63Isb6+H5j9nPgInUB0tkhjZqFFe1N44jPBkuDPuhhx7n8bXzpiduT3cU6H/3oF2sJg5DhP7F2pr2X4cZ/ZTzkKgpnnFBzhBrIErIdm2XQ3P6qzGgtNIqLq4Q3dwcthiX6hd00NJzZs5Ttt6BGpvIOSgPIgybryyXHK5QSXBbTkYeGzqx/6dM8vRogWEl7uYF3XcjnT70mfNbYMRPEUoy3HLOQE4eGF8oaFYcWMLi+m9Z/+rD006suiPEKpF8e0cm0/rAZjoqOrA/gmmTuhBMtMI/PlxRCAm2xd+L+ZTRfbdVgIhvUi5m69bHGgFraODAeMzTi0Y00Q8rnE1PYve0Qj6upFnzVRu5CxZYUdolCg0E+p8XnHBBy9uIu0V/iNgpnAwaceutPQ96Epz4Ty3MOH12CIqjP8n4r1Vd6mo1dgLa/sok/LApQbCCSn16G4Eh7ZAzanP//ivr5ku0X6AccVQMtHm9wJfHDcTucmxsC+5DECkIy9YqBqlncmWmzAsldr+M2gRNgKod2AzruMgU3AqG8pmlmz9tTqC0eJmJLchDvktqQs/OzM8Y1t4UASQ/0pjfXzGKiHqtggWiDYdGMZiAwJpNr/hV7o7OQAs3+mvses92OW+NmfnV86s92Nl/BdXfiEs2roQcf+ek1VbfceFJH+DI1Vc2y4kvWjzrm/FmG9YtnhFnQ3UZFP2KC41u+tY/h+5GbNdfzLzVqNygeIY2fYuCYDz7ddNoeO2j+QfRMvnk/xte3SWeA7yKLZZKVsabBqQkbK47DR1ZYAwTAHcsM4rYCMNxpyJ52BGvGrEdhKHUlyC7g8vHbQao/fiMbejOqNLGCiB9sqBd5MULKjY6an1J3cpgYnSuICU45zMKIc3BcXZ7HAMxPNFmkKsNDKEvJg2C+kAoRaqNe3UzeKDxLla/UP7L3JQJfoWc2I40yp26vWNLB1O3tyTlZR2AB+8IqP
 e1H6GXyL
 sRWV6qf1Yj54oGiFH0HGkNhoJzfRLPsv6d9KAqK0/VC/X1lDPkOY99x1ph9XlQ8qdyQyqj+3ZVx1hdon8ZuOCIbj0P+5lAsdu5dzL5LcmCXC5g+XRE/kX7+kkb57bomOFCwJSemsveLUC4qGahSfPl77C6IXWBBwh8+RTxQa6c/CL3dfsxg21TbsmRrJwHZIoFn85wVhdNauWyXzgA+04+bTQD+1jv8D9gowV3UiQ+sF7Ra416JEZo3lNRP7eIqQpSNHgy08PuxlPh+hIbpO2uEfKwK561e4exeAL81FPaEuRlYW/qN5Hj+ibH2GjRvwK21y60Xvxk0F3Ou/VuhUKS5v9TjRktij2AUOdAjV2afmihb7KiLx6fRIJXw6yP1jdpwME0qAyenQFVvVudG1KEBjINoeTPSr5ORU5XrnDhW/Mc8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_alloc_and_add_folio() unconditionally calls
shmem_unused_huge_shrink() when running out of space to split large folios
beyond i_size.

However, as it doesn't check for __GFP_FS, shmem_unused_huge_shrink() might
drop the last reference to an inode. Eviction then waits for swapoff (or,
since commit 8f59173b5ca3 ("mm/shmem: hold off eviction in
shmem_writeout()"), writeout) of that inode, which might in turn wait for
us.

For example, the loop worker of a tmpfs-backed loop device used for swap
can trigger this.

Let's fix it by not grabbing temporary inode references without
__GFP_FS, like we already do when eviction is disallowed. To have that
check next to where we grab the reference, forward the gfp mask to
shmem_unused_huge_shrink().

Without __GFP_FS, we therefore no longer split large folios beyond i_size
when running out of space. That only affects unusual setups, such as
tmpfs-backed loop devices or NFS localio, or writers in NOFS/NOIO
contexts.

Maybe in the future we can just avoid the temporary inode reference?
That would clean all that up.

This has low urgency, as it requires an unusual setup, and we were not
able to reproduce it. Still, CC stable.

Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 52d061d054562..44311de947be5 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -864,6 +864,7 @@ static void shmem_unused_huge_del(struct inode *inode)
 struct shmem_unused_huge_scan {
 	struct list_head list;
 	struct shrink_control *sc;
+	gfp_t gfp;
 };
 
 static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
@@ -885,11 +886,11 @@ static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
 		return LRU_SKIP;
 
 	/*
-	 * Do not grab temporary inode references if eviction is disallowed, as
-	 * we might later put the last remaining one and deadlock (e.g.,
-	 * swapoff).
+	 * Do not grab temporary inode references if we might not be able to
+	 * put the last remaining one: without __GFP_FS, or if eviction is
+	 * disallowed (e.g., swapoff).
 	 */
-	if (atomic_read(&info->stop_eviction)) {
+	if (!(scan->gfp & __GFP_FS) || atomic_read(&info->stop_eviction)) {
 		spin_unlock(&info->lock);
 		return LRU_SKIP;
 	}
@@ -991,7 +992,7 @@ static void shmem_unused_huge_requeue(struct inode *inode, struct folio *folio)
 }
 
 static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
-		struct shrink_control *sc, unsigned long nr_to_free)
+		struct shrink_control *sc, unsigned long nr_to_free, gfp_t gfp)
 {
 	struct shmem_unused_huge_scan scan;
 	struct inode *inode;
@@ -1002,6 +1003,7 @@ static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
 
 	INIT_LIST_HEAD(&scan.list);
 	scan.sc = sc;
+	scan.gfp = current_gfp_context(gfp);
 	if (sc)
 		list_lru_shrink_walk(&sbinfo->shrinklist, sc,
 				     shmem_unused_huge_isolate, &scan);
@@ -1088,7 +1090,7 @@ static long shmem_unused_huge_scan(struct super_block *sb,
 	if (!list_lru_shrink_count(&sbinfo->shrinklist, sc))
 		return SHRINK_STOP;
 
-	return shmem_unused_huge_shrink(sbinfo, sc, 0);
+	return shmem_unused_huge_shrink(sbinfo, sc, 0, sc->gfp_mask);
 }
 
 static long shmem_unused_huge_count(struct super_block *sb,
@@ -1112,7 +1114,7 @@ static void shmem_unused_huge_del(struct inode *inode)
 }
 
 static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
-		struct shrink_control *sc, unsigned long nr_to_free)
+		struct shrink_control *sc, unsigned long nr_to_free, gfp_t gfp)
 {
 	return 0;
 }
@@ -2334,7 +2336,7 @@ static struct folio *shmem_alloc_and_add_folio(struct vm_fault *vmf,
 		 * Try to reclaim some space by splitting a few
 		 * large folios beyond i_size on the filesystem.
 		 */
-		shmem_unused_huge_shrink(sbinfo, NULL, pages);
+		shmem_unused_huge_shrink(sbinfo, NULL, pages, gfp);
 		/*
 		 * And do a shmem_recalc_inode() to account for freed pages:
 		 * except our folio is there in cache, so not quite balanced.

-- 
2.56.1



