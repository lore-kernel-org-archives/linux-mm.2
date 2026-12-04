Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 203F9606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXpT4P3I
Received: by kanga.kvack.org (Postfix)
	id 403856B05BD; Fri,  4 Dec 2026 06:12:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DB3E6B05BE; Fri,  4 Dec 2026 06:12:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F0E86B05BF; Fri,  4 Dec 2026 06:12:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 088746B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:12:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9A2F31C23B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:12:46 +0000 (UTC)
X-FDA: 85506037932.02.748ABEB
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9EF8240009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:12:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YXpT4P3I;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382764;
	b=Bc1MWMfXt5xQ7e1QUGLUKlmo/H3Z8lACxL/LoXA/p5W9d2++H82TP993nxx/l1mPWDVQTP
	FYlh5IybqYWToRGmT0twwomeEHtzFi2y6/TKgoD3+QAt3R6b37dW7Ocajtbdva2R6lavRp
	yIoXf0+GokpqFlrb7BYh74hNNLvFLV4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382764;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
	b=3zu7PQBA1g8SbM2bvduwv+BaeULUXY4hk2WAE78ys9B/AFutJ6lYVeda7HY9PELRAw2+4O
	25/Ds/YCxR90BW52ls3LaK+pdoDPRtsdLLxhsCisfBFYPkNuEJ1nep/088ta5DHHRcjwWY
	r/AmVNpNTDd2i/2HX7vyi0hKvXA8YaU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YXpT4P3I;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so703612f8f.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382763; x=1796987563; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
        b=YXpT4P3Isb8hCItkZoDCKfe1aTbmKIkKrYj/rq+/U68b/F1V48Dt8kM6oBPYLpCM0e
         vqLLarCOzeZU7kzJP5qGRMVroUK9Cq4uWQvRkaq4vEDSkf4Ho9uZXYOY7Xc5lKT0vfjQ
         aMkO0B3OPvKRV8eXtooQyE+ILlZjr6kHk6wR1RkQzqUCrbd4Df9k8X/giNBKF4sx0GKr
         cdzuZ+VzprK3F62QZWs61s6QgDwsttBL4VZvhS3ONFcS2K6b5xaQVm+2LepCqEqQNPVA
         Zlnd9G+auVyMpQYh4JjW5aT0vd85i+h76tfUcZOBLAF0b0/e8KPfNq2CS4iUglWR1ZMO
         g2mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382763; x=1796987563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
        b=1sbKHzofCDQWo3MFo6bgdOpGY9vjR91J0Ub7NSUBz293uKhO7XR7DA5kHUNKMxIPHG
         8GxuyEXBU1Qk5BMHi4PyxL6QxnbzBTX1o+F8xXFepTobdSN1iRmdG/cAu2ks/wPr8op1
         WmNjXGoSKWL53zeXHnjtEolXz638p0zoVjuvZXoPeBSt1q1zPBzcIsoC61Uv/hgpDDZO
         0YTr8sjVWGNWINQ5aPCrTd5rR1pgM7xco4L1TiRIEaj6lJ1NOB2tACI5SKJeuYL0zkex
         J989yWQLmmm5a1L1Gv599aDxJT60WBnJ/uATv0nJWHcbdo6F+z5PIzf7zjrvdJO6mqb+
         poJQ==
X-Gm-Message-State: APuU4Z9yaVjSqciXlLsVnDbOYEwS34Ow22uc53A9WMhZzv18LwmPrYl0
	zIyh3YRIcLv+mBWMXz1BC0uYhpDRbT4cQxcf7MheX18GBvZqHF/E8T84
