Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CF6B606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tEggYin1
Received: by kanga.kvack.org (Postfix)
	id A90016B05BA; Mon,  7 Dec 2026 12:36:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67B46B05BB; Mon,  7 Dec 2026 12:36:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97DB86B05BC; Mon,  7 Dec 2026 12:36:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6F0106B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:36:22 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F33CD12091C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:21 +0000 (UTC)
X-FDA: 85517890962.21.21201B4
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1789740015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:19 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tEggYin1;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796664980;
	b=uP+g8dWFTZLB+xgxVk9bRo5Z9thzBH7EXMT/LZYKUuWTyWvcB5pAU3NQaE/oXBAQSc7qB/
	9Z+8MCLraiz8Z3mF6Z2vJlA7fo/1pTJlrsdnArLhp40uHM7JNfz4hKUDSWfZgTTx2TXOWO
	SOCpFi4+DFD8Dkf2ZJsnSyBkcru5/Jo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
	b=efKUpuoQrzFVozACj0Br3BoOWF+XJ7/s0FVzqYySmz7s9CFI2moBey2RdwN+IL4viee94v
	6H7ZXNiPDFWpUqW8jBVgT2EKvjb2lgH39ybzmtMiiT3ezrX/ewZqxSBtAS5pXmN1aZa8T8
	Mrkpt1jXVOWZNpI6l7lEr9VtgE3Pe4U=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tEggYin1;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-949b0d32315so278181385a.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664979; x=1797269779; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=tEggYin1vUptgtB4Ow2/45BAQldFskVSkBqbsiHsAhiyoCh96YWLVIdzB0v7Ue5uOA
         m1R50I4EiSwZPnJEvXiSwPBgbooaEtvc2xGz/rgQikhYI+bnl0gHtywAKHhglwaIQze6
         O01U9p3RSkvVxixXo2RB2zwjymuB042RRVMeuxB6ysVVwu5BshiQWBAJw7gqzrlmNS32
         xaisla0wG6jPs/rtdz91Ugy9nlL4p4CQakg5F9Cr5RSxKl3pVieuNWwgR7NILfNX/EEf
         VvkFINvQbIeeKTjS7kUeHpptJz+xQh2Q+sUKxOpF1ZI7RrPwwqFykY7SL4SxJR2ATNjU
         gIqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664979; x=1797269779;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=zpRPd3hAbD+fFJuDBshqe5vand4co/bYvK5Fr/fdyTy5kp11ZcXs21B4sXIZFfD4Y3
         4N39WVp4WtZ0aubs7sENzyMsO/C7DnmkQguCds2awlZqS5ejzujLtp3biOcPeiFQ8pVN
         7/eDqxmZDX8ciq0WFFjqIqkiutvwFsmkXp7U8p1haVhq8+szQC2nYhgWmEsZotGTnCnv
         XQuO2dWJgWFwdj8kp+ATRzaFLeBlZ2b4QmqVy7vrhzFyKEb50YRykOtckLAnHh9dSiUN
         kYYHJETtLUHlznCJwWeuPJs3xCk5ECZufw+j4U7GVE3QteGHYG34fT/7q5vuuWNiN5ZJ
         by+g==
X-Forwarded-Encrypted: i=1; AL+hErFwY2RRMVEjbDII/OPIW6DHXENEY27195v9zYCdREnyKlKb4VqfpPjkKZxnCXQu/QgCZ+DvcQ9rZA==@kvack.org
X-Gm-Message-State: APuU4Z/T9TssMK1cyP4BnBQdvte8qDwUP/pU+LpTg7Ac5fi2LJtzkqFo
	545ZPol9Z6stIG6zneLr61ihzUFazxibFDqx8zamKHgHuuF6GZekdFJ7AmhItAUtvk8=
X-Gm-Gg: AZFdTZeo+V0OhzsDG73VNESYNxi8+GwtKQiKap5W+DhOvyQtxviIb2UoViMIooqUHVI
	mVdFrX9GYPbbyEFGTl9hxYv9J8+JxX15t495gNvyD+Eomj1+I3xxsfMZ+u5X38wt3rXkuBUoLR3
	AcdIb97zCVOdmt+YvH8oMNFX/8kmMzrcgxPuJBwOBoINlGfXHloQNibMKkL0dTywwRVjjpdhDUY
	LPSme+oHUU7U02FJdVdfkL0erHwI5wQQZx66z6WwlyUvLCJu8HDPGjrthzhCwyba0WqUUTjUSff
	5KZwmqcyb+g3rGkWCM0FWipSFt3kCiXIGEcYX5W5550ycgDRvueMfH3yoWG30jFRFJg/izEJRMi
	psmn4f36W3zHtqmMure4qJ4C4wVPbZBTLOJVcPqyXcwO9yIS8b98SQUITBUyK5KdGADQKX2z770
	pf42ZTPBggNBP3LJt0DfH2WyU/ecTZwCQ/f0mZuXoaT56g6uTWOY1JoaGVBnvHLCoUz6aBZJLXO
	kH5jz3SfjnyU+YFtuZuLJNsl0eUEl8SpEWBxUTPR3DxnbQ/km01yc6efhO3ucw/IFycHidnefbM
	0MaU7sqJdcBniYL74EgfuVg9ZjVGsVs8MOntRTMcT7dd43AsHUVhdeeph+lVeh6D9FNtI4BRpXl
	XOw9uNNs=
