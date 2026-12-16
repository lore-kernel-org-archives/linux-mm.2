Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78353606A690
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cstiNiQ3
Received: by kanga.kvack.org (Postfix)
	id 96C776B064D; Wed, 16 Dec 2026 15:10:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91C5E6B064F; Wed, 16 Dec 2026 15:10:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80B616B0650; Wed, 16 Dec 2026 15:10:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4BCA56B064D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:10:00 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2DF351609EC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:59 +0000 (UTC)
X-FDA: 85550937318.19.E60AB55
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 66554180005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:09:57 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cstiNiQ3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451797;
	b=Fpkirl9nGOT+BV3c+tIC5wudCtVFIan091cIZvdWVk9vGtfK8QPKl1DrSjEY7dj9e8Uie9
	qID1f5e3fwhia/ekPoamncpTNQT5wpXmnYHoCKVD9hjDOIG1sHf/h5WYpMV80HviyUoBjK
	k+maYRs5c2AeQWM4mL/w14Pt7EAXzKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K8RmkXU43TLTNAUFmWZVNpILM0SfzOeUzdX0Xkv5WfI=;
	b=poC/uyZRc7+m0llnGPINo4mHO5Qr2+2t3X9H9QbSfNtP5Pjdtt+dyPLgDbVXPNktbIIhDJ
	yTidhUhHESmC2FXiDyrELwJU+uU1haZ4jxFTCemDOnAPETvHZ+Zi4UZnbfECcg/ati2NVi
	WbRPo6m1gsHDH/WkUtWm5o8FBYwa974=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cstiNiQ3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8CC561F6C;
	Wed, 16 Dec 2026 20:09:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C3F1F01566;
	Wed, 16 Dec 2026 20:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451796;
	bh=K8RmkXU43TLTNAUFmWZVNpILM0SfzOeUzdX0Xkv5WfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cstiNiQ3/JXTICM1EtkjSUfDyyVho3fT+73G+4IgaqMK8UxH0Z7/gyQNWwNf2Qe3f
	 LSFLG+g/XXSwtDCri+aE6+hS6B+5BRkGlAviMxOPpdlo+hC6ADf5O3/jHkejrRexwC
	 tZDhC7v5m3qWAc67TTooQtDnStUkN7dE0pQjLihdmykAu1ZTIMwTYSYw2uqFWCIowC
	 f0Qo9cvrmXCSUyqhVqnaJx9XQNXQRiB3VCVvORmFGpPZ0/7YWo/IOfq6+tdvKbF46H
	 U9LwofxCf2wv+AuxqXAxrGBrPjjM0p5pxvRPu9haTeZVo5GBdx0IcXkVQ0Zdz9RROW
	 imRfJi5KGQgwg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:26 +0100
