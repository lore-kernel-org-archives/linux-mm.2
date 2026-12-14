Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB177606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kgj4L33M
Received: by kanga.kvack.org (Postfix)
	id 0FE246B00EF; Mon, 14 Dec 2026 06:12:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D7236B05B1; Mon, 14 Dec 2026 06:12:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F06756B05B3; Mon, 14 Dec 2026 06:12:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C50306B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:12:22 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5707FA8AAC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:12:22 +0000 (UTC)
X-FDA: 85542324924.24.A648723
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	by imf05.hostedemail.com (Postfix) with ESMTP id 86974100009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:12:20 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kgj4L33M;
	spf=pass (imf05.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797246740;
	b=v15dc9tvarVJbVdEcrTNiYmK3pcvESErBQaJuft0i+Me6Nwd7bWUEvPh9ycgXa6Y9mvqp2
	lJCaYLmZTFkvKKUdjRTk1Wk1XNx/3mzjZhdvOLpLq0KnMTZJ4llmZ4m8ylt7oW36IoNLE4
	vBSa9iQN3O+QggNp3pnx61MBGvg6nmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797246740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oJGbMYLz01TXcHUJ8BHZhHjYyYav5pCPtbeWwLAOG58=;
	b=nqcxSMyES/6Kw0abK8kcRjHcXTvPvUjWXE4u+BJgtkN/kp4CHTMumVfA8M3AbpU5EDvA9E
	8inaSzAGJb0Eqpd4TUl6yXqJI9I4wbkyn3Rvzwaq9y+KiIKqIKyuHSJEH6DOznbDUTv9cO
	KorlNEQycqaOk57LcQizDK8SF84c64U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kgj4L33M;
	spf=pass (imf05.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213f004a14so43421316d6.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246740; x=1797851540; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oJGbMYLz01TXcHUJ8BHZhHjYyYav5pCPtbeWwLAOG58=;
        b=Kgj4L33MppX8v3zO8NtW67VHbvMHbVdfSt5jkikbOLshp9tqzP7BSL0ip+gMYfBJx0
         JwX4JaIkGnI65wltXL6iECFTPep4586cOR9pVn/fhxDKLxMPliga6K5fvJNVnosLHBSr
         QN6kbKL6srSBwrzfqxVpvVI01hygptXcok2CTwlM6M5EGzi7iJI3KTpUQJKf1rk4bQP/
         RnniI6XgNzHFrLuY6aqcBWxxw6DMaJZ61yopeBM8YdN9yvllB86HTR/coMkXZnFLtTXw
         5E/nvqbXfwiod5HLOcXuityfct/GbUzAbJDB9JvFIbju0dk7l0m/to8jGmqyAjFvg2Sa
         AgLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246740; x=1797851540;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJGbMYLz01TXcHUJ8BHZhHjYyYav5pCPtbeWwLAOG58=;
        b=YzVmCtepxKp9+tMOdHGyW/EPWoQhygnnCMZlEgvE5Locslrm8qfs5d3+ApaOqNFE/o
         MttqY5HZdxcylWIDvF2Uv2a8fqVn6Hce8n6slcU/1aG0xtdgjfX0gACJfocZZeznSpMW
         A69Y77V1jK1M7d1pypoaGrfmQs52silEGOSlwr+xKtoEYwRaBRinf/4f8SWMhY91aVdx
         Ai0m92kNXEh7ISopJsW+5FvOgclXH6EmrdEVxmnjMNe+pcBLT4IefO3KezzCu/kNuCqA
         UN/PztWHGP1arQJF9OVxzisFV0xbmqOrIRNqYOF45VBvWpEm9NCOovRP4Jmsuil0uu/n
         xagQ==
X-Forwarded-Encrypted: i=1; AL+hErE35c0aDoRjDZ9AsnsbIjena/5Fsba+bqrsGhXFFU1ZSOx+uykhcyxd10GENMiRqSXsR+/RClBMgw==@kvack.org
X-Gm-Message-State: AB4q+uEG1gPTXhfO1cLSiPcG6TbBIcEmzoQ+BYW6gZYe+1D3f9cqZ0Mo
	pcPpUiUehyOOgnp7VmVzFpJKYbg5R3S1D1si5Yn2Zw5sUGyotWel+gAT
X-Gm-Gg: AZFdTZdPJ70+GBsvnmHSJIe9e23vZyaBuK5TDN3oZnkUadQQuuNujUzqpgaAX2rpwsG
	WzRXeMr2Fs/h1o1uwTRQIt+p3DYhM6OFY91ZKfquipjXcj+i1k+tcaWTkzg8fAmBiD5ybpzF82u
	J8KbEgRxIzJb7MheRceVYYuCyZktl4ss8vnKiIcs6TItkkuiDXRQgtxVTpETqFvfMocfb6yy0/m
	hEEgpw7WSsb7yOQaQGqziVoNFSMRzhwpfcW2E9cln7SlkT0cjq7OB8s1RVu9NzgkhI4w0G447xS
	R1QQ0lr+rvxFxyqgizalRawCGJEfoDYjffd4USONKn+UD19zdqltfDA8VsCp9CVDA9EPVp3GWd7
	xzIyS36m5hjMGNRSwyfOIt/8HQRtZ+CjUwSl2WSge0SrG9DUJNsqPkISkwoFd5wORotMx31QNI3
	S+TZIU8exszCpdzWaKQ+nhrsDGyyHL2F0mrmpYlLXEtrf7zCgqXWQ1bKMjEbbns+FNf0RNOdJ/z
	tosxesxjo9Agbc8AUfekznTaDJdc8kPAqz1fursAfM9AMCowDa5HRK3mlvKCx02ypqqZh6RYm7k
	6Ce41idZgL29IJjTytM92zfh+cHmTbMF+4t05fqb7luF1CYO6RV1f2zGE4uh
X-Received: by 2002:a05:6214:c26:b0:921:3541:ed1a with SMTP id 6a1803df08f44-923fc058667mr119336616d6.32.1797246739632;
        Mon, 14 Dec 2026 03:12:19 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda612sm33485936d6.17.2026.12.14.03.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:19 -0800 (PST)
Date: Mon, 14 Dec 2026 03:12:18 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Ackerley Tng <ackerleytng@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
	Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Josef Bacik <josef@toxicpanda.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Wupeng Ma <mawupeng1@huawei.com>, Zhao Li <enderaoelyther@gmail.com>
Subject: Re: [PATCH RFC 00/21] HugeTLB Accounting Selftests
Message-ID: <20261214110452.500509-1-joshua.hahnjy@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 86974100009
X-Stat-Signature: ocnqjwiai83bkne6hozqdrank8jzctsx
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797246740-848603
X-HE-Meta: U2FsdGVkX1+cwvhoSp8i5qttN4gTU8ourrw5I0cmAMdR2KVqnA6wCH+rD3dNjJPb3LQWb0UsFNWu4eZqw8PAcAsCdp83XNtouWARulbV9f0H9dJI88n4UhLxywJX9KgY0fYvlaYZq6mD3gA+1AVFFs12ERtjPNiroBvwuzs/9L3fDRcQUERZ6IgxqrxZ/LripVN7jH/UYll5YBzklJvEv1puV8R7Nps6GD+mKcEx1c4f613Da9pCqUKTTF+R8w6mUAR+ugku0sUeS/vKuHTmAzEuoVlxaTWXVwWWO3qpb7fioaJtJnm4gwieHRmSjuumx363fcSdCbscCJ6dcduJ/k2KzUFIc36jB3qWdhixF9Dz/U25pQInW3jhBD6Mx/XE57FYG67pjBgKnC6n1Riun1ZvHgeNIH05jbzC5DDzCJk7YDF6zm/jIz5H8Z+dOTgPjqWzKhUfx/637L7ONUijSCQGa5kSd4KAUN7crMmOHiG+JUFXkDjp+rLGmZvdsfYmHuJ8UEVXVViU4bc5TJnEkwD/diw8U9tyF0I1Lg1EuLB3iXRoxF2egiFxWF8HocSw7471dd14Ez3L/THpX2qeZgJ+0ooX/FB3qTbj2Idqz8hD7w7/7RMo4ZwsqWz+8Juw9POVt15hgb06xCWvrETQnvwgH3icnGj4J69/oza9M/hWD8jJEi3vM8W3oiFaHzSBGBKeJFxylaKlIvmZVOhYz5qb6ygKPRyWRqXfnq7vl6Lw4XM6fLBB65aiiMCL/99dHOcBuZTRxP8+Q8e16TfMMd0kXZaIw+vPojgnhpS3r7ybJ3vboT8Z6KruIObFinfJe+TIytYyrSJIgGzOhFry8bIuo/NIKAPzYoXd23ESPjK/kA/B7SMYgHIhxIx1TGCpkExvPt64fA+9p8/uJUOl++znHjcx/l1G0z2N3/GF5Nx6OKjGH4qJ6tm+mngsNIwIgOMIZsBxSjBICdm9dcT
 fTpEVT7J
 03hoOsj3ljCsa/6TbkamuPm8lvPAT+2HIdEFZtQepBwnw+YOuAWzRpkR4llIZgIj6p16M/hKhTmMsnriL1xKvkT/U/7oRaAq/nDNYQW1+qfD6zFGhHPba1KRg9op3Ivipxr8ohtfHTkCzEFBn+UCkDlaIVIMUdIQ/G1ChKyHWWUWwt1fLsp0o7wYuEVMQWaa9jlTsdYSY91e99OJKdsvQxe+I5+CgQvcUGnGrNpHZ/kBKb3iNLdsABZqFp06fSjS3y/cJ2hpBLJmB3/YCf3MOq4yeiMELbQEvTBzZzKKj2lvinV8syS7eZQVyn2hE4T5HFH2bi2I8Y6b48eHWRNAVCX+rpyMRWhu96P0fqyeck8vxbSZsYZWkKIZeKkEp3cv/5sldjgSU0MOL73vK2hsxr34Jft/eiWYMjGz3PkwD8JOFMNkHfKOYnjDgipSBXKRSfc6Ai0vHacMxjRNGXUvGfJde51U4pSyiq0OaS5JaWbeyxQzm5AnmTchKxvBHvfze5vcUAR8lnV+3Vtv7oeb8XYIoeQkDxGSuzZNlYkOhcyccPRnY0CgISSoPuVoTUaN08BTz+d02Z4TSLF9eMkkDzDAkbyg66lOBN+W1lSOCi0RrpeXi/btJ5zpyk4itPWPFzvnc2d7PU+5iRL8JbkSQ8dABNNet/zI1uuQ77G28OqF4iRkcAJKb1N9hqEbxpvxm76k0n33oZ6IKwBHEzHHim0vTsglTRrRINCyEcqxsdyyKWKkyptnr7zyTl8+hj9CNxATI1V7ZdGVqT+TYRI7fiiVS3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:56:01PM -0800, Ackerley Tng wrote:
> Hi!

Hello!!

> There is so much patching going on right now in HugeTLB accounting, and also a
> lot of patching stuff others have already patched and is on-list. :)

Yes, it seems like there's a lot of stuff surrounding the accounting and
some fixes are easy, but others seem to require a bit more thought..

> Not going to add on to the many patches, instead I think we need a bunch of
> tests, because:
> 
> 1. I'm concerned that the whack-a-mole patching might introduce regressions like
>    I did in [1], so it's better to have a nice test suite to cover what we
>    know. Thanks Karl Mehltretter for pointing out on [1] that there were
>    regressions!
> 2. I think HugeTLB accounting might need some cleanup/refactoring (so it's more
>    understandable), and we should capture current use cases so the refactoring
>    going to come won't introduce regressions. The refactoring has to be done in
>    a way that would be bisectable anyway, so it's good to have a bunch of tests
>    to check that.

100% agree here. Thanks for spending the time to write all these
selftests!

> This RFC is a proposal to collect use cases/code paths, and have them tested
> against all the variants of how subpools can be set up (no subpool, min_only,
> max_only, both, etc).
> 
> In the patches, I've added Suggested-by:s, Link:s and CC:s to recent patches
> that inspired the tests.
> 
> == Why introduce a userspace model for testing?
> 
> A userspace model acts as an independent source of truth across all subpool
> variants so each test doesn't have to hand-calculate expected counters at every
> step.
> 
> The model allows us to compute accounting based on the state (mounts, mappings,
> allocations, pins), and issues with racing/retries/rollbacks. We can let a race
> happen in the kernel and assert against the model once it settles, without
> needing the model itself to simulate the race.
> 
> This series does not test HugeTLB accounting races yet though, so [6] from
> Aveline looks as if it doesn't patch anything. This series already ~20
> patches, I'm taking long enough and I would rather get feedback earlier and
> let this start being used to test patches so we could add the race tests
> later?
> 
> The model also reframes reservations as availability buckets in different places
> (system, subpool, resv_map). It's kind of the mathematical complement but it is
> imo more understandable, and perhaps later during the kernel-side refactoring we
> could move to this?

I think this makes sense to me. I think it could be interesting to see
how may of the "recent" (~from the past 1 year) hugetlb accounting fixes
would have failed any of these tests here.

Basically I wonder how many of those bugs would have been discovered
earlier, if only we had these selftests before!

> I can't promise I fully understand all of HugeTLB accounting, so please do
> challenge the model. :)

