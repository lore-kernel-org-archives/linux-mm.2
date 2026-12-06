Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A444D606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lt0Y77vS
Received: by kanga.kvack.org (Postfix)
	id 97DD16B05B2; Sat,  5 Dec 2026 21:50:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92D256B05B3; Sat,  5 Dec 2026 21:50:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81BAB6B05B4; Sat,  5 Dec 2026 21:50:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 51DC66B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:50:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AEC61404C4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:50:49 +0000 (UTC)
X-FDA: 85512030618.04.5D483EB
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	by imf24.hostedemail.com (Postfix) with ESMTP id AD1C0180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:50:47 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lt0Y77vS;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.139 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796525448;
	b=g0J6rjVm1eoTC1pINoz5aVYaXQjzXPeh3JGYKpXNdqX0QxEGhyjAmLO5TBlgmkQZbeKoTl
	YjIvJ8F2VPY6spScYeT+7GRmHqrPYv+EAYeNbcfX5mV5fytRJG6lpXoINq2oUf+ut9LPc6
	puBlwpy/3YPp0AVYMawoHOjdG45ZWA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796525448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+CsMCAJoXu6hvRRx83n23/G/ITqANFS+hz/YgNGOiMQ=;
	b=0FXPeJCAc3h+DIw56ABYt0Nfvvzk7CJkCGhSO8K9yJqACZFJr+gqdZitx0MTb4+lakvQP0
	snZ/XBMcyju5e+l+FZ15jDesbskD1SXWWyoHVTeoLC5PtPTVVsExQ7tpDV02kXwqdAe4hD
	CKcF6J1p8tunVH0pwDTQ2CVGaM/ubRA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lt0Y77vS;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.139 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a3f0c460cso888168d50.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 18:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796525447; x=1797130247; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+CsMCAJoXu6hvRRx83n23/G/ITqANFS+hz/YgNGOiMQ=;
        b=lt0Y77vSpVPwSlKJolsrJLu/pbIEga79ZA5LEV6Mtq5x47SIhmIK987QYiGA9bJqsH
         Mb20+FpqgUZPImlbQCRwUkUTerJDyLErdBE7sLBTZAO2rPl5aT7zfZACE3vpuJJ7wk3K
         YAa+aDI0s7N+nwflhAaYYilJZtKIzEUjXA/mU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525447; x=1797130247;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+CsMCAJoXu6hvRRx83n23/G/ITqANFS+hz/YgNGOiMQ=;
        b=ttP+zHwygJs+z2x7Zye/57SqpGfKd2vQ58X2l5Dxlg6iaaZkoVMr8OMfCywCtRKfQ+
         jy5HLTNpGGPNSeusTXpl7sU1qvfxNZnxuSqw1iGIXDEhU7UEXMWFK/09fCo2xe/tmkwL
         TMpiRvrq9twIoXIwzFGtwoU/k7mQGJELCnx36z0gwXC/rFKYcDKC2TCV+q6XPtQh7jzh
         2pnrUpCG2llaibw91pOUFeSpIMNUxD74nZDLIyi0l1tBpdLFnOXog+9CQ8Gl0FhOP1Sj
         VLv+wlxb0j8vmbW+9FPVAXVMJjCWNjb9HWp2Ymxv2DBKPNpNMG6v+bFrSwy+dYNQ9HUg
         NNyA==
X-Forwarded-Encrypted: i=1; AL+hErGLh6S26B1E3Xe+0PcjRbKpoV7NvUCjIsahyXXnIacGs/dZYpMg/mtyBaOW+7EhYikAY3Y9NqMOXw==@kvack.org
X-Gm-Message-State: AB4q+uH5X+0MhsqogXEH0nRcMtifYF5L/9MepmDf8UBqQf1abkovJMDH
	N6zyd+tVM6vPLaIUiRiGHLOP8M7n8xWzQlHRtDaK2seMOZxdNw0gUNYD4udRp1Sa+lo=
