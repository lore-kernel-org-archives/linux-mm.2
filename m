Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C76D6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hP+BVnJi
Received: by kanga.kvack.org (Postfix)
	id 9B7406B00EF; Thu, 17 Dec 2026 03:18:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 967FB6B05B1; Thu, 17 Dec 2026 03:18:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 856226B05B2; Thu, 17 Dec 2026 03:18:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 604CC6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:18:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6AC9D1C292A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:18:10 +0000 (UTC)
X-FDA: 85552772340.09.3B31240
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8829340007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:18:08 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=hP+BVnJi;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf07.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797495488;
	b=vDJ3p0z3dA0fe9Irv8eaa6SKhB61VlXufsl1uMiqwwrhtzmbRxPsUsbTtEZAqsFhw98TF9
	T2UXDAwub9kiih6PMfsNFxdlAMlUrh+dceZBcC+clqLtZu55aKivAKYWtnd5ywAuwg/ni4
	VrO+tw9yHL5O1BBXjLXi4WcB81XVYrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797495488;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b/PRandkMPriEJk9BUeTh7/tHGq23iNVmDCJsmI7fj8=;
	b=loCKbNMrZsxr8ug+3RThz/2O5hirRYGL1yrfrqi2o2Q83nyMqA9mAenhm9Hnpu7BvN5K7V
	SapbAL940gYrcdfwlqT89gsq9PvCQ2V8mmn29zFvvtm9GSL7izQo0IJbXczmvwjWmtOPrp
	2UpRqRREXp2gNgtq5YYArKdf+4M9BOE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=hP+BVnJi;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf07.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so764032eec.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797495487; x=1798100287; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/PRandkMPriEJk9BUeTh7/tHGq23iNVmDCJsmI7fj8=;
        b=hP+BVnJitfwAJMj4BEUGxvXNiiT8KGI8WRIULGgrhIdKDiBtlV6KeVqKvK0VCs0D4A
         jCSTud/a+Ps/9TWrTYLeOe+3+ggSQTyG/G21zkplvwBzakto1YbBZhtVN/+huuAy0jIQ
         gI/x5FtFQlmt5645iyz3VsHfbHkgJY3+hzDws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495487; x=1798100287;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/PRandkMPriEJk9BUeTh7/tHGq23iNVmDCJsmI7fj8=;
        b=dDdjiItAnhtSrrBUmNjGMX20nkau2bV/dlGKWL0SklUUs7ev/dBNh/T3MclMlGOgC/
         BH8nUh7ea/aSbvfWsooOSgIUmYUCoXJSaAvn8zzvxeqNjSIBR0ql5a7QXA0tquXedb0H
         HzyPxCUnXuEeyEQdS6sS1GaMB5BvODeR1BsmohhgjG+HDkytGewz7bLZ5wrqSGIhReqJ
         U/jgXTJvXb9HYuIOK2aFoFJYoGlGyxdLqwUFWg13oxvM8KjhY3Lqp+ubefcB2kg0k+EZ
         9TPLwSKj4AgEjjwL+btKr7qINzR8gktdaoG1TQ0hi500EqCcb1nF1ZR+/HY13nDdx5DH
         1D3g==
X-Forwarded-Encrypted: i=1; AL+hErEYbmrxn0+/roMcK9MuA13om4OL/jQCX64I7EuRC+O9HzFpka/RcvORDkLbfG1FSfivFBH4DLzkaQ==@kvack.org
X-Gm-Message-State: AB4q+uHR64hD+4uaaAH3UXYSCK6m2R3BmeEBDzJFfMURbLdivAHif3ZJ
	gvQjvXZkHDMSRDUfA9N/i44Mdl2LhZa8OrFxq61gfevJMgdPSoFALKfmdsXsv0OPdw==
X-Gm-Gg: AZFdTZekc5Sabmg7cx2v4wZ3Anpf6tY/rEPJi2+HdthlPpnazzNVZvdSZHNy4ylV4p6
	5TOsUnJGMwr2fYez8SV64RTPdzIqWLuZOpbq247jiS5UQRIyL1twCpDtcGT63xWvsTENk3L1Wh5
	Mqkl+f/2KVnHu4oKhnSq1sK5Zgb68yrTSiQBIa/BNvleTaq17MpN/70KpKyfja/6Etk6I8oyWIt
	ULOHJEHn66gWrc1gAhyb8SxxxZ1r7bGBWogCWrRKm52jGdRaKS3v10tbfXio2foUu8vbnfey64D
	pA/haNNgzqGxPh6t1q0I8Ae6eu9noJ0WY3S34nHTAP2r5GyUJ6O7cy+aNML3CSSbLC2Dcni6DN6
	Fubit/ClenMNNX5OYcmApFTS0dgL6npDulswe26PAttjKEKtm7TuQtTVcChkg1oj3BH54c25bv8
	x4ZCpguNkxEPXHlXppMfmdlBRMkjrtiDqWQ061qkQVBPxLzdV45RRjH/Jn+9KQqD5zKuJNojCa2
	ifDLLsnkE/BImoNULTvPXul3vA8ggJ2tubKOOb0zzGCz3I1y2rkL7yD27gTdPfYbxK1tCzyAvwe
	QmxK+mnCwI0HvY04bG3cYAYK+5fXwxIBKpxcR7ux083XIeVwHFJPwj6dopLY84VH+4Iic/u2VvZ
	Nnl45pzS/WZ0x+pU=
