Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB7F0606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 18:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tKTA2TAD
Received: by kanga.kvack.org (Postfix)
	id 8A96A6B05B0; Sat, 26 Dec 2026 13:19:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 833956B05B2; Sat, 26 Dec 2026 13:19:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FD106B05B3; Sat, 26 Dec 2026 13:19:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F02E76B05B0
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 13:19:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7FACFA7CE0
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:19:55 +0000 (UTC)
X-FDA: 85586947950.14.E7B4616
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9474A120004
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:19:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tKTA2TAD;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798309193;
	b=zsX1aqKyN0lBU2HoTEQTKLrtndRumv6Sk8cgGtM/4yWO+VPrX3oDC7dcr2jBGkLJB/V6S8
	JR4zG+T90/4wmBMGvmyf7eI0ExuBAkWqbtGDem9NGj8yJQ6Dj3z8xUpTSBhM4taU78EUER
	XioUEggJ9vnNgdYClwJvAKF3gviFidc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798309193;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PLVBsRmzwNfMNFmkxVqwgHQtLE6nxguvs7l3Skh0dbI=;
	b=sb/kMIO9MU+/qegQCgFC+uTgFbCaBKjbk0cl1VYxEMV020DwVbxdu/1o1e6E0QnjQEdm2Z
	k9D8aeMrNfR2/+K8W2e0fF6pKSO2Mw3GYwTzY+UlwkOKCiwL5hQcWq+0xZK4FKBsjW3H6G
	t+I9bTE3vU2foYP2ZhGnX2xG3JWaMxo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tKTA2TAD;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c71ef500aso340952985a.2
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 10:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798309193; x=1798913993; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PLVBsRmzwNfMNFmkxVqwgHQtLE6nxguvs7l3Skh0dbI=;
        b=tKTA2TADlyIc8i0H3mSRlLDiHzxkIBD0p5tm/f8lgXuEp6sdZGIrOsmngG9Vkb+e4A
         GenmSJNGDfp41piph0EFqvZ1eUWfYNE9hAxICHecXHSIFhKnLb5ZINJeRE5gHdxcKZce
         NxNwpyDF79iBSTVT6KDkDjIFwX1cZ7mwFBAPYxWeqdh7CLVOnag49WmnZcX92EgZGvq6
         B/J0bLzUtjCDOX48/h8uMSm0B/Qdw7PI2Q0bXPaMAmFZZ4FAFS7OdOgAN08fLDFqRBO/
         p7Nt+erOxrXfkBjYrstwu4EJmVeRRduiKLvALEwcq5ccoP4ALVD60lUisX/QvNbhVWDD
         0H4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309193; x=1798913993;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PLVBsRmzwNfMNFmkxVqwgHQtLE6nxguvs7l3Skh0dbI=;
        b=gXxmzfnF/s9DAaIP2BJzgHXff28rkaJqUiOgfM3wx6dswDqHeQukoQXR3qqRYVaNaQ
         0CWztqI+2HmC1TzGb5FUpBeFrcK9PE0OaxTKsb5y9D66l1Uli3hKsg3WORdlsjEEu+7C
         1m7ennFqE1pOBCSYDGcpmBflSqtAp4Ik4PvzuwN5TYE8Jc+5VN5kP26LeTLhtdsdSbK1
         jIAkqiuiToa3krjHlaeV+8dJpPGRIwvZYs5hXDp8G8gk/kZAaeaW9QLJmBoTD3FzJrhj
         iOWJIqEotiJ1U/ZHBGMK/cDkXXwiOcuUs7l0CupYJiavATFSPHHOBlEV/4HbF8XNxCv/
         2fjg==
X-Forwarded-Encrypted: i=1; AL+hErHnET+/IwhqOgkuBnXS+LMtkwC0M2D4Jqrlix/3gXA/fU5TflcfnijtJ7OwbstGipxx0gsFZE175Q==@kvack.org
X-Gm-Message-State: AB4q+uGrHdjBb9HglzpQ+PwLs/JjNu8LS3fi34zslNhBf/MjKZu5iIVt
	xWbOkQ/XGvty5s4+KVyuYzThCGuj3423m6TjVIDCec7OLAxdiDzD85CFkrUR0hHc8ow=
