Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1EF0606A698
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmY2Nj4R
Received: by kanga.kvack.org (Postfix)
	id D69666B05B4; Sat,  5 Dec 2026 07:15:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D199B6B05B5; Sat,  5 Dec 2026 07:15:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C086D6B05B6; Sat,  5 Dec 2026 07:15:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9ADB06B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:15:21 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2F552A04B0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:15:21 +0000 (UTC)
X-FDA: 85509824442.03.FF64B64
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4D0A040005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:15:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MmY2Nj4R;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796472919;
	b=ISFHLhhQKS91VzmzAncGZz+JWDaxaugZ+E3lXF+yDdRbxhcWGK3Ct3lYpr7RdmPKOgcY+p
	76TuwnnjlsVEbDN7s//AbwUpKHbvppmTJsrPeTXIZ0n7bW8s1UgAM9RQDOMnFc+EOf8vSw
	tJswm6soBn9fr1flOKeDSKxekWt297w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796472919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
	b=Pja2B//+Z7XFP4YGQGY0+l7WgtvXqPPQ/f4CtbGx1Hu3Jwtihd4t2TVd6oIclNBUnEDZ4D
	fXuNNnFyB3+tjYJuPw9H9+NQbRbm95PT5HXYJvceG0haORvLYYJ6fwf2OtgHu59zWo/7St
	UXuJPj0EiKNmfllIQE+nP2wtcNf8GNQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MmY2Nj4R;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so18058405e9.2
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472918; x=1797077718; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
        b=MmY2Nj4RjBwNB7g5xrF5CbNhSNEjKZNUPCyVD9xGPlN1tgfkZqMI/dGfax14ujQ7uy
         wARow/higxDCQLl8P7mpmtu35QdG0h5O7a1fe8htJ7SoDJxcRhTHqkz0a34qCRR1vmSp
         3j1yZiMs+0hQd0S2ejRSxw0nbSC9RmKG5iJoTHtdBzDuOxV6Ni4Xonjc708mptOafbEe
         SXKY0fkpSfrVQ8CvlyJYX/Vdun5NPSsg0lX6zwH2uPTfKfI0nax33go1Ioi2lMF8v4ia
         5GFmhhaZpuP/mDbY3N1vFWEdK0eQEMhgvjS3XWx3SKoWXoiuI1vlcWBo5zd9mUqnLe4l
         G3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472918; x=1797077718;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
        b=ilCQumZIC91L3EXiFkTgDIwHexvLKCTKV/lIcglyXcxh9TmjWz0qyuEPbkPYlcuvTC
         tJiAfT2SFwLGTVwUdJseLh71SuCaxLN6SOBSrN4MNCiESPhLGBTCr4BUav4SEQTT0TO5
         0MAdAALDFt1M+HJN4NThp4E0davbd9UU3v/ckh5uqUOhvbGk6fCdaOOgU3O5kwWEWnQj
         eFgcpRdHbGO8xq/CQMjwLjw9eMFzWqQfSAIsaetYKScEgk6kJEc3cOvc5hg4oanUb3cD
         1n5PynrDySwylMToF39ESiajIgOh+6mug+hZT+COiOTj6Bp8Ut1CmnCNI6+WsPh4salZ
         joAg==
X-Gm-Message-State: APuU4Z8yfDPIGDLI+fxWuLjoA/b6e4mLOuiatRi3u0ddfH2nCsHGlXUb
	MbnoMRCT0Rbr0IlKzfsN3/GCzuSZelLT3S847IeEt19pbmL8zRXJU60R
X-Gm-Gg: AZFdTZeoZd89LewNwEpni1S16jjFXSXPvS8mv8DKMklFdDAvqLpV/DsRcd0oeSESyi3
	pDAoh+kZu/L0T+GXk5OGa4tVCoRz4KKtxyeWWxBQ6/JiNIxLVYnJ9QnD+k8sbo40XeqQnynJdGY
	t4Gyk3LabVMXtku0CRunS6tvheenOJg8WqwL1fjh6/GkOPijnpbn7NZNYj/Ev7hB69bPR9Rxl3T
	u4Dn/p9N5cFj9CzD1vcJqwwSihJc83YBhlwD9eif1djC/YDtqvSyVYzi2YM2Vip2/f3lfh+XADZ
	CxQHxxcrz2yEP75nPUMU0suCrI3RFbw3XHwuEC7Tw06FL6ztdNDdNoL/2f61fxByILGIHjyVjc7
	2tTGCJdh5NADa2PPnQtVNtHhb5G/K3WjP6xKTy1YPFVRo/1uwDwBagxUGFRmZVpGRNi9wlrSn0S
	r1OCMVJgBYoK8dpDcJHL0Z150n1R7DTWGbYT9po42wLsqEJmeK4MckYFYK2mrZayESnGmlSaa2u
	RX3eXGGto0V23SHpS4+Kz2jaSbJHAHG+TAL5wN4oYis04N9kyP1/KWjOnSOcQxDI7OG/iJyMH5S
	Gfvxc0Qi1+SECrNx2hVO6FI4v91u6xLKpvP1Uaa0Zr6/A6668nDZ0kk=
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr86426595e9.3.1796472917530;
        Sat, 05 Dec 2026 04:15:17 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm10020067f8f.14.2026.12.05.04.15.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:15:17 -0800 (PST)
