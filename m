Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B478606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9NQ/7OB
Received: by kanga.kvack.org (Postfix)
	id 6BD866B05BA; Wed, 23 Dec 2026 01:16:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 695576B05BB; Wed, 23 Dec 2026 01:16:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 584EA6B05BC; Wed, 23 Dec 2026 01:16:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 30A146B05BA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:16:41 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8352C805EB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:16:40 +0000 (UTC)
X-FDA: 85574238960.01.AF79F99
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id B87BD1C000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:16:38 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="U9NQ/7OB";
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006598;
	b=PDwtpv+v2ZorXx/DHu5lEpDfkNB/YQntJKLoaD3KHt1d0nMWuh0iiZzoTytz8stgOYTn1w
	b+XQEo6jQJrbv3KWyLqh+NgRPVqBz3Lj1k01unqEVOpTyyxI9hlsfy+iLYfmnpPSUE+3I9
	px323z3CsG+1U+aGt34zPln3Cfz4rNo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TUs4TxkFd5lCi0JHI/QJv5rbv4Kk8/wAQHBWnSKJR6A=;
	b=CTc700ba4BMsPre7KF+UNDyEnR3hhYIlywqoOduh3mD7VEJolClDcwEG7L7jqNdap9+KLv
	g1oFXu8OKlqPEXoZP5scqWkm10fVhAQS0CtVBRf0ThahkFRr157EObHMTTQWAgbwuGjcl8
	CyToojpVkz7a6BFoJLQ/SJ30TqO7Fow=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="U9NQ/7OB";
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 25F8A60F82;
	Wed, 23 Dec 2026 06:16:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3AB1F000D9;
	Wed, 23 Dec 2026 06:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006597;
	bh=TUs4TxkFd5lCi0JHI/QJv5rbv4Kk8/wAQHBWnSKJR6A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=U9NQ/7OBbYCVfezl54kk6vAMJ2f3OV6/cmfLS3s7DXOTOem3gsSGGbnv64e4ZCvdl
	 p6lQIO7qU+/0qy0C/EhJtr/2lym/jbyROK3uzxWTLHsK0L9YP6aRvLta/LqzsQckZs
	 LS8i73wlMCukVdunCAOyTC2GU3sNagBQKJ3CucNlTGgEKnk2DhCjYzN436iIgXRobC
	 PPBN6rSKyipj3mc9ffqXzT0jeIIu7emYh4WLDSTOnrTJupwcqDs+uNVFumnVYt0lzv
	 8OudA1YDdYIAiRy5N34B7raze4p5VqMtizFTIKxp48fWDx/sz388S1PWcCHqNhA6of
	 xoSZwuGuD0UcA==
Message-ID: <d45743d1-5e70-422c-ace1-f0ce77ae3cd0@kernel.org>
Date: Wed, 23 Dec 2026 07:16:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tmpfs: Keep NUMA node lists intact in statmount option
 arrays
To: Ng Tian Xun <luckilystar08@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz,
 hughd@google.com, baolin.wang@linux.alibaba.com, akpm@linux-foundation.org,
 Ng Tian Xun <tianxun.ng@bytedance.com>
