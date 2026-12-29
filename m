Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 593F8606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 19:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vGFdMIRP
Received: by kanga.kvack.org (Postfix)
	id 4309E6B00EF; Tue, 29 Dec 2026 14:25:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38AC46B05B0; Tue, 29 Dec 2026 14:25:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2053E6B05B1; Tue, 29 Dec 2026 14:25:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9ED066B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:25:51 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F1E6FC0A7B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:25:50 +0000 (UTC)
X-FDA: 85598000460.06.CF093B7
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0798640002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:25:48 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=vGFdMIRP;
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798572349;
	b=0sFClS1X1DsDrdHVjUmy5SDwdLC06VCj8iDpvTH67XtugjyLZPZsVNvYghcCFW1XM9C7Qo
	XqsW5diAgrvNVuk/J7LRryozTd/L7hDCazji4lF8KlC+KfLVJGJAnAmD+ReKwW7y5YGng+
	zneuMrJ3n/RdIw5AAH99HqtYQBCp3KI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798572349;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=375Oe6zl+u9U3F01ufngmteR8Ledpg3qEtY2RX1nfT0=;
	b=pSvDkzd71DQFAslVp2oYvMxYoXeZuFvg64FUfzwzcrCJ8kct1Hd4fRAJFyhPaFA6rE70a6
	426A3+l3SStmPWozB+5S/VRP8I2ni7B1kzpj9oECqAo/AzfVKeJFwS1WT5zrMoDsPx7+YE
	2cnA+waoNd2skQFxlwmvG0Ng/GftmMQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=vGFdMIRP;
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56070770cafso51832041cf.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798572348; x=1799177148; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=375Oe6zl+u9U3F01ufngmteR8Ledpg3qEtY2RX1nfT0=;
        b=vGFdMIRPM4NRtoxrMaTUr4IjPSxXGNqiEr/frLvycjP7jLSUglm2+rOVHTz30Ovu+W
         zbVyCydpKEpagm6wSS8Jh6lEwzEUsgbrcdyu9D/87p6vGwtmr/ctwzLdNXE5ZKjmq0uU
         OFIMqKPaovi0N2rPwKcwmdADZb3pZgWe0I07uyZsPDX/UxnNlUQ0serwzJDWH6nmnUdh
         QCJaj1XbFsJtL9RgwheM/doqSjCNaTiCWJLCAB6v3aTlECulIQTN3GUcY3HUy+TUUeZE
         GtlO6LiXKNRx6l1C9as+4nCtBYCERb6A7KnFCFmuy3WgOaY36DHZWgk9x4BzlBOYJwb/
         Zjpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572348; x=1799177148;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=375Oe6zl+u9U3F01ufngmteR8Ledpg3qEtY2RX1nfT0=;
        b=fRS9QhBEY8WQCdS4XQRtj+ZxJGJcNn2F8rS1535slJuLruCFmeuaz45toH6b08At5+
         jXo2KiOF45z1hU/rrO3ZJeLzpUdaoczdlqtdOtCPuFEJ010AstcHegosr5ujgojCsrQA
         Upx5Nw/7Gi3S+vUZUiDglYBAQhFaLw+FXKfDtFi6GXGMOX1+SYAvC21soYI/ALMHFnXq
         xmMmvpcqLzMwLpb/AdxViK6MmYP6Gnhm4v2sejTHHyGGKMZVN/Mnt95BbnQOIVW65jaH
         4synYyFykwMlDTN3RVrOVi5JCbETt4idKU5Fu/7q5r5nQpAwHNEgxaL3Rk8o+Ok/WsAf
         D1qg==
X-Forwarded-Encrypted: i=1; AL+hErHrNCr0V8wrUjIprx6cA0pDsrNef5yTM/vr4RtTTc6XdNxbK7LVuItQRA0QnH4CV7bvaCJITBsuDw==@kvack.org
X-Gm-Message-State: AB4q+uF4VvVtQnjiH71wrSk8qQaQ9m16wz0pun4ZmWR22rQqUfUok03f
	WPRXbN//EngV2myK2GOjVf7sEjX0ToGoe3EZI0LHstD04BJFrEC5wnVjqZpEAvL4L3k=
