Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEEBB606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwNVBEN6
Received: by kanga.kvack.org (Postfix)
	id C2EAD6B05B2; Tue, 29 Dec 2026 06:44:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE0036B05B3; Tue, 29 Dec 2026 06:44:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA7876B05B4; Tue, 29 Dec 2026 06:44:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7A87D6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:44:01 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E2B55A08EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:44:00 +0000 (UTC)
X-FDA: 85596836640.01.D76277B
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1A9AC2000C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:43:58 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EwNVBEN6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.215.177 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798544639;
	b=sVkrF2+WQ3omcZiSYNATlOgH0QQK22qltILjmmpxxn/g9wsIeBnJsnFl74xOmy+PwGDTqx
	+eb7TFZv1+/QSm/3ncDWlRVVTGzY9VgQFZoLxRhzvb66FRtT5QQtZCJi5DKPhE/42hFu6W
	Djy6wdkPTWX9JN/RGuATpem+MvWDdik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798544639;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yGTFIDt3eak78oDWNAMvbqsAIQkkUq0GvFbFGoD3n9w=;
	b=mKqwWD8FY73iXdRThXCr0P23+CzrBE/a3cCKuAammXTLtek/1jXzaGIx9qHdRrRhq9dJD7
	dFBqspcTqrrcRhZ27aE13rad8S7yfM1dj04WIN0t3Vamo8mwCTS1osxRxcfl019OD/K7VN
	WGtsb7aLmHkk1t+CBupK9tnQbg7MP0U=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EwNVBEN6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.215.177 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso2218182a12.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544638; x=1799149438; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGTFIDt3eak78oDWNAMvbqsAIQkkUq0GvFbFGoD3n9w=;
        b=EwNVBEN6obrGD2Cze1vypsBgdwafWZrN8L278hPPBjD+yLe8726b3K8rSiddkaDVmg
         WRTRmhWr2auMUhTbVnrh9mtiYYzV/J2rj7IAKxzs5L//dxnirk2Z+pwwkQn/oyNcFAS1
         XmpVBnIe8UNfpaswoReyJ1Sfq26sZZo/OspFVgW/UQW3V5JolCEdGUHpekdYic9A82yF
         YRi7X1ANTU8aJa0yKMRe9//lSbhYbwHIZrNcu77OYwwQRD8sT0OOGwtyAOG/tVMpo1n9
         HwV/fq7R49XO0kmgTy+IgEVgZrFCN+3Ve21+gdF8h0z+1Ef0vNDjHfVpA+/dtmZeQZjp
         Rsrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544638; x=1799149438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yGTFIDt3eak78oDWNAMvbqsAIQkkUq0GvFbFGoD3n9w=;
        b=rQIrqIHY+DeD92uaJVn7xXyvUuMJn2OjBDrpyUlOplN/PxyD03VQqYCk7QQebzjkzj
         7fBLr2+zy6DFXZpliBNiztsRynrtlO31sJXivPOVixtLOhy4XOOceY3h25J+xQiqe11b
         DVBmgSil4F9gkTeaQhgfAiaS6hrvnmxZDxcDd/J8js9SDXiglUDNYj6URQNw0jRVG5AH
         m5nPVEXr41WbN7SvYtUvRZUrF5oGW5mrfsAkzu+pOs3GqgMzLdekVy2WC98Io20JS+xr
         lHyytjvi86zmH+GH6wW1vAck4eaM3mIgko4qEIm0LkbvJlcEgomakwbrzLpmPLk7oolr
         +vwQ==
X-Forwarded-Encrypted: i=1; AL+hErGKs3tIayNLaUrcrKEVT1Di2JY7NJa8mbWCEXdmLJ8NVBenrzfis4w5jjwe67cjrHbUqVxI38MnOw==@kvack.org
X-Gm-Message-State: AB4q+uFgR9dHJ53QM1XTB5o4ldhfqRDeC1kMhSiSpzY9H8TvE6gff6Vc
	IFr1jXlpHAhcJXdve01hXkedyGSu5Nwo80dOJAYne2svjORcRTKYzgZC
