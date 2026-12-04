Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B97F606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7LQihxQ
Received: by kanga.kvack.org (Postfix)
	id 0CE2E6B05CF; Fri,  4 Dec 2026 07:55:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A6266B05D0; Fri,  4 Dec 2026 07:55:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFF946B05D1; Fri,  4 Dec 2026 07:55:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9222C6B05CF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:55:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2DBB61A03AB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:42 +0000 (UTC)
X-FDA: 85506297324.25.D60C484
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5A3D31A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:40 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T7LQihxQ;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388940;
	b=GvLbT2CV4oyiycsXCJo5gs9kBs6qpZvF/rSjQKp9SHlBaUWOtk7JgTExbsLmgoa5Lmo6qY
	FzcreUsErp9DeP14uYKFUUBUDuP9eOo0SWp2o+FFrXkM5IYO+RU/RNhHI1cWHCRKTReNFA
	Qd99ZcbRnEQwpIaGqfrTce/5eYLYq54=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P+bAbYEeT+n/hvACqUiD5YtA/+mwLlYezPkND4Gor/E=;
	b=GqTMY9JvsdLjlRkMn9CzUsIK6QGCu87vznXANp4ArJAFtzj91wbd+VWZBOavfxpEa8x/Gs
	rVKNwAq11+GVgK/3VmIxT6WOvhiwkCQvgiR2J52cNY8ovfX82gV4YE6vhiQHf9JPafzg1k
	YamBhbNulN7uFWggbMsGveBO+0JmhoI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T7LQihxQ;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76BB645CA9;
	Fri,  4 Dec 2026 12:55:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076C41F0093B;
	Fri,  4 Dec 2026 12:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388939;
	bh=P+bAbYEeT+n/hvACqUiD5YtA/+mwLlYezPkND4Gor/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T7LQihxQLb1EgRHHWtdH7VvpNAv98PkJtAigw3CiCxNIDsLBY1luUDZ4lq8qUH76v
	 AMNaBwP+lLAp/dPudImapj4lQpBGwhtZrMIwnLy52LpV7NufPyNopuLipeTtYRkpIn
	 4mRvMYPWnJGbCb/ViAfh0IVskB5cwUHYgFtZLcHiGyuLqxCpgPryjagNhEWvsHAK1r
	 endBTD6YYaYO0cP7Vx5ohorUEv04JzxUPu0Dz8RjU1Lo1vo2LSUoTVD6+JjCu1kCVu
	 1X+cs27HW6LF+K0e2E1yq1kMeDsT1Fen8DTiX+leYQh7dJ4vcty9vv4mU6LtBlr91o
	 IfURPyG5OXkcA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:08 +0100
Subject: [PATCH v2 17/31] mm/memory: drop the swap device ref before
 do_wp_page()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-17-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2226; i=david@kernel.org;
 h=from:subject:message-id; bh=GdBaHNg1LTPxG/SU5Q5YGEOqQQEfUM7fc6IWXcQvnf8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1vCp2yhi0iYgtHjNqWiidRp7Y5ubOuMuvaL7F6c
 eKET+w5HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzk8jOG//GLysNcRe/fehg1
 1YWB6390p7b2X+XWGfMcF3OemPv22hdGhqWrU05dyOvk/hcz8/a3MFc+vsgn9kvKf9kviLYyudE
 UxQoA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5A3D31A000B
X-Stat-Signature: kbj7fgbtxzhnctt7mnrmcwhtr7i6rik7
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388940-839750
X-HE-Meta: U2FsdGVkX18n6XMXWTDpz2BLDcYe4zyaZ4hVdyR6Z2M+sA5F/Cxeotnuo3XOHoVkSIKYPgpPe59LWvlvR6jxpNvNyA7apR6alTuaI3gA2dDJ6DmJTIQ7YmWnEhEzktZ6ICPuQi2zF4uYnILYFgh2lHok59IoOf0WQnOtNEoDRtftu9Jb3WTobo5qZD1Og/nx8QvG1goP8ZSEHB46qqDLdA4Q1he+vhsxc9TXWyrdS8WU1qdcVy2n8GVLIuvsn+1Su2mQ28CCFGQpGXDUs8QKaCP5V2b1jYbIjYEJpUKzPDYMdvdQVjn58hPwMP/tTnzAdZH5D6PvQ5p9IXSlLnlICtVNW8sYTznMzNXEWSVfUxUu2TE31eb/Be7PgFJyGkCV+7ckCk4DyFBG+6iJTnrwwiMGcKeVQ3aTMoLqibNyZ0qPVQ+L22UBO7kKxb3nah6El5zgOls4QNCVCIxdbx6EehBHhkUIy4pTIpap05oDpm2iYUvBtO1ClwjyORpYGUej95xzH+sKlDONXy7ZgrvJ2hgLRIorO9MHE9abyRv+emdC4WKvWX7VWDpfXvivJ7mQCg8hQNoGkzBUfdHgDWxvrQT7qYpniV81Yzk7EgkYe7oLVoX8jbV4SwxJdGOOXCP0hOJ6RN0ddEEmDeG+3MxtRuA7d1dQaPoHn0wNEcObSwSVsTBBmSkZT3k3vRqsQDK+3bxP7xxP32splDshXMgNAaoDIni+kPiEQmOSFZVGiTLQo1tDUwkeTqrcWJoKDgnAV99ZyaFF51NWvcIXV0AWShosKX0jh9JcQs6MhFf5KJZarDFMHrJFeRLTZUHrDjB4bqyR8iG5/u4E8c/JbA3X6R5pub06EoF2y4artPE2sqa9JRvBrjjd2lim5HsMrJzFoXzNQtdISTRuWrbzDPIIAqSnd/+eHC7CznbnchPERpqsL0aApRrKaiAqhQYCr9D+e/FnLKkuNhSBnYKmxfb
 tWunPqyW
 qQJLCR9dDB68isz5+3hmM/5u2jC4sXTmA92eAtOswLYSGaeLLtKIFZbXjbwu80gtY5iaQxLsgPKe2C54SwcC4ZTWfz35svOT6iqpoT7A3VZTINq7AQaK8Yw8Ph7XjpJ52i+YoPYO3GIC44VYKQR2H58oQr6SQ9FPDrnjJ1eMQwoi/SKk7GSXxJ4W1le0ZY5zk6ZGyX3rA+Y/0QajTu5VmI5UQeP1pwrjRSq6UtXLo9qGaX01glBeTcPQjlXk2+c/IXSp5fAI4kUB4ybfwHD9qploTfkQQpiN72eYBgloHsNJTp1GNauatDIXFaltBKNtLfA1C9soOlLlUX1anhh82tZw/oP2xau+pS8vsYXFx8GMGfzPS0+yFB3qB3RK4xtE6pF2kgAfQnx7uWmWQZcUPpwURZ8iwcpx9sG0CcdxKnb5Yu4EtVZDVZlwg3CV28sIHJfHOQsEB15R7hvjI53SxTEBSp8DiK5d8T5SmuMAae54Dx+IjO1IX+eg0gTJV61CeBZxf03toAVDKa83WwIGABMWyRnfQpnPZ38hWPAuK1cjzaZfgZY3zxxJOu4fCdKIfXWZSFv/2iM8wW4ukt58a4fQ6kX+jZG/Etn4gV2Ylw2wTAMWc6Itu6B5B3gdxvTYHEfm08TysqwvfHWQQ3i5AlXrp/XmR0Dv4oXlBt4Rtnq7Jbng=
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/memory.c b/mm/memory.c
index 60e07ab3306bc..ec98704eb2202 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5396,10 +5396,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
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


