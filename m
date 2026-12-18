Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C4B5606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 15:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUbEn6y+
Received: by kanga.kvack.org (Postfix)
	id D43696B05D6; Fri, 18 Dec 2026 10:56:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1AD86B05D7; Fri, 18 Dec 2026 10:56:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C57746B05D8; Fri, 18 Dec 2026 10:56:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9C3EB6B05D6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:56:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2A156A085B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:56:53 +0000 (UTC)
X-FDA: 85557557106.16.170D0BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 39492180006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:56:51 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUbEn6y+;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797609411;
	b=4fSbxnsoM9T/L4/mAxfIMmMmkNs7rfHBtoKJpVPdG5WqItURQLGRGs4P9QmW5M6Ti2sVBg
	gSlzg+WmhSHM4T5cXbUSreAkTSmAMnfUoBXojK1dYpUsTFXpaqKKOXJEDaacVFPB/MeCPO
	/iWxyVK1ZWblZpGnvCDx4DvF8UnG6LE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797609411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TVKNwvLLCnHCDuYYMps88oIAMKLoTQWv9w4i/pKUUwo=;
	b=Pc+2Pggyf4X/HI3sYcBw3EjkRkMJQOJKYsEfOSSFyNuGjiwObZp/4DyCFU7/hAREjG/XnW
	lDABdRKWaAvZlKOYwJexZOewD3xbln1j2awhZ09MSb3WXDd2XXbmJ2zR2jETLRwaOL9y1a
	0wPiHXurM+8NX6MMkfX1DLZ8K3joMYs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUbEn6y+;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B8AF416B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:56:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FED71F000DE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609410;
	bh=TVKNwvLLCnHCDuYYMps88oIAMKLoTQWv9w4i/pKUUwo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cUbEn6y+nu8fb3aY7ThTy0UW+nHHhd+OsebcNXxKMinNMgcnFl48J5pFfJ/QsPJA5
	 byjfyIrxRBrGeQscLKTQ6+nGemC57g5XuSI+T2ZhN0Fssm74dr85uK2faLqedKe6g9
	 f4PwmxxaknnFyRG3eYFsY8tKbcp+o2o1lqSKUT3xkNReyYg3Zc1VxHcGJJG1UQgAWj
	 CvJZXWKFirv0J9zKeoJz8FFj+HhuXXUZgdj8OFb/ebhdSWHuaXXk584CHI5i2lxp9K
	 cQ5f6VF700pD/c89izMr/3Sgr9URECJX6isxWgUdaK50TCYvtPafo3XMugPExS2OdT
	 EXhPCiHb/mRjw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5690bc00e9so361031566b.3
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:56:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhVkFxW51pTnfrj/4eWra+xAPQoED9C+mfpuR5XmOlh/zEL6cDiFN8CNONVFn5x0nV02YYTGCY6A==@kvack.org
X-Gm-Message-State: AB4q+uHkrfnMgrc08A6fytlKF/yQBCuTAh4lvn7lTmRed66KkVIeWVE2
	zo3BLYqsdDJ1RhA078sdiHj+Xu8spjYE1q8vRgTxgRUNPvNyOBPXrikV3C+LVxp1xoaCXFQMhJm
	EZCFupWaEd2uVu5mVM9vf/E5g4BpPxXg=
X-Received: by 2002:a17:906:9f87:b0:c55:8b99:e616 with SMTP id
 a640c23a62f3a-c56bfc849fbmr208011066b.37.1797609409001; Fri, 18 Dec 2026
 07:56:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