Message-ID: <63224c35-36b9-4f9a-8918-c34d6631770a@gmail.com>
Date: Sat, 5 Dec 2026 13:15:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Language: en-US
In-Reply-To: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xuss5pif4iznr3kus4yta6uabyzujtsg
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4D0A040005
X-HE-Tag: 1796472919-303827
X-HE-Meta: U2FsdGVkX1+r7Pab9C0k1okgwBA0a5uBnzbHY8XT6rM+jgjABh9a7oGOc9R5k2nRa/AvAnDIQUZK2cPsNfm0vJdPDrzYAiqAPg7NVw7p84Bpi9GZnNhIXTwLq8WJtIng3yMF4yxyw/9Rm6D3wmCADWQJSf4TPgPov8CS1E1vOasj16LB8xvUDrxNDgku/UKQCcPqG6RMh4uBdmk8BW3gQLt3E44XlVosbo7aKKLngyqiAYUFEcCN4Xk0Bjb7/q59hKIoD12mMNnqWraE82Rbe/vOrO2KC9Hr8VUfajpzT99o9E2Pa8GGDEW7MG/Fxap+c5Z9jSpANQUptG99NcdNruanUT4m/hK3bcxaqgWO9P1uFH+is44gQHcAIhEmfvicogtiQrSOkO00D5oNEYedhUtKJ+BNeS/17GsBD/T1CeUtdY5HTD6JoNfXTJi+Apx8UOSE0mK7yRpYgbV0U5+yL1QxhpuLov6JY9tOkDKcOTV386F98bMFy3u+XqrpIQMW6fC6GWYTZ7o7CEqPaK+CQ2+wwYoWj9KOdVwmwnV3rpKwvINpZqgme8EaKF/j7rGFAwB3fEf8rw7JEGWgjsdSOYQvjAksm2m+K34eTlf/qLhkk4esSboAAP7lt8eF9cOBBGMHJcJwN3WPdJW3pLGrUSs7UATaq3845qHfpM89ly/sdmhtNi/pRUGaibcQl3tUdPcW5wzux8vfbmgfdAmGbNKHBZ0MIcMp33Y8xZN7XN8Wu24MI4fEYDtkXvo42XXLnmIRKYX09AFnyEdp+a7LWf7wsMdWsUMdQBVyql1H2ATyFRGEv8ZdTzKSupXU5mpZuGd6OMcNLA3qKOgjAQJm5ZvYMOIXa175iAYuFxZvOhO4/JahyGoy+NAVyMEEry02Cg1yCRqzkZ7Sw77eeRHsPzK74TNJe3yf75ij+3uf0S8zS2MRL9loWZxFnZu+RQkoSDqRHzWoVwBClmXddKO
 oQdppMy0
 Jhh2vqVvX14SwCgqy6ZU6vdvFgQitDYTPkzMWZsQW4UXaXDs5t14vL2bjQT14rMyzv81oQedagrBJ98Y1iGAjNG23C5MzbXk7QSeNHWzAps3STg+O/bsa8B6Ul7s7Evio5xuQMolQNsGt4DFDGvF/R7enUofRhSujGfRJHhki+ub0ZAe5pFfFqq4EnmATg3cfdAAj+gO+hCgSeGAh9rKc8a613bMBrtrprusHifKW8yucJgrG9BU3EOs49FZcdGcDxi3Nn0CzgfUlfTmb78S8ikEgl14rjTcUlq6v5VMd3UzCC/8wZTxmFHKeLC90MTBqG80ANfbN0XGSDTwDRjJh1bu5L7M7LS7HKmCrk+TXNo75fC12hmbmNDedjKB8JlbfW10oblxklK7f0PmTBeQKoHgAq8lf8/7HISnB8lSWYqoDRZ66pTQD66ltkYc2RQyoq+6jEM+I5UeBly42Hzfc6VeWj31GqRpW4sGlw4e2TpSzpYlyqtS2DJuC64kw2x8d/mZeB0XVPuTo2CqF2Y1MlufMycQUWfUFFAb4ctLWbKBUqmv77uRLynJzXEZJ+QMmHkYu9YF8uzF3FkwMhleE4Xy34DtuuZTzEwCU1BOV0d3ujsWnH1k8VOOAXeJAOQvsCawxo1l3WpQLVpe3ouxSHlDURYbHHrffTBeXZdb0lIL4Kc1pT04r5D4dW8K0lXL1NTe/tP/fDvZ0mqdaehm6/GzbNEQZsBApmiave7gDOHD7t/2IS//OAlWXV4qhgoIkUuS/n55aS1tDrZLWuW3oion87J6yXB5wZDCnXeXybYtnOtRk8wkYgZ9XV290BvcL8aQG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
> 
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
> 
>     vCPU thread                     kworker
>     ===========                     =======
>     __kvm_mmu_faultin_pfn()
>       hva_to_pfn(), FOLL_NOWAIT
>         hugetlb_alloc_folio()
>           charge fails
>         KVM_PFN_ERR_NEEDS_IO
>       kvm_setup_async_pf()
>                                     async_pf_execute()
>                                       get_user_pages_remote()
>                                         hugetlb_alloc_folio()
>                                           charges the root
> 
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, which
> falls back to the root cgroup, we fail the charge if the mm has no owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
> 
> This changes the charged hugetlb cgroup in these scenarios:
> 
>  (1) Kernel threads that fault on a user mm, such as KVM async page
>      faults, kvm_xen_set_evtchn() in the irqfd work item and
>      iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>      of the root cgroup.
>  (2) vhost kthread workers, which join the cgroups of the task that
>      created them, now charge the cgroup of mm->owner.
>  (3) With cgroup v1, threads of a process that are in different hugetlb
>      cgroups now all charge the cgroup of mm->owner.
>  (4) Processes that fault on the mm of another process, such as a
>      userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>      /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>      target's mm->owner instead of their own cgroup.
> 
> ... which should just be the right thing to do.
> 
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
> 
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

