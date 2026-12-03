Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49C0D606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW60F+ZW
Received: by kanga.kvack.org (Postfix)
	id 75C836B05D9; Thu,  3 Dec 2026 06:43:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 733066B05DA; Thu,  3 Dec 2026 06:43:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 649DA6B05DB; Thu,  3 Dec 2026 06:43:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 34A916B05D9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:43:50 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C2AC0140656
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:49 +0000 (UTC)
X-FDA: 85502487378.16.9B2C268
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id ED8FDC000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VW60F+ZW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298228;
	b=5bIEcMoOxEkhq8vudbfb5Ua0XXiNcrryMK/buuL36hNuzj/XGTtUJqtRnpfjzWWa924Ibj
	L6LGwVWSnGGvRLlw1+X8LCfHadPhr8AaNLY5o6rwV/GPrD0AxAicESCGp/ndsPYKMh7Djw
	QwGpr5jNUoLcebqr9fRIg6v3ejFWK0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298228;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jvq+vNQewbtHVGyIef64gK+a6JDiL2cwp67hv52kT5M=;
	b=7IzY0pk1GSuv45rCBbqsj6ia6ayfxtmZa1epiyHqvqe+i1dQcWHrV8jTa+gLteCVMLlyhl
	yqrdDdOVcJaoqjcLESOACrOPh+HB5vWYxuWJvoopu5FZ2s+DR8yaXtUntYO5y4pya3n/CC
	srFgzuHdjW0Q7mnceC3devIJOa+++Tg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VW60F+ZW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3995140B22;
	Thu,  3 Dec 2026 11:43:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698E21F00899;
	Thu,  3 Dec 2026 11:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298227;
	bh=Jvq+vNQewbtHVGyIef64gK+a6JDiL2cwp67hv52kT5M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VW60F+ZWOwV04R+QCgOt9X1vmjyt0CdDrCd02mL9omgOYWBySTVT/ha30B3y08wC5
	 v0X8aRz7jO9FwVSfsQf9oInK9QEStbaNeQctI2+nWkoNksDhaFZe63T/L6xuZnMJFJ
	 hVp+42WJvp5nbA7UMp3rl+2UvkaAXLXJQRe6gG9Lcg9dmKyDULQoRWI97ohOHRnsBZ
	 vIuwlqi801FbGRHAfx7MKSsy8f+SanIAhNuGLwFolfLeskWgYNX/fuQ25kCu40EktH
	 B43L02tvrnoHMy55zstTt27kPp5rcfl9E49w1Zsk62V2SMHZfSzCw5NHOxUji6rR2F
	 W/x1j7kfAiQiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:47 +0100
Subject: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2124; i=david@kernel.org;
 h=from:subject:message-id; bh=hiFyciv647SXFup25ph/9gFJmehRi3OM82EigmjU7kc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2pscxvaU16bMMmIXX9WqbL/0qHV6pYZe87muCU/O
 LLC63ZFRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABNZxcfIMCH0+OcLFbMcuq+/
 vnen8KrJjfsLT3p27/18jm9PlnJj7idGhlkV9ZyXBbbk/d/2Jf+1hPxLHefPcc38SixO8yfK2ay
 fwQEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: op51crxkjwumqe8p4gynic4e91h7xk89