X-Gm-Gg: AZFdTZew3DGuGYiZoOKTqgViScUTNkw+PmhcQ4GKaQli7YCuSilGRbvKWULTPLckc7G
	7/Sv597ZaKiUIY3Pw6WjqpnGbQW20BsTMS9iTqNMl1bpQmb6dHvJxak/WPAVSUQbT8RKr5JhbTr
	9bYVwlz5wxqEioSkULk0YAYn3+yk1Szpm7NrfuwY30vsSX46VrEhq8CK6VebKiKFLzQ8zD3ShLf
	tPxKJ+hZ3VCazpMHE4X5zb+qcHtHQYFylzdhCKHLEhfpJnMlVYElv+cSSNbhoqmJrr1J1nSJRCm
	b5DDtt3itnd76Gm7kHRfaPz1UXbP0sByjhMzQTRyp3uI1gocldOPW4peltis7Kt48X7Hyl8W6+k
	nXc2v8nqm+r0+Y86gej9sOjwTriEtWeZ8Z/z9s6608x9exqobbHtDcWdELwEeBuuyH4RI0WvM5+
	1vfeB9SynpBd3FKAhztNg+dFQn7KPjH4GoZNFVW2wVW/9U/SZyrImdd1c+7Llc73N6NQpl+oNaR
	t+hxMb98NMH+3QT3MjYF2GQMkulptmZmBt3vEFVZ+HFi7S4EXkd3BrehoPICbjXvU+ICyL2vrsU
	AVgqNf7d2ICscs4xc2dVq545+Brz8igpJYfrBZ9RKDO8vkIzWaXfRhlD7gpRLi6iAaFa32r68AP
	Zh0zWcUTK+j8jkPnASIQWZmFODAs=
X-Received: by 2002:a05:622a:8d0e:b0:536:6383:577f with SMTP id d75a77b69052e-5608f4a0716mr318166381cf.64.1798572347995;
        Tue, 29 Dec 2026 11:25:47 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm264774526d6.25.2026.12.29.11.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:25:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 3/9] sched/numa: scan read-only file mappings in
 tiering mode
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
In-Reply-To: <sashiko-outbox-278735@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
 <sashiko-outbox-278735@kernel.org>