X-Gm-Gg: AZFdTZcdPRiFQvSLnxC16bIm9JMI5GhZxCZE57uHN8GT0Zrdqn6RftQImiBZRqgtZCD
	8dgG8CS1oI3wv5F65Giofkm1CIY6GwhywIa3M3/o+iOJbhNrFcdPgu/AxBmd4zifE8UiOghxWyN
	1eGTraf3VKdelcO1VXhBzBamxgjeFNCI78gzW3A5s/GmMmS/ZrE9FqKeLz5BX6K0jEXru8uHsZ8
	MelSuRkxRHjQFAjMEv79e4YWvu+8U2qWHhYWDoTJ/4K3O1O23PJuNtOatjPAOETR5CmparwRQ1H
	AkFV+El0yqQiRIbB4DY+sb1+8B3tWGEKoavGEqIO7399Q7KG0xnRFbFfvzbTQCfTKIjknQm3TlT
	7p0DuwHTjaILq5J6PMl/gQNRjhqS1104h0N0sMxrYJg9RJfpConCrPkCxmJkrn3hvgBPjT09LaT
	qVyWPj9X6G1K+YmnE+PbdeOweKvWqVdyKHXfAH6lwh2/col7J101qUIlCMxbqeJBdlJlhHm4OLl
	22UZgR43WexGqfMqdgZc2udBsbonaUd2nmdxLKdswn8hmUjpMgCyBQWNsEEnj8ECG3OMionT1ST
	FNhw9t4xcxHLf/y1vrdGmRspKDLgck1lowbZZGDuf49igFNIntOs+ZtSfJCZ02tB/IrOo4nbQO4
	8/BR5kuawnIi/tibpxYRvsHH/3B8echUXumoxkSZqIH23S6ggzFzxYbAupy3YTcji+Be43gBMhj
	C0i2CIFCuCr1WS3oGRWUkHf/DoyssC4f446ASgfUOeLTMznVt7yEHevgE1uEOq/L6rk3hgp0fnm
	TsFCOT2ZLETOVbltKEe5thDvSwtm+CBsKNyl34xuaCq
X-Received: by 2002:a05:690c:3501:b0:8b4:ce75:d141 with SMTP id 00721157ae682-8b660da140fmr24118987b3.57.1796525446770;
        Sat, 05 Dec 2026 18:50:46 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm28177227b3.0.2026.12.05.18.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:50:45 -0800 (PST)
Date: Sat, 05 Dec 2026 18:50:43 -0800
From: Chris Down <chris@chrisdown.name>
To: Zhu Yanjun <yanjun.zhu@linux.dev>
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Pratyush Yadav <pratyush@kernel.org>, Tarun Sahu <tarunsahu@google.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>, David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>, "Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Praveen Kumar <kpraveen.lkml@gmail.com>, Sagi Shahar <sagis@google.com>,
	Vipin Sharma <vipinsh@google.com>, Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <8015da3a-3f7e-4945-a26b-240df4a960e4@linux.dev>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name>
	<8015da3a-3f7e-4945-a26b-240df4a960e4@linux.dev>
