Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB289606A33C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N461r4SY
Received: by kanga.kvack.org (Postfix)
	id 9741A6B05B0; Mon, 30 Nov 2026 05:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9257A6B05B6; Mon, 30 Nov 2026 05:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7ED7D6B05B7; Mon, 30 Nov 2026 05:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 19FE76B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:45:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7AE931409A9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:45:18 +0000 (UTC)
X-FDA: 85491453516.28.0744708
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 968AC100005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:45:16 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N461r4SY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035516;
	b=k27dpVRwqq3Ti6OGav11JqzOIuHWjEPhrWW8yOKm4kXCDcEelqUzhaigPQ2Lw7rKxve251
	FM7sbSHjG/YnNJ6vFTmMJAD/DLy0M7ySwDvXvF1Oq5LwdBBlrVu6UtgYeY2qSilFZ3NwF6
	dKhTyxJMfjgO2/KUR4EIBgxoEibz3ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wY9VIXrhvLJCg/BXD/TKThc0pDctpDi17tZ6M2Ow2KM=;
	b=Jjz0nYbxrzq6DNBBpL+i78Gp7N1YOdtplKfcetME57d96vdU8SNqxP1hpSz107k69Y1xX6
	zMqw8H2PoNiPRLJgCASEc1FSdKPivGL35bvzpQH90/ohQyxDo/8ERIkXrEdty64/yrTdY8
	k7AGPnnThsBZP0Kw7i2KYDRy2+MUllo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N461r4SY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B6682411FD;
	Mon, 30 Nov 2026 10:45:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D6F1F0089A;
	Mon, 30 Nov 2026 10:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035515;
	bh=wY9VIXrhvLJCg/BXD/TKThc0pDctpDi17tZ6M2Ow2KM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=N461r4SYXPQSNjPHO081RnyU8CqF22rzafeyeLYbysVHeTijw1J7P3JbfwULfT/yc
	 wPhUxyDwsx46BZXkEF0iA7U8mj91E9EJQq+7KakSaIbYVmsU2TwnPsqEU2/iTRHUdl
	 fuDX9NsmDlYhQblOcwpzkhr7Oy2/UCsV9DEt8s9BmD0tKj0QdcI9c8ITdacUakM/j4
	 PkhfQOJGxMM/sc2XuZf2tVu0Cs7N+VnsGHEGqMoHhGBKpKgOxbWclVhgpk1ScA1FIP
	 C6sl+3H+jzzDd1s8gjlhGSsel/j0S+qFxJA97Ioaqwb+lQ5U2Uwy09mUL984hSlYCs
	 NrsuEIEKNvrdw==
Message-ID: <dfdbf7ce-a138-4364-9949-2868cad289d0@kernel.org>
Date: Mon, 30 Nov 2026 11:45:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hmm: refuse secretmem VMAs in hmm_range_fault()
To: Mike Rapoport <rppt@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 James Bottomley <James.Bottomley@hansenpartnership.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>, linux-mm@kvack.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
 <awxMUuZo3H-xOYV8@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <awxMUuZo3H-xOYV8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hbsf69xyo5a6syq4zjmawik4ysitzwwg
X-Rspamd-Queue-Id: 968AC100005
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796035516-174623
X-HE-Meta: U2FsdGVkX1/OFuyHwO7vZ4cs5K5zBwMHspMYEHEtduW6bNR9c9nv/YTZwQ6En8ztkI2d7M/f2hFKMpaYDNztv/8r8rKjHGsJhc+nMLasWmoXXUk5NRyCBputj6GDMAJFoj5/6RH3GHDfCk3U9/0Fc5JGk98mUAR/fjl7s/XkGW+Cg8qB7poRzf+zRapcXxGMZ8Vx2fIiDOWqyM8JrwqwUvDWiRY5oecCU0ml7O+h+Aged69ag2mL3rFbmCM2js1v9JC8zXARD5LcD6iZh3ZZGSevnApcA5v+zPrpmbP+GhAzGIIW4yKI8uyduTBn4SAjKdd3QPLxDsN7T0SJPXSvQdEYsvQAPVPqIUMGZWhXFP+zXYkRaU65L+/bchZwZkn+dkDxGNJ8XkYSS9sUYUxrxLssVmGofmX2Yl9AcvPRYikEEXUz+lVDqwCOBG7wzw922O2LgPZxCOeDcBFh5MOcIbUj1ETVd88GKfvDZdNTDHx0Y08DYFBPat7Ye+LY1ENml6c5q9jlQiDcxpcGWStbfVYn9caiqsYs+W4Tr28++8hnUqvvlxMwD4bkEYimOdGnUTCO8n4A4H9bggycKi6tIddjIhsiXaYBGujzb1vVNkxxF5MB3/w6/lZbb9dKOGdcS1mBeVANryrwPUafq4xE2fwmlyKRhFV1EMSC0zkP1XdbDRdPrOO30/FV2VVKXASP8RwYAy8cHdBa5Uba6bl19OroMo7iVHC28Yjx7vxedVvaJCyyG1jgnnSAhN2sDs31Hn22LTuMoaDDWtm39OL4CVHaskDNX8QOeVndymBiSW0uEPcTmIPvP0b8vZpClMOSkbWU59ihL3tfqjTO/Wwd/aYtlb4XmTQjnrgCQbC64OXjdoKhfDn0mPHtwMvJpmxuzpEL3EC4s+Res2Op6TS5JasWAY9dlls1gvo/BUF9VtiMSdzpCDT0pIqNrLPHUQgFEzuIAOVHHAfZjBw04k6
 2kRBKXjU
 WRjITCq2YhGhnEqR+1GFfjstfkRv1HtcA71vLbppOi5qPFQuZFpW1nEslQ0sraEogfBS3KD44VlfTcjrV1MammV+0oHshm4Zszuvk9n/NuertLXjfPg1Cb8YiWEMj3bJphbp7xPAUb5vGmS1pOu/vhsQjOzmDRqphctboouPf/Fo07CLF65f40I78yv1BDFycNw97uFwUxcRtmxFRs6vMeILCn4EkGK5rzX3go8xv5ozIT4JAzX5LpQOaB1bpue6GPvKme2/TS0MspA17BqbDm0KqQAZuMBToD/+HAxY2waKE2w7RuysRJZ0yanhFcsH1xQVBWxFufqik4zPiwizR7rPZw3dCvxPcUx29R3D2kkGC9G/fh6Me3IW3nf3o84Lopx8pE5rlBUXUldhECfvkW6tY8VN+jRoORmwO0L/k9t9QLzPUyiqPHSAq15XRWPXgxRa+cPF/8dL6Iqpy8G4asmfGB8en/KAboDeuBjzEZ8A4j3P1Ye5jC6hri46lXD2p9DFLow8E8PpQsf/nTwtzdOGpIg8XcN166cFxBACGB6DL7RI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 17:01, Mike Rapoport wrote:
> On Sun, Nov 29, 2026 at 09:47:02AM +0100, David Hildenbrand (Arm) wrote:
>> From: Chris Mason <mason@kernel.org>
>>
>> secretmem folios are removed from the directmap. GUP refuses secretmem
> 
> Nit: usually direct map is two words :)

"direct map" is more common than "directmap" indeed.

Happy if Andrew can fix that up when applying.

Thanks!

-- 
Cheers,

David

