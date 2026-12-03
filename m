Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F4056606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEgcWshi
Received: by kanga.kvack.org (Postfix)
	id CFA7E6B05CD; Thu,  3 Dec 2026 06:41:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAB716B05CE; Thu,  3 Dec 2026 06:41:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9B966B05CF; Thu,  3 Dec 2026 06:41:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 870B66B05CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:41:07 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E8DDE1A05CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:05 +0000 (UTC)
X-FDA: 85502480490.12.FA339F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1F0D82000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cEgcWshi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298064;
	b=3FD8Trxc9SjH+EfgLgn5SLggvWqb9o6edyNQGaxN5kjYJR29jg1IG8KD5rAG64rE1v+bBe
	Pc9oyZDVVXzX+dm+YX3vzVnLEzeKyN0ZG8cE/EeWQajfonu+nYRYvu6TiyFUgdixYtR7aQ
	gM3ISmhLtFs7Z/6vIbxgr5gX9CReZI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298064;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4y90YBpANoENJFb4rl/22Ueirujk6FJMXuiCYOWobjo=;
	b=MF24sjL0dYzY/EAt38n7vAOVNs9ZDWbMfJEb4qj+XYVimBSWfxqjNfLiqUDoVM83zDjQNY
	i7FKwA6kNCSmXi9Dk4NxyI+HPE7P9VefeZK1QyM6RBocChFMSewXSvQwyRg8khYaI/Qjux
	AAup5/cUm8fwktAsT/cs1+NfTbbnNV4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cEgcWshi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 792BA4163C;
	Thu,  3 Dec 2026 11:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39A11F0089A;
	Thu,  3 Dec 2026 11:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298063;
	bh=4y90YBpANoENJFb4rl/22Ueirujk6FJMXuiCYOWobjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cEgcWshi680i3RJnrStYAMToln58Jt/ljEKJ4AN9ctX0xBgt5Zvja4KDcnXViDCYu
	 FK+Cu2DZicl2xN0nZobLJApJpJj4/YnIpw0ueSzXHMlzVKk1gxnApWQQYLt3F6Pq6N
	 N0PufUdGuTakHMwBoKamq1+sjQZR5utNvYQhttDxnYn2CqgjukyX4r9qFOqpxnBs/4
	 hAvdghhuiFsH6b9g34Z0ikOQbn1Kfni6Sa/6FGQSXt5Uj2ktr4QXiw+VDrE+IDuf8k
	 bpjhJzXO0ny5/Z78CG1vOgjuHZEJnQWECCuk5xLFLBU2p0aohQRMF03zlHRzQuDodT
	 uyBbRT1VxBCXw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:36 +0100
Subject: [PATCH v2 13/35] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1940; i=david@kernel.org;
 h=from:subject:message-id; bh=Jmv3/qrA6LjZ1O9FVSGfrO/6xuhD5QpPFS2DCeVfBmw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6p5Qy6vWKq9Smf6kyeHvez8hKezv34S9vjhDI2NL
 3g+lvrXdZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRtjkM//MtWevPGtjwb7yV
 0mAsFGSYtUbb7vyubz/3drivzitbmMvwP2R2VQpP1nnzWxLrdr9fUyN5vdImbn/r6TVn+Nzjvl8
 NZAcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 1F0D82000E
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: get9cg73paioaynyggka3h9b688qcpnt
X-HE-Tag: 1796298063-883594
X-HE-Meta: U2FsdGVkX19wIwZ+6igRSCz4UeFsamOgc8pPUH8quaBh16ZZX4WzvdgeivGXcD57AkFHTKx6qyXV4r/HTPI9h5T2HsHpKKAPwLDTAHtCvm9UG9WtaXx4Aam6jj8XGsYthXfpgfbmogoHyGUd0yaR+I6Cy+X4ErWFnamIvsebppAcO4omUy03QvwWT7F9PzsaqKXX4beNuq5bAapPRkFRYoFKIx0VIyL8id7neACrxrCfmcQOXT/GpKZygZzs4mh8POfii3X5JyYU147kFXi1MLst6p9Mb5q7WsQnFDf6nTeCYCi7uU+gJO2YwFuhjG7i9X+glDuy8smkI6fYGmPyrV6CUZg8teBULWQIyuws7LN85p2SqwR7ARu7gcxASoAoHawiBap47P/87oTcBzp3XGzSMqmfWdDHpraHKci4F0qpp5LUArXRAZJxj3QmiexdoW2f11X5+dbKt723N8QXKZ6Gjqpn/bhXz39gkdnBgFn9gxt4QhyQlWXjUjgCktyRBvQPi3dQjReFWkCDEI//mYlEQyu1HMDX+couOMPJva1e1XE1w/Bw44ZF5sw2vNcupPIi0qGD1LQs+W3pq4bbC87+iDTM/lmay5f1yLMqi0d08CbUQZ4tzm2MRyBAm8oP5uW3uJS0UgCaPRp508VVpE7T3dHnrNBRJHE+Cvi3WMfhHZ0eA2q3PlQHmkiT3Jz0Zcq9G+nGxHyfnqAdvDdKBWiVUZ5u/csne24aMtUlap0vhLRTdv+NerYgCcXDYe+X58DEyIfJ0Vwva0xgsVcjC2l7T1aAN5RHPLSIkaE+t70DUj5HxSl0fnv4lh6gQOTAOblJ5031vVVcBxERM9NKGBbpmHJRgHTnRjBk2hVEj/QS0rVhx5RnkOrfr1sepS9IByTmNOT+7lItoId9iyeLfqjEHfgC4G1jum8g1ER5CUTbWvlNVjev500sHvw+KCr8XLtUNv80xbDg4FGNamQ
 bRZiFmxO
 h4FCcjzmMBrdLgGGYaLFev5cKmkfuZn6/mxjRuLrcZJIv6gLoARWTa65PbBTGuYAUIqAUBs88i8hlNJuT+Lvz01faqYz2+1/6UXXIidyEaVr6ljDGy0NvpAjaeJXUJGcIBkmB37xXU0rBKd7BHzdxpM8zVxIbMpjD4A0hpHhbVgXD1g1JinxmaPRX2mNm870mwQdt6BP21Z9MM721X3IV7vX41klP2lNrrfh4Z46k62X0I/BNTHibawua/JN/RAjJow7HRbZ7vCP0Ekw4coEvjmmorPcVyGuSa911uz4jjcfCU0Z8p4/llaWQwCOh84TdldcfiKRwFiy6T6xYJWOzMGC19lRnVqnt1wGORhC1Oi89FkfKJsLuvrdW2cSlB8FmN/G1Q+KoMrSVyLVXkbSHoZ3iCf0eux+208XlxPpqHu+umVVtm4+TOMTk1zs0BTGJAMLizQNMOUIOHknOPI+4bdRABcrCMG/s26NRyW8VV/CguWd+U8TyxgFQTZO064xxqS1gvSfEul8FhHnL3VYuOxBLhqCm6cKTxV+Jym87nGS7NEWvmKA0R+2oyxkmG58hJATZ2Px/m6DPsKqB1kQblBR+iA==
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


