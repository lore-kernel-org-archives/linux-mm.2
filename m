Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FE49606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuedUQV6
Received: by kanga.kvack.org (Postfix)
	id C782D6B060A; Tue,  8 Dec 2026 09:53:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4F3F6B060B; Tue,  8 Dec 2026 09:53:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B653D6B060C; Tue,  8 Dec 2026 09:53:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8A0EA6B060A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:53:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 23A9E40CC8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:25 +0000 (UTC)
X-FDA: 85521109170.23.CFAE7F4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 671B740005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:23 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iuedUQV6;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741603;
	b=t10rsDW9JKOqsWc9tDJg5Bq0MZi+j2db1xfBSZE7vq/ze4Oc5ZXddtKI8J2sH0Uf6ciDDO
	QiC93na2VjG75h8MZWsEyamG9S4q+SSSxqosWDWIQ3xDtM45TzAeuRna1OPGSm4UZBg7uR
	bi2eCNNtWYdaKQanzl5F9JCfjz8nFiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2U1ohA0sZnRD5U5GrBZ4rMdV7lrjT3tl0D7Q+Ke0FCU=;
	b=3gSa+hryQYVP5vnAEn/3iE/Q//yYqtqvQC8Xyc1ODBkXM/+2hy2IfxQPEcqQbcrxamfkQl
	hvHZFDkYT6ZplrbWqYD2DH70q+pV8nbmIU3DW/jOA6jhRqa//8idOsMuiQMuumLDEiKmeI
	huU9fMxxSiSK3ypZXAWCLiGNK0tkwfE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iuedUQV6;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 052DA62600;
	Tue,  8 Dec 2026 14:53:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4122F1F0092B;
	Tue,  8 Dec 2026 14:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741602;
	bh=2U1ohA0sZnRD5U5GrBZ4rMdV7lrjT3tl0D7Q+Ke0FCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iuedUQV6w9fV6h7iIfCRhN1yNKmqs2HtyFfs/akUhRJmI2OR0Bueb5JMfEX1f25WV
	 3GBwHG9MXycIxcYulvROLKcxZOfmN+gpUPRdQ5KmhkFYv4iHQmjyxicSYkv0yaHwxM
	 TbZjoDlUTcDhmojh6gGaR/xaGYvdOm6vaTEt/Xsx6/xMqGbIF+retsixL/HD7onnzW
	 +fNtIJgpgN8HJtkCrezerZZS2CpYgaYXFvmknko3D1wyMMVy2zjnRFAmr12kNpCH32
	 bk/4TUTM9REKkDu2iBQeHcYReGMplTb2a0tgIQijcX6nk/lPjtccXYQx6gh+vEWbki
	 IQWHy3QcK5UQw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:04 +0100
