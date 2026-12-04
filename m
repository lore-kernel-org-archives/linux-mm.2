Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FE8B606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rWV0StCK
Received: by kanga.kvack.org (Postfix)
	id 101E16B00EF; Fri,  4 Dec 2026 01:04:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B32C6B05B1; Fri,  4 Dec 2026 01:04:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE3B96B05B2; Fri,  4 Dec 2026 01:04:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D318B6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:04:05 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 591A28029A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:04:05 +0000 (UTC)
X-FDA: 85505260050.07.9AB16F5
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf20.hostedemail.com (Postfix) with ESMTP id 94A051C0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:03:59 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=rWV0StCK;
	spf=pass (imf20.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796364242;
	b=Mwnn1v+eakztun8uUuEzJx5cA+BHBuxzTc/CY9CKlzwoe6ybZzAQqJ6u24il/LRKiJn5kx
	uOmJ76WLThYqsT76S/FllCYd/quhDeAQlKZKxLhSUWTx4gKoHwJA51ycvaN0sFKNGGapXi
	Swpa37rk92WNDpl8Cst2MhH7y6BnAXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796364242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mAOHDYqfW58jdJbYjXiWxn/A+6JC4fjzkR/E9fHmybM=;
	b=wPIermKB4tBm9aGy3WTkYU8qW/W2QzapqatsSjYoiInflvB81nIAwCE8xWzKwNVAvN/nGZ
	f3A03DUAfST5LH6M0AjUqAg4Ya+WbEjBrjRffra/1qvr0ggsswrztwvjQMngCfpOxGAJ5Z
	gOSAf4QQcW6etRgkdwtiI58flJhuqC0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=rWV0StCK;
	spf=pass (imf20.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796364237; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=mAOHDYqfW58jdJbYjXiWxn/A+6JC4fjzkR/E9fHmybM=;
	b=rWV0StCKZEojp3HO6yKc//dCQFUht0ly9Wo6huPPCecXNP64xFAcZ0qQCFrr1aSTaXvzpo/7xe/kx19gdHGDpHtlYfOnXEUq3hbqPgW2OwJWKRzd8EjOiEJE/GgowAhS01Gh5e59hNjiHYcLeuAsK/nrfZJM5SKQHjRI/rrUk6s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=34;SR=0;TI=SMTPD_---0XGGDdGU_1796364232;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGGDdGU_1796364232 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 14:03:54 +0800
Date: Fri, 4 Dec 2026 14:03:52 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Nicolas Pitre <nico@fluxnic.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Jan Kara <jack@suse.cz>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-mm@kvack.org,
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 2/2] mm/memory: store the PFN of CoW PFNMAP mappings
 in the anon page offset
Message-ID: <axJXyCUYbI04U4FG@U-V2QX163P-2032.local>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 94A051C0007
X-Rspam-User:
X-Stat-Signature: mthuz8m1obxnqr1h6gkcjyy7qyk9r1s6
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796364239-973296
X-HE-Meta: U2FsdGVkX19KIFyFzzw2YUpoS0djBe43/OYLagsMopevWj+J/btxBF/kokiUYxV2yZyIyEH/Y73/TGxKDZ5wirmvZrIl+pZMAu1jPu99gpaozBjDKakW71CsqNcnbnlSN1YnxbHkWLtd+orkpS54eV5hb0e1deyc97FRyGjGu0P6gnCDalaxX1gnEv7CPPCsFd5EQ/zCKDEq+KBA1zafEsaUcxyFBgeZsIE8I5JGLiRQHmq4Eb8LbERIRE8D2lk+ZzW/NXOrNbtyme1SewclvD2iAeC5Lw+vRxezc6e8cJx5VUeVluRa248ZwN1MimP0IP2GvuoRJzqAWQhyZVxDAVPDbzTa9fVgBZnTfI17ld7aVrQmhgkhcuO7ZyR5aF3U+/NW6cry9eg2WM9WUkmWp3QsIa/cdwmUaqZzLIAazCQQCmGGr67uvxbqapzbzdf49TElNobjSVJWaOZxxP97psSs1QX37q4y4BLgRviqd8YVhtinYEiqs0z58xIoRZov6mODRQFysnVSNyT2sAcDj9sQTxPDCtjn4zOreTMmIRBFPI0TAa3SzZmzsWRKSZwkp2lbKHvCL1bsAmEas/JxoiU2zWLTDSrpt0ZtXOYvGNcoY9AhGahYY2L/zQPogzwVn75x3+O/ptsMLsS96/8UAlzciTptfZXgPAtbtAfmknDWvHKf7HlLCSqjyXUAhIpVUtxuf0YzqhpQhsEcOaglHGpdOlsC7KSBk3aDfgM747vUyIiduAjgfmmENAJgOyySfdar9z/biueGdfrA6ICQ0nIoz3qV9VmivySg905joEHG5cG+1prh2/hPc5JJRHQOWrDDubJ6+ZJ0eqx1WmeJtttkA5VPsDJtkSpsbitiV9AciI+8VuIAAhQsw/mywpXcGrgryf3a9ojQIod/wJz5ikgmVeyKsQw+teosPiEJLKQOc5lVMKiSKWpYZOpMqOG/bzzXX94Y5Fzerh2RNjA
 TE7W71wt
 hTWzdlAS46lZDO3TiVN7Di+37pDsixJqx+7Nt9UU7T3gIh6bNMoVCRx3SmkSYCRnBOiSil4Mldo1TyxaMYn8D6jJLn9eTc3JAXbAAy6hMP7YNxiJ/+J5DO28hq92j1HsZXxrZUCv2loqlxcxg/V14l0lCGqgnMg7duEgADP5HyAzCbOuK4fq1uiYFPfoO9Cv5Cb+jQvH8rwVpgxYEMtH8Bt2nWip3BXWRN/KqPqFzHig1FSYRVAFRrhMtamBlNC+vEYg5wfz+348ia/1Q70lv1hc/NlO5sVr2zaB7JWF7Oscfpj/iSiEweYwet/NdttqyKILoKfQPnyLlmzihxsKup390XJt8fIp1jTri1FnCOeu9ckE02xt2eeDi3Mvl18tFBOwwdKREqJzumZkJiOa3DS3DpF8SDUb5FN55Q+LxdV1A8mkvU5Nndnz3vod50VvmSPbqHL2+JK0Dafw/vBKivx/Vzf4diUOuohjh4a/1clZpWWk/6dRUv3j4kF6nRu0QxY0uedpc9k8knZAclI9LFeE+Xc1bTE+oMlX4vg9lOUgeXl+OCXUoW0cVzCH7H9qW7OgskAxcZ3nCYEtoKt7HblVJ+MgPsXLp5PO6TV6IMaN+y2o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:33:25PM +0100, David Hildenbrand (Arm) wrote:
> remap_pfn_range() and its mmap_prepare variant overwrite vm_pgoff with the
> first PFN of the range in CoW mappings, such that __vm_normal_page() can
> reliably identify CoW'ed anon folios without arch support for pte_special.
> 
> However, vm_pgoff is also exposed to user space as the file offset,
> through /proc/pid/maps, /proc/pid/smaps, PROCMAP_QUERY, PERF_RECORD_MMAP
> and the NT_FILE note of core dumps, whereas /proc/pid/pagemap only
> reports PFNs to CAP_SYS_ADMIN.
> 
> Consequently, such mappings can leak physical addresses to user space. In
> particular, since commit 8be71e1ba093 ("selinux: mark status and policy
> inodes as immutable, drop status mmap write checks"), a MAP_PRIVATE
> mapping of /sys/fs/selinux/status can leak PFNs that way.
> 
> We don't want to expose the PFNs of mapped pages to user space.
> 
> Now that we have the anon page offset per VMA, let's fix it by storing
> the PFN in there instead. That value is never exported to user space.
> 
> We already handle the anon page offset properly during VMA splits etc.
> Only copy_vma() must be taught to not reset it for VMAs not managed by
> core mm, which includes any PFNMAP mappings.
> 
> This has medium urgency. Do not CC stable, as backports would be tricky
> either way and not worth it.
> 
> Fixes: 8be71e1ba093 ("selinux: mark status and policy inodes as immutable, drop status mmap write checks")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Yin Fengwei <fengwei_yin@linux.alibaba.com>

Regards
Yin, Fengwei

