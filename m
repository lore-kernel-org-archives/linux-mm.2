Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BFB0606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDJepBPr
Received: by kanga.kvack.org (Postfix)
	id 7320D6B05B8; Wed,  9 Dec 2026 04:13:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 693716B05B9; Wed,  9 Dec 2026 04:13:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A8FD6B05BA; Wed,  9 Dec 2026 04:13:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1C736B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:13:55 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B1BC9A7D39
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:13:54 +0000 (UTC)
X-FDA: 85523882388.12.1A72DEC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id E696918000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:13:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hDJepBPr;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807633;
	b=1MH160wYllMY6LZ/bkXxuKUSCkc2aM1n/udy7CU7H6XhbmTKqQbacCx+TVUqoMNzdXf877
	h4O3SG4F7iXUTeFFukMJ3ToDRDMMbRNBdlo9Dp60YUaYadqMchfRsAZnfIXcz5PupDIiFY
	LdjBzKtJL6gQMehTN9ILg5Xkf5AlvxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807633;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iGH8JIRWEm6apkHBV9iYGtvpY9L7ibxfSGFFapsO2r8=;
	b=LspYjSKzklv+Azq8bSxT2HFGMYaSez4foePPXFphc1lcKqK3WWOkFKH8WhYdu3gKhSx+od
	Ni49fUE32axdK8DjHw0oPZBbAq+HonF09FaodMJjumoI/0nQe9yV//41vlf8PI0SkpzBBy
	GXMFZxLN+7RAFgF8QKWvZCnezYv8Ne0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hDJepBPr;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A93044F51;
	Wed,  9 Dec 2026 09:13:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4BD1F0092B;
	Wed,  9 Dec 2026 09:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807632;
	bh=iGH8JIRWEm6apkHBV9iYGtvpY9L7ibxfSGFFapsO2r8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hDJepBPrOg363xee5SL5k0o8l5M/DAsILjMRDAzekXtjjIgYUgN2VYNsnty6IK6/k
	 o+tOsvFRf7K7uPjpcYdo3/VTqm41EY7fwQ6vd65AIF+AqBpFz58FHOH6jrVWpS7FMs
	 3O8ddeOjC4I997ciMIOZFP7sMlgo6O4pKNVdGpxp8eGU6rREYp8OWV8XTEnl5iiOi1
	 V0Zo4fuGY9nIB4rQPhBvda8lGrdzZqgYvkoq6SLMrRweFXJJJObEapCl4joi9kZTAb
	 1HOtN32K+2wWT+S1eFHuO8PKKeXz6CgBBpoej7D+pMe90LIrGXrMIAiChxuvnNVyfw
	 YxRPOCFBiyCGg==
Message-ID: <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
Date: Wed, 9 Dec 2026 10:13:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
To: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org
References: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E696918000E
X-Rspam-User:
X-Stat-Signature: snqzgaxak8z8fgdryo6cn681ykemozpp
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796807632-593471
X-HE-Meta: U2FsdGVkX1/B/T+qymMGCIZQKmDuz6s5s7r5pTtSzgqZqVs/QmkzldK4aiAEHyPkI3LmF6oczI3opJlHrtMDiJskBi97+NBkZlgCHMnQkO8vtY381u2Bq3NpcKMuMp1G2IERptTTUhoP4HIKwuh+zQVbOYeguopwTMUbxVLD48UIz3QbiEpnrJJi0PmDIhVxi5/BeV5ueO2m8p+VP9oeMYcK/vuJTft8WHB1iNb8D1ZJbk9veAcUsZerJqOIuqFHIUAojqXP3x9LGIfCIeHdIG+HjHFNUKE4iFJaZOD+Qm4f05hsf2qUkAl64IhqA7PC8C8WZ3IS0VZm1XmacUl2NfrA4dDY7EPv9eSs+SYAinXogjR5FOiV/9pENh+3ULajESfUyGWwQrt3deXKDJQGZh1wu7pmkznDV2y1NauNpg5FT9sIudoJUsIyUbmiK+WzxgMClQO9juuggeq+oMcBVxrjm/thACMDDqFdseEBez9ObdX02eWam+zyyvm0SCHgrNvtXQAZZ0uhpUpFXed2aWNIk9sS/NhnIbcX/Ls4bdWOE0QakfPpgQYFFCywQtLujh/6gRhzTgL334WwFO2I4GfzXranZUyXq2zaHiqL5Oq3UgGVH9E4jHZmeM7CnLLixYzTnElZ7liolm6FQTz2sWJeHGHoCTCH+UsPeOtXhq3PRxNvwzMqSuAYTTUcfWZCUzjosL/KikL/1f6pdYeosh1m59FkdtBURi2Y5n4FHruuJJ9ysZBwSl9BR6pkzf1IS5RVZAgcoGdSFzLK1Ld//MBRza7Wwdlgzsg/XFXLBqwSxgipi6bPkWB3joMKCdhdHQ3b/W1ZZS0oFAmSQS6lIheJ0mtDvY8/YjZVkFYivylfQ+tinLUW+tsAyBvbybS0L9URmo00/f/foJdATXVRWkBMDpb3ieIUx+fI5rBdk1ekG5o8/Z09mCpeEYOGyuybywMwwBKQ0JDu/BMGEdU
 2Nkdvw3B
 32nGAukcN4zeEaeThqNh/oWBQrhjSR2UvtETePZqmtN0XfWy1PYGiJ0kBp3K359bLRARm7kQ0IaK3j2SvI4RT+0ySnl51Sh+xBxBPH7qFAxjMHrf7290VIlkztgw+VpMuZ1JzJmXSGYuQ5+FhFKryiEYdgIdvXdIVquZyES35fwWHTx7BhdKDGEDJM2Wr25xl7zDse2vnhaxKHVVUhxBzgtZx6v6l6Pii5oiMZ9GqWqHaxfs2ucMGUhJBKH+MPkDPgWSw8nVLc4pRFJXxfKVyxkathaLliPMUnomYhMP7qH0k+RO1sl+0j0Os+T4/lAXPet02z3+8MzHNWBhfVwu148gsCcO1eQYDCXbyMYd5/E8l5gKykqNbMr+WcRc5nOORq8njNhmTELu6155oR+jp/znssxZqnqP2mWjF3D1NB12cEqZAStKF7qAhjoU+cCmzOGp3jDCcUE/aIikrwbxld/flLbMcxtutoH+5kJogl7jpnv13Yso/iZJM1nz+YVDl0kv0tx/dZUAefNnyrT3jT2XWjEHRXMV5ZveSK8BDSVV5nF0b6nNoHg3eVBky9khE7Wzg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 08:53, Zhao Zhengzhuo wrote:
> The paragraph says there are seven valid policies for
> transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
> accepts exactly those six (always, within_size, advise, never, deny,
> force).  Fix the count.
> 
> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> ---
>  Documentation/admin-guide/mm/transhuge.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
> index b187d618452f..fd427d44f822 100644
> --- a/Documentation/admin-guide/mm/transhuge.rst
> +++ b/Documentation/admin-guide/mm/transhuge.rst
> @@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
>  Similarly to ``transparent_hugepage``, you can control the hugepage
>  allocation policy for the internal shmem mount by using the kernel parameter
>  ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
> +six valid policies for shmem (``always``, ``within_size``, ``advise``,
>  ``never``, ``deny``, and ``force``).
>  
>  Similarly to ``transparent_hugepage_shmem``, you can control the default


Yeah, why not

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I'll pick this

-- 
Cheers,

David