Subject: [PATCH v3 12/33] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-12-c58829b0625c@kernel.org>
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
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2000; i=david@kernel.org;
 h=from:subject:message-id; bh=Lba8S/7c4V7uwlF+nHqzrj+LAO8DEBm4Gxb903aguQs=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCXcgttCHBeWqG0saH7y6tea+x/j9h/z9Y0KuNE/9
 dyuzd+udZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRJzYMf2WWROy8mnPAUCra
 kP9jyZ9AUW2ex+Ut2XEbhOcxH096cZ6R4VTGk/wF/R9vxsf6GBwJa+zfnmbJyNkpOm8Bm1V8e3k
 FLwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 6pqsscaxdmhquhb1ns1iyyu9ceuuisqr
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 671B740005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796741603-905026
X-HE-Meta: U2FsdGVkX1+skEGwAz1MCpHkQuRUoCQsQjTz3mIAa9zKgRNcfDQ04gRS/qXnzauE4G3HBpjHBJUIMc3ABia6uOAbzaroP+FaCDjRaGMc0QAR2lxibzrtRMir1xm75f774N9lRXg7h2UcEmqnxYcm1UnzmrppVgwtSd52LaUXkgJFsUClNDvDuuYXSVcxqqG04pelGjp81fVWSLOMi98nXtEAQfpuuSIzd2ALElOuL6u9uUgvnDvY2mA/De6lolIwkJiOQqCYrr/rT64MpXE3/Zh/7PZ3BX/Ti0FFdyh7aqHMD0DHCyqanqmD2oJcpfLYWJa8aeXdo0W0lYzmds2a0mSggsEOYNkD/LEeHgxpKb/wX3+eMj0oHMjAAgpDx+mTjVDYLPKD7+uVfk4lxVlxoLHtxkIrrDV5/mMLoXbyGMzaO8iqt5uDnmVKY8z1GA1prLNB9QrxDpFso5t6YrtRDzqxTkDn7cehJwajxiPL8B2IMPFEHkgaViaKec9rQTGVGlnnuWiUwhyzC/RGSwVN/4VWmL3L7CecJaY9C+A9LmZ+KwvxeUpRXYppPtctFQO9BtrdXpOxaBgBjXp2VdJd+lIijVan7n8DzwrCRF+7NmiUned6spGdE6JFYiEgMFTycoGJPLSmtFFwbFaBJZacoxfxFmDbyWDPD15yZuAfm+FTyygdyxJI5ejb5TqGkQZcnd/W6r32vMLeeMmlGNZww6Un1jpm1HLg9abHNH1IAl+Oav5DopYwJMAgD5e3npcJccFDgJTijs8VxcjgxcEdRWHTlV+vN2aO0QIdNAHYVA2pxd9nxmTvC3XZ8GfwgtrAy9vzmJb4vG6i6XYrIlRQz2pOzDSjRJXfTd0vQmkl8cXFnFBcOTxr8OQS01DECCIGpyiySG2uHZ0hA04og4CMD8ry4vGeQuK+egvhQVXYuxaPVaXs/SeLeF0dC3y0O6bZM26YXauqxEuS3n1bcuD
 E5OuDAks
 R8SETg7OVxYU3AVdrE6Lso7uJri2PfFTnGCqmQHCyfiZFUiN8AxWTOqkYXS2yb69uTLMnojGCOQvgvaX8Gj3VfX3WPoh6hO0KK9XCREVMtbU/moB/unqoKKOcfuMbXJHoafZ/sx2YVkoF6J9NzCilFsDp2RzQEyrLQlkexK3x74dqrLZ//+6auMcBc0WBbDVT+/BeiMUTd3271T16PmIu9CMINv42k17+8olpuDS79bo3n3d1BV5uKeC9jnMbBjqItLoOZUzcFsjcuCQavvW9XgpduxXYqXBtuysSZOjpx09Ii9fr2UEHGgdIhnwng2E4uQ9IcGUKudLGRqcCEIJ9iG+2ge/T/aV3Ku7G3PFtOjT5Qy/hRycOU1wefIr2+FM1DZWF8reQqyTivNtibBAw3V5VXTTx7QKx/6FmpVJbzyJNVvtV/jFapCUEQx+2HUfPhj10t75XQTyr8w5QCmp8DL+/1ZQxOmOhMIMGMPrjHxv144A9tW6gLb8HnRP9txf3ilHtJJSl45S2uymS53cFztd5tDOe0a/n4ap3pFUiV8GsGIe7Bec08BE3qfBNfsuPW4wbfnONEbFDZB04DXO3HoQvgKbkUJ11kEBWr5fW9FRbIek=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlb does not support soft-dirty tracking: since commit f96f7a40874d
("mm/hugetlb: fix hugetlb not supporting softdirty tracking"),
vma_wants_writenotify() ignores VM_SOFTDIRTY for hugetlb VMAs, and
clear_refs never clears the soft-dirty bits of hugetlb entries.

However, clear_refs still clears VM_SOFTDIRTY on hugetlb VMAs. With
CONFIG_MEM_SOFT_DIRTY, a FOLL_FORCE write to a private hugetlb mapping
without VM_WRITE can then loop in __get_user_pages() until the task is
killed, with the mmap_lock held for reading:

    __get_user_pages()
    retry:
      follow_page_mask()
        follow_huge_pmd()
          can_follow_write_pmd()
            pmd_needs_soft_dirty_wp() is true
          returns NULL
      faultin_page()
        hugetlb_wp()
          set_huge_ptep_maybe_writable()
            no VM_WRITE: the entry stays as it is
        returns 0
      goto retry

Let's fix it by not clearing VM_SOFTDIRTY on hugetlb VMAs, so we always
treat hugetlb pages as soft-dirty.

This has low urgency, as the loop can be killed.

Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/proc/task_mmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index d2a524c6ad4b9..de8eded04e32a 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1802,6 +1802,9 @@ static ssize_t clear_refs_write(struct file *file, const char __user *buf,
 
 		if (type == CLEAR_REFS_SOFT_DIRTY) {
 			for_each_vma(vmi, vma) {
+				/* hugetlb does not support soft-dirty tracking. */
+				if (vma_is_hugetlb(vma))
+					continue;
 				if (!(vma->vm_flags & VM_SOFTDIRTY))
 					continue;
 				vm_flags_clear(vma, VM_SOFTDIRTY);

-- 
2.56.1


