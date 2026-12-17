Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4408E606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 19:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csoxA8yg
Received: by kanga.kvack.org (Postfix)
	id 489436B05FC; Thu, 17 Dec 2026 14:03:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45EE16B05FD; Thu, 17 Dec 2026 14:03:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39C7A6B05FE; Thu, 17 Dec 2026 14:03:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 128346B05FC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:03:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 958C51C3B5B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:03:05 +0000 (UTC)
X-FDA: 85554397530.17.E2E8189
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by imf27.hostedemail.com (Postfix) with ESMTP id AADF040003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:03:03 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=csoxA8yg;
	spf=pass (imf27.hostedemail.com: domain of 35TEkawkKCDopWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=35TEkawkKCDopWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797534183;
	b=Y/9wGJBc/JoMJIyQUmNw4gP26NP4TBvoumJ8PxtcUotjhCq0vKrXL6/wq6TBSjA8qzfFCH
	K2Zo65NUBTAHVg7edxr3LjNQhsHVlEOzwOsG1nmxNWG9egGviL5AjUHKjpA2DZ+A/p8kbB
	MgEcKS5hb3Xuvp58UuZQOAGQi8LQxyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797534183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
	b=1jt7bPRvUTHYzrGtXBo5rLYyzzBjUAW4RKBjNICiwifKq39t++kssEVa3xOBqzgHNDw2ey
	xb42kaJ6lvyMpX3bjgUhmWj8ENhp/rXUbl1SxE5I3APxZOp8gUsoa9LWLBHPzboy/tV9kb
	cUFgPj6QoKHRrgUVKvG5MvECqALPrGk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=csoxA8yg;
	spf=pass (imf27.hostedemail.com: domain of 35TEkawkKCDopWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com designates 209.85.208.72 as permitted sender) smtp.mailfrom=35TEkawkKCDopWnqjoWdqckkcha.Ykihejqt-iigrWYg.knc@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6c69c71b515so1213112a12.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534182; x=1798138982; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
        b=csoxA8ygcsKoYkLPGOykRAiP7zwJrGWY2LfrENJoubdZ6czwZFld2Kuw4Ryt03Jkkj
         drSvdclwBqh4vbhfG488wktwP47wu/AJtW9SJGu1jh3Kms7somSOpuutTuMJGPm+Vs8z
         LhlWwCCQChAQuKpYkmhBVUYz6WpBy3AUmJ7RTP935SGgLtCSonr4LFQxefFWk+30Ntuo
         dPwm2/m+LJhGZuqIxm6m4fr30UdbCSmwIiwgDLJgGIyetWpREBeCDI6RsuablxW57tmN
         ryfcTVfxTDCj0+ks0BJeQh+uyWbF/6gp67vOwumgUC8C6SRGmkLU1qhAWTMNWgf5+vwn
         GMQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534182; x=1798138982;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
        b=RfztQ7tX4xy3gVg3G0KbRje34TvnxwwMUXqlEjiBqTP2Lu+A+HWPpnpAlSGezZ0Vyb
         Oc9s0PKSBemBHzrkh/PQfvxfS7p/SDQoiH3Y8ZUIJSzrZqtMkwoC5HpEVq7JMa+9LP4l
         NNlu1pvYYGUMaZTgb26JBsHka8Zr2Qsi+1N3a0xD4KAOdVmO/RHWKOC3LikhqA8ypoqZ
         MKFjzx/R9AbL18WUGjQiB7zWjuE35pReaNYgoGrE7r/3yB0zRDTz4/56mn+BtyQuDJUp
         SCQioPwFagM8eR3tuVehdi80Dvp4IO4Z9H87L+YGde0TtU6Dgk0RnBEnFnGPS6uMMk3U
         hL3Q==
X-Gm-Message-State: AB4q+uFFnzhKUPK+Lz2o+7Uqw6wXpPH3/gAA70f/XRpOaXdh8B3GjC0y
	bYbGUrqVJPoiIdkePTzgfGZnWJiNWHelmWBngf8Xys8uWaL54AQaz+ZRqYvp/kNXSW1C/7tELq3
	5L2q2X1ndMlbkWUgOwg==
X-Received: from edfg4-n2.prod.google.com ([2002:a05:6402:a244:20b0:6cc:60a1:19f6])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:2747:b0:6c6:292f:53d2 with SMTP id 4fb4d7f45d1cf-6cb35f2aa4fmr1752137a12.26.1797534181973;
 Thu, 17 Dec 2026 11:03:01 -0800 (PST)
Date: Thu, 17 Dec 2026 19:03:01 +0000
In-Reply-To: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
 <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Message-ID: <9huzecbfu3ve.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Jin Jo <jinjooo0321@gmail.com>, david@kernel.org
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ukc1bhafeo4yjy7ds6kyd1rmxjfyxgsc
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AADF040003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797534183-75313
X-HE-Meta: U2FsdGVkX1/k4p+pTuYRVe5agWIbRuqJjHFZBsuO9HyvVICsDHm2GNhZBKvrixQdkwnAj9VZcTycRPsWxiu+gNXsq7aEkPacYzr1SAXHm4Xbnednl77/XU410zOEKCSVG5m26jMJ7skNYqbcyEhrta2ccM5VeVWFt2n6UEsVaIt44G6rgaxMUcRR/zmL3ovJtRQcqHi9s64iDYzmn2ZKfCv1JEqwFIgcDpX0ASwWsduSedT3kdpeVLZGgIuxFWU1XecVvaiGWwPulSrdiHT1T1tZy3TtNWb6lqPQiZOkzIYnXNcKJya9XYiezasWDNTsqKuOw9JCRsL9FTa4pXF+Wvmfv2lTlI1rO9d2Sgi9l0nj5cPYzeEM+8LGCLJbqlUn6oiw8641J4I5TK/qRc+I5+N96l/Cofpv5ZhmHT/367VGcxV63lJRKumKjP4ZoLAfYoO71diRheFJ2SVQdEwKp9Qq7Th4Cp8JI7YYumPEXNil4ghSv4ExIEICeTl+hO4ZmGuBKb857gY/nPyg0EENOkhAady+UMtokdHezYUv6iB+8NbeOswAoNPBAnVTVppJfE9lLrcyAmVKuIcKpqgwu/QKKGE5u4gSRARgacKgqVLNMx7ztXDYswvuRazgrkK5eMjTaiDeQp01ollkGX6VnF6W0QsUSAvhXc2CcqRBvOHsTPM1mTsAnTHEk/0FCk6WfPezG+uD/xmohFH5KAijyN8r/eMGGBNDdQ2lqOH/yVrxqXE30fojZqJYgiTxEtPwEyzImTkzopTjHmJRJrkZ+Yumi67/EkT23tXHMY5sbnQU6Ps7JQoJ85MUV4Et2mCOn6Y6k9IG5LYOgeFy5ee4BjqhMfYwILT7xzlh/APEKgiET0gP4NGJg+43b7r2ig88LzV/Xa91e+tdH9VpnpGaqdIDgx5u9QCDwj4ihcqSuLlGAMnHgxliVX8owTWbxQrnRIVBctOho4qUduEjbVN
 mGGn5k9W
 Qy+PkFoVwtbF5b80zOhMZFXYjrzXXVxkFEpFd9Ez7ZRHm6cFJeCwsCPd3KRtd8ZjIM4eIGpkzCpTEMWvaDuiURgsUO+0EI6iuERXdUtkul/Eak0gWuQvvH4XWNJeWGn7o1fKz+EQA8X0dX8dbZvDdjGftyFyZbOtQmjUXP6nQBqzXNsedjkmfHjov63VOlm8IXzWx/naXlXnSvKBo5656gW7wxvCB9A2Ry+A6POH3+muTfExuQfnIn9rEmw+KcQMfI9kxjHtBFskJdsjQ0MHiF5zIkfEndqXwPlk/GHkLMfaESpKj6W8qCwWJy5kfEBHe6XfDapOtB6CaGAc7HaI/uqFtadhjZDVs+fh7DwkNzryQH8+RdoEx+Cb/O6CVVmpnPYZYVDF4rt6sf6hfSFpaZIu49jmX7UZ+e27Pi1+rEjFnl9Vz6Y0/1X6+mA03zamxFOZl8oIqdaHFADznl80ZeF2+q41Vsz09gV0ACoPmW733NkLcfOuLXyO60UXCdZ26ajannGt+UGuiliD8QtC/84asCwnvE7PXEBNtK9cxLOJN2Pifz1U/DOnid/HdzV9fn0TRKnIkQWRRlZQgAgAzmRo4J8YF0cJp7mKb650bwB0pSdAWpHID6AktHzblf+XALre0M1RtgCrdUdbJZkxzDE5dl899DrVyl7OvfZw85dxSp6shwDURFcV6FcZO9PnYkxDA4Mmq6rhvgMbI54nnB4TFcoDHvDe/8lFIyaXZXRwue+uJw5kwebpUv6PwIAKCSF1KEoPn1ELP0J9mO2O+Nj3kemNa0lFtjOKOry0M4LErYL9dKRLLsotLbzjLTSod35J9AzghX8qZiepHaJJHhkrsWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jin Jo <jinjooo0321@gmail.com> writes:

> Hi David,
>
>
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
>
> This does not appear to be specific to CMA.
>
> A similar issue was reproduced on an unmodified v7.4-rc7
> kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
> node, movablecore=1G, no swap and THP disabled).
>
> After anonymous allocations fell back to ZONE_NORMAL, the
> initial allocations in ZONE_MOVABLE were released. Memory
> pressure was then induced through page table allocations.