Message-ID: <axTNg2I4HQ0QUmOm@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: rb3m3p6mbxhw5gpnnwcr3khbzbukz34t
X-Rspam-User:
X-Rspamd-Queue-Id: AD1C0180003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796525447-803412
X-HE-Meta: U2FsdGVkX186LV0n08Ac2BCBsTEqpvlfdBwudE0zT1Oz1NTlTHV1NJWsBcv7g3MqZS30z5Du9V7EP4lhO2DaFiJiXHCOJmtNm8Oxzdtq0OCrrGLK+lZBDU2jbrtn2O0LBv2/6/QoGeQ+ppuUkf/UZUMis/YazTUpIyzOTrLrptqNy3qmNfDLif199//MURd9ANEDDuQNE89kDEVa2F7VldkurLky9ttQeTf8TQFYwKsUgMBwaopHjZ4QEZ9CC6qMdePvQd7YedeNwuUSY+Oq3wCccU97vz5gCuCn7aK8faALGpR5CRYLsHVJWxhAxbK8dr5oFF7YhYTor/0ajj5/TBcjyj9yE3lioa3X+4P9tIVgV+0+QskemWMT8rBGumzr+HBFeAyHxLME0AFT8dt7wM2Go9Htq+ikyt1z+jd0QJLarSC1NiaKAf7phb2uIkWkif1aSVESX/megleG69f4UDMeGy1It4QAYMw7MCcSmR3HkeXj6KK69AA8FQCIxGbt8DmGXsZ5SFLE84u0tBj0GwnB1SnpX5At/a4H9Trm9T+FEy0EWRaCsM6mK89whjJt4brkafXRWywSc/Tz4kUsGRUV1FRDUr6t6c+zS/kVVjryDD0T5fK9oc8rG/wnMtSCCOILF7xBcAcbfvqsbTlLu4rtgB5ZUYr0k/XYX5/6cXeuSCi46FWUlxdzS5KRjRSQqUBQjstY2+A7q/88a/bGHGzP7OgxnXFE+yPt/UwKRwdpqlHj7wFKyn94rysctck+IjhrzGcbKcsKf2TeBwi84uMHNqKQQRcYBWUbjamrpjTHQyQjWefjkLeiYfHF319YfcEecHxuf8ycphe4WP5Ey1Z/G5kSoZUybutiUdG32aATHWB9+ZMP83F4hI7t51e2jhlNARzqJApmCYKHbeayNJupwXmVNQEKcpv58x1uoxLenkORAJFDozi4Jtlh8VWEjYoA/fhEDEnyWBtMyBq
 o9ObLdIh
 qTfFc2XKKcm2uma1pGSn481kyJvMiLS65yS7ENGRZB11Jyb8ZHTt+WE+aVS024hJA+JOhHSkgLPLIooAkQ1EHRsY/GLAnF6IuRDXq4LqX0u5Sy6dKcgqNI+ajlJCqosnVQ0RuIRV7fo7VUw0EUZ36HDltIluo8VRk2jLj1wMUJwZeOoh0n49m8jd4gi7SgUlSHDncIfl8PRtZTiurf1cdXVFzAnXF5pXvYGtovqlIVeHc8IhlvX7M36ivTqo5tG/CoXrqQ07EDNsPn6/Kvp7RV5knv67Cx2fY6eP+GPT5dv41z/g0mHJ5b54xPowawXAFUQA0lIn2kEryEBA8mAZHSsDXqy5XkLnS2yglOiGqLkQhfb/iqnGDIRhuMVqhO9VUlA//Our3TSUMtijCbMi0w2G8qKvDWVcKCnJrtZ6ggdOMYPPOP37vJkSg5tponvefMjjrLfLz0q3RYp+DvkRHbNxvirC66qp63RORpO1LhTMDnkWdOQI5LA9N47fY48LqQbMEzjWB2NIGvcsiN2MVifABdzEp05vV7EP9okac0yWRYLIJXbWsvd5qug9QvrpN72/S/LPNNoUYaxDZ1vVAvtm0Cw2s1c6LFJ4effflnBBiEDMScPo2wEvxu1Pw/jz9BpQluT6yKhnBLDa4HD82xBQ//1wwFPD4tOx/Sf++vdKM2w7yLs6oMgWrl/jagfa9B2tXy9LFOwsrIbslpL+oLEActC7gKK7NFLrc7Wr0494OnCz7god9NtwbMhIOJVg6P2mc2nWK5VRWbFYgz1RbGVsZb8LXOOB50ZxEc1bNRcQyzGo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yanjun,

Zhu Yanjun writes:
>Is the main concern that a large KHO bootmem reservation reduces the
>amount of memory available for unmovable allocations, potentially
>causing allocation failures or memory pressure during normal host operation?
>
>Or are there other concerns, such as memory fragmentation, NUMA
>constraints, or the overall memory footprint?

It's the former. And the hosts are relatively uninteresting, they have one
NUMA node and no real fragmentation to speak of.

In July we rolled out a 7.1-based kernel with KHO on by default. On 64GiB
hosts booted with hugetlb_cma=6G, reserved memory went from about 1.4GiB to
about 30.7GiB, so close to half of the host could only take movable
allocations. Page allocation failure warnings went up several times over,
so as you can imagine we turned it off again quite swiftly.

I looked at a few and found a mix of symptoms. Some have memory stranded in
CMA. Some others are plain exhaustion on hosts deep in swap, which doesn't
prove that KHO alone caused it, but it's significantly elevated on
KHO-enabled hosts. So I can't yet say how much was memory stuck free in CMA
and how much was lost capacity, but it's certainly KHO-adjacent.

>I'm trying to understand whether the issue is primarily the amount of
>physically reserved memory, or rather the restrictions on how that
>memory can be used by the running kernel.

Both really, since the restriction hurts in proportion to the size.
__rmqueue() only prefers CMA for movable allocations when more than half of
the zone's free memory is CMA, and nothing moves them into CMA later, so
unmovable allocations can fail with CMA still free. That's what Tarun's RFC
[0] is about.

As for the size, we previously counted reservations more than once, which
Mike's fixes (thanks!) address. CMA areas are counted too, though, so even
with Mike's fixes hugetlb_cma=1G ends up taking bootmem from 516MiB to
2564MiB on an 8GiB host. I'll post an RFC soon to leave hugetlb_cma out of
the sizing. In my tests that semes to significantly improve things.

Thanks,

Chris

[0]: https://lore.kernel.org/r/9huzfqwent4i.fsf@tarunix.c.googlers.com

