Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CB3C606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uZkqQAs0
Received: by kanga.kvack.org (Postfix)
	id 6EBC26B05BD; Mon,  7 Dec 2026 14:05:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C24E6B05BE; Mon,  7 Dec 2026 14:05:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D8086B05BF; Mon,  7 Dec 2026 14:05:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3FFA46B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:05:10 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D54FEA0A68
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:09 +0000 (UTC)
X-FDA: 85518114738.27.41FD6BC
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	by imf09.hostedemail.com (Postfix) with ESMTP id EEF3114000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:07 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=uZkqQAs0;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.130 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670308;
	b=22Vyx/vmT9QRqR/nxqj09ojjpJHiy7x+tjlBSLSCI4Lf3f5KJpuwTp6MociCDb9wf5SEEU
	NjKiTVPnqUhWlTF7A97Elk33vjmBNmyve7ObCj7bzkYJ6bfgBzALrJNcdg07pAQTSft5Xw
	wwuywn9XTjVIsdwlyNSTlxwnZbtnKe4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670308;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
	b=n8Qin22p92Cc3FocJDkE2VJYEA4oDbpV36BIWiypoNWjNNVP0RzhVLo+j2gurekr2mBr11
	JlMWetpGwKmVojCWlo8Kf0Aa1gD8Tu+ZgPLF4gxbC8ov4rKbQDsoappCXx4tz1ic4OBQE8
	LAFVc6/mphggc3V3Ubm/etMP08mNu4s=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=uZkqQAs0;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.130 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b3559d2968so28207b3.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670307; x=1797275107; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=uZkqQAs0k2fhr4+TDD5jii+g1lF75aG5D/KLFLdvWxYO2PKWGc1i2VWb8hoDIImCOg
         Q7SyuIwRGPdjBtcENgbUGaE8lu3DPyRYnvPRHipIdlgeFPzVXhsXqcZR3mZCkj8m/iQi
         lGrrrb8Iq0LhcIdNhT/SJVh9yLijmIGU7iuPQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670307; x=1797275107;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lbDix3o+Kf2cF7BH5C8F7+ywZuw6U3bQnKkoAI8+Wjw=;
        b=a/tn1goZXS7t6MUr/hA95N9D3+y4ARGmPUmG79ebvCF1R8FR/QnMnMavTb8yAewakg
         TxHToXORcnrjASQweF50yHmmp/lxs6+JMPFdItu8BHpQaLsoS/vz75/WKo5nCi65nYiP
         Ltat5EbWLoBF2tFLNvMOCekx1hWUm0YVop3AHrWQA07ZDU9PH1rohFC2OWPna7kZ4zZ7
         YmFXph/YhFYby62dCqy5o7w5IYto/G4dNEcGnzbwWVLzK9hCLCV0f8BNMuS8dGWgaNtJ
         F27JhxfCblw4tLfCcVxzK+qJxtnuL3m9imZddlpT836/8axuxNnqLD6zCSY0tiC8NdFy
         Yzow==
X-Forwarded-Encrypted: i=1; AL+hErGqOHX/Jr/r3ETUylFHU42AxgAr+/4L+8GjlJjuk6kH2qwX+CgrOj5m0BT1tUf3WyT7Kkl6MW1otw==@kvack.org
X-Gm-Message-State: AB4q+uEIoGP9m6WSInY2b9kOaZ7/mI2DcLBbk7apHaAIBkWFB+H2oBoM
	2Dw1j01kpGfFLHfrpi/CYohLiAZiE/bBWsTk0glNKSPUoivbXFeXQErEALEC7gb9yMaB+NGA1Fb
	SNevCwKBXqT2gaQB8Tg==
X-Gm-Gg: AZFdTZdsXzlfwP1hN76cwNAFC4XFb7KfYA+AMO2p3FwZ5Wlnwgb4VWiOcqB/W2k08VA
	NWMIzCNc7Tqrja4SLpeO85WW9GW47GGfQhHG8RK50caVzMRsuV+CRBmQWbOf068iRikd+t7UZxM
	3zBr5GAaEdT9+87DdvaUGFx8Phi55pmT6S2dZ1TTNuHH/cTrtcLY7YkuWgc+b+PWol979o2XyS/
	rrurXo8xYeCV/yVFDObcc9Tb2lG9jI1XH/QaoyQ2cf1m856Yq59PFoDYnUbJTBOchoqyArPW2AC
	6o8zV41dtWfR9liAn5DH3abTvizmB1BoRtedMVl49gmpwmAJZEnNOnRJOse9i6nZt+yWi6IcWfE
	kaz+UVWJyz3lNsWF4cGY4EOeRBdXDgfC/OHJ6c8mf/qcbaRsuFiT7V0HjkXIJcMjwzroytKy+Kk
	rd/F2HR8m6XicJ2V6M8wIjtF1NqOGmQ/5N85lUq9oNED39lRpIQfEzQLsT/6ScBr9oPTUV1zFpT
	9IgqrK63vhfQn5KjDcv3i6yHwqZpy9A7Zy6JpXZ2dqMi1FeSB1+0r5wljZQVowMasjrhGrd/OpU
	3mRKUGoFy3afjTUNjPoIDu9gzZhTgdqslYXuAtQlYq3LGtjwzQ9ncOT+X1KNHtykvlX7uFbTLMP
	mvf/HblJa9h8ySbrXZNfolw8NjBLOHB0WMpBNc8usC2ZU7VV7h6bMBSZITRYhonaw0UXRvhU8Up
	AXmygNRqNpgvifsS1bKs79Gee4uLOq1+I7IbMroRugQubVZEz15a1c2UpktMhhVmXSUtT71j0hj
	vPwrbmHOiZqdiZUS985TNNeGO9+yUZ3+vnCxh1IMNp3