X-Gm-Gg: AZFdTZeiP8emSDWq01tdnOxxhGQuOV9Wj6XkmRMGQEvxCD1B+KqHEoH9OF+QWh5F8zE
	gKuhN9hpFNdxlUiIM6T/fl1AAQcDJioiuLZYIZEpP5JH909OrQPPOxqm/GxowT2dDAEW7YSLjAT
	ILKqQXenxxYQTEZuw4ppc4vE6P8HdD3Ofc+jBgKjkI3ig2C1Z6ZbIxe83AV1fFw2g1wN/7lg6kL
	XATytstRMxeLYMMweqWs8rubO0KlbSBInD0+nlMLvFNp0I8U47otJOLJw5iGOw3aA7ynIkUOxpd
	g1waar5lxBDei0sk4gYLqxGJkJ2elYGvdkPT4EWtxnx22lLGS0aXaOGWsD0HKpC9NrY6Iq+Tdbj
	OhOyX+aokjVjh9Vt/cnqhEWAdN6poWl6++JfqUDEVKAgwOAQ4Glv7dxJVKUG5/S9t3P9vKi25ml
	mj0Z/roKSANqMzQrxESy/C/ZLM2kDtgW65C6uHgcy55K1tEq8/qMqkC0Kz/Ol4+hBGGh6dJg3oa
	Bu4ubdHNmKp11PXmdtdmkwQ+lrs2+BVaA8XK0H22Dv4hgkjRp9S2alO8kxSe2Y63uESsCfzZi2l
	y7f8zznfassUiKZzzquegHcdQ2XCRU0KWXRYnTJfj07wnQt8nPA1T+A=
X-Received: by 2002:a5d:5d10:0:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4d1e8db7b53mr3779180f8f.20.1796382763108;
        Fri, 04 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm4669703f8f.23.2026.12.04.03.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <d9c2a49e-e489-4fc9-8f8a-4b0f90dff98e@gmail.com>
Date: Fri, 4 Dec 2026 12:12:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 19/35] hugetlbfs: recheck the vma range after the lock
 wait
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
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
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: qszmpzmi8mbwuj8qqb3w4q49ohu3miek
X-Rspam-User:
X-Rspamd-Queue-Id: 9EF8240009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796382764-475085
X-HE-Meta: U2FsdGVkX1/+JPRp2VtQkI62sOdVX/MfzooicwiF5J3i+5HwH4oJBHkwSWoYY/H4w1Sl/ESBMxjIb92CEr3DmIDFNhCcWPV9PlID3K9QPN01M8jYgjvpUXA9AgODVGBIUHdvH82b3BTfMPubauMXcojOjHYFn/gzQxfXAhZHyF+Z6+Yt1n86/NXJU6J8WAN8hg20JfrAEIgxdw1vmUsjFQzaT0v/L9WxhVtfLMjDfeL69WB8H8uIVhKJuM6JzSpo2NsBZ783sd2QbjSIelX9+NwwUml3Dz/T/0j6XxI1gpmH2mKyVUjfIOPt+lfaYp8O3gM1JoKrphwkLtAY1QqNw7n0A5JLGXliLoi1y7H935bf7jbKPMMg1+aUBfgItr2cD2pXr/mGaeJ+925xBunFQtpvtJg4kP4LYDWxxkutlWoknVeGAiJqFtBX9mzlh7VQxjUv8sz/fAJxJVjrUpoeTSRBkni6n6G9Uka41r5ivGY4lk86TofNdQyB3OysM3gz2I9X4T6NuDSX1KrZM7JUw3wlTWF42mcnZAXgZJIiIvwIgMb8DP7Jxu1Psx2ZlLJyvUhztltIhF9zg1QS4X+6EGahna5gnzUlee6HVUlmEZumwcIfyt1d2xwWMFbBwuDemAPnxVy4LTXdwd02epyZqGhAl97f9LkLpsjY300pFQ1xN/Gm606v6YS+0qo3pFA9rwmq47pYEl23e41ExEBv7NEhjETQL+gpb4t37YbRsy9cO8QDFGvqk46TvdagnXTQCi1wYNci+GjSHsOpwTfFr3bxMazvcY1Xzq2ouFkwNsCaXfIbw5COD0PHcoPHvM2b4IwL7uCUMA+ay690EFUYqoewW0Sfd5oAUQDA29+mpW5WimwV17Xg6L/VNYphLKd9THvt+lPi8ig7LB7cuqIAnu/M3tVquIFk5t4Z+lZmrMuWgTGyu/yGPSQahYXUKbegbbpd2kBFjG3pgkk8X31
 4FoJsn4T
 n/XudrZ0ReHe+5LXniypSHTZ1E31WkuxpN44ooqm5tJGyKynBX2TDQFH5xZWceCzS2tcHTV7FRs3AeYxBJfxtn/12EdMHNl1oWCHoAOE0sybbWbREAH2ea1C3boggil3c7w3QBrPIo9kjpVuLaBCNC5h+cnZJabwE6uguXUfNYps7+SeXtGTk6xY6n16cqCUTdvtM71t9wB0ebsHAic84Nn5x4ChK6vCbiXYFVcfk/+XmJUksef6x6AzJ7ApZ4Six7cQjxFJHfTpqCMAcp+DAfB8UGQvFA54OX12V5GXRdy+NZn6Q6x1ET7jtGSkU75WVtygObU/Sx0zEp5VN2VCSjZrO7276lar0YfUaMbP2zpBs8MPWSVTiznbVqnAmMWZzQaxPkyCtHzKag+L3JVgSQJqLk0YEkFbRJVwUT/sA5/rNnclPX2TdLIQkNNsamSwmsCztWLzbQWvbgmWwMqcyQf3zx1ArTxjJwDm3GZDVh9kX/8hyPAWHBcg/R+WKashQcznK/ojCYkIyHbueXj95gbAOXXYyRPheWtVcjo5xgvzfKmSm7JkM9V95l/8Vj1V73CI9aRGxBTF1+PC+ZA3pQ9Oxuyl8ZPyoqkpLTi4l8DX3bZoaOHd5Nr5ZIqJD1g1SeIF0h9euWL9JIxQwwfaZRDUmPRmrG/+kc8mcGlMIgVDTMVF7EhR3k3rLNvWCOeTbyo65/agwwHppcb52PI4TFxew/jsAwe37mjZ/9I1FdmUsuIN44AIOQ/fZqZscnLBzP80vDbyZIyERJtkj+NckI6ZHJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A hole punch or a truncation of a hugetlb file that races with a split