X-Gm-Gg: AZFdTZdI98ysgln5dAOl8pl1Azk/y1Q4XAj6eoZa+3+HJWIlRqFLWkzKXspHl38cYbl
	0hGvgwL/KHoWuXGOPsAxyYUsRZpFUvLFSRYCgCFHJIBqdou+gpW5hqGg+W3D8ga2w0P6R8Nzabk
	KrluVUMxyiUgGV4FraH5H5zgqlKGbh0fn3FiEIpRu3dDTiJ6sYazqZcGIvesUrH9WXx+f7sQcj5
	EKZGH938obcfDiRAi5caQc5AzZ5G5mAe3vnZDQjVV0+TQG6tFnFkwYv2cbb8xft9pZuiCDOgOE3
	LSWbG9MDcTlz3zHv/YPynyJWi46XuRMfzalnsL+rbJTZgOq8DNx1zCSf/eWaifEGBu0IQoDZmlI
	P2TVPtawSxtYB6bL0zz3oxNA5YBVLPZiQXJat8orxCSm1QaWE96ggv7+SQz4Y77a8PrsJ64QU7q
	aPWTcx/8ycHaT6U0AdqZq9mUwDuIEh7ya2edrcp5pqRaES1PgpNqLFalCPWnvsln9FPUdqpxi47
	Ojnl5s4gNAreBZy4sAibH95tYZ154nHtUe56/K5e83WmxBO8TngtXc4Kmw+SrzvgHbCCuotbBve
	MmK1+fZLhz0EXexhoUxTwyjPQ1HUi6e9d0eTTuaflMddYLuwPkhAwsG3g3EDm+pi0LC4HjviCaw
	EmFDjx/ByY+p0NjdUx/399fXqaCU=
X-Received: by 2002:a05:620a:1a24:b0:954:834e:3d15 with SMTP id af79cd13be357-9562e6c48camr2846605385a.65.1798309192725;
        Sat, 26 Dec 2026 10:19:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9545394e5dfsm1440236285a.4.2026.12.26.10.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:19:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 6/9] sched/numa: scan PID-inactive VMAs for
 promotion in tiering mode
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-278738@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-6-73f0f321026d@gourry.net>
 <sashiko-outbox-278738@kernel.org>
