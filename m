Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 914F6606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsxNdR/u
Received: by kanga.kvack.org (Postfix)
	id 880976B060D; Tue,  8 Dec 2026 09:53:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 858056B060E; Tue,  8 Dec 2026 09:53:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 746E26B060F; Tue,  8 Dec 2026 09:53:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 305E16B060D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:53:39 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B67D71A0BBD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:38 +0000 (UTC)
X-FDA: 85521109716.24.39A4E00
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id E972940014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FsxNdR/u";
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741617;
	b=R2OwytPfeRSjHsolSQDh1Br22G+cz2dE8ZhxIFryEnQO+GvMEW3WCZVpOj0zWxR0GgczGs
	gfaAFb+ouZUqLy9oFhaED00daaTzx3VJzVcCY9G6Hzf3ViezK+muwswYiO//Xd3GDUeBuI
	MndR2gtF9KQjLzQK0JbxMwIDztgvpuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jL/PeC1ki6MaW92TOOXt+fo/Ry5vliRTBnIc021Os6o=;
	b=mBGgveEOdFN1pLcFkeE5w6K3zLzWbRS3n+WGxnCGXHZEc54CzINHsaAERgDpxyuADMcv0i
	gHOb+zY+6heMvytT9o3KJ5kblyw23JIm1CJf08DwsVgOVhyndiFALYi0aqgj2gZaD99AYk
	WYPLnMuOg9trb39iLt5yG0EfWT2eH98=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FsxNdR/u";
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81F6F62609;
	Tue,  8 Dec 2026 14:53:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317891F00936;
	Tue,  8 Dec 2026 14:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741616;
	bh=jL/PeC1ki6MaW92TOOXt+fo/Ry5vliRTBnIc021Os6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FsxNdR/uboup/qVnjVpaEXYQTd59Qs6XrTDBPGVnxE9Z2Y//xrmMTTaRhxqvTgTHk
	 TlI1fERNCQbjXPXTUNOFLZBzgMBvpfb9u8UePtR8eqOvD2qjeiO+d1ixK46Qa/ZPfw
	 Vo+RfIU5koqWFVhVkuSIuX/MrS1UL+zNA4QlQ+e5swhyGbRUfT6khu2YC/juPViiyW
	 GN/a28y6Pq4PzhrxF/erRwXkTNtu1pG3cWZX21yDyWJsQT3X6/IdPTpM/BqqSM6UqW
	 98YR/zAjic+X43ZlefRHYE80vS7OXwowJQEowyWmIAEzSoqV79ximYlBZrNNADWUKC
	 TFNN9AHbRkL3Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:05 +0100
Subject: [PATCH v3 13/33] hugetlbfs: fix integer overflow when punching
 holes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1972; i=david@kernel.org;
 h=from:subject:message-id; bh=FyXQ/4cs4fALfZd+fDQNZUxO6Bv8SQGImjDAvrKF4Ec=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUe+skrr5sfpZ+/fa2yfvpmP+GUguPBopuZm91qW
 xbcOXW1o5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIlIT2dkWOn28L5EhvSKRROF
 u1dmOjZuWJWYsPXkHpmzEyv6/82/qcnw3/es3f0n9kyBZndFs+yuC+2+dt/l2b8Psnur7f7X/7F
 m5AQA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E972940014
X-Rspam-User:
X-Stat-Signature: yramypajxheykys7kyqu3ssfyicj37fz
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741616-503031
X-HE-Meta: U2FsdGVkX18FV3vzuOXDKPKW8bFL0Gd/ZgX82G3pjtugdTbpMfR5qfrzbfJWtdty70KGl0nqBIuBSy2ohILA2Rk8fbJbPAfObXMpnQTU5hyDUuSkz7GkxbXZBBdMeDp97x+cTwK5Ocv/WjcTU6Op+Bl2AhMC+CqWcLF+ARR2BlaCWVsJAp0ACqgx+lCJuNkw4m9ZQ+0NcvabKY21qWUspv+Bnq6LsnaSWRWDZYF8oZilR0C6AFqdMAxBLTdf31hZJI19bVISLv2LMVj2HVVpR2ibwoNrqMBlJ+MC6ZVwvpIIY/UjmugKVFShdQszpnYRRNg63dUSbieMssthmWTogndcJwug75CgX7fnS28NP4htYZJn50Ekf+4thsdmkR8ujyu+u0mlMj5d07M2T3UHw0Q/GlsLZ39TOigy54Gi/JG+GxM2SAC1WHZ6TFd40tnM2XXT2DAXD4GPqxTNLPSRmtGM0++NMBpVumyG9HrvJhLoK/3BsNdIrN/Lbn3yjdSnjlT8wATHGsc2E8CekDyC4mkuCWbQ/rITwlS3YhAlG1t5AUgkS1/df/70HnL16yTLXl0zTHgooQqDbL9z2T311RBqBFR6m3umNycCkrjinIwVPMPenVSHZg6gGQSicIwojiweggkDXcC7k8tliRCrnhQPShxcENJZaSbc0ZT5VlzzY9lqZFxJNLuiWcDA0Txl7txM5cUGk4s6YbMfINzbbMcgklTjE3D0BPUAbd8WSfgb/gaqRcVqePuwgPDq0DNLc05pTk61XLnx+8sEme/4F6SPeiuYqF8wiG0dOYd///dSteoO6H3+LlsdLJnFBWwUh3l4zXvqUe63kH+9X61eAVScwjr7qqPpPko8lpU6vAIMlObmrsKlw5EPGi8nxteVGD12MfrztAoGi12mYNB0pJI4LqYNlGmjI0FP0Jofazcyrn5vJPwwQYXKMX+pxB4fI17sQXUuZYzN/FxhoPr
 QVAWkOLi
 womLbtzA6EmWMS84uY/U+N8ZjIuqT2bfy8BMAzyR1ZCLt4MXCDdpBpEMFLt+/IluFtbWBRYd6tU/N3tm1L+ac4AHrqsf7qF7USn2ROjh8avIjLruRXFV2Xal9KnlTxEhziUPeCndniUZ7iuesD8JWwBMEu0P1TG5fBNjA1Y/xpG2x/EGOW1Nsez3NQ/QONa7YwFwf6/8qQUNCX4LwudqaOG19D+asWof4ZLkCSLVBLOyDxwzY1w7C4rCFFGCZzS1sV3/+8cU7+z20Gk28UZIsQLpplhHuvuSatxKqzVYTgQ2ukKnifjig7p8gESbaksSccZMrNFlxGPNFQ/pjj4294JfT80dBHzY/HlzZbxMc0Um/zD4mECfjHxPMkWR7GHQIRoNQNOu/pS6JwRD3a5sKCkXLjlOiu1b/fv8JAdyt7utRKM+n7qpsXZJKO4i5tkqoVyphdPi4YGCD9qbt6wYhiMxqOy9GPGZ5UgTNFF6OOHSWwCi9Hk/llfQgsDYem6OPNdbGO56pbMBvp3YHIEq7bDfGNYBUgCxbhl9OTd8JpyKXk0k=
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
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