References: <20261223043525.51023-1-luckilystar08@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223043525.51023-1-luckilystar08@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: B87BD1C000E
X-Rspamd-Server: rspam03
X-Stat-Signature: am9fnz4s9t9mi3pew7389cf33ai836h1
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798006598-29625
X-HE-Meta: U2FsdGVkX1/vqq5BvVVOL8uP+vJqxirfkV7ZvehnNG8HElxePFq50zNHzm2G/j9G2UOgdHMTLO1IXSMVSmvl8Y9a8XPUcGf08lkUd/8ISARL9VP/RjE/tD+TLrR6maMHkTfZTvSCr7hRIu0URrnfWpaCcbjoqXN1dhA7saFnMHWKlrJf7yyTpQgEd9S0zUO7GxzTsqsvPnNnm6hzo0DTH4WRyQx2iRI3DqjUtXMdf82vFIfUq0negNowMWV2Vixa8PvRmJ9jey1sbf47s7YacdNzom6aHPz1QY0T64/BaOY8YTqoypHg+qqNPuLgX+edCNzOK2NQsrAcqIXlijB/6ziW2uYzyWPd8HPDRafQFK1mz7WeX97pWtUy/Gxi/3mwaoAy2n8jNdLrHCE1SqJTSPD1+O+NtDUSb288RgbfFY6eyS3dI0vaEMwt2dFhqid0eTNKods3eemvvCs6TcRbl+KOJxCG5TLHm5EyOkgxpsn/yIuvvyZg/C8q7qamPmrwXYvOK5MAHLUR+yLXLRRUV1uAmguHUXf0n4FUp0euOVrzAGYRVZp/gy4MOmegdSnjc8OlbtbkolQEP/x/h/jIy5WyKzMqJ1ZxMZ/TPlVE/H/J4PIZXGPeLvrCOFPoy7QLUGtXPqdMzr6skSyPG/hj8VEdXHhaB1OnItWLCBrezFg4c7KfgOvH+9D5NGl6cCUNQn/42jKKIBz0L91NsmGYwLLQwoPsHKx5VY2ZNhFbgl7b2wg2bqiO+3Gayiq5ERL/ERKNhQryr/A3AlD4k29ltRSMC11J6SwKN3kToc3cXUFVaAvpymnyqhJ/gLLQiJ4Y/nlX/+gtms0xi9rsbH0kV2uFJVoEJLuiJfpZLyMICcamN1B4MgoDg3FVpLudIG2A7Wd5tFB+l4RcQJUN26qOsEbu7NMrx9LLc19jXW5HVxs7lOXnBTsfcm09SA0vQ9mNn0cHk8GDK/3PRDW9HJw
 w53ybn+u
 IJY9R2C6Y71Qbpo+OxnvXXQx1yAipghxUNR5jSSE50oRZ30uBodFZO3AXQ7bYXMZbH/VqFRkJ9KeVaxeXAgjjr33da/idpQ8+g+CwP6frnToBn0n/5RZQETAgFAxXZ7ZL1e88w0Q88PaukEdYdNgSYwbOAg0OgM2VEZqFHY4NSY2peUOYt3U3PA9zzz9gfG8wIuyvDKyDv+k18wvdpzmoNF1uHbsRoqZISrVV12P4bjEjs+E9efPBg1gQQ5FUtJ78+170VTJGwVRPvVYeEry/jKWoxleldRemvnKBgI8+jmqe5TKjoxCjpOc0Q9R1c63oCKQpCU2DfJQkjeLpdEO8xd53ugYH6Gx7SrBbB2bfbOqg2/MhBRASu3bwdFo9HaJIuhjFQs4lN0+qSR3loaJRvYhZB8TyBGqCiXcbwF9gki5tN8dtkPr9U5b7r4zngR/FTqDEvvMgibnD2nRmCKvUxzy7JjzZVd5SVxhnBia2vI6F9CZPLHyyCpGXOKj+mchvPLXfGZEkA4/6VCa+3kwAfAJrfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 05:35, Ng Tian Xun wrote:
> From: Ng Tian Xun <tianxun.ng@bytedance.com>
> 
> With mpol=bind:0,2, STATMOUNT_OPT_ARRAY returns "mpol=bind:0" and
> "2" as separate options. Passing the reported options to fsconfig()
> fails because tmpfs does not recognize "2" as an option.
> 
> The array parser splits the filesystem's output on literal commas
> before unescaping the individual values. tmpfs leaves commas in its
> NUMA node list unescaped for the legacy mount listing.
> 
> Tell the filesystem when formatting an option array and use
> seq_show_option() for mpol in that path. This keeps the node list
> together without changing the legacy listing or STATMOUNT_MNT_OPTS.
> 
> On x86-64 and arm64 guests with three NUMA nodes, all 23 statmount
> and listmount selftests passed before and after the fix, with no skips.
> The tmpfs policy matrix went from 4/9 to 9/9 on both architectures:
> all five sparse policies now replay through fsconfig(). The options
> in /proc/self/mounts, /proc/self/mountinfo and STATMOUNT_MNT_OPTS
> were unchanged for all nine policies.
> 
> Fixes: 2f4d4503e9e5 ("statmount: add flag to retrieve unescaped options")
> Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>


Hi,

per [1], non-urgent stuff will be ignored during the holiday season.

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

