Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BD88606A33E
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1BT+HrI
Received: by kanga.kvack.org (Postfix)
	id 16DE96B05C8; Tue, 22 Dec 2026 11:25:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F9316B05C9; Tue, 22 Dec 2026 11:25:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8C106B05CA; Tue, 22 Dec 2026 11:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BE7426B05C8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4469AC0360
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:32 +0000 (UTC)
X-FDA: 85572144504.05.0014D62
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf22.hostedemail.com (Postfix) with ESMTP id 67A20C0004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Z1BT+HrI;
	spf=pass (imf22.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956730;
	b=4zIICmUKowb/vpfQu+dK0dfzoWrmhHKRoKwtw5t8rD0bE+ghw6fECGT79r4diwkidh4xPA
	gq0QSpbY/X8qPJbYhOVgNy7/hMQgCn7I6iPt4uPSwgr3C5lmkAXQmf2/8aCj8D3OXPPhl1
	VD1GpFE8MhecN+P95tR/Hde/iF/RUcA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
	b=7lsRcZT+KRYSlGuBxihLPjEmWo7JNLLqPwHXrPGFHiVa9hpTZpCsm1bFF0yj+ZvoT5kRen
	eqYyIIGwTx0bceP9xAx67MVkU1DeflsfBtKm+k9gnhNH+aVUboMriG+RNL9YA9a73naA9j
	4+aCiA3JARkhkHl2R4aYQ1rx9ORZw8U=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Z1BT+HrI;
	spf=pass (imf22.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1ded16011so576052a12.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956729; x=1798561529; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
        b=Z1BT+HrIoj6Cr/+qrVcDqQUqUPEkT6TNhaYcPzJ5XlLGBTqDmZ8kXRUvQ5tnYsuJAa
         wA50MESQdkts0ma5zM5y6WlboOqnpjmjbzA9q8nIOvuCMBsOBlwMu8meUZ8sSx8jCZVS
         24H2lNIU07D2I/AlX+uj6cYlMPj+tWPJ1pQ8MN33+dVs1So5ga7okWL5pyS26ySPQIQz
         a/I68DhEP8mDBcOXfYoGNSPLM1wHaqU7BCoTNDfoVos+nZTy8Ph2WYCFU/h8vfs22zJ5
         Pbq83AOVztBTZRbMX+jNGeunjvpnpT5D99W8oihwkTV0zK+cY+u3fyQevSFsZ5nIlJ41
         WZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956729; x=1798561529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
        b=22cY3E2FiBW73gJ5ghYaaFfyVjJ7R8Uo7INZVopAPa79yYbAOcCSkT8KjyG+f6ojhu
         MtxthxUZXYBGAm/6r1i9/8/iWPGCaOTC2Kojno/p5tl0vCyVoEBRP8euUCCeGLQF1RBf
         9ufZR1ONUK5/duPKK8/Gh9sYP94y8VJXkLOdhek/WLexJd9WyaybVm5nOtVY8/8KmnYF
         SN6dfiovS9bxcqrFJbGK0uL08vUBh+z0Qmy0Wb2eFMPSUnd2aqirwJft7j4dK418xcGB
         jSShVH4tKQwnmOZVUM9GS6VJYVn7kWZ4T6sqeccPZgb0e9NT4fLPr6Z9eO/A8ErE1q9m
         GH7w==
X-Forwarded-Encrypted: i=1; AL+hErEuSctzdYN/wjJrOSIPWrpCg47K9KufyCoTvxi+nxfJKnncF2aEgOtO9lYDPutC2l8nWovfbYGxow==@kvack.org
X-Gm-Message-State: AB4q+uFYroxcdBtcihAac39U8WUolipzOu6RuMzGZCE1nj3wVDU2m+5W
	RBiK7WDjdswJ7Q5mUjqIkblnh6a1Fsi4V0Pp7lOvmoe4nK0bsRWULzwI
X-Gm-Gg: AZFdTZcyJZr4cqfBO4hqShJbT48DMwLML26LLysaAdj3XiUxJDzK/rv9L24xgVfvl4l
	an56vBHRf4FPLO79N+d36ri7Vz7RD8da85aaB9qS+DZ5Rotyclk70tucrQAmIeLhsGZ6TOIphk8
	4PpenKG2N684V5RQ6cJPOa8v4T0qBXQ7NaDEwbndCgWR+xxCPtbUdW78JtpvOsc0h9sgcVAsoMp
	fE4IQC/vmzPKD5ScQI3kHovI6BcA25ryBEyIIwP06Y+3FhMWV+FQskCSe2VHKdo6gbhYDqk5tTH
	c31wpENPBa37Ap4jMAGPMR0moi/ceeASlTXrXaJ0iKOw9rokl13ElOoOqVlN8QTQ3n2L0Imo+0Q
	3zR6w/bKl1yZpuM7ojQKGIovpbp/mu+zK7l3Og4Ii7jZZFk2RVKObYv1Jo82ZuQ80te5SAlaF/a
	G8/3Tw6nKTZv8ZOTe+ARU6OieBi1IveuQeDPWTw3ECoJIRrNYTV0ajrT7/1XmYhX+h+QE/WGIK8
	JyCRvOtJzx8ZnJJwAKL19gBoM5uKATThi/poDhS8Y7bzTr/GI4GTn5qzDKJZSG5DwsUXnBpYC+B
	yLgrAmhi7h2nmTijmepCb78nn5XGwKC0br6wVEB29gZ8HBHH5jDQIKNOAGkl5TXbTVlRTEgSy/v
	t8FggmRazbi4Y1jI=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr2513493a91.61.1797956729147;
        Tue, 22 Dec 2026 08:25:29 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm14141460a91.1.2026.12.22.08.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:28 -0800 (PST)
Date: Wed, 23 Dec 2026 00:25:16 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chuanhua Han <hanchuanhua802@gmail.com>, Barry Song <baohua@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Zicheng Wang <wangzicheng@honor.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
Message-ID: <ayPzHjoPXMe8kEgT@KASONG-MC4>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 67A20C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: r8w8ratdqnoehpwwa7c55awrmiek8697
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797956730-940395
X-HE-Meta: U2FsdGVkX18XuQg+ld7J8MKDXNgwUGvopSSxDQcBD+sA3jOfMjw2t78GHTTb2J2O0vMuAQNKAMswxg02C/k6lnGymSLYnzX7tKpiGG6xfOR2UBaeQ2Gr6EpsIASPFSZFOsBadGRQ1rcxtfyXFRY9UENelNt7ykulyJKOpfLp04yVNqD4gTn6DmYENw6THbRvdUBW9nMvXSFaL7SpKubUSKArmnGe/nqCvMkxkmaT9sI95DIvy082npx7XUNgkMMRufFqUjjR8yxZIReWJq4a3WT2pwLv1TJDLEYQeo0PM0KJ043Qyh4J5BKiMoltFcHJWpnipX2BqsSU1I3+QcEzzkq1ShZTKzemvpT5FtATpKnu8+s6ZUcVljfXYhqetfOJa1AuxBcXsszV2BkDlX90KOfbBwSquDXo7XbKLkpItmkW/zcPK1KwuuksyTzgte1pX61iY1puZi+u0nycoymUfgfP4t9k+FUGLxZ0gDpvPOLXxlr0EG/cLzP2AoGP0sBXb/pYStS5mLgtsYiYR4cF9o8bcJgG+axbXzi5C5GMuX0y4hZ9h++MyklWUCbuDXJN+bgOWrcj0bdTTu8Vah8MJv102QVy3qPsq1G8sZiACVsRWsl4cgebzFHiRPcJppjDHapHUiecDJ4zHbFrClWP3/3xOqW5ZG3OLIj87FyhFIk6wLg6LWC5B4H7aVGixJv1t4R9Prc21jEyJrZ3EATFbhbiEvye2CnD5q2Iy2VqNd0ktA/3rGpHTFD8FZQpYzkAbmqjVZ2Z1Elf+WJSNOuNBoIiLE3vtSSr2mMZo0hBrWyYFmyEEnvGT4BCgXWF0IKDU4otN1uwU390rYhKpM4ApnGYJy/Epf/bAmzbvLRov32y/ClewJUnP27bCZEZGI0PXbT+Lk9h/cYy7wnb82gODugq4YPt2oaTyIDo0dE9JqFPzZV90tegk4atfzSvsqrBAqaLnWP68wHF/rWVH1q
 HyD6rQDX
 U/ucJ0NvZktvuvXuzvDB1aQJyyb8DylqvpEEbdkmqmq/bNJTaNCadtcd6MaZzZcaaj+l74La6w/gNvO8osHbNJMxKKUBp7NjcyAJxW8H7eg2ZdhDIlEd6r0qCcoeu0qEpFZ8mEdUBOzDuXJPCwBnprELhkOnE5RypjVQAMsl/yiEdDaSUOTXkwoZipeo6aViEFy9VJQPuLnOb8u9gxcuLzHXJ/fk9pTZDrLELdg5aVea/n/fU0/iElFTbotVW6HmAMh1s+foZq9r0kYtiY0zp2adc8m1Y8BmC/gXK4iwfVkML7heYjCu27MZ+T5kRWAJ+mL1NivNsXFPAIgtzO/JEJsKx548cuSVm3JgQYAe3bRXnepESbAwLPxDplDn14qXtOdtiLLALLWHqDeihpYGeb3Q2mEA1N/IB/HSDSmOWmqlCCJVVlKINgClqsGBJaZJm2ELMEcmdLcEYQIchOHjf2DNtp20qNAQh/HcNs1qKFASYztqYqL7R2NPff59QABfAa+7LQBgI59EqXuZSORqTxQsBjIK9VvKw93Xv1ckho2895Wz/F7WcSW+sZxO7bIOy3u4F0CBFvxpp8vk8dE7sdji/nOytcGtc3//SRsvdB27bn2Ly6kgsJ5eXLpi/wYB+qBM6JiIbPlg2ClZhdJ8oVyo145/v/qpXe+EqKNN0fb75/REHzvMHpjZC5tW2NxXpwSKmpnGbdR6mCaY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > Series layout> =============
> > 
> >  1.   Preparation, no functional change: should_skip_vma() takes the
> >       VMA and the walk, so that the new walk can call it directly.
> > 
> >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > 
> >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> >       dropping and retaking it for each VMA in the table.
> > 
> 
> There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
> bit uneasy.
> 
> Does it really make sense that vmscan.c implements all that itself?
> 
> I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> 
> From a quick glimpse this is open-coding too much in vmscan.c
> 
> VMA (lock) maintainers, please have a look if/how it should be done cleanly.
> 
> 
> Last but not least, it was raised in the past that we don't want to make MGLRU
> ever more special. What's the plan here?

What I have in mind is, for the page table walking part, it can be
merged into the generic walker, and optimize the generic walker instead,
so others can benefit too, while de-bloating the code. I had a try locally
and it worked fine, with even better performance for some cases, while
removing the burden of re-implementing page table walking in vmscan.c
competely.

Once mentioned this somewhere but not every one reads every lore
discussion...

https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52ZbfZ-ffEQ@mail.gmail.com/

But I think it better be done after the recent cross memcg promotion
from Barry and PUD filter from Baoquan, there will be a lot of conflicts
with them, and the implementation may have to change a bit after that
two series.

Also add Barry, Baoquan here, how do you think?