Date: Sat, 26 Dec 2026 13:19:51 -0500
Message-Id: <179830919135.3888756.18392777809700547165.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: t6t35knyp8xnr6w4phznmtcpax4e9gq3
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9474A120004
X-Rspamd-Server: rspam01
X-HE-Tag: 1798309193-915049
X-HE-Meta: U2FsdGVkX1944Jo6j8Lb4pLP1xEmjml/L5WJ/tT0VYUfks/IYShT+4uo+eFMDZyySeWIkHMSP1l17MqIWftBUIz3JoX+7Whzg0Bz7iHO8epdKfrkxaQw5a52QJtN0wcNibYR7decD89eQ9Pt3NHEjPRE67i8CvOST/QN6b4rWXMmvIi3PEMdS/KA192q1Rt8nCCsS/WIiPUHh8Ip6z96vlGGPdDHywf7Rl61rtrl+RcPJahw3sayA9Zaf5H0RAB1Yq/S9edkQHoNrG/u1CgqPQrQGb8hmpizrSSMknBIWzICz1ZQanSHivj662XZ1E6T6lfMvEszI2+CWpsRMd4cUr5rJ270XeY8+7yUGG+rZroio+AR7tFeSMLnyy9NaSrF7OJeqbZJ/0WcbxRZMovJ5cufEb0uPvWofoRjh+UW6ZMCwy072aSwslG/vP40Png9BR/ZpoS+ogrHjuyzOoxNlj81xKmGkgkZC+dSC8U8xhZ2C4B5y1J3hvrabW1XECFVVgk67bX/vR9jvbtckhaZcg6r1BJCNoJV0LCzle344R9VFbrWc/jp4PNE5UhZkMDGK9RCu4gMVbm9K0ayoJxbxRXzUWukwnoXhSuT+sx5H3UB86IsJgHx5ip87PQeHErcrTazFX+DtIo03iWLWtAC0G6pWsMMigQ+EnEuvGeDGus/uSsDD9Xk1Cs/17USV/nqrzC++Bx6wxVMwVlRHUioTEHwNzSHJyEhrGqDq/oq/+itApBO3EwwIPETb9pIXPB1DRphpwUsBWz96V2a7S5PCBxIONf0CwjgxJa17i1Zut4FyW+LDPZD+/kIqf/noGNDs/PwIKeq3rlc3Q92hWrPdxyQqA1NPCYmBxLFEaKJp3fImvwz8Rjk7lLmTXvFG6hpwqN+fJ3QldcrgCgXruHBgmAkge1Whyc4nafDRFxdX0Qn1W6EkadtH2/qSOBMMX2ts0s6oewiFLw8oYoMc4p
 echaUD2i
 YlS1dIZ7K44B/TpEqmwd95K0iH9zszMzk0yarjrpN5Di97MgV/ztrFvGkkCarxzw0GwfYlLsjeLPSM3MjQYGtNn1N591NJOQb7sFhH+7LXbyaA8dIvITVje1kA34vxdBRpoJtI6FKlUY3pRVyle0E4ogLkjdOh8i47BX56DC1mCDM9LU8LFMTghey2anI4Rccnc/ae/pPNXrFpW/CdIUv08W6wWzzGU03TUbdNTiwZdG/ni+OpG2z/vYVHTK61l4QV1/SeLJHW/LOOr5nYhPTforYRUHkSdQSCTXHXfdz71NI1y+rDbJZQcSCmdmSrHo0HYaAjgJ/tlJXnB7+CUbdjMWfWoPqTrrf2rcUqYvCHKYU3/lMHmd+Bmx7+WU0h79Cw7pomoBb/5Pdr9eTCmkyivjxBpxjWD/opli2EhRtDpywn/XL3MI1rxDuvEF9x3/nN5BfupUPIFbZq5ZGFUObexduCDUkehIxpd7xuh4hJgrTFcM8Kw/b3zbgdQ3MbrCrlAOH4M1TRTNGn4ysuMF8yJ4hiaSaybmEuXdZNRsXWkjXXGi3PDjvKCx6nJ+mDGud4Q2XdP9fS34lVze67Aa1DD5xaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] sched/numa: task_numa_work() gates PID-filter bypass on
>   tiering-only mode
> --
> 
> commit b8c18a8a2d8b57412aa5043c32d614d7fdd27f55
> Author: Gregory Price (Meta) <gourry@gourry.net>
> 
> sched/numa: scan PID-inactive VMAs for promotion in tiering mode
> 
> This commit bypasses the PID-activity filter in task_numa_work() when
> memory tiering is enabled without normal NUMA balancing, so promotion-only
> scans do not skip PID-inactive VMAs.
> 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 35819f566534e..b097772ab6799 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -4482,9 +4482,13 @@ static void task_numa_work(struct callback_head *work)
> >  		 * Do not scan the VMA if a task has not accessed it, unless no other
> >  		 * VMA candidate exists. If a scan is already in-progress, finish it,
> >  		 * but track continuation separately from starting a new one.
> > +		 *
> > +		 * The PID filter must not gate promotion. Tiering-only scans are
> > +		 * promotion-only, so do not apply it to them.
> >  		 */
> >  		placement_due = vma_needs_placement_scan(vma);
> > -		pid_scan_allowed = vma_pids_forced || placement_due;
> > +		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
> > +				   placement_due;
> >  
> >  		if (!pid_scan_allowed) {
> >  			if (scan_started) {
> 
> [Severity: Low]
> Should pid_scan_allowed check !placement_scan instead of
> (tiering && !balancing)?
> 

this'll get changed in next version to address issues on patch 6 and 7

-- 
Gregory Price (Meta) <gourry@gourry.net>

