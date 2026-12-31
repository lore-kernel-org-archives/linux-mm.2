Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26743606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 08:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZbdmU7U0
Received: by kanga.kvack.org (Postfix)
	id 36FCB6B05B2; Thu, 31 Dec 2026 03:38:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 308CC6B05B3; Thu, 31 Dec 2026 03:38:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F9F96B05B4; Thu, 31 Dec 2026 03:38:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E996B6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:38:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 603C14017C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:38:08 +0000 (UTC)
X-FDA: 85603625856.18.3A680CD
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6605918000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:38:06 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ZbdmU7U0;
	spf=pass (imf24.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798706286;
	b=Z+1b2SE4BmmixyrEZ2vLz/AHvtwgYVueH1Da0ujRoPzO5ed/Kr1XtkbMnMM5aKeuvBi5ki
	sryTIs4QwTfiRLfEjkiv1JolsWYymHb4t0kSEYV7YcfHYd6WbFTcywJAPBo7uwUNAfBtT/
	dEOdIYHexKliy5aJ70d44zTnml/Be9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798706286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
	b=Q9GJLte6kh//5/aPiDlwJgBGLc/MA7al+DdQhIDaw/p6j0Dyx4a3t2baY9Wmw/fZ3+/W4Q
	1wN2yhH55UobOaNQ51lCC5VgXC878i23lPAv6C4xLKehFLfnej8yrQ/Rhx7g1VeVOL+XIs
	faiEKxMbZVa8KX0j3/pxtdCeg63bwkg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=ZbdmU7U0;
	spf=pass (imf24.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so72354015e9.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798706285; x=1799311085; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
        b=ZbdmU7U0Fm8XooB71uw2CWJ4BNSndQt3P/FyWMzaihI/EPom9qqU1N46XlmRQyZXoX
         1w+FhqU7JkwMvk2ARckvtw6lxB7cAnBZUyLvdSQZtlkiU5h98s9fUYQR1d+Qhb7jRbyu
         CPRDd+Sv+PCG115B4gUxe3SiyJ4iaWcEzWnu5eiWqyhQ/bCMsjIPWoDASX0dN7pIYitC
         xu9OxttqD7L8QS/Q/zaTstFshLEakUE1szbCVK6J2A7aL6TrTZ60HvxuAiz+SKHDzt36
         yKNxp7hRxfSWVkhUgTwhPc4/CRSXNFuf3IVQwqdDroiZyVoUsJHsFpvKwQOEvsNfDCPx
         B5Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706285; x=1799311085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
        b=fCiPBoAfu7mB/eQCiLE/q6TYXd+rO55tPGBC/qKGE9JeQHfNgUF+TAaumjMSpxVOps
         x9D7dOG5QV9DjnkJPtqaIKAvJX+vrA9o/j4HYf1nTCeCoBib9KOaR7PwOmeji7d9MdIv
         WoE1IDdOVsxqKDmt0ZHULDXUjvjToUx7AppJdw7eT5gMRLHVwB7x2oP1sYfZ161JM7Ny
         juYibO1733kujonZU+VVS14r3sR5jvBinpyr31C1pyCTkubssfsU2lnwdjkv8DXfYCAW
         hapSluznvqmvWIJdkvqSGWqxY8I038sr08z8eczs5aEv9pQb1nxVNZ4tIP63fyt+oOoP
         S9Mw==
X-Gm-Message-State: AB4q+uEnwH6Skxic6Fijl7zAPgdic1VMAdHnO9mowu+R00ECYoQ06PFq
	XCeiI7hEc4WWgC/Ev+JmYFa7Qt+T0LhI5wdTJErQ8EsYxithA6c4uiTmZCIh+e9dvgHJoSKEB61
	Hzrl/LEI=
X-Gm-Gg: AZFdTZcsAtxctaLLIgYR2rP1vGA5jwsQUo58/LgckURzoFld+cfBkkrLvdw76ajoYoZ
	PTQZ5LaymIOOy04G8oRRzaUtlUbDTLVVn22AC1FoJZGEwDLQFpsKMkMqitJ3jInMKtFshbJfvDY
	iVP6imWRDkybKTB7Q7ZFknSDCiECsHuMlVoCY0WFT+d7WBVK5NBvWZ27T7uK2EVAr1CROboEqQe
	pzPp35b+5KAfaiQbTUtKrXryGtV289GDuaxUbyj/GP0yW8V0l99+fIavJMGh/cMImhZ0wLqe8ub
	yewIFc8kxljjjBm23mo3MTPc0vNHb3B6c7tdO6zDv8b+fpjDxfgCnLwKwesQqsGOF1d0vMRAygi
	v82XPIQjO4VzJkW95LFFXSY146xhSFZ6VX3lnrHemrTBKyjWYgah/Ec1FDahgixFbaDfrnzn/EG
	DPwua+8uHtGt3Vq+HAe4gaJw6M8LzjRjiEtw6NfMCtBI5aY/gGDibXj52101SA7Gs+axendAgeY
	A8MRSY7rP4JHhqFSZUMVNR9NgBCkR4/ZvCz5CnSZKVng4gGjCeOoNBS0/HAL0+98Oz8vh15uY0P
	DANPsBsuM5nEhbSuz0t5FdeSQji9D6OHMJF6D7E7WMxpjNbxPbdscvfeWK5aXQ==
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr321519675e9.23.1798706284829;
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm538944975e9.9.2026.12.31.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Date: Thu, 31 Dec 2026 09:38:03 +0100
From: Michal Hocko <mhocko@suse.com>
To: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azYUa0VRsYN8Z1gg@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6605918000A
X-Rspam-User:
X-Stat-Signature: 1ygr3hpty6ofawc96cj8gurig6mqemut
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798706286-311754
X-HE-Meta: U2FsdGVkX18987FWa2PxboqPJ+uQOQYBVni3qGxJovSRorB3hHIYsKJMO2I7oS/c+OmdPtI/WRGS8NKcd461FEsoFsSTK4ZfwpDiQgc2lR9CJdkGvjOffxFAqiRIP6gKb4KXQdp9vFVCqKgsbVnwCmCg8XeWXJZJlzJ04nU8JRCZmsowQksBQNxv8l8gH76XZaTht1TdWqHUWaCxgiDj09FDix1zEDK20opZThlspqVbnWN9HPTVoj+pIvQAVkZRyfH8kltfMOjofO9bAUD7tbRt32LiE7g/uR5c24maj3oz6Q4rCsI3JHjh+KJFFlmnl5FojWHI7wj/BodLpYBsgrAANA4NI+9t23AjCs15AmFZRxMkxymbzRyO8zxbitTOO2wcwtw3LVf8xKh7eUdfNDzuQiBrYA4ALn7CLfF57EDebJhYDxTcW5UHnQfnKZ4Jc+LoLpLhGcz6kbCpK6Pbn4S8LSsKxgaZV3T/m3HtpjotNFuSzg+5eEd3jXqVAvKG84Qd+DG4EunAoZNi8dOu29jEi4V8XBZ8cl6iIMy5OvQ8P/03MqMMOjJaNfGeQIwztNeND6DL/Emym+ze2CPj/dl/ktz2miPkET+3QzQduj/d7FwD0LbHVgE3pv+HIi4owRqE2ySgwfinXnJmM6/QTgqZsSkNAirAUrjS/KuU5rPiLag3Fr38c/PJM9rD5BuMVVH4HZLglKon4KKhDYNdyau0/ImwlLq9gN7H48NNBe/hQPsruvtFKyikuc1/Svje6aBcZYTiD1C8/MskKMyAI2cO1QPCZXDRbb24gPtYaGdsadqslOkL2e1iWbDaMx8PpXmyrd2HpAaT5lAHkSnFDXWAETUG38ZTyr+6oBwH9l9Luf1l9+5pLvHjkzgU4kWess3QfepsuQSeoTIZogKuRDjU3x51GMzmW80HRadkjZo7TLDBJqbg3TjrCgz+ioUlcKaPOa4UbyJUAhqfBbn
 HlPXFcKl
 INoEGDVn8G/hfVA5P1FHPRt528gCEHvjlrJA9xJHpS9CAnYa5sfvEmcwgtjrcATJvXnBiCEP0Xs6NIRDAL56xMk4n+B86Lafhuo/Jg77kXDXhCMxrlLr3X53v+nn3OERqFinV2unaga9fVi6yJ4q/nNuY8F3Cx/n4BxVM2/V5ugBm6WC4NINTlWdrtnNM6b4iZUtzF+hv3rkFQE0N8r6STAU1jJI9BG1NQafKMsq/EO0FgVsA4pmIdT0z9orXa/cHpYfxx0SU0pRDjaCZNExsjt6jIeKwmu3PQrzcQQ5/0aDLTX15+j7/tnFoIQFHUicq1AW5im5kT2z3TAPIq2MVWZ3nkuu8H8vSY9t6M3e0Jl4FmknSsPHOIrtnZEDmOHqvOoPri/+sTujn7mHCi9Yrvib+SQyT+8+IsU72ZszN1fhXcJWLM7PEaACp7Mo6unK6zdWwib9juFOOJe3ETFS4BJ0rdr4w76onzm5hq6O52rxAvu3A/pASsr+lVJ41pSTEcYBdNt0bgwa9wmKtl3lx/fACcr7i5TI9KfozXYfYU9RdAyaSKDOz7uv+Qy5GfCcQRzk2yBYUbQmmmQ5f8sHHko7luktEjS8RWfdFeEZgy/ezw5apz27FtvK4VoEa5Gi0k3iEXpAabP1s4Z4nHmtu6+THWGO4LmN7D65RXEAyQ8ZfIJ/lT4CufxYSF0cN3GIs0KIzSNLEVYzLlzY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have updated the changelog after Robert's confirmation this alone
fixes his issue as follows:

memcg: make MEMCG_CHARGE_BATCH page size aware

Robert has noticed that their arm64 systems with many cpus cache
excessively and this is especially noticeable with smaller memcgs. This
causes a bigger discrepancies between memory.current and memory.stat as
well as cause early OOMs.

: Environment & workload
: ----------------------
: - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
: - Standard Kubernetes containers under cgroup v2 with small memory limits
:
: Before / after observations (6.12 vs. 6.18)
: -------------------------------------------
: 1. Higher memory.current without a matching change in memory.stat:
:    On identical hardware and workloads, system containers reported a mean
:    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
:    memory.stat remained unchanged.
:
: 2. OOM kills on small-limit containers:
:    - In production, a container with memory.max=50M was OOM-killed on ~96% of
:      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
:    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
:      container with memory.max=50M was OOM-killed while actual memory usage
:      was ~29 MiB.
:
: Reproducer
: ----------
: On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
: memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
: lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
: memory.stat stays near actual usage.

They have noticed this happening especiall after f735eebe55f8 ("memcg:
multi-memcg percpu charge cache") which allows to cache multiple memcgs
at the same time so the cumulative effect is larger.

There is no specific reason to cache 64 pages. This turned out to work
quite well on typical 4kB page size systems. With 64kB pages this is 4MB
which is a lot even for systems with moderate number of CPUs.

Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
current 256kB size so there is no difference on 4kB page size systems.
Long term we likely want to make this more dynamic.

Cc: stable
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
-- 
Michal Hocko
SUSE Labs

