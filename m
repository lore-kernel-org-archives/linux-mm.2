Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84E8B606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 02:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asgle3gV
Received: by kanga.kvack.org (Postfix)
	id 2FECA6B05B5; Thu, 24 Dec 2026 21:11:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2891D6B05B6; Thu, 24 Dec 2026 21:11:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 177416B05B7; Thu, 24 Dec 2026 21:11:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 93CC46B05B5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 21:11:09 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 07874160C7E
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:11:09 +0000 (UTC)
X-FDA: 85580877858.28.64F806D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5C63F40008
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:11:07 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Asgle3gV;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798164667;
	b=Ly7smrWhhVSMfu78RGq5dboMBZ8jN84udOGwVNJOdJnE8nbOQOQjTtFJAGfgWIzi7N8sL/
	oU1IRbFsRcsZVUF+juyTmn4iSPGHwB+f0GZTUqODRsL4LA6yB4d48whHO31OXaJ9wqaLKD
	FyCQ8rABFzq5r759Chi/cNmLzAS4kdE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798164667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yT1VMHNUBNt41AszIv02dfYHtebTxnVKgaNrw0/W9nE=;
	b=6bENB5HADQ9E+NEH+gF7pzJqIUQOR/Q1uXQZJthmejis/PFfvqOGQIA17RSMBzrjDznb5F
	VUA8VOkpqJlvAJ5y2ZD7vxxjv+VlMAT9HvoElgZKPCG98ec7XuUZIBFM48Gme0dvAGPpve
	cNzHMoFk4yb7BUnq4dSS504qQFCFBko=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Asgle3gV;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AD63406FF;
	Fri, 25 Dec 2026 02:11:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC911F000D9;
	Fri, 25 Dec 2026 02:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164666;
	bh=yT1VMHNUBNt41AszIv02dfYHtebTxnVKgaNrw0/W9nE=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=Asgle3gVpRlqRPoABOEn9J30rBAsdmCZTp/N0K2eYXGx9YwE8lfiDWw4/usZXoBZ+
	 DfWM1kDRTBZ+Fc5aIZjo3L1tv0NgYBM7ANfQfVSB/exTj6L0qf4RUp/U7DOBc1avRd
	 m8v0Q48Z7345DADSpBqmanX3nfGv26ePQ3FGU05IeA2v5JQDtUpHipyTv3j9JYV2/p
	 nG3FjwSeaKzPeNUzXmdfe1CqjCxhqLBgjfzOF6yI7TR3nSlZ59w7+Essf1LZgRU2KF
	 NnA78SDCAG6tEm4qvzOtzQ5LdesQPuCtdyYK9j8OmPZL8Zh5xwNlYw1Sp+sTwBj9Mh
	 abqyZiusA9IOw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 21:11:05 -0500
Message-Id: <DNTG6B5U55WW.E4IPU7HHCJGL@kernel.org>
Cc: <devicetree@vger.kernel.org>, <graf@amazon.com>,
 <kexec@lists.infradead.org>, <linux-mm@kvack.org>,
 <liveupdate@lists.linux.dev>, <conor+dt@kernel.org>