X-Gm-Gg: AZFdTZd9e6mtb1PcuTj7uFPDeRg7UEkVtMPdGl1mvoihdwNCELg7Ogp7pLFlNwrZDZA
	dvvEQ6q6HlOt//yisd+jJYF0s9ebRM7FNTA3G8ajiXpivmLWcNO5qev/OsVh+kQBjRBXvGxMPvz
	FhUBjbkLWtiW8bgvAXpwDWCHYEZudJioQyuDMfg/OZBR8U61QPBmNS+Ek7+VB9XNQsimnHwe0aK
	4091XX0j5p6YsmvOAJXfGF6PJtgzq7sv79sPA0WfSNMLyeEnT226lNcoFv5tNbc9bxEFZAb7sb0
	+z5fqS4/0mXfoceAEs9bmAK8ucLp2DE7UQZ1+o5PSE0+VFV4rc1CQoSlNVaWmIyuYW7B8j8sqRY
	JvYopKcQE3sBHzQC/iPMlRukjJd/NOzIndG8TNH6Mzxp++BEMrmxxAaaEpsAR2c0ekFJswYat1K
	yzEytjvzZ/n98pEYYNFkwZQtNWKzraCjV1c7ZPEFoAvxnG+YbuwUZ+hX04vVlpPxGumk6+qo8e+
	epWorojNzrXuWodA/AJVI6CJtzacAKZcFpAAU6Di0gNLiCdNvXqSJ+XWP2fmJ6ZNPp4b2m2q9Qw
	EhnTc/3qf7keIh/nRjX2P1yiv0GdLpFJD/ZO4gyq2WWXWQMbZKJqMuGfSyQ1L7rh6Nig8MXPnrp
	aGyRXDn5A6b3dW3W08LYfRTBbY72yocoV/kCyLvkVGblOwlUHQM+MzzfRZzarirUP/rvhM+/VLN
	H5ld3l5HQ0JuwumRHNLh7N3vfQV4ceDtOICapsU8EsIu7LNBX/oScO5oQp
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr16915887a91.43.1798544637459;
        Tue, 29 Dec 2026 03:43:57 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm10491704a91.12.2026.12.29.03.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:56 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Tue, 29 Dec 2026 19:43:48 +0800
Message-ID: <20261229114348.262919-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com> <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com> <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com> <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kwmyepdtoajy68jwf1q416am6tbg6iib
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1A9AC2000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1798544638-578334
X-HE-Meta: U2FsdGVkX1+7QSjEsoGQZdHVhKkVNgWsMqr5cNQGQUHDWG1Djxq2VPRrwiul5TH7FeuNBeenJHfTbndcXwhWeiXxa+DbdmkD5Q2L1iL/gEpege/eBerO4M2JgT/0Cubg3Iz9ilrsBCZWIzbOZc75Bo2NwY4taqsxLXhrIn4mmntsVXTzTSoQBVycZ5JJ10+a6+zTmduUvMuhg9qY+kirj42P5vspJNfUa0CTC+szefHceq7V4y/BIUziCraTZQxViRUPu4EgEEmOBdNLe1NfbScdA9vrC0DbOSp4FzrCcIyYk5M8Ml1NuQ6Qjz9d57ekSIek5AI87jU5yakWJykKcAP7qhBdInh9TwnFfJXMl/dJhDnpmU3gxSUrjAz58Az6weQAd54MxMBE5Wub+vxOgjz0dssCCxkXbaJDXcZTTcVHyirtRJsFt9425XyLi6rk/3Ofispb5hgQitAgXNWozhOPfoGYFZ2Z6N+E8RxGHEaEJoRA86x868GxTmXtblYsBTkALdXe0B1jrFyMGIT1V/OCXzgmA1z0sZdrdzFBpQo1z411Gijx860u4FE0QWfjNEe6hSqEIOmWuX29zPTe9KsGJRPt0ATK1drM+tAaXyWTIoE0+aadDjvaIzqxoPVadTTynOI6GAJVYsRf1hXJ8GyodrOXAWVQ0x54IbYflD3Q8EEUAMy9ZKfEHuoWoEycdVf3GWzdmTQDaz6M60wVbnOswkfwmxYPV8K5pW/tDAWYqv3h6ou7bd7b6uMgaY2RJkljWfz2G2LztnfyiYbdwKquQ/Q+AXgB0XDi/k76q+mnbY2A4iCIEu5pxVVKGmB6hXhZYtITkXzM7DYMMxYXBhrRdN+iMSE2505wzayRzpF704pPtGOlFpM9nv0jY9ESI4nNxwGnFltJQ232ZXx4PLlvJPLAnWJDWArGMtbJ1MAfdB+jNeYY85XNYslayq67S9JWbki47kp2xw98tTk
 2ioyDGi3
 JTM1Mt1oK3+cjf+rMH0uG2hPHD4d2QLxLwvfbCfutCUURekuMaP4dvTnsVTsgGrwsro6MWirwMBMV3/sLNHlmhBzgQzIaarZeCi2+RZNgcBXhFz1EXKATORBj3w0JvLn/bBFvl6xrFchbQfFuUNrpONf0Sdd/vM10M0XKX0hy/5ulY6hGl7mfpiy3uQxPjtdBw9pPe6tyfTtI2lj3UwmYvXVV8+eSMuQUDUJX+rdORV6Ps58jRiYUlbrIeYzdJvG1siIhHgPvOmYjrx4zdLW+x/3HO7aBQKAZCLEV0uUSdNqq+GNGeWOdOUiM56nVicb7EVS1CeLgcMjd8vls7Z9Y4c1h3ezUMqy3+GSOxbVyRI4WTaT6UCR20kLzAtwiCMzVgY+td1tloDB3oIGejmn1uv2opNXpvhQPRWuwJHqbzPuR05ORA912Uta2gmKqk/hQhiLCGtqaSNZ9qIrBpBL3LrtF0PPZ1GEqZE5oXbcPCeD49RevfisSAoGW/JxyfRmFnX0GlSNJWvgat2hHTzF0kXhOv/GQw0JIY7EycxSRs1S+5TfWl3nzI/n3t/W5OzP9iQGsS8DtsI2XGnTqlrYizgTpnKf6ylJbu3pGev4ljIt32ZUvZCJVUh2+LpY0uFiGCeIuOK83zIy0L3Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry, hi Rik,

