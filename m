Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76012606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:13:51 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5DF706B05BE; Mon, 30 Nov 2026 08:13:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B7306B05BF; Mon, 30 Nov 2026 08:13:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F4296B05C0; Mon, 30 Nov 2026 08:13:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2C67F6B05BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:13:50 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8D10A160A25
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:13:49 +0000 (UTC)
X-FDA: 85491827778.14.C531865
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6D1091C0016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:13:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=none;
	spf=pass (imf21.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796044427;
	b=buFdLrQgrL9/su9B6dVzS0PW6kPp2DISurUEWnZ9Zu6qvSnXQ7gDMYhAi7lgj8odk83vRh
	4w/Ts8JA86N7xzuFiepfhy7vhafLDrC1AW4YdU3f3CV1vh3SV5zYALX4BUP01iXxhb97HP
	5ZPEjrXHDtbj9s13C9JPH79kXyVegNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796044427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=myX+LvpohOVU9ywyYv92gWa7fvlrHAwV4f6io12cetk=;
	b=Ft6kvXx7p9XNI1WcaAnrWD/oZlukcIiUyG4YGfE5CTH30wUizBuULVYOwReCs60oP/O9J5
	lbHTaHw0awP3XdGQ08eRy/8M5PFtkumOLpOFsCN+lDDQoCO5ZXx8yrcneXH1RTZjSt/fC7
	mG548jj3GRkPnb10C5qkL3iYvmrS+y8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=none;
	spf=pass (imf21.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
X-Envelope-To: linux-mm@kvack.org
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 46667cfb4d2c5ae1;
	Mon, 30 Nov 2026 13:13:45 +0000
X-Mizu-Trace-ID: 46667cfb4d2c5ae1
X-Migadu-Flow: FLOW_OUT
From: nobody <nobody@kernel.org>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/6] mm/hugetlb_vmemmap: remove the vmemmap savings boot message
Date: Mon, 30 Nov 2026 21:13:35 +0800
Message-ID: <20261130131335.58660-1-nobody@kernel.org>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-2-songmuchun@bytedance.com>
References: <20261124110530.3004071-2-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mzywrg5m8omshwz459bxbsz9btgxwobp
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 6D1091C0016
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam-User:
X-Rspam: Yes
X-HE-Tag: 1796044427-625760
X-HE-Meta: U2FsdGVkX19VkjVrKvGZetvQMFbk/nkWgdyZKewFStgtqHSz49icxdjA5LHE0bQ096vo0DfpFPWkZLzbhZ/+bas1KmtJOtdIm8tTY8bgHxMkyON8v3TJsskvP6AmHdWtZppJk6Qr71ECypp1+ewbIGvZmoPAXkQl8noF0TPELtVXDqXdv6vYrXiqVd6dIHLMor2UhZ01KsP7K8McxHx+u51uUmjuGSlMvxoLRWdTs7nxymB6JB/ixu9//pM6g3naPxLPnmCorb4FIjuMAQVOwocuzmUKnZkDzCYxXYOQ4ncyDbOU866qk5fDlSVzm5NPtbyRbwW3wIRWFa5Z37lY9Cqh2+fys3l/QJ+uQC4GaxG1QVc7EdmpVHWGzX4UGqVqXSuVIzjSylSu3DkDcmutPTom/u/J+KA+g5bFHHtw/sJ1Phn8BTsod51DOpgp1NXqauvinYfmcvBgEQZLE9OTV2Q9hiymtQGLD50e06XawT+XrY6iNuHZ5FP6ZuVjBggwtwmamHt7UpyRVHrumk80ZN/sw4WzBveU5mT0IyLZZZlUtGJ+xYjf4WQ5ktKsvsW8Eo6jhI+SeZ6R4c1cU1s9L7MRi5BRMSr0GsvWAFE1KX4IQozsObjdnN9sqi9I52IrCxyC8Bc/Y3VzlupuYPqWoeskUl/MhNrSOd0ko1jW/YqZo3uwIBv1irfV0fVg8OJrbUcYmNGSPubbCG+yYiyvBBcCIn85n14lVD0Ll+mIeNbzT7kjvPQj/jzVeixM1mIprBzNzYZhp35fT9zs+5musSj7wgEcahf6jFk4dwwwMUPP/lBorAn82n6NETXWjN+GqfOCClrxFCn28XPKfYrtgJIM3c2hjPrgW3p0Ddlmpc2mBqL8AGP2TrWW4njTU8PAa2lC1XOM/VQ0fcbtu8dJ8ErJSxml2wEEx2ZdNOfJ9OuFMmoJZ0EaF62MnzU4f0/nvA4wbIohQwwC8l76Ueq
 I0Feo5yO
 PYQdSt3uxRXCFHzvWXuHBry2I4Scep8XctEuwMgG3ucR1N2l27a3C+rwNoXTZ0s7TPWqZ206bWRBXsjDz/ean+Dnd8lnIUVuUk6a9Te5qRBq9vyQBYsEQy0z/ABKcPOGvrg7vlmj6QXesxDelhyYsG6O3ImsgxsWV3uItkuL3n1hLCHk5ZV7ho4jGcHPNSN2kkULUG5wm0cuYBV676+PI6pAiNVtt+HwiCsaiw5/mfxzQUxVecy8p062YzN/muvftoTqAddhwFKL6TsAVx1t4NE+E48EuFIDEpuGJOv1PYqTJIprbDKD4qtAG8NZW+UMGDbaS5FOk9a6ul2dyHiIULx/C6bvKwtEWjZit+0AFoTFuKzDejs5EmmOFGoKNafZJ2PuODpuuWwfvLYA1XelEROWVbKR3sL5m7bXdB+YnSt/x+EJcL7D+Iq3ehhBvdy9sfn0CFmghe1dC04/Q1RsQGhyFAiavN+GgaQQb4M+1XA7jeI/h2Bbh/OaWR002/8BOPaH9dXSxtvjTRPHfog97KzJfVuMDY9kw+b9lPQ9CkZoIVI8LL5PRQqZ4Jw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:25PM +0800, Muchun Song wrote:
>The boot message reports the potential vmemmap savings for each HugeTLB
>page size. It is a static estimate and does not indicate whether HVO is
>enabled or how much vmemmap memory is actually in use.
>
>Users can query vm.hugetlb_optimize_vmemmap for the HVO enable policy
>and inspect nr_memmap_pages and nr_memmap_boot_pages in /proc/vmstat
>for the actual vmemmap usage.

Nit: these totals include page_ext allocations too, as documented in
mm/vmstat.c.

/*
 * Count number of pages "struct page" and "struct page_ext" consume.
 * nr_memmap_boot_pages: # of pages allocated by boot allocator
 * nr_memmap_pages: # of pages that were allocated by buddy allocator
 */

>
>Remove the boot message and hugetlb_vmemmap_optimizable_size(), which is
>only used to calculate the reported estimate.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Otherwise, with the const fix Sashiko suggested, LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