X-Received: by 2002:a05:7301:fc07:b0:38a:37d:d600 with SMTP id 5a478bee46e88-38a65931d5amr2749941eec.14.1797495487305;
        Thu, 17 Dec 2026 00:18:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm5181688eec.25.2026.12.17.00.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:18:06 -0800 (PST)
Date: Thu, 17 Dec 2026 17:18:02 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when
 freeing
Message-ID: <ayOY0_tqWVyBpEWA@google.com>
References: <20261211163954.2782889-1-yosry@kernel.org>
 <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com>
 <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8829340007
X-Stat-Signature: ujatu89myff1m5fkkwwgh9irfuiq55m3
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797495488-987231
X-HE-Meta: U2FsdGVkX1+SxF/oBCFA+S4FBLVVO8WY9m9+ITiEXUMzSHeclhchbD5/s7SN8mQoX/R+ihAsTWqE9SvEllSXOMZSGBrkMKEjlzaOHTAobqzGIFNim4GyQBGq2ccCZTgw25NeDlTl6E65wHY+scdpdvpmm47fpAAEulHDjhnVrm0rxEGERdjKhX0DfmeViaTf46rA5mMyj4peEm/BVRQuTslPHTmXO4OHID9fP+cXnZ+2H1MoWLDzouVSWGAfuXGvTcrysAb8sDBsBby6TDmHISBUfZLYUGk7gJtS75NSb3fbbDYXLYrmmGev6uz96DWrCYZYtl6PaqEhO/jLqWAaOImJEElNBjt+UtGQsCeLHy6e9lKRIXqh1fh6PqQqAfQj9a9uEdWrI9QspK5T3+PHAPfY6Vh2pf9Du7f4Q/i1eMtKZ17jTC3Cm2JXR5Qw6qpSv9AtL4FB/lKn2Qj8qdnjTxPqzTaNjcI6zagslpZC9SMrBifPnVKeqoaIDCgEuOUqrNsl1ABGkxUUJGnWBRolR7I6i+ac+f9mI0gvHvxfHYf3kd65paR1CCQJ+tswBFP3Bp0zts3f/YFPks2eRVInJtGlCUYCrxbRqEP95YiylihiMmpaeamw7eMGW111LGeHP9yE4wm3mlmIXtZARnfneYyZbFBa25lvBoFKI11e0DF6GSO7mKRv5ZVxMnL/BtgL6VPgwXwcKEcYpAtbcakANlDqRg3RwxquRE3lPKWyA3RgcPesaitPbc4Zt4mJ8XmHi8VdAkIhDU15XXLnli46ebxYkV0Vh53vkE56dztKK8czYZ/XyM820fzCDJbytendaW7YdCRIYpu0a/3Vudf0vIrGhqOl2nnYBAwpaV6DLkQLtrf9Em9SKfZlc+qx7aa+z3NLsTAkXC8bHy+6vkk4FMkDhP1mP0JMMHOw/SQi1oRBUlaTJeJSQdFJ7aPPuVNToU+5rjf9letXKkBDWK7
 xo2Do8Yp
 KGZjqKS0OTRSA8U7vlTN38JDeutKcKcc4LGtE2FCwHKhDne/zdLEC8ccYRIbZsiqFpLb+T3WXjFZNmuznU9CvIVwtfHepr4NDUhqfAMCai5XmoLnrzatemSq3b69U2Rgb0t2MeYpSkIvR71qKy9kI774wHEGzDq4/qR5DPV3mk7prRKUaxXCAI8CAgvHvbVD3kn9xDMdXRIaGL55+Y6Bzv+ajnsbsAmoWykTWH83YpKEvT2yM9hybL9LYbHfvhMJSJk1rRlc1/VXW5gBJ0eScq0GdMgBGbpyuv0prYu8GmqSwHEX7iRD0jyZpOIULRVFsdfU9yeSJkc9XCCutQYD7bi/MLAc7Fe1h4zhoPgkiXVTg01ZEArAE03sBagV3OIOUmByKneIq7tmiXmYo/xJ6h1by9Kuac+fQT13+7UaoSuJplaa0VInS3beECVj7WZLXj2G3VxeHZ5wPFVUM91k68eQtWNgLPbPhsnJ7ZsAcjmP9A5jXvNbNz4K6eFu8sRmj7+4lWZz+BaZanKPbGKoE0xj6AKdjLNbUucwesqpvE/CUwVGJp7ZK5XxeTmGt3DYPbqYK/UGgeQp7MYw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/16 08:44), Yosry Ahmed wrote:
> No worries, I expect people to be busy around this time.
> 
> > [..]
> > > On an uncontended single process with 16 interleaved size classes,
> > > sorting adds +8.5% overhead, trading part of the single-process batched
> > > zspage freeing gain for the multi-process contention wins above.
> >
> > That's painful :)
> 
> The previous patch adds a 25-29% improvement for the single-process
> case, and this one takes away 8.5% of that to improve the
> multi-process case further. I don't think it's a big deal. Anyway,
> Hongfeng is trying to collect more data about this.

So in general this is an interesting approach and I'll be supportive
of it.  zram side batching is a little different, because of flat
meta table for slots/entries, so there are some implementation
difficulties there.  As of how many entries we can batch, I think
on zram side we might be hard-limited by MAX_LOCK_DEPTH constant
(which is still probably plenty).

