Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F5B1606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsLccNX1
Received: by kanga.kvack.org (Postfix)
	id 9051C6B05CE; Thu,  3 Dec 2026 06:41:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B4A96B05CF; Thu,  3 Dec 2026 06:41:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A40F6B05D0; Thu,  3 Dec 2026 06:41:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 035536B05CE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:41:21 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0DFE51C3EE6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:21 +0000 (UTC)
X-FDA: 85502481162.10.CCBE098
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 56337140002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:19 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WsLccNX1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298079;
	b=wZq8/zPlxeY/CRoNgUjllimSJT/bJkfu/m1N2cKs8sPTB7kthObqiGFplJR4x5pVCHDXH3
	2yCpoxL+U2wgmkiqZIi1GGyaXd6m7m4/L8fo7gI+4BKgVhnvcBmC7DHqCuMGLukK6crDb/
	GHCv+49e+XJTYPrbkr6sRpfwYJVhauI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298079;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DEzU2zAD9NNhG+RkbRjZe24FHYLMHhu/LVx4i14kItI=;
	b=P08lN8bNxwq995cbx0MB9Xz89/+CsXzU2VjY4hT9DnQHsJ0IPslPVQMx3vKaSSRZv0UrCd
	fS48e2HyyaRwUkkqlCoebA8PyY+V5h/ww0Tsoq/xbaqfnKmybq1ZZkmkMz61lEc36dT/d4
	wkUCDhSRbaILgZ0pVMIUeyuhK1khxGQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WsLccNX1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E26326279E;
	Thu,  3 Dec 2026 11:41:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A5A1F000C1;
	Thu,  3 Dec 2026 11:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298078;
	bh=DEzU2zAD9NNhG+RkbRjZe24FHYLMHhu/LVx4i14kItI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WsLccNX1wpYBA0agUb8qzcqsyKJy8R9iqQ23CpcAUUXb0egO9Yceug9MUtL70xao3
	 mQauEGo1ZA9kp+R/RgNABnwMChXQWQz7iQNvhFct8+4Tr9GR6xlqV+lQwILyGaG2Lt
	 m/2zHulC6JZxsJJIno6d2z+axMSfQdWT2r71niHDgaRFM9dnf3VUw1O2S4zOPhdK7Y
	 fSmvtFh1o9x8FcXIK2VaiNiYFvAWnlBgktEJLFVpgqN2plmjjew4EJ6ESzoDZB6c0c
	 8I3geIjAPVyW2wQ03OxGQHvxveuZ0PdLcY4b5E9HHZjDFQs2mjkBOM3/nBK6Lcw7n1
	 e/xlKWvifnhsg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:37 +0100
Subject: [PATCH v2 14/35] hugetlbfs: fix integer overflow when punching
 holes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1913; i=david@kernel.org;
 h=from:subject:message-id; bh=mAsXOKRcKA7ewZ5f1afGnJRGNXNb8mMRY2usxE8QpMY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6qXnktcFzBLp35Tfc/fzRcKez7s/cHyQul26M7/f
 sfLOjeZdZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRQBNGhln8Rp/2Z73Q4Z3G
 E+/g+Wemsc3xqpY7c6f9s9KyyonX+sHIsPjEzNtXtlkf5nfL2+qgkHv66r159ms+1JYwz+lf9Om
 5CT8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: otocpxege3owcojc95ursxm3thqy1hwh
