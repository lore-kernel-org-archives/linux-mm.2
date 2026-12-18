Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25007606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7Qu9YqK
Received: by kanga.kvack.org (Postfix)
	id 447CA6B072D; Thu, 17 Dec 2026 19:05:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F8F36B072F; Thu, 17 Dec 2026 19:05:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E7BE6B0730; Thu, 17 Dec 2026 19:05:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0592F6B072D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1B3EAC0516
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:44 +0000 (UTC)
X-FDA: 85555160208.13.375C4F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 84EEF140006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h7Qu9YqK;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552342;
	b=wQ0O4uVoacGeTqI0bcbIJW+x8SJB1DpBjPSs8Pe5/Nlh9q+ioeRpt6eNx4fk+welV1l4Rr
	9hnWUYykQEvt5kJ2Zf5oMit0b35RZ4aqWXL1l9NBDJd4XB1yA6O90rndbI1mef9pgRfoTV
	pUJh0YLsrSJvLvhNgTDhYwyVZ1k5Jsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UBkQQAMlT9tpPC1vmqs8Uu5+QaEhvCbviHH8Czq3zH4=;
	b=1QNWKQD3x18j6qIIWDe31SIox+wVLmOXMWqDWvwO4D+1eWEkbeBtwfy0d+F1AgGiUG5fnG
	7QOXMPEnXu3BlmBvWuZfPnbV0PLYQm4quAdZ2GIZGApePOEhHeYzt45fbJB2FPmP7K1Jaj
	KXZvzMNRg6AhNbHcGX/YQC3lS3jUCzM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h7Qu9YqK;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BEF261927;
	Fri, 18 Dec 2026 00:05:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D18D1F000D9;
	Fri, 18 Dec 2026 00:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552341;
	bh=UBkQQAMlT9tpPC1vmqs8Uu5+QaEhvCbviHH8Czq3zH4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=h7Qu9YqKKVyN3UlZ+dPHqDRkKTbXP1pwnTR1+13UnNIJW9nQFt094iOlI56Tr1Rgd
	 QIcwS9FKPveo/CqhlU7bogRmgVcTtETo28HMPnglKoTtkfLdiB/KMC06NGLY5ytbCE
	 ZumALkeMOiX7BUMAoVxqVH6uiE+v6x63DzpIU6MGhcUWZaN8MM88SWNTb4R2Cd8xGD
	 tvTtSZeOmazsFVhhVOon47SxLeIv5euv04i5NwIhC3ycw2g5CUr/i6xRs3LRCgn8bN
	 xMbEtDWVlpSQrxxgkhJ0N9h1JNXdi7eN4us6y6CR7NIEjtMWAEAb19MQ4U4RR8+Dhw
	 v9s0YfScG4tMQ==
