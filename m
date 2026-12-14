Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B067606A324
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVd8j4c8
Received: by kanga.kvack.org (Postfix)
	id 9CCE06B05B3; Mon, 14 Dec 2026 17:06:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A4706B05B8; Mon, 14 Dec 2026 17:06:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B9EF6B05B9; Mon, 14 Dec 2026 17:06:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 582BE6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:06:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EC8B51C4912
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:06:52 +0000 (UTC)
X-FDA: 85543974264.04.81E7E2E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1C2134000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:06:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oVd8j4c8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797286011;
	b=hLY9iv1wH4R9zk8s4dmZoDgYmkgUL3z0bcDR1PisDGii/7JXdmnzRhGLGYBdyFSBJfglMA
	WBtDac+XfuemW2Wx0cghkfS46kt7Rn1J1Pz8Yark4yh44sffSVssVAQsJgxcS8wYgvK8Uo
	UpWtMuzwDMjmfdDmoVInB1urKkPMb/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797286011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w5PvxqYeA5WDTf+injKtdIL74Hjk4GrcmjLibFJJiwc=;
	b=1o/QY6dAv7XzDtlB4K6lGdpZqKdRT5MxB6ymEMm7wJ+IpPf5xWGpamrsG9ZO52tDVOuNLh
	1Wa34kQcMEw5MayNQZonFWyG5KH8MC0pRS/snNAjBrcuyshkQ6fUDHfMJkAAOtb7xfLiwb
	GPPNGJTAIEmTRaF/5E/Dn7+S0GjcNZw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oVd8j4c8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DA9A40352;
	Mon, 14 Dec 2026 22:06:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339051F01565;
	Mon, 14 Dec 2026 22:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286010;
	bh=w5PvxqYeA5WDTf+injKtdIL74Hjk4GrcmjLibFJJiwc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oVd8j4c8YYNRXDoEKdo/7yyNhZZaolmWXkbNp15aG6DgC1jrPhBFJiH4vIBfP3k1c
	 2NkamxCimqaUI90LMchsXWIUMTaiZrPzWMztF2algdSQ32mltviwaTUUDQsMDZJsG2
	 mMlnD8ClwdMovwahFxRHEpm0O2JUPidZ3TyTkgAgHZ8DbAwNC/Hi7GFADVMkdUb4KZ
	 KyiWe+1qNYT08xXzJw1z/JJ5ci4If3SQl370fa52OZ7GQMDKGRabyRPxoZ4ctYPe9Y
	 NPw43Yti9W1ktN2NDDgyxWNpuf7HBfiVOhxzR5bmypamjntxrbFOQwWC5NLIRLxUlX
	 pQhQs8hNcx9DQ==
Message-ID: <1c69cfb6-7bc0-4aaf-8722-2dd8fd75780c@kernel.org>
Date: Mon, 14 Dec 2026 23:06:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap
 writeback
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
 Chengming Zhou <chengming.zhou@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Joonsoo Kim <iamjoonsoo.kim@lge.com>,
 Kairui Song <ryncsn@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261211141555.1093608-1-alex@ghiti.fr>
 <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org>
 <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: k7dmpwj1krc4rd4isde6mhgz77arse89