In-Reply-To: <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 18 Dec 2026 07:56:36 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
X-Gm-Features: Aa3M54r-jK-FlOUNp6MpMmBLbLgA-tFE7j6UCpef_FvUjqeOxMpxgVqNAx9b_Rk
Message-ID: <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 39492180006
X-Rspam-User:
X-Stat-Signature: ky1g1ofwnigxw4qqtyrq8weggh6uwgsu
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797609411-374639
X-HE-Meta: U2FsdGVkX1+8G++KVj4jl4EaBTAkEyS7kz53uy4VWmGCqvql5GyB/YMI8bpwA6xmz40i4PieYUscaw+WhDPg3rOBw/bbPiTgdaYqaBN8TZbIVnqCCyJxNYzQCl4emxHC9Ks006NU+QYA9W3rXjO+oHevjwcIi24XEuy+CkKvpr0iLwT/kTxou8ITjiwyyXWHvts8jnWtLabWM9pqTmBo4QUMOS4bgmaJcwSSmD9V5oWCMC3FHP7dl7GCfHa7MxAANHv4o5S5O7ixrU6IE74jNuv/W5FFvO9Nmha58qGE+QAsfWRpHza+kY3y66vr5Fu0df+ogSP2nS+kGuVwhDvIgQOarbWQHsUkeaU6ZyTtaTNcTn6d7bt0UxHJ1lSZs6BAumcl8e2qWf4ygMksb8reFysaVCe5Uh1nlKH1w61i6jhYoVf02iWupXf/5p5rrlAj4eTqzWEPuQ/wdv/lE0N5pZHz7DAIaiWfRT7kzMt5p54B/xSIdueEtNVrL6Mh6ZyqhyaqcsSLAkbZFRbR4S0NKkIMp+f5qg6iUWkrrP3RBR9Ejw5gNagJYF5aZ8EW2zPcUydWqtGpmlKs/cU0r7MhvZy++VXMJ3sTUxATgSnWndShuSO6HTt4CAAP1deuLMsum1bGuB3HKFLjtmPOD1PlIDI5d+VfYg0MQvxVMvwJVBAEP96nVt8ElTrxAd09x6AHqMljsB/kYwuAexOaxit3A52AGhAF1NL2Km2C9FD7Obl1HXjr5nZSBpr2R4fp8ellVmCmgS/w9PgYIsHrX8Ybcl+86I8UqBQthuiRI3V3b0ytGtvOifG7ShKGLI2IBw0tYLq3NKwZUkL94m2sPy46DX4bQgoSjbmrZtKJ4bBRxsNVrzsDoceYFrHlVxProae1lqJpL/EQJBu6GxPAXTpWBpD8dzART90ci7ULSEsbcBBM4J8qBv4HQhBVj07ScVwoCacGMMgssB8QjgRDp0u
 4lKytplm
 sgsh+kEdHCdka+8ug12zgiE8rnWw3X6asrwjmrDFDj5Ly9BxGQDkjdJNQNvCzKQwIdHz6V9FK9p3Fp4L2QPvM3999vbqrDcP7IB3Mejp+un8Wu9D+/swv03+qJto1dJ8eOAUQzpSRmdpubi2V8wvwNgUkmQiVZu1EwCKLkHJ8HReomN38brD7H9AGac/ik4YrfOemTmjZ3jgNgWC+++ur/sagbdjSaFmkLr05bBRgE/yVONd+3ZCZdZsCOAmJV11kpiQhd1IdfdkcbREcnOtLPT3fONRtSzfJvpoMztrbrOIDyjcbSyZ+5pp2nrMjpZdIDZOLyjzBrhwQV4VzOggCvZ5z58xhsG19AzFe69wS1xTgHPEOwwT14fb9DSgxLGYqUS5S9pIqGNJyl6HP7BjdicWxWym452uZ4diinrO+U+TSzQc7zmbY/LQx41w/ByNUfyHCsAK/UDtIHVc372ikWtt6thzZ/0pTsl+fU6BXEPWwC6Vl2sG3D9+bjWsMmzn2xZTt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> >>> zswap_pool_reached_full is transient, unlike the rest of the items we
> >>> check here. It could be a sign that zswap is heavily used, and even if
> >>> it goes below the limit it may hit it again soon, but it's all very
> >>> hand wavy tbh.
> >>>
> >>
> >> It's transient, but while it's set zswap_store() rejects every folio
> >> until usage drops to the accept threshold, so those folios go to the
> >> device at swapout, and shrink_worker writes back stored entries at the
> >> same time. The flag can stay set after usage drops, but only until the
> >> next store rechecks it. In a VM with the pool always full, a cgroup
> >> writing 192M to swap needed 244 write requests with free-first and
> >> 19,623 without this check. With a small pool that fills and drains,
> >> the check removed a third to a half of the extra requests.
> >
> > But do we often hit the pool limit in practice? I wonder if we should
> > just only check the shrinker.
> >
>
> Not often: on a given day about 0.4% of our zswap hosts hit it. But
> the ones that do usually hit it thousands of times a day, across a mix
> of workloads, and about half of their device swap writes happen while
> the pool is full. They run with the shrinker off, so a shrinker-only
> check would put those writes in nonfull clusters, which is what
> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
> my last mail, so I'd rather keep it, but I can drop it if you feel
> strongly.

Yeah let's keep it if we have data to back it up. I thought you just
included that check for completeness.

> >>> I am generally not a big fan of this heuristic, but IIUC this is just
> >>> temporary until vswap lands, so it's probably fine, as long as we come
> >>> up with something reasonable and not too tailed for a specific
> >>> situation.
> >>
> >> Yes, it's meant to hold until vswap. Once that lands, we won't need
> >> this.
> >>
> >> Until then, hosts that only use zswap regress memory usage as soon as
> >> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> >> increased memory usage of ~180M without this patch within 2 hours
> >> of running one of Meta's big workloads.
> >
> > I was gonna say let's revert 2ec6ad932675 instead, but apparently that
> > fixes a regression from 9a42aed48421, so we'd need to revert both. Not
> > sure how people would feel about that.
>
> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
> devices now, and it would bring back the zram mTHP swapout fallbacks
> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
> Alexandre's regression for disk swap. zswap needs nonfull-first for
> the folios it keeps, on a device that stays free-first for the ones it
> writes.

Yeah, it seems like we are stuck between a rock and a hard place, and
the heuristic is probably the easiest way out of it. So I am not
objecting to that.

I am curious though, when did all of this start? The swap table
rework? Or were we always doing something similar and it's just that
new workloads started hitting that problem?