Content-Type: multipart/mixed; boundary="===============2710536468790841725=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <df967dfdfcb5755a00796ea96332f552e13070a795578dfe167c8f41cc2c127e@mail.kernel.org>
In-Reply-To: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
References: <a5e3cd784860777a082b185a11493a2e196f27d4.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 07/36] selftests/bpf: Add BPF OOM struct ops test
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:37 +0000 (UTC)
X-Stat-Signature: twq8qr1effgr7byg7hc6at8awbpuoy3k
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 84EEF140006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797552342-198169
X-HE-Meta: U2FsdGVkX1+ddo5TH77iip6TqwdDAcJT+VNgixSYS919/CkoKks91daHLsVRN0gXzr6ITZz1p0fRbFmHXriD5XncYpxSbaMZz02o/phjAmsj+r04rSc7nD/T5bt7XvW+ATXnM+QOpJOsSH9aFZtlfCZ9RBb/Wk1bDT5u+H2eQqMODwsjeA2REykoDhiKavzCiHYQuth6XwYjsBJWYYZz1nJnJ0A4XPi1LScXrSfzAPYpTn1gBJlkJ7onlpXrgE+nSIZZgLebA7lnBD4qk+Xh6i3pLod6s3b7s6Dt0CfSjtkFHtJMRL5bQhffANIKH6WlM9SzoiBTcATVLtUbb3JJf6PrKS6FynqnSQkyLDk0pj1pyRX6D5uL7KsxsyBLSFB6M2Homp/qU6SCa9mbX8Io2uJrjFMEN8Rq2yfSjLiN0ct/oF4Tp8URtkQfidrU2axYKl/JqV6L9K81F7n+sRboSvNIpPWtNb80rzLmw/08O7ewBZEZffCergok4vr29rlc4+0Ovvmyfw5ZpPOCy+hMfTzHlKSvdWX5Ty3BqIAJQZETrKnMYrEcRPxHIGWL5M4mGvnBD5iRNoh+XMXftmNQJkUgnxQPL9jwlbz1owxxcaYT7F1H6hihyie4Qw704uRDnRcGLHUh5kjB+sDRMiCxu9aVi6ygKpXf6AVXtvAQRemXevAP+gNEBBKH5P/91TxC3iEI+9+E/YJBIvJpzlIO0DdDn1eGg7xSy5zlxA2mD8YMX+vqYWsi+ak0mXHNEA5WNBNrZ/CRtElfsWZhYfuvdsLkP+WES/d/BXOu4xrsvP/9gxfpLYnXfl6RyC+Q6cEyo5meH+FHcbGX4hPg226dj8/oQiSXm6tDU24HODZeni7KQpWWNN6RRFYCZqBl/b6zhVhNB4TJBCJ0wYn4X+cFUi5y1Q4ErSVwUk6j59kZo/y40iJ3qWvZaYwUJ0xvQqaJpnZUJ7wUAqXU3zD4X1K
 g9tYdvRR
 BzR+Pdnx4XMsoEbw4QA4fBCd3Bk0SIcUe+/nurpHbNgy78h2WVVfu8+8fPzG1Z6A/qbgEy3FfIJQdWh/2HGfyyCbhUDXrNvYjAnmkXAYUUygoe4vQFfy18jDa2ziD1ssNgeYx7ife6Gwu1KWz7JEWVCh9l0aBBB1ZZrfvkBPQ/9P9CExnp1hDkG/UedoQn1IraRTt5B/6rIgvJvivke3UwGfWGlZAJKm/uxd15SZQF3uy4BHcue8cmERn3uVw2ciNFQcCKMDZR3mizk07sQDe7TCcvBPCD0orDZOY2AC1JKBNCY2HjqcgZb06okcBUs+9F9L7HhgLcC2e0DZvV9a6Hlu2QDzTAMUbCQv/kGyUww7JaKAsvdupJh1DpFwrm2DB4u10llnv4Sbe2ZnyVUqSj0ofBahaeBL1E/2+mxF8LUsRR2BQX8RDgpae/HBT21sYVlxRTQxvVutBsjVBXnHChONzznwuSY060bNN6m+EIYL8VLqGuWc/DRp9MK1cn53AR8fd6BhcwDiszJifJB8TEMInaklzFSyr/PN2ZqROW2EAbodNg6G2HCBXg3e3IxZCVoaOiMEXAaGMgmfvO8ld5sfUFq3JKoJNOUOvSkKYilFPeHFYGOdO5q9c9rUFhHG4eAbUX3mUlpGkALqL0/jHihqvrP6JqKlXeWtZOfFQ0HLNAhVkeJStIg52fGBe6JhWACUBiQTIH1TNPI1kvvwaIe15Sg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2710536468790841725==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add BPF OOM struct ops test

TL;DR: Nit only, in the BPF OOM selftest: the "css &&" check is redundant
after the root_memcg NULL check, so the cgroup comparison could be simpler.

> diff --git a/tools/testing/selftests/bpf/progs/test_oom.c b/tools/testing/selftests/bpf/progs/test_oom.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom.c

[ ... ]

> +SEC("struct_ops.s/handle_out_of_memory")
> +int BPF_PROG(test_out_of_memory, struct oom_control *oc, struct cgroup *cgrp)
> +{

[ ... ]

> +	if (!root_memcg)
> +		return 0;
> +
> +	css = &root_memcg->css;
> +	if (css && css->cgroup == cgrp) {
> +		delegated_calls++;
> +		goto exit;
> +	}

This isn't a bug, but can the css && test ever be false here, given that
root_memcg was just checked for NULL?

Would it be simpler to compare root_memcg->css.cgroup directly with cgrp?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============2710536468790841725==--