Date: Tue, 29 Dec 2026 14:25:46 -0500
Message-Id: <179857234623.3888756.10749601936262708732.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 0798640002
X-Rspamd-Server: rspam03
X-Stat-Signature: kdr1fknrafpb6o3yifzj5n9dh37yjiui
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798572348-903823
X-HE-Meta: U2FsdGVkX1/5TtQYig84OSoBPUuMHc7src9v0RJEp5V10dKUsYbnuaXNNUgVrfWoLSOSHN3X23qL6fWhdz9CZ2Rt141WrkfXdudfXCMVAJ6xq3UA/bSLF2e1llZMUepGw/s88xBNWfGSoFqnu15svZsXkQlptLBF27KHAg5rNql1QWNPjwC79B1YADyEoXUE5PKfPpeQdUPQQYihcgDvMwRssNHxaGvZtef5NKtFtpWahsJJsJt1GYU5IABkIlGU9obwEaA3TVqttBEZ4ECMpplwm8lu6KQP8CyMlVTiNpE+0k4FwwESTg57Qfo0M5SNx2U1sLz4ARMLHPTXSsClU8yoKawXjqXomUaFavSxC7aq3twmT15Kn1kDGCMF6p4nXMgRx7ous1nMi8lZXQUATIY009lgD5HbW162q2GCer9GrUABapG1V1HV8q4crf99FuYF9J+xYNO1oO4LfbV1EwG1KxQDakIBeG0Kj3P4q70lQAcaFyOhrldjxVwWzHRlHkECQaRQc53NsH617+mz1GxrT5/d0DX+gAV/GP5i8F5ffcL1jjNYaJVnzmLQ6I5CRtW0PvdVIx0nOXacbPbBDndgq18toJ5Vz4eQa+63tArb9PG6717p9zdOdbe5dr8rcGY28mq9NASOD72vaHZ8RCyjvCeHLgDee8jZ0QqMUzCW205P76UovY1MgeQ5Gi/0EpReJDf6lIfocGf5jpFuVt+77MBLVU7VhMGVW9vj+ti2IYfp87sMxuOE6YfGgIBusCvqSc5blGV8jaUISRhCWToUZk6YXd4wKGtOpz7+mIxwK8hwnzQKypkBCy+2VTMDSPEgWczVfF7/F9U+CWyT7FmJonPFmCD2AUozUNIxtG1GEb9UtIxc28ZvhRKdJOplXHNBBnEmtZZfZ8qvI8IHSZa3OIul4RRoCTBgzgYqfZnHQLuzsL8jBHmRF+q9vhRPz5UofBbzl5U5GP761kq
 vneGVtR1
 cUknPYbqCooJmfo4OKp81HmvOrOS/+7t7j9Kt8gvaj9O9VnIbCZmm8nt/QtyMhY1XrkamnJQQYxCBpb1qphlt7knJLsy2hTo/vo0nFCD7NcVfxRx1hRTG0dax8bJ74QSvAQiROxL5LIcXMp2p9GFKC68GCN580CKa2VNfS1sQna5Wu5CXLqUf+0LMugnH2l53f2nvLVfXavcxHy3J7WhyzxYH8xqrmiSx8XXXakfpJuhtpvJympKRt32yOt1bI68O70aWm4ClXLB5s7A6t1dhgwwx5aaT9HH4AReqLOD994SecwvHw1dMDbIXtL8Flo7dNxCP2xv0v/m4+LxzqPg3q86drLSFO2Y6UG/+/rfzB7CmDy0nOgvyT+dPkPj1Ut2QDHb8u8aiBZ5fP9mEE+ZySLgCPYV2bx/EOqQZZJP7UiN3+tmJXC1pDLt30jBk+9ZlaiqUlT/yWiwgqYD4plZcflSIw6Ax+DrYVKyL4kA57lZ34Tme28KiPyKXNd0R0GiBObdd+EZ0paOaqFepeigdtJZx+lvYeqYUnRlw4tLmy2wnO149B8lsZL2psO9jNfsNt7fzw9Fpk+PLdK5Ca3XDevsidA==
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
> - [Low] sched/numa: commit message omits numa_scan_offset behavior
>   change
> --
> 
> commit 0c2ec0814a2ced0e5ea895e01ac7b22a7d9b7660
> Author: Gregory Price (Meta) <gourry@gourry.net>
> 
> > sched/numa: scan read-only file mappings in tiering mode
> >
> > Commit 4591ce4f2d22 ("sched/numa: Do not trap hinting faults for
> > shared libraries") excludes file-backed read-only VMAs from NUMA
> > hint faulting to prevent east-west placement bouncing.
> >
> > This filter hides hot file folios on slow memory from promotion.
> >
> > Scan those VMAs when tiering is enabled, but make their scans promotion
> > only to retain the existing restriction. Keep the historical VMA
> > predicate unchanged for backport-ability.
> >
> > Decide the walk type for each VMA from the balancing-mode snapshot
> > taken in task_numa_work(). A VMA gets a placement scan only when normal
> > balancing is enabled and it is not a read-only file mapping. Otherwise
> > the walk is promotion-only, and without tiering the VMA is skipped as
> > before.
> >
> > With neither mode bit set, which happens when balancing is disabled
> > after task_numa_work() was queued, every VMA would take that skip and
> > report a misleading NUMAB_SKIP_SHARED_RO trace event. Return before
> > walking the VMAs instead.
> >
> > On a host with 768 GB of DRAM and 256 GB of CXL memory running two
> > database services using ~430GB each, 169 MB of their shared 185 MB
> > main binary accumulated on CXL and was permanently stuck there.
> >
> > With the change, the binary tier residency tracks its runtime hotness.
> >
> > Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> [Severity: Low]
> Should the commit message mention the mm->numa_scan_offset change in
> task_numa_work()?
> 
> In the prev_scan_seq == mm->numa_scan_seq branch, the patch guards
> mm->numa_scan_offset = vma->vm_end with if (!tiering || !vma_pids_skipped).
> That changes scan-offset progression for all VMAs under tiering mode, not
> only read-only file mappings, which is worth noting in a stable patch.
> 

I will add a comment in the commit message

-- 
Gregory Price (Meta) <gourry@gourry.net>

