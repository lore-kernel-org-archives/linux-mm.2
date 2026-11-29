Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E7A0606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vwtx+0aL
Received: by kanga.kvack.org (Postfix)
	id BCC966B05B4; Sun, 29 Nov 2026 05:12:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7D1D6B05CD; Sun, 29 Nov 2026 05:12:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6C126B05CE; Sun, 29 Nov 2026 05:12:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6C7AF6B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:12:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EAC311C3EC0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:12:21 +0000 (UTC)
X-FDA: 85487741682.13.0D5A47E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2F63718000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:12:20 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vwtx+0aL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947140;
	b=N8thY+2TJFAhIbnsMxmgrhWi0iwKXgmzDtJkd3lKsAFR/4ztnVARecwfNx/yJyGS3fMjbA
	K3ShTrqUJiWCj5egbJjtghTbtF2xKMIUYQ2tZIFJ9YlKv3jEVzpS+85nw8V9CPau3/9eUF
	sBvG+tWPQ+opGxov4AqoSQQQ9GwitJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947140;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=onmcO1nQTjcazgBFRETnpIKx2lkY7XUZF0YchcSTSTc=;
	b=dqyh5qcsSu+6besM2BadYsiDs0iwfDemmKEgYPfTvwdA5V+aJf7wX7+I0SX/ziUjnkeFfC
	ew2wM5wcv8iUrG2itBsysHEWLAwiriJa/y6yJcgWEV+7yO5kE+yQyLagSD6TeHIr5gsX8P
	mhFUat+Nw5K9w8d+F3w4L/tZCqnhYlY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vwtx+0aL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B546407A7;
	Sun, 29 Nov 2026 10:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B381F000C1;
	Sun, 29 Nov 2026 10:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947139;
	bh=onmcO1nQTjcazgBFRETnpIKx2lkY7XUZF0YchcSTSTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vwtx+0aLXsRdjaPXPz1RiasgY3HyTdVsTkRSnF9qcTQLIQJZfyF/hl+gSFlbgrSzo
	 77fSDqtwv6JOr58MRKd+GkB9K763XFLQBjCnKubWp2Qn1x+jQ1u5lAZkUbPbBvAIb/
	 wGIMQSaE1QOZxsc4w6wsObt3DPc9SZxWQ79okGpkrjr3FYz+PhtIuryZdYfzAC827O
	 UfBdl/tZ8JIMaO5Fblsv1U2F0qH2GFH1/1vYUX/kL1it+mnloPwBOEuzIpJsq1gvPz
	 LeJ4eAAFKtVp1XkiqwORDs/tIHSAZl1F3y4MZpNZ7cQR8UYowlYfF/Lfa628KAqnUt
	 FMAcm79rYxxHA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:48 +0100
Subject: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2058; i=david@kernel.org;
 h=from:subject:message-id; bh=MTLGBXanUSVC3PzrdOQiV4ZpcxuUxV4/HQOR484hz6U=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+oW9W03lHv+x/msTtR3Vq0P53N/rDt+b/LBWlfNm
 32/Qip1O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjITS2G/56NeU1zFIwlZ6cx
 RR/qWzcljC92vkmnW4+pSvK9Q1snpTIyzKhn+6qq9Fzx4cXttnwvy64LJjfujniZP4FHQCJ75t3
 HzAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Stat-Signature: 8fh7hntch61ezjq4k3jftmx98urnggs7