Subject: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2127; i=david@kernel.org;
 h=from:subject:message-id; bh=mVGc7X4KWw+fS8QRHyfYzeXwwsaas+40lM5rRE1FTdc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX9Wj+Rff7iBdpu7rdtQ3k8bhu+9Fp+5YSL3Ofvn
 S8P/NBZ3VHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEntQzMiyfn2GjsEt3y6Ea
 84klzdYevS98NqU9tIw6/3Lp+xnhL2MYGbqOZpVnrf/fFON0cOr5wsL69ry3f890fNq9JTSUa3m
 YIzsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: hwyffnst6jn8g9o6n1ieho33kwissqhq
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 66554180005
X-HE-Tag: 1797451797-690696
X-HE-Meta: U2FsdGVkX19+BLHYiPmLHyre+L1S8MY07WjqhLvS8CYkVTusnpetkSsKDSI3SSOEemV7BpCdmmzVUL/I55FRdK5s61CVZB4TRxRIEcdsAGLtkfdO+MiZMxX6+I9sWPPktq+LTUR08gx7XlOu8QbavI1dqYJubxU0hIULaFbOCki2eNJM7jfMalKeO1J81hTSbUeY1AwD/23QPL1oelTf4p3HIvR9OMQspw77LeqgkIirYTdtBJvudj2pDGlrBVmMavIGcM/eU56KCOTWmySRN0fkVwG3a0R0ofBx6E5ne+XccvACvQPx3nXIp3rrtSrTOPKiTyolWt+GPrA63l8CUn7B926uglqMfwMJQ+ZF296D/aE9evMmthDVGsDCTdCggphVvNXZeaU1oGQDDq1Y9KsHxtUMbYsUgG6BR/Z9EWGh0LpXsyvMvbCjYdCKXkc6oi2R8rRd244y5kvFbe0C74M+2awejCVbFbqEbNujp5usCWc1uK5lw+SBjHo5tTEjJfMI7oL8zN+NmkQy+/ZdkFWqcAkIgqUfRiTVOvyfP8Q5RxubLRIabbVI+qcWvzr18aLbXc2HuOzWZR0IScB5m0TE1q1NRRbsnbJep4M1xtDed0n/ALAnLMjE8ZMc1I6PXa8enFBpW4Tyvtbm6pY31ci3eR37JBkLCR+4Zpo0Yn2wUKxLpsuwxqK7BLLR/O1/0DkaruMlGe43LjTXXbaBozaVRIwVxAruvV043uuy9PldSEjJxufxKTiR2Ed74Y4LlJ8knXU3gZx9UWuNE4jgtvpJM1Kg/ANXIjnKCAdwarfI2SdUHmnXRko65H7iGviGwpSo63y+BYCFViuGVwcEPY7IW5lcSBv2wQLJ1E3Bri3wIvTi9h/pR6odIewksm6lMUngqM25pD6MQ2T3Xvsal5FByaE98yc36ZB8KqWhZmGpsKto5ZCE4nee117mtNBxgQo7Do5S7VYtVz8oDxS
 +BANOUtr
 o+bIRB13CV06gjLAywuYFPvrY9KmEG2qYkTQkMZei/ZBXk4DLWdi6jqajMDWcOqQR+WaCmHE9e/rmYxZkRQ444ipnaw3cIm4cNai3EPqt8YYfoD2Cfk9VKJNpOroN5YDLKrayuxdGamqWJBUva6lDBURH+VseAiTAscNGdY59gTzy8dnt464EPQNRcPlqzD/xYwJK4XmFOGL764ysbiN4NifMgx1LVjwNj2YlI0Ukflv3qLIKcm1+O0Cd7nUy7eaK6vVR7PlkEK+i6ogSr6Of1Mdik61pHM3xtOT8WJ/7DGmpaSV9Lr6QTItWNLg1Y3U3Wrw2Cr5uRz2iWks3N97epozeA9s3obT7C8fq7QoNu7s+dLZWPQMncYrjxJBsEe1DkVLqLB9aXCtyWufyH4O/MCai3Udl/thcGPcSgs72jEJOAdvELdr0Gq9TSgVW0dRbCz8ARQF8L+DFeyDVqXiKKEg3L2p3M7iw+n8hdkbQfYbgiueRUi433P4mxXenPcNGz2Z2tFqD7tepG1Hob0vY/wbA4j8V1uCgJV+otEYvMcsjYLR2qE5fjDRwULM7n2zFwgb/jg66l2hplYbVEKFMGbJINw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
for read using mmap_read_trylock(). With a writer waiting for the
mmap_lock, mmap_read_trylock() fails.

However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
for write using mmap_write_lock(), so killing the OOM victim does not
stop such a wait. Consequently, if an OOM victim waits there while
another thread holds the mmap_lock for read, the OOM reaper fails to
grab the mmap_lock, and eventually gives up without reaping the mm.

Let's fix it by using mmap_write_lock_killable() instead, like most other
syscalls already do.

This has low urgency, as it requires an OOM victim waiting in these
syscalls while another thread holds the mmap_lock for read. No need to
CC stable.

Fixes: aac453635549 ("mm, oom: introduce oom reaper")
Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mempolicy.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 8d1f9cec580bc..cce6875c06531 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1591,10 +1591,12 @@ static long do_mbind(unsigned long start, unsigned long len,
 	{
 		NODEMASK_SCRATCH(scratch);
 		if (scratch) {
-			mmap_write_lock(mm);
-			err = mpol_set_nodemask(new, nmask, scratch);
-			if (err)
-				mmap_write_unlock(mm);
+			err = mmap_write_lock_killable(mm);
+			if (!err) {
+				err = mpol_set_nodemask(new, nmask, scratch);
+				if (err)
+					mmap_write_unlock(mm);
+			}
 		} else
 			err = -ENOMEM;
 		NODEMASK_SCRATCH_FREE(scratch);
@@ -1860,7 +1862,8 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
 		return -EINVAL;
 	if (end == start)
 		return 0;
-	mmap_write_lock(mm);
+	if (mmap_write_lock_killable(mm))
+		return -EINTR;
 	vma_iter_init(&vmi, mm, start);
 	prev = vma_prev(&vmi);
 	for_each_vma_range(vmi, vma, end) {

-- 
2.56.1