X-Rspamd-Queue-Id: ED8FDC000B
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298227-178994
X-HE-Meta: U2FsdGVkX18YpIuO0cRVQNWOf7OZP4tt13sxrslVu1DBAzpJf482i6Qiat0HXTEChFhXET/gBjgVQ+nPDxamo8FRpDTbocM55Adf5bzMOqLjwXJOgD8v+dqbY5fUw0/fcx6v0sdYiwbvSU9aeAtqp1OYH+hx/jnw9j2W1CNY/hIjMSSfuu/G4Lmdvksc9HnZc08wpb5Wd4Ku7OBYWG2TAz/WzIpbt5DKjBG/+TqTghO4UfR9I3pbhHUt6M8R0d29X+gppFf0ZEYkoTT19vNzWJ/FJMy4zXkOA+luHpPokonolpaJe3ZUkBM+RfZdX7GjIhTdItywjFeXemIxwvLY9kTEHxS4e/u7KT/1hZjXc376sfiaZmalQJPipEqLPsxpNxddDPaQ28wWQ9Cw4ms+qcNGJqmVINz/6v12oiHo47uDSeuK7IJJuNvhyvFfmvm71L4kpS+IW3mdXTJGyBqXpZxOj2nYuiSit+GgjIvewfudi0mavFczStmDCoqD//lXhxlQhkI18rkE4A6Ul7C1L8VpkGPloXDcg372yHhX7sqknzULeFML93HEJJnJrHy09H5+/DCJxeph4ekasGwdx50j4IiYs9I1nS4VJiN+g4h5JJTumaJaXntDd2e20QTMLniypxUTn2SvFumMYtw/oifQ6jgf39HNpGsEH0WsLRMc6vL3AS6RiLJUtTAoXgwJIlwZvFPIyUnkNiEaqvhclhUBwQL1hcR4hLQw6+e+JfV40W8NeqN5Y36ze8nVqUYOGP4xNdRhjjfrWaRTQuD1Gk9/bfpLoCsz5cwfRl4TV9RDE5yq06cOhtnjIaa+invafn5s1OOQz8HgC/9x/ERWn9lkCTGLx4W2qLPcCCGJHr2tX3q+XLgxvCZhAL4toDp0URzNXRgmPHluKoKg4Q6TTKTuJoYd7qghwNH3l7jj+U9eg4owK1aFctK6mmsanlgT8FyNijD/BKgK6U14Ok3
 0MgPFUvh
 GvI26dyvlq/NhWrSKIDR7qUv+S3eetEQ23MHliOq7OSZCbghyTj7M3umI/VmW6jWZQ2O+4p6bE+PPfE7p1n8jGBV+KQzh82/Q3xtOYW4gpUD32oTKAldKE96Who8mbTzcma4m4gVdhFMJdtdMGNLYlmkBnwOo2W2dZrogB0Mw9MkafUl6+tSDlP/2SU5kIfjzPtjlKFUE4mgsFDSiuMwX21aLFIy66Th2l+QBhSycMyfCcmDwpTG9hQ3jHfglWnjNRZqG4c/gaXeIQtd7LfU9wsfDJVWTglXKF4yUvaMqrIfpFjF2E1NyF5KJNe1EkcIh3NcAAlpc1A8jV6fViiOtNxYt5UN7I9tM9ZRB3g5X2+Njg9AHJfzCisRvWS7G9tobnvZNq8PcQZx1Bc5MA4g8hHphJBw01eFoxH81mFRN8Lq3oZTZslPoMoBCej9y/lcrd0paTvM3XqSaExtYJzgOLY5LYS/QXB+ReXHxPWi0GQpmlSaTlv+VK5Rk9wuPCxHX0Pp3DzlCbOLciDfUT2kb8T6xBdD5cHSHfn5BqXdBglkiwAMo+u5Xe4LUNWd59EhINiJOFb4IaHdZK4Boh93Y3Xb1ow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

The size of a SysV shared memory segment is fixed at shmget(), and
do_shmat() relies on that by mapping i_size bytes of the backing file.

However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
Also, remap_file_pages() with a pgoff beyond the segment can grow it,
because hugetlbfs_file_mmap() grows the file to the end of a writable
mapping:

    shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
    addr = shmat(id, NULL, 0)
    remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
                                            i_size = 8M
    shmat(id, NULL, 0)                      maps 8M

Later calls to shmat() will map the bigger size.

Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
remap_file_pages() does not require any privileges, so we focus on the
latter.

Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
segment. remap_file_pages() beyond the segment still succeeds, like for
shmem segments, but accessing pages there now correctly results in
SIGBUS.

This has low urgency, and likely nobody ever ran into this in practice.
Let's not CC stable.

Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 5f44236785b5a..43d79c9ea8c1b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1561,8 +1561,11 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
 				    S_IFREG | S_IRWXUGO, 0);
 	if (!inode)
 		goto out;
-	if (creat_flags == HUGETLB_SHMFS_INODE)
+	if (creat_flags == HUGETLB_SHMFS_INODE) {
 		inode->i_flags |= S_PRIVATE;
+		/* The size of a segment is fixed at shmget(). */
+		HUGETLBFS_I(inode)->seals |= F_SEAL_GROW;
+	}
 
 	inode->i_size = size;
 	clear_nlink(inode);

-- 
2.56.1