X-Rspamd-Queue-Id: 56337140002
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298079-242296
X-HE-Meta: U2FsdGVkX1+dNW0irRACoYQ1I3/RvPlyayhm2OwQjq1k7zx33pR1u4xeM0FCyNVwRJbFSdaJMsr8+NtbUdE+l99JHGzpTDc4FlB0SRamXL4rplRC0PyeN816ui3NKZ9th7kxK/iYXYiFhr50WqavvJYmZjMk7Kr8A7jcwir1HWQv6jJNnbBTPa9PAH8EIubYAkc1gfC4Cq1ORGVtGhWBMaRZ6VPMTLQh0ULKVlDavikd6OjT0wGvnu0MRG7lV6YNibvqVwmVwB9hVAVo/3pdbfzl4cmMmB4PeITsp6Xp5Awzh+ZMZIhf6ZaQzrs4oELLeaxKTxVrT4yfdAsV6e0qB8DXEzWbIhQtn1UMAJ5aWfIL6UZyVux4VnpMOsg90ijQ/xIdH23Ih4vXgP/i63xQEyj6XRbf/JXFp9URO9/xkoBuXtgrn4SOEZrWETjCh+ahx1GIxyzru4pD5bpvOUvGheZPAmwXXqQZEkEdttUXTCB75WFogwwv6ItcUXcCOkS45YR9uKK3Zk9BP567HHgF9Gn4cHgdkV2QGlakhzgtTh/boifigz1ARR5azX7KvDpzoNvc7m/eAKI7A6CFZlovRm81leZxrw4MNzOgfSRDxD3TiZZOgh8HE217bI/RBXXPbOYUusIlt1LvWelpAiHwNVEw8/YrCjFigULYVPJxWFwV3XKIWX+3O7DiLXFuZy0TdYO8vKz+NodN5Vj8Xyp7jkhFf25mNI+RXBTRnUC/itBzWkxjDtCm0cF8RUZOXQdrRS6Iv+FIVjbw94U+YDysy8v572GGYgKzPuMvFk4Od92OkWlPeGw3MK+c55fOAW8Jeu1o7ZS6IbuyYMFSaJ8Gx3kK6gtHaUZNcEUxxlTkdn6TIxHx6QeNTqtRala6d3rYcODUMD+cmslyeujUxLHTuLamDP82/AVtbnRdg6CTVWlAvNr4adDZbPZO0JT5hZpHzabRzPl/MLmAA7LDKhy
 G8wxWy1S
 Z29R2Bg9Oq2qKS8AJNeHCxe/h4rRbnZ93+HkpNQTfVytU+OrCraU7gJDEy8wXb6DnshDqWq9mRb/GRv6+5LcL4fsmRXI1lTKWfxz+5XAb2sleAbAym/N1hPHbkuFZRBLFl7miCYIW6WzGgCt9OVoXmJLPtObgt3pJmqTc58V6FHQerU0r3u6iv8ECaCB+jHWO9cylEAAsWpC+uzP41ZwLGI9yY07U6+bm72roE9h7sRPZdQFY7obfIqwtLXA3XVj+EcfVWm4NPbyHgbS/xiVpKhftYS0Vf3BejUKvGm7RsTddKf3IEoxtBIXwjqNVSbBfmMdr+jjJkHP4Eg0SrxQ9IZ48l/6cPwvLjIDBkr8Y9oeus41VnVjWvyp2lg4pGVSWsBHw5UklPcVCpsIAZEEE13vfdSJtCBZOX6hI7oETacy9PxZXTy5g9K2o/plGqUe+jUW+dGJZroolYUcXNx4+a+JJ8HFuF56SLKtQbOIocfd+DZKj014vrUqBxjw16tkQ48Dact9rFnCIiinrIIdR4yQy5g5cEzbN9qPZbvUe5Wxvqfo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlbfs_punch_hole() rounds up the offset to find the first full huge
page in the hole, and zeroes the partial huge page before it, starting at
the offset.

However, if the offset falls into the last possible huge page below
LLONG_MAX, but not at its start, rounding up overflows and hole_start
becomes LLONG_MIN.

Consequently, we will zero from the start of that huge page, not from the
offset.

Reproduced by allocating that huge page with fallocate(), placing data in
it through udmabuf, and punching a hole starting inside it: the data
before the hole gets zeroed.

Let's fix it by clamping hole_start to offset + len on overflow, as
there are no full huge pages in the hole in that case.

This has low urgency: hugetlbfs supports neither write() nor mmap() of
that last huge page, so only something like udmabuf could place data
there, which no reasonable use case does. No need to CC stable.

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 4a92f31c88e1a..8ac8925d7ad8b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -672,8 +672,12 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 
 	/*
 	 * hole_start and hole_end indicate the full pages within the hole.
+	 * If rounding up overflows, there are no full pages in the hole.
 	 */
-	hole_start = round_up(offset, hpage_size);
+	if (check_add_overflow(offset, hpage_size - 1, &hole_start))
+		hole_start = offset + len;
+	else
+		hole_start = round_down(hole_start, hpage_size);
 	hole_end = round_down(offset + len, hpage_size);
 
 	inode_lock(inode);

-- 
2.56.1


