Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F99E606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7vtkoua
Received: by kanga.kvack.org (Postfix)
	id 6CB3B6B05B5; Wed, 23 Dec 2026 01:22:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A2696B05C4; Wed, 23 Dec 2026 01:22:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B8D36B05C5; Wed, 23 Dec 2026 01:22:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 18B456B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:22:57 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 417A8A877E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:22:56 +0000 (UTC)
X-FDA: 85574254752.20.C4401E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 65F1AA000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:22:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M7vtkoua;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006974;
	b=KwrbuyR3OVcI+ufOyeqinwvVLzO9fr1D6cLje5ZjUqitN0wv27iF/Ir6atoCwMFZX9vr9E
	mXCaAfggiBs4+bAtiwKr6GMdX4iyNtrqkcv5AE3/ASY3ZxL1fRc6/XA2PEK9SwAqNJLQyO
	yrhbiToe0ibn3Y7eGlFwEq4tWYvnF3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Ndf29FHPYCB2saBmqIaQTcKzxNOCCFvDUa5ulNoKcs=;
	b=oCQZ2LnxgaCJ5usOczg7hTdrC0ihiVVoDg9yLABifvPlMXPHWXMYLMf2FPLB2LxB6xs0sl
	2OaKYR5HNKBUeAaliGqUfYMB+u7basEs/gJkltTUpFJutgN0C/jCzTWltlDgxwCSZX/Z7p
	BYYZXWpHXAyJrcwC/SwDDNmDaEEvY7c=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M7vtkoua;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0914E61219;
	Wed, 23 Dec 2026 06:22:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06161F000D9;
	Wed, 23 Dec 2026 06:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006973;
	bh=/Ndf29FHPYCB2saBmqIaQTcKzxNOCCFvDUa5ulNoKcs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=M7vtkoua3n6/JDeaWdC4LWRWravJsD4qNmJar+/HkHcafEI5JtHZ7zNgJBQFdrY40
	 RO+JrwFyvKiHJo7/nvo2eHiqkkOMz+CktTJfMfAB0bO1aP9gJa6EXiY4zgDYKtDC8i
	 EHBBUeuTSWPL7nXVdZPBwUILcz2A2xQLuhZ7Rp3LeDbGqDbYRUsA7ik1m9l2SZreN8
	 ZfAEufzlECCy8Ml36SHQfRGILspxauaRQRndDrllr1LChI88/H3WqYk/3CoEtBi9QA
	 4oBUPJDJYyQm+XlPF2K8UXXQXULozGVQdXqnf+zuSFpihqeC4fG95JHK3SOR6DE0La
	 cNik390ZV405w==
Message-ID: <8bec511f-0752-4a68-957f-c33081f9cb3b@kernel.org>
Date: Wed, 23 Dec 2026 07:22:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/1] mm/vmstat: decay pcp->high of isolated CPUs from
 vmstat_shepherd
To: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan
 <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Huang Ying <ying.huang@linux.alibaba.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 ionut_n2001@yahoo.com, sunlightlinux@gmail.com
References: <20261222170112.32786-1-ionut.nechita@windriver.com>
 <20261222170112.32786-2-ionut.nechita@windriver.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222170112.32786-2-ionut.nechita@windriver.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 65F1AA000E
X-Stat-Signature: s31rnazowzfrbreoq1m8mq1ftzrqyqyt
X-Rspam-User:
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798006974-932404
X-HE-Meta: U2FsdGVkX1/7t7+zaeJPUMg46NPVrTAR6XqdMAj8ta7rznjiRsB3TPjJ8CR6wUt87JK5VMK0XT7LWw6mdBFTzCzQSkZVzxdDt4ZS2eI24b/KO2T7ps3EUSmxcoY2V8+BzA0UL343Qy6ig51HY6X35HI3yO1Lp5smsjTY6eeUnO7X/cXSyiROm5WiJK9uSvBD5pbp3KihBYSLSG86lBLpYknr6u9n0BMPDl91ToDyQfy53CNFnwzdItSg4/3hBUYeo0q81xG1Xloys59z14fODG5tpu7SVyhUArQDkRKginYuuXFVtlDTuqqZrbTGrvN+tHry3IdlrVNTBWQLcK5ztZABjlCI1Wk08VYGc5brKmwBo+jkW2dAG2NrJ2Dqu4jk3NRnYOVbw9eQ8Ds3+PJ+AiLJ3wJ44h2WyIQbeBKUBj57wyBItd+R76T9Ji+2E9mQx3gl73+OOHu2RRXnt1Pr9GG5JxI/jk1cWXZduI6g397kyDZ13EK0Gvk0gIvNwE2HMvlnBdqC+XmOKmGPqulmLjf081uyuQUHzMaY+kWoMc7tR8LyTw3ANjuEt0R9HzYplBXOmDhhIyS47E6F5fwSrMaOIo5f4fTf4cvN+ItT6m8WfZfr2CaMMrPDQSKwJ4DnPIga7yC3xDMeSPcRBZWCiFXtOaUZl9r6oLKqAeq3MRU46f2Oh2vU4DMTaHfj71QE2zUD/KRjkTwJQsrA5f26/wS3zFYL1H3Y41AdkaAV+Oj2Yu7KF+aF8kwZ9im3ceknsvvhbg4PGHu3cCCVNWJJm4WCzTUq7QK7GuTrosTWGMoYQTzC85+5GuW1qvm1GzN6lM0XO/OFk4NoNYCDm4dZKEMhwWp8uKOGocffgg+frJ8237JLC3/52kc6Hq1Tp6bNIw7ZDDTvJFb8y8tFw1BqHwgBoSlx4qpsfAtPSRcCtm2G6oeQ74ccrrMtJZ4KCmcDqZlFbp+qf2hFdkwGdJE
 7diF1YhV
 id1alY8PopVTS8YNUBcwevpuiFwdyZ/glD/I8zxIp9bsp3Tb+7Mk8ndA3z+ft868j9Kxb804j/4IT30YTg6LaJkQA8i9i4/dTc0bUcz2wnop+3j65VfCyRclCIZLu6MAB0Kt7wrkS35Ze6CvOUuofyE3YJchxsA2CRXy1fQH2WcTjivcfDxMZYW5kg28NQsZaxG8xoDW+4Hfqo4zKa5N1hgQW2zPS9oco3QyXDWDsrBOUkRVVMgZ7PUe1CZJWGxRvEJ8IhlCv1HHVXjPyFb9jR5QZJvpbBbz71ZMlJRFcCrJpduxv8jTg6i25XSQzVC096fJxHRdtRaIm1pqviJWLI+ff2hIhG2fkHhIZJ3rt5cDbyKsGHsxQTmq14lZmISnobrbld8zSdQ8qX1m9QIoxvz81V1DT6qZoRu8rxRmjkKcc3RpI2Hgg65gjqviNNJWC+m2IecgqguDP4+TPp+Tm8xzfOKvr58k0I1azcOaaYCOAyrMVTbKQplYT07mD+snKF5YrS/27/y0NekbiXxVKuaeZXRf3qRglMw/D4aNuTiiB/QmbrPrnYODEhwE5LPQ0sU8GWNwclIADSrYerdWxuvOzjz72lSyrX5ld5g2HPnvyfgU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 18:01, Ionut Nechita (Wind River) wrote:
> From: Ionut Nechita <ionut.nechita@windriver.com>
> 
> Since commit be5e015d107d ("vmstat: skip periodic vmstat update for
> isolated CPUs"), vmstat_shepherd() never queues vmstat_update() on CPUs
> for which cpu_is_isolated() is true, and quiet_vmstat() only folds the
> counters with refresh_cpu_vm_stats(false). In current mainline these
> are the CPUs isolated from the scheduler domains (isolcpus=domain or an
> isolated cpuset partition); in older kernels such as 6.12 and 6.18,
> cpu_is_isolated() also covers nohz_full CPUs (HK_TYPE_TICK).
> 
> Commit 51a755c56dc0 ("mm: tune PCP high automatically") later made
> pcp->high grow on demand, up to roughly 1/8 of the zone's managed
> memory spread over the node's CPUs, and relies on decay_pcp_high(),
> called from refresh_cpu_vm_stats(true), to shrink it again and to give
> back the pages cached above it. That path never runs on isolated CPUs.
> 
> As a result, once a workload on an isolated CPU has allocated and freed
> enough to push pcp->high up, both pcp->high and the pages on the pcp
> lists stay there for good, even after the workload is gone. Those pages
> are neither counted in MemFree/MemAvailable nor attributed in
> /proc/allocinfo, so the memory looks lost. Lowering
> vm.percpu_pagelist_high_fraction at run time does not give them back
> either: the new limit is only applied when the isolated CPU itself
> frees a page.
> 
> On a single-node, 64-CPU Sapphire Rapids system (256 GB) running a
> 6.18-rt kernel with the workload CPUs isolated (isolcpus=domain,nohz,
> nohz_full=1-31,33-63) and a containerized telco workload, about 28 GiB
> ended up on the pcp lists of the isolated CPUs (pcp->count close to
> pcp->high_max on most of them) after 8 days of uptime. Only
> drain_all_pages() gave the memory back (MemFree went from 126.5 to
> 154.5 GiB).
> 
> Do the decay remotely: for isolated CPUs, let vmstat_shepherd(), which
> runs on a housekeeping CPU, call decay_pcp_high() on their pagesets.
> decay_pcp_high() now takes pcp->lock while it adjusts pcp->high, as the
> pageset may belong to a remote CPU, and evaluates the excess to drain
> again under the lock before each batch: the remote CPU may allocate from
> or drain its lists while the lock is dropped between batches, and
> draining the amount computed before would take its lists below
> pcp->high. Remote pcp access under pcp->lock is already done by
> drain_pages_zone(). No IPI is sent, and an allocation on the isolated
> CPU that races with the decay does not spin on pcp->lock: it falls back
> to zone->lock through pcp_spin_trylock().
> 
> To keep the interference on isolated CPUs minimal, the remote pcp->lock
> is only taken when pcp->high is above high_min or pcp->count is above
> pcp->high, which is only the case after auto-tuning raised pcp->high or
> after the sysctl lowered it.
> 
> With this change, pcp->high of an isolated CPU is lowered at the same
> rate as on a housekeeping CPU: by 1/8 per vmstat_shepherd() run, and by
> at most batch << CONFIG_PCP_BATCH_SCALE_MAX pages per run. On an AMD
> EPYC 9745 (128 CPUs, 8 nodes, 6.18-rt, 112 isolated CPUs), after an 8G
> allocation burst on an isolated CPU its pcp lists went from 62475 pages
> back to high_min (643) in 50 seconds; without the change they still
> held 64446 pages 300 seconds later.
> 
> Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
> Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>

Hi,

please follow up after the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