X-Rspamd-Queue-Id: 1C2134000A
X-HE-Tag: 1797286010-541934
X-HE-Meta: U2FsdGVkX182RfHjxo0RItq5p0yaw0nDmCIffpzHQPCjhISQS8nk1gpQkxU0bPgK485r+mVVYETSZEcLcfL8YFXrfxzejnbFCkn2yaDNBCycWG+4rmL4Mb1XxKBip6GxixHzsF1OEXoBhgkiMyRmWhlWzF7VQo87Gg5ektnSekbT/3ey3cnngbtFrHnsItL6IZUPvxBmqkojSAvm+2j2a+JYpR7uzKarkd/Jfrh4fjCwxhI1+CogcAWGqrgPTVuJSfMDNUZrdDIQd6zNHqkib3BIe/ptS35mHfdEH8XQ5PFkxIicNdheKsV24DgFXIIg4ElCESD0cqXrhK+uUeulirEl5nDL2AuAlZLsHrzMc902Ww4TuYMUoo/vY8Ci5/caysbMPkKPvOfcZ1lTgGyjft1mcV9J7+yHWaU/oMGVSMlKNfyL06QVqblvcENGxkALqHqqtp12NeGe0y9j/h/qUJnWyOaxhUPgWmMelSvtcuXpD8N40EYKf1Ds1+Lulo+THJ7F4RK93O8b6aofWCnjN3kJ7rvtam6jq0BW8+iZTSXM3Adol9U5naeBzp0BvEDXRCQ3QzqsFMYO7/Rieo+Ev/QT8nG9ZXD75pvdxgmVLgMdLWC4C75Kjjlk1rykPZ+lzfoH/8MgbmPNVu2+919p5XGJyniDCpBopV/h/mjnR029DblCDCSbeH5g/OUV3Pk+meUCQf981uR1MGjUbLQhe06IYLHxKXev2xqW++WVqW2bs8uf/wTGkphTpyyjzVPBGgya/sY3CGz5DOA81l3n+x6Z+2uNNkYTceBDOoHRVW2KTLLJOnudyREh8UxnkFwv21cQ62nc7JrVkHwPP5Bhcl8UIMzi9l4gmXv7pAqIUWr/v0SqNZa497XB3IYexwnn72FcyqTfUsVvpG5qP0faRdeIQM3vHGO+Q30iUBXTahhiR2dhpITLIlBxWE543Kvph9fPCYvBry5Ql6IJuC1
 sWkGMmdY
 q2HtEgrv7dQVtYzkI8omyZ/47UZdGeOznLRmFDUOjXHja/QbrCFqQ/MZwH/S7/kRiqie81sboK6Ju9lAqTW2ses06TCE/vYaG6IAFJsZLjYSA3/C84ZZ0MaRu5gust46+wCb5TqjN6iF9xX1gO+Rox1Qmz1k/th3VwrSRExQ9Wl4XRrv/gaWPOdIxLmpPHaeVWxvoHFldbmQ17AQqd3M8eAKU11I3mDlOSPIlDT5Rh4tsHYiyqZtxZkoHBha/lhOVJfQSGan5S/GRal7wsgpGV3cb2keQvAj/yT56JzJ60FQPy11ymlZGo3srhXWcMZnV/7X12FvyVHGFvwcvcE7lm7biTpq/gnJavne1z3hs9Xiqg+UYs+lRJsr2q16awD8eTmpCVtIMixVMtgdBT3dmBvA2NenMLgQCbYW+eyUdBf2R39bj50kHLKc0kHlJ/MNIYKnNoZ8n5aKhiwLbHNL/zkURtsDMetoIq9bkfWPw57kFXbNLKMLVkLa2mLJEIniGBMmT5T8CJFQJcSiJlT7RLSSqGsnxBRjmn1EM/S0C91c3saqJmNpG+5X/ioTLL7dCVRleYYu/Tz7N51v/u4BtO10C2q/VrOnZhWepWdCW/S5JmZk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 07:59, Alexandre Ghiti wrote:
> On Sat, Dec 12, 2026 at 5:43 PM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>>
>>>
>> On 12/11/26 15:15, Alexandre Ghiti wrote:
>>> A zswap writeback buffer displaces the swap slot's workingset shadow, and
>>> a new shadow is minted when the buffer is freed, at writeback completion,
>>> or by reclaim if the completion could not free it. The slot then looks
>>> recently evicted while it holds cold data, which is why it was written
>>> back.
>>>
>>> Keep the displaced shadow in the buffer's folio->index field, which
>>> nothing uses while the folio sits in the swap cache unmapped: it has no
>>> ->mapping, and its swap entry lives in ->swap. When the folio leaves the
>>> swap cache, give that shadow back to the slot instead of minting a new
>>> one.
>>>
>>> But folio->index of an unmapped swap cache folio is not always free: a
>>> folio shmem swapped out keeps its file offset there. So use a tag on
>>> bit 63 of folio->index, which a shmem file offset cannot reach on
>>> 64-bit. To make room for the tag without reserving a bit of the shadow,
>>> i.e. without requiring that its bit 63 is never set, store the shadow
>>> shifted right by one: as an xarray value, its bit 0 is always set, so
>>> dropping it loses nothing.
>>
>> Yuck, abusing ->index this way is really disgusting.
> 
> Ok so what's your take on this issue:
> 
> - should I find another way to use ->index?

I would definitely advise against overloading the meaning of ->index by using
magic bits in ->index.

> - should I use the zswap tree to store the shadow (cf previous versions)?
> - should I wait for vswap (but even there, after discussion with Nhat,
> the issue is not easily solved)?
> - should I give up the shadow of a written back folio? I mean instead
> of minting a new shadow when the folio is freed (as is currently
> done), just leave the slot without a shadow, so that the refault of a
> written back folio is still counted but never activates it.
> - any other solution?

I am clearly not swap expert. Which of the variants would be the simplest one
and wouldn't require us to deal with things like "On 32-bit, a file offset can
use every bit of folio->index, so the
shadow is not kept there. "

?

-- 
Cheers,

David