> of a shared vma can lead to a use-after-free read of a page table, and
> to an MMU notifier range with end <= start, which trips a WARN_ON_ONCE()
> in KVM.
> 
> hugetlb_unmap_file_folio() computes the address of the folio in a vma
> and walks the page tables to unmap the folio. As free_pgtables() unlinks
> a vma from the rmap tree before it frees its page tables, i_mmap_rwsem
> does not protect page tables outside of the vma, so walking them can
> result in a use-after-free read.
> 
> The rmap tree walk guarantees that a found vma spans our folio. However,
> when we have to fall back to locking the vma lock first and drop the
> i_mmap_rwsem, we don't check whether that is still the case after we
> acquired the vma lock and the i_mmap_rwsem. The following is then
> possible:
> 
>     hugetlb_unmap_file_folio()          __split_vma(), new_below == 0
>     ==========================          =============================
>     hugetlb_vma_trylock_write() fails
>     i_mmap_unlock_write()
>     down_write(&vma_lock->rw_sema)
>                                         vma_prepare()
>                                           i_mmap_lock_write()
>                                         vma->vm_end = addr
>                                         vma_complete()
>                                           i_mmap_unlock_write()
>     i_mmap_lock_write()
>     vma_lock->vma is not NULL
>     vma_offset_start() >= vma->vm_end
>     vma_offset_end() == vma->vm_end
>     hugetlb_vma_maps_pfn(vma, v_start)
>     unmap_hugepage_range(vma, v_start, v_end)
> 
> Similarly, a split with new_below == 1, where the vma keeps the upper
> part and vm_start and vm_pgoff move up, or shrinking the vma with
> mremap() can leave the vma not covering our folio.
> 
> Let's fix it by checking whether the possibly split vma still spans our
> folio. Add a VM_WARN_ON_ONCE() to highlight the problem that was
> previously missed.
> 
> This has medium urgency, as this is triggerable by unprivileged users.
> 
> Fixes: 40549ba8f8e0 ("hugetlb: use new vma_lock for pmd sharing synchronization")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

