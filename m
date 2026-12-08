Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26E35606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USy9ows4
Received: by kanga.kvack.org (Postfix)
	id D18E76B0600; Tue,  8 Dec 2026 09:55:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF0726B0618; Tue,  8 Dec 2026 09:55:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDF8A6B0619; Tue,  8 Dec 2026 09:55:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C7CD6B0600
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:55:37 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E7141140B3F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:36 +0000 (UTC)
X-FDA: 85521114672.16.C406520
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3376F1C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:35 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=USy9ows4;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741735;
	b=KpdXR7CJaIruclnxP8ortanxWnpTfxWf52+/3ym9DgA2sFbfkNtsUMB/FlOClMdU/c8Z1Y
	F9KL2VE1kOg6cNHPmwCzVmfCQfDz6NzeLCt2SazkemYCogQyZWuXNkZMKThMxZ6KArieCB
	eyRMKM2pU8GxHcIX5Fc/bbmVJq7zw+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JylZp2sjfmghxA4LBT2hm6UHJIYZ0lsFGVmJU0YOhso=;
	b=cH7xl1tFqldYSHNdJvtF//Gi0R/rm560Ibdv/2mfbVu1e6eKWHyd4JcNhD0GvejmX/tXzj
	09hBSLBQVY50dTORdznDj9dSnIHaORGqFALQ/QeKEmHbMF/IUd9F2UIzdojZ19B74zcX+V
	c+IbYouaGV+VV3haQwrRxTDh16AZjfI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=USy9ows4;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A391062639;
	Tue,  8 Dec 2026 14:55:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B26E1F0092B;
	Tue,  8 Dec 2026 14:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741734;
	bh=JylZp2sjfmghxA4LBT2hm6UHJIYZ0lsFGVmJU0YOhso=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=USy9ows4S/fMEFY4N3PwcZXwqtDS6Q3RxDv0I01/BBjnXecYEilIA7czvzxtVgspf
	 X12+wvRtVNdcvCsrqy0kKtIdkmpLDtdT63tzEPfn91mYm3gG5sEs1++bGxRAt2s3de
	 jfBpTlb33w2jYaHQbOA/MiO/838I9hEEWaS+YJ28iez5utX8KkuQW0/5x41LTYPi5S
	 S+SXrnfnRDfdWBpHNbF7w87zSh+Kc5De19EB5nZmEw+6mK9EGwuPHivq1Knt+sRqJ0
	 NOjeGERI6AuY/jhAAyOXzPadS1X85LHxwOfV/cEJ78za00ksZTTCoP6UUCIFiuHYj/
	 3xBj677ztF4AA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:13 +0100
Subject: [PATCH v3 21/33] hugetlbfs: seal SHM_HUGETLB files against growth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-21-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2243; i=david@kernel.org;
 h=from:subject:message-id; bh=2vdGzHJQxcXFfh4+lHs8Fk79mkRTGrn1m6undbugdow=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCWdtHU4lyXsrcz4+uL6Rummjgcq9d03NwkvjzBee
 XHRy0PHO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiIySuG32xm/wzWnm33N103
 3eO04UsZKe6Upgt7GCpq9/5sCmC+HsTwi2n/R/bdieoVHiva9/rs+bxO580+u9oVFxd9c/Y83Fi
 uzAkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 3376F1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: uycgsyyjidd15myyqid3eptgkeq9nmc1
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741735-945417
X-HE-Meta: U2FsdGVkX1+mzJy17ge2T+2/wdcALGA1IA0M5sfRxw3lkzUBPdsUbal1dJDmMjij79s9i+Lc4qHvpR55AKh+HNV1qyraeE6u5kVHfKlivPZfKEQTTaDHsfQuuR9lD52VPTReNMmG0zCbFKaarG8fbVIKcQGBf9H3OrI77XQJB8WZgswq32zjl7kqohD55m21wHdYv9HD52//zv5GQ3prN0MqY+kYa1d8XWxdOwQdNqy9CsGeAjJAYj3NDUdppLAqhyG6bcsxx6/12Ilo9DKnha3hdF3nE59u5f+J7docC9BWoWHqN7z/ZDy0rAxz9SpzHm5NB8TUlA1KCJ9OUdSDMfOlvElL+s/HclfAw4Ja9IxP2l42lr8/x+l+c0vjQ1UBci4wcY9rkQ1o2XQm3LhEUzP9MpbPw1+le63tM/jR0BC4OL5XPJ9HIAVoH8HagXkkZvKE7eOuYRCn35lEwBhF94qPNDHGY/+PU3Z8092grXGMoaLZiDsL+Kj5lhtN3b4Sa1mspTaqVfwVz925LC8xALpI6kQifSk7tN601E9v8OEDEA4S0fPPJXwIB2oalSUqCiSSX60ZitIqRNUmywLuWR6pP5tB3IOb7I/eRE0EfWIpJoEz/5rDFXxeinh19UzJay1fq5/3HdoqAszyUMaQ3HfCo6XI516qNMUeeuuYdj8dAYzS4CB4i4iXOaZquJ8sK9Ttb0mOKDImiuAjXIkqOL5MRXLCYhLFZvZCsk6P+l+rpH45nFzhxtST6kRNzRzkJIFDeqP5I2v9/pRhesUP6VENbuMSSgIDXCHqoaHoA0VQKeVdKdfU8cNwm2T1IPJRcv7yvP2l+7zFHuc3sYc8C8x8JVEA1aUEup86Ss48ecZO3lCp8g2KOCp47jN7rzyzGhoIoc8NEJBn0sciRkUr/rhvyy5LYxFBxz/AVFM5fKUipv2HWuN8hKhaiQ4yK0KVbsuwmRrKqQjRGmbQ92v
 /FqYKuXC
 XSKWJEljNNejwyXk0XyK6ORfhn0++rABeQhbWPQWWCkSWUbPHVq00IXCAEs5LgKf1v4WyJJWAYGeVYIMpl6WQ2FNlDUi3RPZhpNiOc1GlpwyX/CR3YCHvqKbkxMQ75GhSmuYSOy+Cz7mPJBNARnDNwWri+VHWiC1B3JZFrSIvaCjmBta93IoQL+iLEqXQoU0o2UKpoiMenlCfvUjIW6rjk4DSxWUHMUrx1zMOfEC+aR0mRjqTbFozvnBgvtdftFxXyGh0LPbclY8giGzfOUmDCMlJpMV8ec0e9tFrlhdjK78TkdqPH4cojbzMAvixWnuOI1lJS3leEMuoOl2k4jWgW0m8vz1LirCyi2SOzMdexBFQeHPIFxY84GLp29CgjqFMqmTXlKgocaWP9Tb3irPTjZi12Wt5jsZ31oTxTqMF48mwmKwLf8ebSI8fHeFfldUpGUz94xTgi3B8ha8yL66+hmSH2OU5sD4GJuNggnVX7PPRcJ4NlFOW+l+W9YYIJQ1keJvGXOfdXmpOgAOiYtJ4lzrHLZNAU3seiV8uZy0T9dUkqklj9MewH97c29IR7IM1pC1uQScT7Gqgh3jgtCT/cdzW5P1pImPtwPE0t6UCssvgSo0=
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index dc91c1b2a73bc..a63697bb43068 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1559,8 +1559,11 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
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


