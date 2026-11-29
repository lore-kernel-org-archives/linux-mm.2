Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7A72606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lx7IX7ea
Received: by kanga.kvack.org (Postfix)
	id EA1F56B05B0; Sun, 29 Nov 2026 09:07:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E518C6B05B1; Sun, 29 Nov 2026 09:07:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D198A6B05B2; Sun, 29 Nov 2026 09:07:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A22EC6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:07:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D8AA11C3C24
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:07:50 +0000 (UTC)
X-FDA: 85488335100.08.AFD2621
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	by imf09.hostedemail.com (Postfix) with ESMTP id 08A00140005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:07:48 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lx7IX7ea;
	spf=pass (imf09.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795961269;
	b=ImWm5UzMvtsiaIsp65ZahlZm99Y85jOEDRHrcOeh0Mzsa5Rui+hs0M9q533s3kODdHVGuk
	ZDyZo4CdpWTJOHMMt8We/SlxmI1Zjb7yR/T02gJxjEoJivn6qc9oZXm1tPLKBwA/Zq+0ix
	uDkZ/QjNJL/+V95bLc9NnDeEvIvwntA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795961269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uc0eRs7cL4MuuyK0U9neWwyUTjOk3/ISGik4Od22sfc=;
	b=X1Cn6upcvy2hC+i1zd+tfUw8eCJSgsVJPVY7sIxuJ0DdME3QXQV9pkBq4qiAt4m33BeLBa
	eqT5B60PcTNqlJ4m1FoZxDAuN2Rx66/AMvC4q2CO3fIuy7C+9aXidGExfRptaCcsPnI3zh
	I4cvqMd4MAZu0of0tv7aNkrDA5RFlqw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lx7IX7ea;
	spf=pass (imf09.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso8014457e87.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961267; x=1796566067; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uc0eRs7cL4MuuyK0U9neWwyUTjOk3/ISGik4Od22sfc=;
        b=lx7IX7ea5iocgkpyTN6FqRuyNOJHWIW0OjlVJoIwUxsd/K+MJCeqaKxv/q5ahUsl7f
         hrPmXYNqTARXKoPHkUT0LQJBGiELrZucjXYhInJrbiP4psgKUUv1rL1Zh1ycxp5mPtAk
         pxEEO4CbX1beAopxzkstNeokMKDK0xiRgSbYi2e85J9DrbFWR+wRYESWVt7tWGfNfJT9
         abEzk3ReRVio61m/mCZDMixa+vKsLI6OEtiwGG98A6py7dnswDvLGp7KXUepcbdZWtdR
         BRi9R5gIjlFfECRwegiM+VpdUlRwLgdrLe3zQPAN36pZDCdvxON6JErCqc0/wROLqrK2
         vTAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961267; x=1796566067;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uc0eRs7cL4MuuyK0U9neWwyUTjOk3/ISGik4Od22sfc=;
        b=TTXXgcsBkgUKnD/13UyqMcmjMmhSyh0CUnjqtBTzQROPrLsDobscUITBTUu281Q4op
         2F2yjh8cDg8G04JjuEaJYB6fEpcwMKN6bH0ewUIzOM4XeSVMkmPfK4GEjcF1mNDBjNaH
         0yPNOHJNQPEnfFSm95EFqrd5eIYMI+c8znJEatrCjjkhqEu9BzM9rhIvdKVyej3bNhTu
         pbOdNys0Gfpsv3JpUQvltugRlUTXebPW21sWZ40QKRTJTRjJogZQqvR6TAHASdAOjqCK
         EVj8MIel2cnzL2OqrmZUF91D6GLU8JGa3cvrSK/nSHfrH82QCwkjjycUl0TfUszO1qxJ
         JmhQ==
X-Gm-Message-State: APuU4Z+somwbuNa6paWqZIlJr+/OulpQKCB8drDKCgKbuwic1zn1LbNl
	Nt0dsaCGXYjTenbMcFYA3qQCxY/wGziBLaL+p+mv08VqzYpBB2ZuA3AvrK63PiqDmSs=
X-Gm-Gg: AZFdTZfcyDUyNNLFWOjWOmYAOqmFci2HVJNKafH9Vma6mKaTZc81lLQYEkWLKd6FEce
	LYT/ldQBTn+EN2zuxaEBzHlnh8HolTGDLe9fq+NApL65qVr9SbPls5CEOic01+y5u7KppsoJ3yS
	xgQ2zTcgGGHzPAoHZq18z2N4cHbp4oZCSUCAOtvDBRDHNsUeKX8BbUg3McqZhPaFZ3rPGSZHnJP
	EuGoxWMjMMTR7VkNKMZbxHRoluVA7e8JP8iu5+1/57kjuu0RcetVK7fvr00uY7xhhE6RHLChklj
	0d37pCDdm56DR08OxUj8dJ92qje+cp6sQvQ+6pU4VKYqSBU5+F4YxWS3Cf0Mn5Dvr3DwPZzvVVp
	owm+boFJvpg5vqX6uVowLF1yHFGxPH+H7HuAZvAonEEFiKU3oDwAO29tWmv9C6IfHCU/XkxHs2k
	QUEXDo0jsIlYAsixcH/VKTtxW8GQhnGNGpqFrK4NcP5qz0g/+/Ku/cF1HRyzz+WLiiux0cU7Fz7
	zukvzA0OUg0Y4r1W1IHvHtgkJmvXEzcoyYJ0CWM34gfoZGntQoIZCxcjHbkFCnXjPxclrZb0KEv
	aI4aGy1K6cbfglA6SnKEL3Tt9Y5jpKxBPrT8Aa6/YHTn284zq+iY+lrg77lz61HMdJrRctrj3V9
	FBlMClCljCA==
X-Received: by 2002:a05:6512:23aa:b0:5bf:d127:b83c with SMTP id 2adb3069b0e04-5c1bc844b8emr9129840e87.10.1795961267197;
        Sun, 29 Nov 2026 06:07:47 -0800 (PST)
Received: from [192.168.68.162] ([87.237.44.52])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c34341bdcfsm1481871e87.78.2026.11.29.06.07.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:07:46 -0800 (PST)
Message-ID: <022c87a8-a640-4d18-ad7e-0df02f21ae9f@gmail.com>
Date: Sun, 29 Nov 2026 17:07:45 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] percpu_ref: make percpu_ref_switch_lock per percpu_ref
From: Egor Shalashnov <shalasheg@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 zhengqi.arch@bytedance.com, linux-kernel@vger.kernel.org
References: <01612865-faa0-4fe5-8184-a177f104843f@gmail.com>
 <6c943754-05b5-4017-9145-0d145766909a@gmail.com>
 <20261125113537.bdb168bfe8962ef1aefc097b@linux-foundation.org>
 <edfb1d04-0d55-47ed-b1cb-dcd8c5df75ce@gmail.com>
Content-Language: en-US
In-Reply-To: <edfb1d04-0d55-47ed-b1cb-dcd8c5df75ce@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 08A00140005
X-Rspam-User:
X-Stat-Signature: 8b3dt8zxkwhonj1dmk9tbcobqn5dtzkj
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795961268-465029
X-HE-Meta: U2FsdGVkX19Xs0xPW50HC3nKNiuKfw4hMmjpxa8DYEhbZlJdkPj1zjLgv/Qk6FfKbHglhNVl3IYJAZoJxRgiKFBtxEiFz+rO7636SH3eWVyqXzXBdVlEH2SS9NEZhbYj4As5EDgpWwKMog4+sS0FMROUmznrflpjBx0kyowB4U/GCuR6Mx/gON+uWSyvI6jPho2nnju6eYNj0Jpukb4vSk12aNrYyPLO59aG5dwabNolxExEDw1lan7vLvR23oPk05hr1uO1FPbSJVRDil/re8adz3B10ga/QTOQoJA93YFJoteEnXc4ST0h3h5DAVQkWDU75cqJh7FQbJqk4LC7luMczfy3Ky2OZ1xS7ZSgaicgz7JyLL+raBc4L6jeSK3zI9v/WTqXRk4GYvC/rrfNzKIQN/7ZKQ48HIYiqXyEnxHPOTnW8buwoVUFDjgqlojH665WsFmJtQrZk9YKub64OdbQVCVZcGBAE+47cwOeMnslJwkNZnbntAYrd9VfNCkvvOwnwoPJsv8FvK+LxF8V21zf4mO3a0acXRhJz1EMC6HV7rV1nvJiNaSNKoumdeO5DvNNBqRDxk9+clFmN8mdEPeNdCr4QOm1FeHS2nYXLQ2n60+RB9I0AQsDBV+ic3UTvjQj5/Ho+txioJzxjiqEHGfzcvQYXp/pIbi3sbquWTgmTaqPvW06oSKYZkMmsGqOkrQaC/uYC2qvQtNqY/QY9+rdl4GYJlLWMvyG+FQ/x613SbzliTWpnQch8T//e58yeyKxs7M/BRQMztNoAYHUqgCXo+5EeyBS9NzuW8wvY+3FYilZGF76KIFiFfRaRjALZrfZua7PWFwMn03JXxhEjLUem1cOEiflOY6Fgn8HamhL4JOP962ooBk6PYLh+Lhy0dtnRMzzyZZye9O/DPwPgPq4f92MVa7SUXLny7BEVjC9Inr/N9n/NgWJyiKnDXs3EbgLG9M9iT4V8kTwR1o
 6BkYUo0E
 YzenLRQkhEM8nxIRsI0tdaGuBBrdpLCOClbNHIPE90I9/A8JYy9c7VpEXx+fkQLgja9rBjyVq404JCihyZbBo40Noamc/kqIYn0kqh3nHhnrEkBgEP/XDlLWUo1Z+B8yYbeOclSI9FJhrW9w4amW6myIPxQ2jruLW7/jbZCuFyR7Zxo1HQYz1iHleHFsjD2NxIrqnRvpBTN80Ki/Mv1wT8hTZ8bed6vHuEunqqBqb0KL6rRd+CC36sJaSrsppXaO4F2ZTMae4S0KmBA2kYIx6Sha/C760fye08XqrSCarWkoRpsoxzf9CR4pbBIwXmL5HQuIqyJ/Vu/w+yROLxCefCi/KhrBFb8W5/4vIxAkbQpNxzIpg2AgA11nA8S+p1zyfmLY0RnoXeiL5evDKP7DuvWsllITiiRL/Y7lOPE4Z4BzpwBpRUC1esGW3qLy8ODqHAIbootW6STGrFm7Y9fVOZN4vX+IFkA8V2lKnoqvJ92nk+AUbiF48M3y3D0LWKmzzi6RlLsIlQvBy2mgd0F8ei9eRNm9XRkczvez/KAncbgDKvwa+18GDkgyDLnVVmAGNi4MpKfuN9yFEwgHhYzZx8h+7lJq1kt9kQhi3xMcILvgaVbTrcreeqzKG6hUjbdrJyJMyaQpeKnpwRh9qqOyesRKgdONIbz6/kYh7g+IrTzVGuJ4tU4GbAxaPln1yjFop/ke7KT3u5/+v4w2omBTtmCJjEO5oyWeRRLKpwOxqTqkkxMkGXjzaI9XNU5RJk1zw0iCyAkBBkNOiv7xVdzZb0lIf8l/MCanHSBFJkhWWZsHnZOg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26/11/2026 00:46, Egor Shalashnov wrote:
> This might be a better approach. I'll compare it with the global-lock
> and per-reference-lock variants and report the results.

I compared the global switch lock, per-reference locks, and hashed
lock arrays with 16, 32, 64 and 128 cacheline-separated locks.

The machine has 128 logical CPUs and runs Fedora kernel
7.3.3-200.fc44.x86_64. Volumes were prefilled before each run.

To increase lock contention, fio 3.40 used io_uring with 128 jobs,
one pinned to each logical CPU. Each job discarded a separate,
non-overlapping range; together they covered the entire volume.
The maximum discard request size was 4095 MiB.

Full-volume fio discard completion times, in seconds:

Volume   Global  Per-ref  Hash16  Hash32  Hash64  Hash128
  1 TB    3.393    0.675   0.838   0.759   0.722    0.719
  2 TB    5.039    1.315   1.470   1.423   1.399    1.399
  4 TB    8.705    1.406   1.555   1.471   1.471    1.485
  8 TB   16.955    2.667   2.991   2.835   2.834    2.832
 16 TB   34.056    5.263   6.122   5.015   4.997    5.172
 32 TB   67.177    9.755  12.680  10.145   9.467    9.646
 64 TB  134.081   21.421  24.058  19.539  20.311   19.009
128 TB  263.881   40.170  48.588  38.663  40.135   39.236
256 TB  543.297   80.053  91.324  78.679  83.590   77.425

I also tested full-volume discard using a single blkdiscard process.

Volume   Global  Per-ref   Hash16   Hash32   Hash64  Hash128
  1 TB    2.722    1.018    1.268    1.167    1.117    1.017
  2 TB    7.085    1.871    2.573    2.373    2.121    1.821
  4 TB   14.354    3.025    4.932    4.179    3.878    3.427
  8 TB   28.391    6.186    9.544    8.342    7.441    6.687
 16 TB   56.520   11.655   19.124   16.265   14.561   13.311
 32 TB   92.209   20.629   27.544   22.931   21.123   26.303
 64 TB  162.383   39.483   54.974   48.209   43.342   40.180
128 TB  321.230   90.283  115.726  102.877   87.113   94.157
256 TB  556.408  181.729  231.681  210.062  177.198  165.985

The 64-lock implementation gives results close to the per-reference
implementation. I have prepared that version for the next revision.

