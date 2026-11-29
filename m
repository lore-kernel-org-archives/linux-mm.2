Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73A4C606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMPSh0EN
Received: by kanga.kvack.org (Postfix)
	id 840FD6B05BD; Sun, 29 Nov 2026 05:08:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F32A6B05BE; Sun, 29 Nov 2026 05:08:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 692636B05BF; Sun, 29 Nov 2026 05:08:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 437986B05BD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:08:36 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9A59C1403D4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:35 +0000 (UTC)
X-FDA: 85487732190.17.6B0142A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id D5717140003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:33 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eMPSh0EN;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946914;
	b=Lmxa1iy69GkGC4Jx2ca11mMjwtHU0Rwz5lmra/6cBTu83DxFCIzk9y4ITbgmO5JLVmgiDn
	xeCTY3vKvnnxavG+khrp+vIxGkXyXNPFOHs15f2umKgsBd6rSJRHM5yagHLIhTKnDYgI8y
	nK0JYk6WmjJT+42d3DvVx/tAydozU40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946914;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9TlfolG4b33U7RHUsfXdEJpMnbQ1yH33ThSBUjMHxoU=;
	b=j81lvOaJy4BzGoVDB+TW6DmEpMzZWuFVmeQnmlfOlYTA5Aw4BXJqzunwUAufZTd7Afu+SP
	F9uxXY6eYO/i3t2j4AeZoyrBsEJzCi1Qm2qs89dCaaH4Px7ZKvqYobLPh1AXH+DiXI6qLJ
	swfl+3GUtemZo4RXi9apmtjSVd7KIOI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eMPSh0EN;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 70C4E61137;
	Sun, 29 Nov 2026 10:08:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88BCF1F0089B;
	Sun, 29 Nov 2026 10:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946912;
	bh=9TlfolG4b33U7RHUsfXdEJpMnbQ1yH33ThSBUjMHxoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eMPSh0ENWd3CAzIcBNZWcfELNb87hAF0v6YX5/eefwQ430OP66skcQbWyx9SQxN1t
	 MFxqffqUlkKQSlLPAT2w2REysaivkGN1JNf1kS+f/lSnNqXYWZaiK7v7ZjjL3siNND
	 qh42Kh3f817xY44QxEZyw+EHtos+WousHC1wp2JZMy+40IAJbe+//oN83+ndhhPbT7
	 m5afzDUWCwwrSrzwZ542Qo/uBx94eXItzKcskOnIFdhAGPwulOe5nvwfHwCeRLdwJ0
	 yqznFxpQ2eJ+DA7Liwp9pajJO9rwfdzlbkf6ZoZLz2LCVtyjVMUfumrnWkfw3jpoXW
	 h/r7iBnK+hmeQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:36 +0100
Subject: [PATCH 05/32] mm/shmem: don't pin inodes with eviction held off in
 the huge shrinker
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2418; i=david@kernel.org;
 h=from:subject:message-id; bh=5zZ9d/bAjNDgFGcU6Ep+YG5G5jjv8sUUdCpEjeAF2YE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2rvv7PyacDyvdP0mvdm3fj6fLvGovMBTmVz1ja0X
 RFcfjVta0cpC4MYB4OsmCJLUPB9g5cv19VWu/Exw8xhZQIZwsDFKQATiXJkZDhut/LeTk8BNpH0
 Aw97tjDniPPd/cfWFXD3fDPnLv1o9jcMf4XWW5lNnqC1VeGgq06N+6U5N1o/Vx65lmL5/OCtbb1
 9M9kA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D5717140003