Subject: Re: [PATCH v1 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
From: "Pasha Tatashin" <tatashin@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Pasha Tatashin"
 <tatashin@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
 <pratyush@kernel.org>, <robh@kernel.org>, <rppt@kernel.org>,
 <saravanak@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-2-tatashin@kernel.org>
 <sashiko-outbox-287844@kernel.org>
In-Reply-To: <sashiko-outbox-287844@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 5C63F40008
X-Rspamd-Server: rspam03
X-Stat-Signature: y995ntbq3gbaorpakp1gu5ucxnognzy1
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798164667-498736
X-HE-Meta: U2FsdGVkX19RqHqVYk5E43qQVPDnHh5MuLH7Z6O/hmuFM9eCrzWnJfwJuGB8ZkhLwrkucOYup3cXfbEnguzES4IoPwnAVF6KHdZgFQtcuAPQ5AXeKYtmNs63oYQVQIa2W5Lzscu6PD8IhoW5E2/5ZZJiKsu6QBfI5TKoP/BBBZMBetHKcPIHgxDKwUn8KLdOpVWbn5zV0hoSENqOtRirSuFNh9pjfDQxnoU0cI8Q/LpZmwHaTiptM4vSGlZ8APfaifWHILG1MGmgyZV1NUTmwWcGIKxKWjth616jDF6llkmCjLAFDUjylijHNxvnaZc3MUDH+L16L7GJwR3awTLtz5y+2hkxSh2bs/+nBSTYTMX+QDrLVsI+VuBBd3H5jOE159xhHvghYB/N/dmVgZ/2XQ5xAxB8xXkkr9gsxfheUluKdkDf6v6c9OR8KoLNTLfeWwJ2crFsbh0ojAzrv4mPetBBD8lW3d724UHD8VryMFzQ/SYkvLAtrnYSobjMgrYGORF4sx2pDmhqfsXkeQGeYnjkUj2xUwDbLpLts+Futt8qGTSlo7yuKFHpR8H9ey5FqAO00b77b+qPF/XzoFgfV/Rajglh2bNvYgs+tz1BIr9XY5kp3NgmP8fVivP650hyipDx4/NQcODDHmOOc6impJUdDWDmLNb7Tyd8NpOELrzADXl7H3jL1xgaFNJqhOgvWzUzTTwcV4vTBvipGFL3UqsXldWDJjMsQpaAeeWP+papEf3RgSpYVKzqtoD18s/8aiqaw+pcqHUohWTSJis7JFICGe0eAIdWkv8312YA9PBOYdngFAQfrKtZiyVmYZ8XUD1VYtt/Fz66EwtBRpOARMUof5V1tMd+10OK54qeZ9knv/rdiJ58Bdcy6WTzvPxYTg67PuavP5FGNrHXSaaIXogPt3BF2V9qfZ+dcYbbpc0FP4A9MDR6/ydER3GsezoCLPbP7F5X4+PSeUg92JZ
 sJ/l+wJN
 g5/URNd4dXo4XEVndr9I2ZP2FlmucT0xpcEAvd3aPfJZBdZfmWsvIwV9mjizaH5dCh9ex6MG/H8ScJ4eoN1D1tOS3kkVYcLdBcYVWH87SO7BRi4HX6oyYR29CnJc40YKwJdbHYtvvrLibxk1KW3pBzFCxcG//yYxIrz+x4W6V66nfJ+yKyFspw69Hs8vIBXNVfue3SXJDwPXEkRaeEV4ceNE6Wv7ttWiAqJM516RuAWN9X2VWEFRHNJduddKkVvcvawQVDLllq88GSEB9uPs1xqC480mjJqc2vC25mbDC9z0jUQWXQDNV2TiyAz/u5kYzAP5XXlfQ6UN3t6S7lCqfRi/AZTRn32H9TYSRBTGixK+baLOvquOc4bXsW1YBuG0yBdkjZwZitP0rFPfNUYxahyCvIiNt2L8iy3KYKYBe/Q3NApVPR1Hn1QwLvyEnuYQm4HnxrG4JM0xqAqYm8JXSHRw1EVQX2p7mbEtA3Hztm2tGfwvI4a8GfpBAtgiMXvCR/rEYtqtY0ZwQHOrp6l4goBsGWkJvH+jmgAwZtCj6Vk4DSvck8AafqeRQifUmY6I4bhQUE1hWC6IkjMAkrBkR0GK/9I5fRODBWxQ0oSVFtpwr3VKSeuJCb1NFp2YGt2Jmwolqyo0BTRUJrliOymPH/TlzFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 9:06 PM EST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kho: missing Fixes trailers for commits introducing unaligned
>   FDT loads
> --
>
> commit 37d6328e89c44f0893ebfda84c495dfc2d54e586
> Author: Pasha Tatashin <tatashin@kernel.org>
>
>> kho: read 64-bit subtree properties with get_unaligned()
>>
>> The FDT guarantees only four-byte alignment for property values. The
>> preserved-data and blob-size properties each have a 12-byte header
>> and an eight-byte value. Their values are 20 bytes apart, so one is
>> always misaligned for a u64 load.
>>
>> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
>> load in kho_retrieve_subtree(). The same access can fault on machines
>> that require naturally aligned loads.
>>
>> Use get_unaligned() to read both properties and to compare the saved
>> address in kho_remove_subtree().
>>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>
> [Severity: Low]
> This fixes unaligned 64-bit FDT property loads in kho_retrieve_subtree()
> and kho_remove_subtree().  Should it include Fixes tags for the commits
> that introduced those dereferences?
>
>   Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
>   Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/=
removal")
>   Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

Here and in other Sashiko reviews, we specifically do not want Fixes
tags in this series, as there is no need to backport to stable.

--=20
Pasha

