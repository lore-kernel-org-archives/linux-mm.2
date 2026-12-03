Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 674AB606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovBIxlHx
Received: by kanga.kvack.org (Postfix)
	id 8E14D6B05D6; Thu,  3 Dec 2026 06:43:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B7E96B05D7; Thu,  3 Dec 2026 06:43:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 780146B05D8; Thu,  3 Dec 2026 06:43:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A4646B05D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:43:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EBBC11C3DB2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:06 +0000 (UTC)
X-FDA: 85502485572.08.C88032A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3B73F120006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:05 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ovBIxlHx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298185;
	b=SrBnog0pxErgwPLyDJhcOLd7t3qUDs/HEBmfBODCWv+pnWW258CacvlVpq+ssq/xV+wjf/
	ZwzQlXxxBcM5/9QWPlCXGECkAbxHzOScx/O62J6Jl+XOW+UjbSXofPtv+72O87JVES7QKN
	NVs2zl7Wf+GGD2JDP5PlVL6hcTkvzkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l4TqGYrdZ6evUmoYPNlGhqw9lbdVDjVSAgtBuOc+0j8=;
	b=mfRNKfp7mIXpveae+rWp5Z1b84ceex9WuD29togIoQ2aKVi0FLbTb1qPaJoT3zq9lPGslQ
	8y3H/qhhhDokBlvPESjRZMf1maAHGrwf08Gv+xWM3oCiIoRSgz7bCLDLrGk0qi6oZqN+DB
	istjTVj5HVppvpSR9ZZ5vwalJXKTLdQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ovBIxlHx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9B0D62828;
	Thu,  3 Dec 2026 11:43:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA731F0089A;
	Thu,  3 Dec 2026 11:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298184;
	bh=l4TqGYrdZ6evUmoYPNlGhqw9lbdVDjVSAgtBuOc+0j8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ovBIxlHx2YhrvCkGH5P4/BALB8JH51jGhdcsEsy4sm4SiJDd5InkOXjtCozZ8uY42
	 DQnmOcBLfa1eBOHmI27SZQlDvRLaevYr3duNVZWxy8OpBdTSCm69B+uHVOlUZOHMJn
	 8o3uQo8ZuKUdxB9WbhPEwM2tDUOSo8eDs/H/9SGo+o+djCabXbh0ehq3N9qCkSsrbx
	 AZa9R16pGBNH1/1p78mO3UyCgtDW+cUnnZ3LwYgWgZhC90NMELeipCfESGDTKbK1oX
	 IA28nPk5azwG4lsY2AuXfiO/S9vr8yfU98esowMYHqZsABCgRb7hCMhH6WVvdi7wSt
	 Bh8PUr1wd1ndg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:44 +0100
Subject: [PATCH v2 21/35] hugetlbfs: don't skip private VMAs when unmapping
 on truncation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2695; i=david@kernel.org;
 h=from:subject:message-id; bh=SRHrtP+/b9WpT6VnwJrTRBOmMzoFr+i7FdKz2IZqK/8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2qCS4R6u5lT1h7/nprw16f1ZPkn1XV8rQr9Qp7HV
 zUuetHZUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwETy/zL8L365cZeP55Hekz0c
 8f7RkRFKAp0mjgs+dtzkddQWCI1QYmS4nh58P3GKw/PYR682zHxUutev6YN/0c6l0lKxX3bGtCt
 wAwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3B73F120006