On Tue, 29 Dec 2026, Barry Song wrote:
> That might be another reason why we want to use sc->priority == 0?
> as kswapd won't get to priority 0

Agreed, I'll do that in v2. It needs no check for kswapd, and it's enough:
with MGLRU, 4 vCPUs on one host CPU and 100 ms time slices, 15 of 15 KVM
guests panicked without patch 1, 0 of 15 with waiting only at priority 0,
and 0 of 15 with waiting from priority 2.

It costs a bit more than priority 2, because reclaim keeps scanning contended
folios at priorities 2 and 1. With 3 ms slices, the same test took 15% more
CPU time (95% confidence interval 13-17%, 130 pairs), which is still 13% less
than without the patch. Rik, is that OK with you?

> the fix might introduce a regression in workloads where rmap
> lock contention is rare

I couldn't find one in CPU time. With priority 0, it was 1.00 (0.98-1.03) of
the unpatched kernel without huge pages, and 1.00 (0.99-1.01) when switching
between 20 apps on zram, in 166 shuffled blocks each. The run time with the
apps was 1.10 (1.02-1.18), but that comes from a few very slow runs. The
median was 1.02, and reclaim never waited for the lock in any of them.

Rik van Riel wrote:
> The rwc->try_lock field also controls whether page
> reclaim waits on the mapping->i_mmap_rwsem(), which
> could conceivably be held by some task waiting on
> kswapd?

I looked for one, with mmap, munmap, mremap, truncate, fork and shmem huge
pages under memory pressure. The lock was taken 22 million times, and nobody
who held it waited for kswapd or entered direct reclaim. That's no proof. But
with priority 0 the patch doesn't make kswapd wait there. try_to_unmap()
already does, with or without the patch.

> Speaking of rare, how often do we reach priority 2, anyway?

Share of direct reclaims that got there, with 4 vCPUs on 4 host CPUs:

                                       MGLRU   classic LRU
  reading a disk larger than RAM        2.0%      1.5%
  a program slightly larger than RAM    2.6%      0.6%
  both at once                          0.3%     11.8%

Barry is right about the rate-limited memcg stats. In a second run of the last
test, the classic LRU got to priority 2 in 12.9% of direct reclaims, and in
1.9% when I flushed the stats every time.

Barry Song wrote:
> I suspect it would be even more problematic with CLRU?

It panics less: 2 of 15 without patch 1, and 0 of 15 with it. This is all on
mainline from 23 December (19ccdec18fd3).

> such an extreme case, where almost all reclaimable
> folios belong to a single anonymous VMA, the scheduling time
> slice is artificially extended, and all vCPUs are pinned to a
> single host CPU.

It doesn't need all of that. With 12 guests sharing 4 host CPUs and normal time
slices, 9 of 30 panicked without patch 1. With processes forked from one
parent, which share the anon_vma lock, it was 17 of 30. Waiting from priority
2, it was 0 and 1 of 30. I haven't run that with priority 0 yet. Unrelated
processes never panicked, even on one host CPU.

Negative results:

- Patch 1 doesn't stop every early OOM. The one guest above panicked with
  almost all swap free. I repeated that test and got no more, so it's 1 of 414
  waiting from priority 2, and 31 of 54 without the patch.
- With a mapped file larger than RAM and the classic LRU, guests can panic
  within seconds, with or without the patch: 10 of 100 without it, 4 of 100
  with priority 0, 6 of 100 with priority 2, and 0 of 100 with v1. That's a
  separate bug: reclaim keeps putting the same locked folio back at the tail.
  Xiang Liu's "mm: vmscan: do not rotate locked folios to the LRU tail" fixes
  it: 0 of 224 guests panicked with the same check, and 15 of 226 without. I
  don't know why v1 does better.
- A kernel build with 1 GB of RAM and the classic LRU ran out of memory in 8
  of 39 runs with patch 1 waiting from priority 2, and in 4 of 38 without
  patch 1, which may be chance. With exact instead of rate-limited memcg
  stats, it was 0 of 41, so the rate limiting is the likely cause.
- I'm setting up Android in a VM, but I have no numbers from it yet. I haven't
  tried real hardware or large machines.

Matthias