X-Rspam-User:
X-Stat-Signature: 7opk91giqr68cbxnnf4msjpe8uqs9yg6
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946913-555515
X-HE-Meta: U2FsdGVkX1/wge5g/ozeCMSAVwn9j94Uz6wPi/+kWIE8JftWxVx/bUTesUeMaeqSYgoH8BIS+IOacNf5senM0KVuJKCWs1pKv5aSCZ+hroJZqw5k+bT6ViYq0LWpxfxZrW/N3ki8qvrozEoF6RwRx8fvLP1Jl0PxfDKI01mvLjIcE+qB043p2MQI7Q4sWi27bkcwjXlWYqkKKcym+o7o+KOsehK5GT7V+R07Y84dXvTiEZk24VRGuIv7GF0oRzCEjUO1nFWFCwXhk3HGpjhd5mFRRqpnFqguKBbMCEWqvstzU/wM4I8SIIS1T7r0U0jzdtyJ2CoMVP5oSRY4hfP1RWlKKpYj32pVRwUBOqvOiyq59LCOcAUTjbNfWb94SDa3nFe1N1FrOz+HAnqZHv+lSDVsTfkyW7waG5DTDFzdCAPevR+IBzShQs19m0oCx/PEhICN43DTueFKHfj8k7L9wuowJ3Gn/ei9aQJP+sMuufcQGSeUSQQLvlzwsZS7g6yUk7HSHjRxecvozE6PfRl7gLuIhY7+amk0pbZxpMv2GyDPyzfsyqi2qcGt9Nelc3axsQjBQ43AD+QjK73xpnoid5zxceRRgs86cb/PoARh5BJi8YPUZMZFeHgsSpvIc0qCrdQ8MdIoTEzb+t7DmReQYkxxYSNg3/ivWXxm+4SzrRMvgboZFeje3fj+RW0ZuSlMntWBcpJbYW6pp9FSoXhcgtAAHNcreyt4fUATOMrFwz26p6v8AhepJuQLIPGYHWiVurDy6dmwqaYEYAtExNgB+JSmHKM1YCY3vr+JLbQADY5wUxxTLtEAuczx7ggob3Kls1ZSIojZlQS/Z6U7seROKHOLpDm8CujdcZPrs6BX8Sg1DniA+ba/wTOVK42pBZ7ZLm9gOJfn2PB6elEYsEa+/CxN5GV+yYj6VcSZUa2g6mLDDbaGkugZUsNyEBT3bi1neurrELYHwopHYutihcp
 UFpTV5CD
 CV5Qka7pZSXFnwoFszzrClWggrOzqWiWUZ81jXY5pm44ixRx0+2SiucCHANn6d5pBmJenQEsCaOZ+YKrXQM8VD8DvviS1DyXs08I8ltUhyEDmGDCTUIvrN6V2wCFA5J3/ZgsNy08JFVomD6Q9F9XIkDVKrA4cKl2Ns/t/QiWHCkBGxd1rR44k/zRWt8d0fY38Mw5Ec908JKBp5rHELW4t86EqN/pRXBEMPjRaQ6mx71AyIaNnA1UFFtrkIhWBAqnY3jX0nWZAx1jPrq/PH/mmdOIbEshdb6beUsmRPBbwlYHTditQos7L/HOkVBSo0VObbM0z71rZz88LoZrDu5MDgkTIauhcYasIpKUc6qO5ZctEu7lb2nNFquH62/aD5Cg3kamegsRhPOh4gtxPjjazyAr0gGklHbEnNLRtUqULKjmg+M+aKpa1fYE/6I86jD5BxuyxmMpt/bKf+/lRyGufetSkH3MqDIReVBHc1HCx0+m2P0xvkzfkrStrwTgal9LAR24cWN+qdl2L5XwnaoEKX+fImzoZ/2+SYhvU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_unuse() disallows eviction of an inode while swapping in its
pages, and shmem_evict_inode() waits until eviction is allowed again.

However, swapping in folios will end up allocating memory with __GFP_FS,
possibly triggering direct reclaim, where the superblock shrinkers can
drop the last reference to that very inode.

For example, shmem_unused_huge_shrink() takes and drops an inode reference
to split large folios beyond i_size:

    swapoff                             another task
    =======                             ============
    shmem_unuse()
      shmem_disallow_eviction()
      shmem_swapin_folio()
        direct reclaim
          shmem_unused_huge_shrink()
            igrab()
                                        unlink(), close()
            iput()
              shmem_evict_inode()
                waits for eviction to be allowed

Consequently, swapoff can deadlock against itself.

Let's fix it by not pinning inodes whose eviction is disallowed in
shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
takes and drops a temporary reference to a shmem inode.

We could also avoid the deadlock by swapping in under NOFS scope in
shmem_unuse().  However, allocating a lot of folios under NOFS does not
sound like the right approach.

This has low urgency, as the race is hard to hit and swapoff is
privileged.

Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index 0bdbbdcac4aee..eb224ee26c685 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -883,6 +883,16 @@ static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
 	if (!spin_trylock(&info->lock))
 		return LRU_SKIP;
 
+	/*
+	 * Do not grab temporary inode references if eviction is disallowed, as
+	 * we might later put the last remaining one and deadlock (e.g.,
+	 * swapoff).
+	 */
+	if (atomic_read(&info->stop_eviction)) {
+		spin_unlock(&info->lock);
+		return LRU_SKIP;
+	}
+
 	/* pin the inode */
 	inode = igrab(&info->vfs_inode);
 	/* inode is about to be evicted */

-- 
2.56.1