X-Rspam-User:
X-Stat-Signature: 9srgtshs33q33wnqbk5rjobjy8s1efpx
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298185-782041
X-HE-Meta: U2FsdGVkX1/BBLo3i/s781Lu3Sf263yFpZwaB/Vz2X74KyCVkdZhCqrJPBPbeS3AkDKPzOjZPzKJ28SbsglKPobhfw1iwlqQU/OpUAb8ygBfA3plXLT4IYDHA9zdl8SCS3iZ8eL7Cu6+yRaw7eoYdtmpPi8SWnHH6nzw4hEevHIGgNANWAfT8Qjs3pHvyzPT0vFXTceYo3A9fSow4BTQIP3eKeyIKE5FtftTTGeX3ESj63tg40YJsh4M2O08RY14lcY+hRRnSMTMH73SCNgyl/g7b0HbLiTus5ZMTT+NDtfb/jf7Qlj4uPViFFygnz1NWLr6Ra9kgYyKhDsTHC/V+ow+dNs9kVSpVc+E5aMlS9aPvSEOdWgg3tsQEC90oL04TpkDf06CbXZwBaMUCYXOZchwnFH/fTBZsgNdqJ4mWHP7vX1Nb8ygy1V/Wn24OWo1z4q9lPEIMuGed1BhunXEPcim8e0ER8T5sT5HbPDRckAKTHOYAjoxSnNXg1ahD4BJXqwkTCcZ2oELHJ9Pv9yqi0B/7SVXGVqtyyDuRA+oVUJb6PGnpg8L+kuvJi/JUvwgPCuUorjDm63mGqQLO9c/P8ggmOjE5jFW3aZM6t8Qd+2klvAx0cywobfns9ndvMKdBi34MGLYH8e+Lk+wbuQCduJi3GiechIbeB3wYWfoyXi5w7uqxGXOewYR/wwpTjmfbicaQO2XRPgrbqQF6+6W1EYcRA8nEEM0dUoO0gQuIA6geBh3b6RBSLpv9Ydlf4iO5rEXbZ1rtBW9WYvBnPZts0Pprp3blRrtflm1zWQTWxYQ21BvZMoegQ4KcIy40TTWncnnjcizoxh+hpf8dTwrya9Da5HoTSt6G92ZKTZo/K55M9z3WCW5Fk1RaI4E2u1pHaF04DGZA6ycYeC8F/STHHIttmxfehw1igIE1PuUVLoriG3KARxyau9H3RAnNoEl8V+CRJNguzc+MfqC2aw
 k+Cfdr3n
 0TlpV0C9ZdZoJ7H2Hh6JVcIuGKeEFbavbO42ptRCm/oMSDw7i6T17m1767cSCsHYCXX7q3o7jG8L3u4JNHNrxffNfMlxD+W1Ki36e/HpSZ/vMh0+7bsVP61K5KMlwc7ePpvVTWnODhd8VJox7RJM5hpzh02Osh7TP8y1c1NcAOKURsPFsR1Lew9nyZqDrKitq4rh8Y1yCbgWSFApO+0O3UbB+Y9hpelnhzFQjbYjbHpfdpTvgQWPpqzCrjnnwEBC4JblHflajMVeqG1VY6rXzb2UhkbuMA6LNK+gsBgMpTHZYCZNj+t1ODk861/1GLv5gfrORWzp4aZVLXKiJnp0xyN1JI1YAcKaOAmyFDepTCV9BslPl51mZ2j8c8GVumFna8lpawYQ8LoDj7Bvs+mUeu0ywfpgaS2eVTU3+tiAYm/1oWHU9UzlhOW7KkAXSIKsPyLO4DKdrRkLWsUbxVowoFRj4wY6egvVE0sxzTdMyvJ9FVDML+s3KjKxJ9BpnitIcUMQfX5Ud0EgxjPThfb4h4aYd8/tQeaOG+Svx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When truncating a file or punching a hole, hugetlb_vmdelete_list() unmaps
the range from all VMAs that map the file. It skips VMAs whose VMA lock it
cannot trylock, which is fine for shared VMAs: remove_inode_hugepages()
unmaps their page cache folios later.

However, private VMAs that own their reservations have a VMA lock as
well, so, for example, a concurrent page fault or MADV_DONTNEED in such a
VMA makes us skip that VMA, and nobody unmaps its anonymous folios or, on
truncation, its uffd-wp markers later.

Consequently, they stay mapped beyond EOF after a truncation, or inside a
punched hole.

We only need the VMA lock here for PMD table sharing, which synchronizes
on the shareable lock. We already hold the i_mmap lock in write mode.

Let's fix it like commit da48afefa78d ("hugetlbfs: fix unmapping folios
from private VMAs") did for hugetlb_unmap_file_folio(): only take the VMA
lock for VMAs with a shareable lock, and always unmap other VMAs only
under i_mmap lock.

This has low urgency, as it requires racing with e.g., a page
fault in the private VMA.

Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index db2af960ee7dc..5f44236785b5a 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -482,10 +482,16 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
 	 */
 	mapping_rmap_tree_foreach(vma, mapping, start,
 				  end ? end - 1 : ULONG_MAX) {
+		const bool need_vma_lock = __vma_shareable_lock(vma);
 		unsigned long v_start;
 		unsigned long v_end;
 
-		if (!hugetlb_vma_trylock_write(vma))
+		/*
+		 * We only need additional VMA locking here for PMD table
+		 * sharing, which synchronizes on the shareable lock. Other VMAs
+		 * never share PMD tables, so we can unmap them without it.
+		 */
+		if (need_vma_lock && !hugetlb_vma_trylock_write(vma))
 			continue;
 
 		v_start = vma_offset_start(vma, start);
@@ -493,12 +499,8 @@ hugetlb_vmdelete_list(struct address_space *mapping, pgoff_t start,
 
 		unmap_hugepage_range(vma, v_start, v_end, NULL, zap_flags);
 
-		/*
-		 * Note that vma lock only exists for shared/non-private
-		 * vmas.  Therefore, lock is not held when calling
-		 * unmap_hugepage_range for private vmas.
-		 */
-		hugetlb_vma_unlock_write(vma);
+		if (need_vma_lock)
+			hugetlb_vma_unlock_write(vma);
 	}
 }
 

-- 
2.56.1


