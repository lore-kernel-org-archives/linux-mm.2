Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94B8B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf7WTCyA
Received: by kanga.kvack.org (Postfix)
	id BA9B76B07ED; Thu, 10 Dec 2026 07:16:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B81126B07EF; Thu, 10 Dec 2026 07:16:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A97F86B07F0; Thu, 10 Dec 2026 07:16:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 306476B07ED
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:16:40 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BAA3E806D6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:16:39 +0000 (UTC)
X-FDA: 85527971718.27.EB37461
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 06BB44000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:16:37 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pf7WTCyA;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904998;
	b=OpZMK55EIp/WvFTAIvnUjPUY7UUD2HH2FyM6IJgkZL5OR/ztA//L9oMQNipHQeTA7z86ZP
	pnHUfsDkQys07g39H3zAghSP1nJel8TRmVPgZt0MH5EPEpe3k/YryiVHF+iKCe2ejmLmJT
	SpbR82yR+Nyw/juzd7iQ1p9xz3taBmg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904998;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/8siY/phzvz+CrTJGFTn+nxrqxJqXwszx2NqICSmNh8=;
	b=wiSsQWKBgW5pbz+obnbCbPYLKpwUyUfIyLH2ktKC3e64n/JtMTGZjXqAgSsVLk1VOJuxp5
	+4CfTgp1eaK5n0Qm47kFruTvyZY6AXhDuMsGOMnMezX8pwAC5GAwgkEBEmHYpaDaPsclTI
	g7o5MNoXUA2sa1PIyInEl4nBuBMn4Iw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pf7WTCyA;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96A2E60D12;
	Thu, 10 Dec 2026 12:16:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D881F0092B;
	Thu, 10 Dec 2026 12:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904997;
	bh=/8siY/phzvz+CrTJGFTn+nxrqxJqXwszx2NqICSmNh8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Pf7WTCyAe6w15YgWNmLfZAd/B9uJ7osGarTokk3Z0GCDIb5aY9InkulWDx3XidK4Y
	 1Fpuge4NW96AsjngVp7uZURoV89Tcx+Zx1FBDzQvJk5+qkLCuMeVMRJtTuf4uEOWdF
	 +CmyyiyGgf2xLBqfMeiB0pLTLqnT4x7kTzsq6k6+fxDjCZgmsFP2FzGhhg8uX5kPPO
	 u+cnZ85f7n4uFr607ylS4eKy9Kz6m6xWTNyUsrWxMNq0tZKa1IRJRMx/ZvR3LjDpF8
	 yMHKkoNxO5mIyG/kIYfdGl7ncA1kFV4H0FnE7kBZWYRUTPrLp5s/+1nNPMgGhtgDIp
	 JX8U7cM2sjN/A==
Message-ID: <546a4ba8-abae-4d40-aac5-ab3b652273b1@kernel.org>
Date: Thu, 10 Dec 2026 13:16:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] MAINTAINERS: add vmemmap optimization reviewers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-8-songmuchun@bytedance.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209113010.86993-8-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 06BB44000E
X-Rspam-User:
X-Stat-Signature: 9gjrwxdy183gfz1fezmx6e3afzk649e7
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796904997-945253
X-HE-Meta: U2FsdGVkX1+lhqHmtzbwHTa/VlC9FFQe5VgWgpVFIsSXQrLLyquBCQOrXXSG9McKuAZW13NJ+SJeyMSFYWUFFOPh/HL+unm9toMcBZvVaX5T8Njm4T/sNILI/YhGm0i4W3gpaaM63jKWuVLac2IGIWVmPv/SEHly4shaOcD8lK+K/WjSgDnJFgcWxe61bY9Dt8NbtyZdVeVzFnleEWHXEc3qhayDZrgW6dp/FRo8FoMifyUYhqnf4HEHQm9kc4MTavauxp39xo9PgA70f4srhMzcKkAO1iiw6kGYvpGn9TCSmsHC8qA61zAWB7Lsvq3o7Gxawl2HWtXDKPqel2kF9Q7W53n7VdKVpkfTN0DKgUtyHc5dNqeYYTMbScVkbBGunimUdoypV+Y4Di9comuQwjMm1DOnAnwmdLGSs5nMJGdenrABcngPRvHeBPEUTjy1Sj/DIT2E58LMo4mmxMPr7cYZBq/uubJoyDSY+k2TC4/zkdql8V8xNWcj7TjF4NSscfFr78p7a8V9ux7zj9iWizip0eOv7awqHQ0dg1lnawByFon2pAPsvBIoDUu2+Fvh3sDu+2Nzo4S06reC3fS90nBhF7LhoCvaWbmgKCfxG76U5pp1D+2wEn5EVmJ7sZpMgBnUG0PzjVdhY1QCADOJeTw5Z/Jeyo1iUiznljmUciA9y0XppGLoPUZyhKTn3yAcQK/dItKbB3dq5xSG9e4Sgn2GuKrgG7qbwyRPyGrEZSeL/F5Rszx6DbTbPBvobKjH7OqjHHEKu6KogVjXwh9EYkO3atMzXPVkSbKpTRQdGIYQQj5faz0KnlseNILUX+qGsM09LfeYONBU8RAYchL1KPsD4K/nvVqCPSwzLG6qAaHgsz+27o4dSUNZR76LQB1ORiJb1ta3UtZ5zcrB5k4Xb4rhDoS7SYj5L9Sl157T58YXfsZqy4d1NrXsOPWptz992rKglG5m9cQzuAHWaNT
 FbZPew+t
 n1fJzSMsVJjTTHRmsTNXSZKEfyc9E2psZTWHwugn5HPL3C2GKIkUsx8G/v4RnX6DTiN2FT5vXbDXTYNXOksywJfB1dxUWte2EsMroHwkL7Ih1xuqDLkk0uJ8OBYVMd3iUICdpe7EAKzQHutIihJyCvzA32uAY1v/cqjuqRQq6xgxUTpqN06wTYgDfcSMcjFMuvdztITuwiITOfAfxwTlcXEtYZYAd62ZlIHG6FCY25zrXFZywQZQbjGIUIKLrCODFIEIo8QTQIRZRGxhnATcNkdjcu4yAfe5rnApbhAvgHzhjLwT8zRGkgtUxdDbn68tLYoqn1m+s5hQHaLQyAgg/Ie/Px4TaugLMvCBENKF/qWF0BB0ormzxCdwLlNVTZEG/JnpP6CJ+Qa3hlYFXz+oC2DD4nHcE0Cn/4Cdze0j6s9x57cHsoivoWEsn0QgB3K9fdU5ki33RhcUjRb6C6EcImtmduJ8NSbRfxnbFV+zl7zfHLe7KpQJrLQ3wFlaQ2oXjS3QEllglnHYZqsa1wul0w0jo1m7SkZPsSV9C4WGAYNed2u5XTc1PJrg6kqVcBpbEoUmNcuTWD26Ge5kElrjaHsk6mA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:30, Muchun Song wrote:
> Lance Yang and Qi Zheng have consistently and actively reviewed a
> substantial portion of the vmemmap optimization work and have agreed to
> help review future changes.
> 
> Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
> their entries to make the intended vmemmap optimization scope explicit.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> Oscar, would you be willing to be listed as a reviewer for vmemmap
> optimization, given that much of this code originated in HugeTLB HVO?
> ---
>  MAINTAINERS | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 422447e55e88..ff2c2118be79 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17616,6 +17616,8 @@ MEMORY MANAGEMENT - MEMORY MAP
>  M:	Muchun Song <muchun.song@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	David Hildenbrand <david@kernel.org>
> +R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
> +R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

