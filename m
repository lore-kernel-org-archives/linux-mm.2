Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4313606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4tA9ezr
Received: by kanga.kvack.org (Postfix)
	id 7A17F6B05B2; Mon, 30 Nov 2026 05:46:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 751CD6B05B7; Mon, 30 Nov 2026 05:46:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 668026B05B8; Mon, 30 Nov 2026 05:46:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F14B6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:46:12 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A6010809D7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:46:11 +0000 (UTC)
X-FDA: 85491455742.11.81DA5DF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id DE0D62000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:46:09 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e4tA9ezr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035570;
	b=6AAyMPWDvl0FheMyCDEnnVcqw+PNhUgI++4/xSQi063ui2YkOAKRBjySn7s7krBDyKWck9
	c8NReOJLsXOyOWAPj0gqAiph00pkiZxUoBpm/0tTpEbrJPRP7MqGfJ6hXNn0CDZMRT95Ss
	PjSNtgeM7kmDV7X77u/XBXVhs0t+Viw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qWGpxK2ymk5i6XgNpAK22jFNreUeC0sfboqqjsRmxn4=;
	b=ayYuJXg4gn+WlRsutq1tjYa0725/XzBBFk5ML0w41iABzAnrYOtUK/wiJW/xUhFNP8Ci8I
	GwzMc/RsDx9FWNm/vP4b8LjUHMjzFw3dok5Y5f0a0oPjUxLInogj89Q9g9QpBBxc4pEfLN
	6l5f8wheong+Hpsxd30R5WVhXkLFh54=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e4tA9ezr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6386A61ECD;
	Mon, 30 Nov 2026 10:46:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227FC1F00896;
	Mon, 30 Nov 2026 10:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035568;
	bh=qWGpxK2ymk5i6XgNpAK22jFNreUeC0sfboqqjsRmxn4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=e4tA9ezrQYSpQFP6opU5XGt5nHNyAdZAm9p29vNbzjuxPO74XmAJsmArfswqsvmTE
	 fO2HhWgzV1LaNXOfOpvBeW6d1WLQyBGfzQvFbgipho/bS/HS1RtuVgon8P5dcpQskC
	 xe5+1ap6sdc2zOAartDvLiWsJJhA7o0HwnxmQBydlD6ekSRkihoFZFdXZR2fcwKC8e
	 lvHLRLnsDluLNlO1sEPLHzSqTgxF4AsxJjv4yclwm7lBN70lKiohfjD+PdDSibXqpR
	 6zir+aTNefiV9TFw6T0/3HQa4QtPw+Zj9th4to2fBjC+U/Ozt1VyqJECeFo4A/06yP
	 Y3pcGLdNAYFoQ==
Message-ID: <24a62c4b-f4f4-4f6a-aa39-452f7f75fb04@kernel.org>
Date: Mon, 30 Nov 2026 11:46:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/userfaultfd: drop fork context reference outside
 event_wqh.lock
To: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
 <20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-2-f39cc449d92c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: kkfiir1bkgn6hy7dqr1m61x17frxcxkf