Sorry for the late replies. I am on leave and only checking mail
occasionally in my spare time.

Thanks Jin for reproducing the ZONE_MOVABLE case.
Here is my $2 cents on this:

OOM case is indeed the same underlying problem for both
ZONE_MOVABLE and MIGRATE_CMA, just reached in slightly different ways:

Movable allocations always try ZONE_MOVABLE first and only spill into
ZONE_NORMAL once ZONE_MOVABLE is full. Once ZONE_MOVABLE is freed
or when a user (perhaps via automated memory manager which observes
low-memory counters) hot-plugs new memory into ZONE_MOVABLE on a
running system expecting to increase the system memory. But movable
pages that already reside in ZONE_NORMAL stay there because there is
no path to migrate them to ZONE_MOVABLE. So subsequent unmovable
allocations can still hit OOM even with plenty of free
ZONE_MOVABLE. New movable allocation will land in FREE ZONE_MOVABLE
so Pressure on CMA will be released for MOVABLE allocation.

With MIGRATE_CMA, Having ZONE_MOVABLE, the OOM problem is completely
due to above issue. CMA must be last resort for movable page
migration. But if there is no ZONE_MOVABLE (mostly case) available
or it is full, then we must rely on CMA for migration.

>
> All three runs hit OOM during an order-0 page table allocation.
> The last complete samples before OOM showed:
>
>  - ZONE_NORMAL free:               2-3 MiB
>  - ZONE_MOVABLE free:          953-966 MiB
>  - Tracked anon in ZONE_NORMAL:  ~500 MiB
>
> No migration of the tracked anonymous pages to ZONE_MOVABLE
> was observed via /proc/self/pagemap.
>
> Georgi recently proposed an RFC [1] addressing a similar zone
> imbalance after memory hotplug. The above reproduces a similar
> imbalance without memory hotplug.
>
> [1] https://lore.kernel.org/linux-mm/20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com/
>
I agree to David, This is Core MM migration issue should not depend on
something (like DAMON) which is default N and not everybody uses it.

~Tarun

> Thanks,
> Jin Jo
>
>
>
> On Mon, 07 Dec 2026 10:36:42 +0100, "David Hildenbrand (Arm)"
> <david@kernel.org> wrote:
>> On 12/3/26 18:58, tarunsahu@google.com wrote:
>> >
>> > Hi all,
>>
>> Hi,
>>
>> >
>> > I would like to start a discussion on whether migration of movable
>> > memory to CMA area support is useful for others or not.
>>
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
>>
>> --
>> Cheers,
>>
>> David