X-Rspamd-Queue-Id: 2F63718000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947140-151555
X-HE-Meta: U2FsdGVkX1/qPQF0uvbAp9E8fahw+oa5X3pcQGrKyJPFyn9fXqzNNLLa6QQFkaU8nFDyfTTirtDCnfI/s7SsxnSwexvlwLvAP5y/PrEHsrKfgOepdtYxVrNYCAOJ+Hqd3+oJIjZ3ThNf8R523OBW84trV7NdaONbXOMLn+0MiFHqRbHEP9bmHCRJQ2ecqXGKFo8Dl1PUC7fB/G/IUghQGz0ShLSkOuYt/NfhX6L6FbVRetyI6wkqVh2uToxJn+qSjRPX9ARKPujyHgmVdamnt6S8inKubw4wmd2FIGfuE055uGE+K2bMoYJ1eeiIQhHdRcbkHATIngbjA6VeuAfAgjIX/3OpNm2uf61OyUH0Epl5xUPzJtd/lcxpIxelr47xHcejyKpPFqAT0KQfdz939orGWYGvSuccOZ2xWfIYeKcYS+sc7DcG2ocp/Iiq3H7ZlbrlwG4mYeVAz23hmkiwUTd6zDzBx2OKA8J4QtglmZ6ZxH3/lpdHUviFxXf3ZicHjoUUAAATh5WFiGcVmBCqmxu0bhk94VVCNfhl2fvjLXIiCkVF8r4RmbuzgR6fIzkIszBVma5NtJNYKETpeO3QUeXPhSe8ujzZ60xBjDIbYw0wWNkQziQdmqElLfAXGMExH6/09J23jIlL0t+XWnBA/jtiD7d4MF4/izY0vCym6mP6Hvc5zQbyWJ+bLnIRIigXvvrrku6yHxPGOj9qwbhmW7o9jo9qXu3Og7j+W3oAqO4s4sumb0mxforTNKuJFFFuX8WAjTJRd4zAh+y1/YaSDELmZBNtb7DfF3+yuplO/XlrSamVhUPqC0B7LcJzSZIQhihnBglSMkIduEJ5un6cHc4nd9hxFfK932qmnefG4TnCgwrMo3zDuvdHCg+hGlaCTbq0TyQQWA49IarQbcARXv8e/xgS9wrtFU3n8di/xFy3A84/vJi+BA0sFOohC0Bg0Q99u+T2+evU2ODJMU8
 aDn7tphr
 yuKs/fFdSIx4ue1Nr/DiRD0InUu6fhRb+Dg5JC0Wgofk84g+t3qbl4hgTKgDi6VuNqI/BB3I124dsPv8a7LEu+FpofzDfKyWRf2OmWh0eJmHZH5+iJM2H5NWD4655M0Y4iu2VlamXGmaNilSVxec9qPHpYzQgRNa1JFFVZF04Z4tyz0M6oTG1Xi0/KwrZJMJNXsK+U0wa3p2pRurkv3xexJv64mgcnIg+R8VaGUIx5IB7J3DHZ7mtT5B0ZQaB7yHXxKMsRYj+rV+r/PTuw91wCkAjFOs0ET26xSdsA1AJoJfOLBAc9XccTaNTUynv+/Pc2tWQ4EHOl+wEPGNQyoBGmZdaooALb9sIKaRSREn522FN0ldYFCbhZWIG8tVEQz7pTDHzybwZhb7eYKfSAGOZpcwprmRGhZau91yIuxHSv5T8rXdD8VRjLaq/fRcVUIRJ6S8lGpjnuOHdo/rJHfmB167PYTO/mN02F2W5gdfx3FYBRB3ygNz4+Us4Xdm6W18eJSulEPOobvWFMKL+SWZM/hbvYIqYOL285sSWTQU5PFShBau5t529ZEvYZndTTkJGa24kJt5eaY1/yn3CQ4Fort8G2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

swapoff kills si->users and waits for the last put_swap_device() with
wait_for_completion(). do_swap_page() currently holds its reference to the
swap device until it returns to the caller. If it ends up calling into
do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
until the user space handler has processed the event and woken up the
thread:

    do_swap_page()                 swapoff
    ==============                 =======
    get_swap_device()
    set_ptes()
    folio_unlock()
    do_wp_page()
      handle_userfault()
        schedule()
                                   try_to_unuse() returns 0
                                   percpu_ref_kill(&p->users)
                                   wait_for_completion(&p->comp)
    put_swap_device()

Consequently, swapoff hangs until the user space handler resolves the
fault.

Let's fix it by dropping the swap device reference before calling
do_wp_page().

This has medium urgency, as an unprivileged process can make swapoff hang
for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.

Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: minor code cleanups, adjust comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 1bc450cc359ca..7b0aeb102eff7 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5390,10 +5390,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 	 * drop the marker for a non-exclusive page.
 	 */
 	if ((vmf->flags & FAULT_FLAG_WRITE) && !pte_write(pte) && !rwp_restore) {
+		/* do_wp_page() may wait for uffd, clean up first. */
+		put_swap_device(si);
 		ret |= do_wp_page(vmf);
 		if (ret & VM_FAULT_ERROR)
 			ret &= VM_FAULT_ERROR;
-		goto out;
+		return ret;
 	}
 
 	/* No need to invalidate - it was non-present before */

-- 
2.56.1