X-Rspamd-Queue-Id: DE0D62000A
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796035569-103368
X-HE-Meta: U2FsdGVkX1+tDzvkSt6FSfxI+wX1vozi56plCFP7iVfCiPL753Ki6BtVkacPgWByUSvbFsYJow4Ci6VNAb78OqofX8fnQtnNqL6Zcl9+yfRwh/AdL12rGFxE1EJ6GtcFrkXpGMEEIV3AL02VInw44WkWrOAOKQKi6G5+t7VaRGSv0lyJVEJ33IxPYMLkHDZQWFhYs0T9ANkONbJp6Wm8v5aPO+4HE9b+Zs6Pp0k5BZPgont4a5pYEg3eE58FDD3vReHUBXnfav0AUZxpdGNXgwYcKjLULeIiwdzKF4VxJbkVqLkbFuvGXIU89SBqbU0fZvq54/3zlkLad1X09rpIrTwm5kBvTFijBjniI0k7hIhPINT3QiA46at1ZMZ8Gtcn6B/v86sHp7ANxR9r+O9zupOwc6BCyoW5Zud1/MJh8xgNb1xHfjk7ZBoQG3gGAEZQqrTQCgzMHWQf2iXfrKoGrN/fvU0z+or7SmQHl4rFcMxd20UbpsEd3IJCfUmecN8J6lAHxUZ2kUWKRhAbSmDkG3yIJOWR4sC1s/Bjp24B4EUY0+PQSAZh+A0KQp6mb+4ws3Y2xU6Fpytisu1usHp2cnANvl7X9kRkuMCFf4Ycc4pvmOt5JtmBOarPzbZEcb4zs3L69XcrrNz5wG1TEf7T7EqEPsxBwCujmaeZNtuToYW9XuUGchFkCSGSQuv4bp7BCtahs6H5vj3WB7uo/kii8/TQV4OdSOtnU5UVCG0WosBEBNB8eDPAiFM5ztXDIGwNVQsTK1NNfHGtBjVnIob7XoBBGxM+CTADPFRHqCOtB1Snzpd3+0fvJT8wclN5fFG8QYE6AkC1KzwMEVrnqWEopKkw7eqcnlKVOl33wKJcGRg33JVkvZtudyAolK9w73OEJ6Dakyp+hA94c0TwAUbrQISxBBTY7gn1wLqfJOeVciZIY3epDzRP6ntsY9Ov/MKokHUQ2NrqISznAliRpW4
 Hlq1uXkj
 MjSOKKU125goHAZbgH9KMhvbvtIv+bN0HjcXJahDGE4xzEadXqWensF04884+WjtLCcRpEUbIQIlwwRpwdEdfAiMJOJ17rsmPlp60AqrlVqEa8auNljZxis+mpTuduD85EXB1M2raq0fkkqtv9hwYAYYSRJtwWUFc1jWEFNLPJO9iU1oOZgmrhenXfWyGRv3fg3zFfD6JfP2Hyu5YXC5y1xkyd7/7ndGKeXw7kCUCd+tqvaJihzPuoA53rgtWX4JyvBVFVlNMuGHIdFkgErbxdDnUzZU+gq9X00jKH36TAtMBNHQHpB5Jz6rVJnoHr1CI1N+qem286UuzPWxgmYbUBCN7f10TV6bbKoXXwJ81iV13x2T9X9Bu5JvT1n+wE5IAV/ylWgVm8rHrA3HsvnOSfVzYQBydJonYO5cj4JLtVbCvlwwNXGQy4slxz5hYTP3sYVWvSqWhqk9elMvGStd89LTiAMyCz4LsuRMSDHRDlJ14dhYDyuOm1hGJIUMhqPgh82vn6e4D29DfEjh0cZ9r7YvsRAEhZAGm7rcgi1K5M8dhEmXzP5tecxmb5e1aukgcSIwCNbGRGX3eFKM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 17:25, Mike Rapoport wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When userfaultfd_ctx_read() handles UFFD_EVENT_FORK, it takes a temporary
> reference to the userfaultfd context of the child and drops it with
> event_wqh.lock held and interrupts disabled.
> 
> If the forking task is killed and userfaultfd_ctx_read() fails to create a
> file descriptor for the new context, this may be the last reference to that
> context. The context, in turn, may hold the last reference to the mm_struct
> of the child. Dropping it also frees the pgd, and x86 takes pgd_lock, which
> is not IRQ-safe, to remove the pgd from pgd_list.
> 
> This can deadlock with __split_large_page(), which calls flush_tlb_all()
> with pgd_lock held. Unless the CPU supports INVLPGB, flush_tlb_all() sends
> IPIs and waits for all CPUs, but the CPU running userfaultfd_ctx_read()
> spins on pgd_lock with interrupts disabled.
> 
> There is also a possible deadlock with aio. When free_ioctx_users() cancels
> poll requests, it can take fd_wqh.lock in softirq context. event_wqh.lock
> nests inside fd_wqh.lock, so all the locks taken under event_wqh.lock must
> be IRQ-safe.
> 
> The stars have to align for any of this to happen, but it's easy to avoid.
> 
> Drop the reference after releasing event_wqh.lock, just like
> userfaultfd_event_wait_completion() does.
> 
> Fixes: bfe4037e722e ("aio: implement IOCB_CMD_POLL")
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [rppt: rewrote the changelog]
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

