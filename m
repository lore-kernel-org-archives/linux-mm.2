Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0201C606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Av9LrdMP
Received: by kanga.kvack.org (Postfix)
	id 06FCD6B05B4; Mon,  7 Dec 2026 18:38:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3B816B05B5; Mon,  7 Dec 2026 18:38:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDD616B05B7; Mon,  7 Dec 2026 18:38:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A72B06B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:38:14 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 294D740B78
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:38:14 +0000 (UTC)
X-FDA: 85518802908.06.DEF7044
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 39E711C000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:38:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Av9LrdMP;
	spf=pass (imf21.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796686692;
	b=BzUvI3X9RcdCpuxZgbsS2QuOywMOpSwyJ2G/Q7vzvxZbstmZiAEdvgIZ02GFKuEZUG5av7
	4X2oMPQ5wGOfimUxLG2z2jMUPuolNplczpMWF9KnRsekqyGXcv2cvSwbwWXgp9BPi1dD7U
	lwHfQ7UwwPPqAZSj0O+a9AJJKw6uLUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796686692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fd5YcPbuoFAk9OaP4GKo6bNnmKLRjZrDbyLR1TRgAi0=;
	b=VILFnZrWU+jweI96KWUK2e2ZMKf5ob6A7S6v7+M9ptTUrveoZ6H7orempD8V5BHrwuDAPc
	L4u9ieOVEL46g+br/cCBPKBCyHnSz58wuAF8N35glxqseEZVg/CkAGIwFkJX8ODdomj+pN
	WZtECkUSMoxWLdcRLrjcuGvvof1lWcU=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Av9LrdMP;
	spf=pass (imf21.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B01B8612ED;
	Mon,  7 Dec 2026 23:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B3C1F00936;
	Mon,  7 Dec 2026 23:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686691;
	bh=Fd5YcPbuoFAk9OaP4GKo6bNnmKLRjZrDbyLR1TRgAi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Av9LrdMPkBxl6Elp1OzRr8fr6VQwQCp2zamLGXTLYfms9ei6Tv/vtZjQjGtKbybOp
	 OZqj3mEVbVnU+cTRpdQzBXi1xmAYhJS4AghVokT5YGzxxq5C+Cz50BQ+PSiSO76QLs
	 VrxxeWFXUKHI+m7Vu8zkRUKx0x4Zu7F9egnbO9xU0DZRe+ZTK9bN3KpJ6fxnzcceKJ
	 MhJIxiGtvL+w/tyyoJ6dXg5QgDFGJGB4cOnaI5KxkRfMBbCYEVVJgZxgqmmgqBIxvG
	 8CoWnEIiPHERwore9QYctsGRmu7lpNlE5i4d7TMkcnZypI7RR7iOKcOvjywCrKdIEu
	 79z7f8vepnYUw==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 5A537198004A;
	Mon,  7 Dec 2026 18:37:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:38:05 -0500
X-ME-Sender: <xms:T0MXa_ZDZdK9kBuIeoLIeqihoIQnlVRcG7ZX0fqOJiNLHZSd2fR45w>
    <xme:T0MXa0_8tvux0hYlHqhIX0oaZCweT6z-dOUMgqojz_4YszfOtzm8zsD_iMBufUnzl
    MAsrUAitG2pxhq1Nw9w2yuLA3pxAHFQlzmxmvSxsCmN70578xWx6i7R>
X-ME-Received: <xmr:T0MXa22QJUH7qwq3Iyu0NvmKMSVbAiR08badbS6ZJNdkqiLVrJP1iNzp5qU>
X-ME-Proxy-Cause: dmFkZTENR5wh5he4GaJoKyluA0BBK89ZSKGBvxt+XdfpwGUMgFvCPCPiCSm9iTcrq6WXkq
    v5RJaqiU7NHV5ob3V71SeSwgbsoCPXj3rRjTgMuBkGbRpqUDLklW+0fyMvQ1OtmlIV53/F
    mV3S1fYARkpgyhl+DaM6DY8gqUbxhV3OjVJ5G/N9/T4JoPXnqhcVHd2RtPFc6/f1R0xx8r
    uPsIZg3xQJp8Q7rm/Q6BNQqu4j9+LBa4rGv+dSbYJsMphe+gdbzkXYXKJ4SEf8HF8WzyRV
    8gkb/3TndP/8Aw/GkgIc0ahM4BSwaEDHyWdK/U6bjUlEHgmrjSSC4jMHtQquuelR95D4Lt
    M0TwjoitoJcv0oNkQWEoPPB6Yv2rAxopjDitte7lRjh6jl8uySlxIZDD3/GRmpufifRdCo
    UdRpWXv5ljmsIwiemDijB3GPLLmlok7YUHAFYmKEajX33BNCrQs0MJb6yZGyIU9Z+IS8mY
    VMtWC8M5/Qn7HICx3vBqGJzlDLg6PJ72xFCas1WBIcpb2PsRjI7ezV5bwwACEjMkPDISBQ
    20yEiv+oGRj+J3YCKe7VylBUCT6YLjj1QaGApQ1MvdI86RJaX/in5BIIhxRdQfFp2PCNcP
    F1pSs69vw4TfNzY2DdRAQ8+ooyCTqpFtTQmdGQP73wnWMbEQbiEQ3T3ohtUA
X-ME-Proxy: <xmx:T0MXa792PhSo-Ckl37afmQzLNx--94L66mJrJciybG1eaYXcxmXcFQ>
    <xmx:T0MXa9gLy-tkj0eqz1fx4Fv-9xn9spmtQnGa9C7IMYPwNLNDMoOIAA>
    <xmx:T0MXa8mI9tyIArz6X0IncISsr58XR6FhrtPzWcF3dHdtmQQTiSn7ZQ>
    <xmx:T0MXa9N5zMMRMV2cGcupzIN4pYv2K8GnbkhMC4UHKcYiAVPSyfXyMg>
    <xmx:T0MXa-L-yh5xNEwGCsbZ9e_e40g3lA9LgQ2rQvwIet_lNviUMpULONrb>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:37:48 -0500 (EST)
Date: Mon, 7 Dec 2026 15:37:47 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 10/31] mm/khugepaged: don't wait for userfaultfd
Message-ID: <axdDLEyJ1-xAgukY@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-10-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-10-9aad65727632@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 39E711C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: at5wc43htjd6f3aybswp81umjqpjpgfq
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796686692-245242
X-HE-Meta: U2FsdGVkX19ecPXlel0ggWRaP/zZM3fP/Bi+VZnBQOd0aXa79RKqkuMn92dJltS6ymCTbQY7oLVFUOdHuwkpYzB3KO1GTlAebQ3fw69/IVvS3+cB+2Z3iRDknOE/Ybi27g56k9M8wlTlaT7EJz0C9Lt7omCeBkXz9nSlEBmCfetjLMq6wr2ASUIcYW6b14rH9uuj/2OjsDQMsrCU/HugI0D7QW+IzgR7h2uoq20u/DdfBPllcDKRgckNISAv5iYLRY5hZreogyVajbwn8zYC/4ClRrzavKLBihRM3pCqWNaZ6xlOgyfoS8JLLgreMMI2u2fSEQYibX7DUKJSg2paOOYqOTHKI8tk6Z7W81zrgzkyOhuCb2j2fhMb1nWhpkUQ+bOaG7Q3EHcJkntYWWrXOFvuTC6ln44/VvLG4mBxoLtu5Gz7kyINxon5FQH70m5ZCSkZ1/nfhN7xvtzLXHvldkybHVSNMmaiK0vkf9nA73OG4HN2hhzIfbxp1QcGmAuIrIR8m/wjJIi85kM7QaZdENi3dXO+cpMtUkybYf22UwCuiFPYyPq0fSeNiTxoHuh6kBN04VxycP2V3kIfvOWcQ6Awcny6goE8ACO/MTwH3Z5wLbMc6ySe7rTI6vM7+VwK7N2Wo+opFhQYfwyqhmYWCjBGOvfyOg8utNxrjor07TNzqtrMWDb2ejYLLpnQqj86Fp4m5k7gtY7iRstYY2g9aH7RnQ9lrmkYJeCrCUE1MzwFVDRfQ68BeKd0RK1/HrkfvYNdyXr6xlFiedNl0T8llER0DgEdUx8Og0u/84mlpmU3+2TlcGDpgt8HinVr0OAJuBpudGHlRbk6Wy0rujaPytt4Jfu+XW3nFmuz03TmLgL06lNICDlmHBnOxS9mPAW18Jz4ZePzLah92N8GeMuZrlNIPad7E4WKY9b7utZUSvfTczWHk/SbozCceo1p9Vtu1g69/L5WBhsL4BiAviz
 If48umbV
 9cyJJGojasMHtaam9M+2w6ytKPedCrRP8BoqyHPMNYjjy494KTYdpCDYmutjR6q0mcHWSczQkHlPbiz/Opef5BsYdkoFH80xhoRg4XxZEWuqJj84F7G3bZvdZY+GAbGXtIUuAYijx+hEdW12bdPKKo2ggKklEXHMjbzsmd87S82KLoyA5Mxkat1dlIr/hK00dDbG+nTjzp8uPrC4S5A7rJZpe+i15zC9eXTCxlLYKPPhsBIR9W0ADbbgAZlXYPDBZBFI/7TQ4cofK5oBH9rZ3cOsDR24/TyJkJeyk/aa9UM7PSfk71LmWLQE7ZFF9TTtZB1dOfbgkUUoHfD9ji6oNNEbKaubdk/eUp0whK1P4wP/6iZVGPQo7r6Q+9GG+z6VNNaFejmvgtG3ZqtscdN9irXEfC2W8e/HoFoxXPwKnpVGB3Agg4c59W8YF60BK04zNe6ZFEhbIsm94syliY/YF+z6M/VUhUd8o3KE7GRKVUBuc1rNaXKMgHr3zeSWGaG+8I5lSNsBjtGS5/vXGcRc/hRIMtjHnuF/8hzs5FZaSQpKzYZpbFD61pxlyrROme071kkqkwv2h5vFrlMk6mAk6EmkQxi1VwLf/7OqbNLoYhjc8H/1SdHrhVWbES0D0LUHmlQe4kjmeEWwb3aj3M+d2Z0L0jt6lOiIGb2Nh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:50:01PM +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse on a VMA
> registered for both MISSING and WP mode. The fault flags are
> FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