X-Received: by 2002:a05:690c:a95:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b660df1232mr55095847b3.55.1796670307027;
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm4773433d50.18.2026.12.07.11.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:06 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:04 -0800
Message-ID: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/4] memcg: speed up memcg_kmem_charge_page() and friends
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: nroeesdpiwype789ida5ffmyokc9sqja
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EEF3114000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796670307-396746
X-HE-Meta: U2FsdGVkX1+5am0jwoICvVrhx3oFJCaIc+803qYCP/OuYRSiSjohpKaNdtxsqt5HhYG0LXVD+RFGK40Jw5Qg7RYf1gPGxRhBQ5JB8C7kKYsngGy503uvIw4yfJ1t/eWDLYAHpQhUSGF3rRf9pBvPebMf1shJljUCYnZWey7bpyJ3Xaovsu/pZ7rTl6qAImy2d78jataeem0chKWLaLRqZw5YNqJvqk2is4SQmwqfxX4XbRJlCcDm6JwGsj8ZvzIze6f1E+Vp6ugYjGwkE2uvAmBJFko2PP73Fx1JVQRba/G4BSgESq4lkB1QfLkvb/xSeV7lY5V3k4vuOXD22s4KlGWM95nrZpS6/eOMoKjGqDqWfGmoHmt6oNipYhFmyghH1DrHzEI3005w9RROhUCd/AetPWNYSlyIK+GIEYmlSrtEc0s9kY+0WtCFzg7GWB0Jv5KR/BWh0zZyw8VA8NdvNKWzP2BHys3EAVsrPUS6hGZE5VrtUB6fB9vFmZlJCFgiWbigYARn4N+J6D+FC+7weplMJZXEXBurcV+dTcC6iAgWhBjSG6P8/EYdxUA+WZ/+7f5XSgrpcSuASQYdEwr8bFCes7Iq1vOccgaO/3T06LihbiGs8104/whdKQPhBZXzvxhoNVxeWsAs9S6z1NFbbNNDgL4VSpLeEeV4Ntl431ks8Tbamf8cw6Ik61CejB3eCPxua/JFxR5H8kcAOu5tq1YCTshJDlESrsuZLYChPOlug0DpfFgk2icgqjcZTCMnWWEdukyFmPhNdCWzobmdytFl3HEpwIag7qvxFjvy64NyRBzrJVfQRupkwkm5dDD4eWmSkAksCECgutUd8AchPobP53py7aH4TCWZHTjZYJ8ySqcheVxAjSQ8284xbMJUMXPx/MhS1a8t+gnEA7fU+xYvHseYb8BxHIpJc5NqhU7H5YJrJ2bcRL9GiPHXBFQhi1jPpeBirZRZf//lZ57
 Sx2AjrHH
 EDZQjuS7n9/loWMLbbdsRP4nnWO3/iPq5Or0nUEYO2Men/j9nSCAgjOXxdceboUS9mZ69uIqhlIPqpnMQ0gkV1OUfFZW2WroStezyIjZL/jYc9+nIk+wQ5V3JqFlSdBvDgmxCxtpHrD1ZK5PDsx/p9O/gW//pnt13o+sOTyc6sg3hI1OM5zvNrEFHkpfUpxgerwNqTxFnuh8RG6gohCwCr3V/YNmaZdZJIyXLx/7SNyt6FDzeJXZVXRDvvDHGgUwq41VLJOwVg3E1XTh6pkqUHZqYI0ddU4mk4OkYL4FquuZPU8RPmZCd3CVyGV1t+Q5k6Wyc7FXDuNlhXLW58jiCbTfuoJOkhLcZbT5Fodxnr4uVzIznE89jh90m36YxAYG1jN8PJRxGvAwKbJ53Lipuw+7wGs2pQ2gzTQb0YuEC+nxUkcK/166gPRxfai/catXrizrOCrmBERdob+hUfI6MUF3a94GO7V/9LWCdZ9Kci0wNexFuO7fsEC203iE7EHrpY3eLrsIsg6DvAI5SsWohIFq3SlRkzuSzSE9v5SFmGyq3c0HRqgOrCiF0B8eucE5IWEzBj+ZOTg0QpHEJHvjsYKPnWTp8UgsVTQYh9gRTx9K3YX78u3hEfpXNi7Z9S4wmYdeFpApfTKYDzK1MGBWE7b5RP7JC47edrHTvf5TU0R/fzuIt2yNhVVWIAElmJcOrPjJpDrsG3O/z5qq13Out5xBCZxTDlw78rGj3rMI8/XZSxwrABcViikfqQIsPJ8m89W9OEmLzv2XMjBRwWW5SV8qTBMgynTMR7C6+booaVBaA11TRSK4Je75JWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. It still
applies on top of this one with git am -3 and the two build together,
but I haven't measured them together.

[0]: https://lore.kernel.org/r/20261113220539.2275715-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 134 +++++++++++----------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 100 insertions(+), 78 deletions(-)


base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.56.1