Same here :p but we can only try our best!

> == Test results
> 
> Here's the current state of HugeTLB accounting and recent patches:
> 
> * Good news: recent patching didn't introduce regressions.
> * Bad news: failing tests == bugs
> 
> | Patch                                      | passes | failures | splats [8] | regressions |
> |--------------------------------------------|--------|----------|------------|-------------|
> | baseline                                   | 85     | 14       | 1          | -           |
> | + [2] (Chris: min_size= resv leak)         | 87 (1) | 12       | 1          | 0           |
> | + [3] (David: restore resv on race)        | 87 (2) | 12       | 1          | 0           |
> | + [4] (David: return resv to subpool)      | 88 (3) | 11       | 1          | 0           |
> | + [5] (Aveline: serialize subpool release) | 88 (2) | 11       | 1          | 0           |
> | + [6] (Aveline: exclude pending charges)   | 88 (2) | 11       | 1          | 0           |
> | + [7] (Aveline: fix alloc failure leak)    | 90 (4) | 9        | 1          | 0           |

I think these tests might also be a good way to prioritize the remaining
fixes. See what is still failing at the end of these fixes, and go for
those first. I say this because I think some of the fixes that we've
seen in recent times only happen when you stress the system in a very
specific way (potentially one that is not really possible under logical
scenarios in real life), whereas these selftests try to emulate real use
cases.

I think that's the real strength of this userspace model for testing. 

[... snip ...]

> == Going forward/asks
> 
> Given that we're in a patching frenzy now, to make backporting to stable easier,
> I think we should go ahead with any fixes and smaller fixes first. My series [9]
> will fix some more failures and the splat, but that does involve some
> refactoring so if others get to it first, we should probably just patch whatever
> we can?

Sounds good, I'll try to put some time aside to review that this week!

> What do people think of this testing setup (userspace model)? Keep going, or in
> some other direction?

I am a fan, for the reasons above : -)

> Patch 1 in this series is a cleanup to allow mm selftests to use min() and
> max(), and I think that can merge first.

I know in general a lot of folks prefer to see these selftests grouped
together, but I think it might be worth just separating 1 out so that
it can be discussed separately. And I'll be sure to review that before
the rest of the series so it can be merged first (since the rest of the
series seems to rely on it?)

Thanks a lot for your time, Ackerley! Have a great day!
Joshua