X-Received: by 2002:a05:620a:f06:b0:949:8aca:f44f with SMTP id af79cd13be357-94a8268d841mr1775245885a.4.1796664979145;
        Mon, 07 Dec 2026 09:36:19 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4cf03bsm975640685a.26.2026.12.07.09.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:36:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Yury Norov <ynorov@nvidia.com>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbrjpKhfsZ--lQL@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury> <axbrjpKhfsZ--lQL@gremlin>
Date: Mon, 07 Dec 2026 12:36:16 -0500
Message-Id: <179666497694.2841792.8004094931466633273.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: 1789740015
X-Stat-Signature: ykeqr1aurzwsuiphy3k61pb77ha5ee8p
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796664979-302150
X-HE-Meta: U2FsdGVkX1+3J/7YcDdmtmIGtPyDwVLWryCWzIWlkNfWF0rO1TptGyrMbGMhjZIvAq3j2cndfcOYRi5IRdOdOOmAvg2j3oo8OYBYTPSfliJqxXH969ajpZoR097xDpBThZV8PQ1bpookKiRe4MaawZK01gULo/pSZB+KLanyZpaV5xM1+KRvyIV4rJhQm7wYx8S9xgk+nz0/TpCqghEcOfOCKf79Y8E/7d/mIFzKw0qA1AF5p8/09oVgCR06WVjXwiKV/ahCxNZwGaj4KYWNYgUgRl158OmNxyQJOK8ooAK4S89CngLFLJ9KmVJph5fJ7Nseoct+wPsY8m5bzGj1sT+BUsR54wIAD8sSQbxhC6qkb/roPU/OSOLWPlyv0Xi2DaRmH3XWPFnA+YAFDkFaOcggKuywAN9x2hyB6uYHp3yQdkXDaO7/BBJCE+hnFyYn2tgxlFBySM9dGpmpPtekpZeNHIZATmwSo0f20+3gDSH8/9/paZfguyl3xUbkRySgPPIJ0QfLxBgSWGB/qhYRw70JbKInuAMonisFZls5FaPzi1J9YFvSuE6SZYQno5G9C3hBDKbJG6ponXC0MtoMMxr+u5xPqWIliAezoe0VKbg+LEsuLgwHEnrjPCSznlnm2KMQYmnw6jaBMu7mKob+TUIcA9VjEk+OpV2/P4kG0NxJsCxsk1gPNTbqAvVR/yrnco7HtsGNB0fOA/ADF1LsULPyzFd81EwI/pDaUiHqvKm+oKV2nzenEtHMgq04gkdbSsj0W/Kgpg2FXh0e1Yn1WhbaOyqo8RWepoQD1Wwsd8VMHQDPPm+Mgg5SVmJ/M2+YrkyxZYnDpVPKpyLE0Vy+7TASmuYW/a2w/VRtRu5vsWRnWqqRUotr84xy5upyfvLYMFEUWuMrnQfoZIn0rtMh/J1SERiCaoI9Ao6UlEGDLE96aA1L1/aWg1fHWhFXKAMSzvTEgMtG0dWX4OySkGl
 bKS3V29M
 JX6a7hlR65JYCjJuM2itYbkORtskkgVRxi3wH/V4Vq+VG1hP9QyJTm3W5ZpGXDUwHMAGdzJYgBHCEbSrgIVX7uk9pq2iSs8EbZhvvhhUv2Kzcq1J7Cw2xr9CLjoU1ADdmQcWyaljFPRHYX8JxeY6Za3+k6ZVVhF4phM7oq7TyO3yPXLZjPp+LP4tamXz3vMg+OVlbnzHj1gTV2lMSwwwMUdv22Ej1tV+mn1tTYLCZy4JRtcyDCgQmwah6Pw1NjA5lQXzhV6XxOdwN7S4R8q6XEQzVKVK/IOXNzs4LJGHBe8ik+FmvuJ+c1sKYCtAGoCbeWwcD1WBFvsWlyjgxX5hoaiZfd+ODsWUdx/zKmK1WhWydodFvi1vS1JF+C5MHwO0dmAJXQAP9emJ3WGkZ1t3G1tSiBQADLk9Ftu3gVBT+8EzpPrW1+vWidOAMLRNdPa6Am3MTjsOKX/ErToKPAwqQoNURcnYQBteIZAXQVq7cJ3NgaT613/AEckBY/QBg/3bNvX+wzYvySjAN104BCNPRKsUfAlhWfugdV2eFT1pPPUxSU8CbsTQ6u6gu3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 17:26 +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> > Lorenzo asked if this change has visible userspace effect, so I
> > demonstrated that with the most obvious syscall. I'm sorry it's
> > not a hot path in your workload.
> 
> Just to clarify (my mail client highlights callouts like this...), I was
> asking Yury to actually mention the user-visible ABI changes here and
> explain why he's doing this change + how they were tested :)
> 
> Gregory, if you feel any of this is unreasonable do let me know! I will
> send you a nice HTML document with an apology in it ;)
> 

Set seems mostly fine, nodelist walks and operations can affect
allocator fastpath while things like hotplug events are holding
cpuset locks to update masks and such.

My initial spot of UAPI changes on syscalls and cgroups just has me
concerned there is more surface area subtly affected and I didn't
see any callouts for it specifically in the changelog so it makes me
think it's not well tested.

Might be good to test the linux-test-project uapi regression tests.

If those are good then it's probably fine.

-- 
~Gregory


