Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 939CC606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd1Z3POq
Received: by kanga.kvack.org (Postfix)
	id 965D16B05B2; Wed,  9 Dec 2026 04:39:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 917536B05B4; Wed,  9 Dec 2026 04:39:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 82DB26B05B8; Wed,  9 Dec 2026 04:39:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 506826B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:39:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DD3E2A72BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:39:18 +0000 (UTC)
X-FDA: 85523946396.21.0216F63
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1F9A8180013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:39:16 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pd1Z3POq;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809157;
	b=hMQhKeanZzLpklj2hgIXqP/jLWQ7br0HaimEpuFFfXdE42ChjFBIbtg8tUFfw5RjWr0gNP
	ak+4U19UAbP5uzUua2gLDU1ckQ09hduJDtQAKQUaKym8GwVqeA38ME+9uYcdqHMj6j/NN1
	Xnemr21KNdwdDPBCbntL9WbowroCL0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DmiS2ImZz+BdaGsGyowUSVvvhikb8XY8/lYyZkGvub8=;
	b=3sHGYvogjz7fwfTC2bc938Zowa5/hTFbgv0Jgf8dFqhptfhg65l2APrphWadavh5X40aSL
	zDaa/HIEAH3pPRid43Sm5DkcSp0hI01oY4pE/U3pvdz0l48uItXBO3O4geJPqvY5GYe9Xw
	N/f5EtNyGSVdzEm4eZ5TCTIl+pu+K0s=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pd1Z3POq;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 968AD620F5;
	Wed,  9 Dec 2026 09:39:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D110A1F0092B;
	Wed,  9 Dec 2026 09:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809156;
	bh=DmiS2ImZz+BdaGsGyowUSVvvhikb8XY8/lYyZkGvub8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Pd1Z3POqP16q0HZul3ZNxeThgeR0zNq9POwq7z/fXdhCESvZqrJ+8uO9o83WufuJU
	 qgSXPpMba1PbXbC8UsXhRrsTC+rCT9rCbrA/qXJ6ZUpA/+lDaHXxye5LSQg6OX77RC
	 +lQPi9Ao8krxbkE026VYOopYkjiYxzMOUiCI/RrdCv+Ek5jQn7nUP8DwL+sj3yGgeR
	 UNxycx/cbCw1fg1Y5qUCHF8aWQgvmtE7gpkHI0VTYzrrXZnBQmmIO2gF+bx29/ZcLF
	 PybbEeHrPmbTrIXm5lSXUV5iHMOQYIoQPvj8O9Pc3xh1SowHPzseYFbClLtFqWZuMl
	 51uv5Gji4Nx6Q==
Message-ID: <130d732d-35fa-4d11-b9af-b4bb5a0964c8@kernel.org>
Date: Wed, 9 Dec 2026 10:39:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] various fixes for shmem
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1F9A8180013
X-Rspamd-Server: rspam03
X-Stat-Signature: igc3qp3zc35ao1eerew7wouhqp1kjgkr
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796809156-948384
X-HE-Meta: U2FsdGVkX1/QFNtHQyTPOXdlzcm1/gOByHOzvsjPL4tc2Rqb/dKtnspDnqGfz7M5FjjrMXI8S0z50UxRx5FFfhvt5oca+EoK1gJlQTr6hIY3Gdp4xLPz0suU/b2P5DktR/k7RwRbdKVTLfSYvbBfrMjhPfIfg87WQWZZEZ5PVZ4D51DBdOPtSexWOg2jto7vxfiANHngd3P5Qj5hDmd4mwJOBOclzZvqSf4yKRDMXwd4Yg1XLREU3F7hE+OcdEvpRU7iKdLMRdAuCEDA/sMvgoPiTrWjGZGtMxhhxguTdyx/y8JuTjEH8U7QNd6il+Orf57V91ex4xxD3pqZl30NldkFjaFmiPok3in0YAi849+3wisdScfHA9ckFgSydegI5R+jySaTXMTG3+dhXECl435E+iV+Yv2xU+mzCEHnLjDHyX2sOHg4fqEyYodm+qE2/GzQLRhHLj0inftIS3qsLno3r5i0ONavHiZkWxZc/JvNo+BUivjVbCpJc8Y412P+0XZD+oeCG9ivMyqLRoh1UU4UnAdmmjuqH24VBAyRAKCvpNn0emvsTpjXHpC02OFKFsSJaj7fJUfvPCDZmL17I5YSr0EUqF+E+VsQlel5mYi9vMmRLTWHtu0raRO5OX+QCWRlrCxaNYhV3uXy0UzPxgGVHv9xPNl+Bx/NbMNrTbVidT988MZIkOGP0N9zl4byM+ko+x0yRTPFxeY5+XLgTQP11FXo/CUh+bf++E+LCZaMa3QUtRL5DwHQH93abBiqV0u1LsqTJdfU14rlQE/Ft7xu9P0MWge5t6tc+wVGVRIlSe4IhzoZnyUsDphczWUoLpRHCITWJ6ZY0utjv8XSo+1pwdYlYvhBiix5qD+L+EMKDvSKazLcZASBNOD6VV8RIkU5xG72pLNJU+XGAR7FbXVGxptcyf6YCpCcorlt3AoexIhyekKtuX1ZqeGu4+D9cQiNj8veqaaaEP3coku
 6GooXlZy
 RUZZJDnbC4scCMHPtlZnnsmY5Sp1L6yh1FR2dWJB5l1KIU26vhSPUQGftj5dUaks34gqSEPq7jR1LvhTiEvEoFgDI3DZUB/3hVwd+ATGhnW/0610kdoT1efas9eUv7rfDGB2myRN3YOMzB/Rtze07G2w8zQnoTPxGez+yqh2N4QEGFHNucd0xMs6uoUMZd2NGyupVSTw/eV1JzeyVINw5ftjrkJJ1C0OI9QXdHWZJFvVY0gRKZ0YTdCjJGh/AyFGM67cQuOP4cycAhuFP3YmZ4fDfZ30qjUyFbCzYYJzwvgVim0wV9W/AsjIBJwKkMN0sXyvpHfRNIpGW81FSVAiC8nknUZupeaJ4W0Vw0LMUJbvujEwVNoQ8Jb41/z2RbPvbY0u9YsJm4NskktqEjozPfqVSfSRtlPP+grmlsA9TPwjelLqbUWNsPthdW51qhaFQGNkgmjabcEhPj8+ya+9+f2T9S1f4FzOlkMk78uWbUER21lM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 08:10, Baolin Wang wrote:
> These are various fixes for shmem reported by sashiko, and most are hard
> to hit in practice, so there is no urgency. Please see the details in
> each patch. Thanks.
> 
> Did various shmem testing: swapin, swapout, swapin-error injection, and
> the mm selftests. No issues found.
> 
> Hi Jose, I didn't take your Reviewed-by tag for patch 2 due to some changes.
> Please re-review this patch. Thanks.
> 
> Changes from v1:
>  - Collect reviewed tags from Nhat and Jose. Thanks.
>  - Propagate errors from shmem_set_folio_swapin_error(), reported by
>    sashiko.
>  - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.
> 
> Baolin Wang (4):
>   mm: shmem: exclude swapin-error markers from swap usage
>   mm: shmem: poison the full folio range on swapin error
>   mm: shmem: retry swapin when the swap slot disappears
>   mm: shmem: avoid NULL pointer arithmetic for casefold flag
> 
>  mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
>  1 file changed, 57 insertions(+), 18 deletions(-)
> 

Trying to apply this on top of core.git/shmem-7.5.misc fails.

Against which tree was this sent?

-- 
Cheers,

David

