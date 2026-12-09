Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE2E1606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyCP2F83
Received: by kanga.kvack.org (Postfix)
	id A1AEC6B05B0; Wed,  9 Dec 2026 05:07:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F29D6B05B5; Wed,  9 Dec 2026 05:07:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 907AB6B05B6; Wed,  9 Dec 2026 05:07:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 69F8D6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:07:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F2865A0364
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:07:35 +0000 (UTC)
X-FDA: 85524017670.09.581F3E9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2E1A4120005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:07:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fyCP2F83;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796810854;
	b=K6hhc63ymPlwXEiVC9FTjslb47vyITkpXwtzdPcTCIsp4FkmPLZGbV61si+Tt6lSCB9YCW
	Kg3qs9i9CBQ9UQpGEUqjTxMyeWMAZeyGl0bkhj+ZUw78u3uo7wV0xUe2jaZwIayJjLFD0o
	cN3Pzi8uysCzvnoKP9SbPEXPos4ce0o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796810854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fz30btPqivhRNPvS7hmTlMhxN2ftoq2/neBOA+rqDls=;
	b=oJrvSeEbBgN8B9UtAzP+qfXc2Aj43Vpru6Dd/Pc4jtfe09MCat93pVfg69R6aZrCifxohM
	NHYOre5HqUnIIFe6DF8YQBfS2PdTlI+szAXyke+kF37meqTEUqsaMGaBKa/7rza3AGXU13
	yy1L0X9c7wkalRQNnjnxmCJC+VuoASE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fyCP2F83;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61C12418F2;
	Wed,  9 Dec 2026 10:07:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A199F1F0092B;
	Wed,  9 Dec 2026 10:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810853;
	bh=Fz30btPqivhRNPvS7hmTlMhxN2ftoq2/neBOA+rqDls=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fyCP2F830SDv91cBOJ409SQ7JdmyZblHoDZTGxIOCFQEefET4l3xN8gXk5JsQAOxf
	 0iHh86ttURGWtejEKye5TpWCvOX0Xcwt96hSYZ0OfDupqWP/7Rq2owTCe+Dj7Tq7qm
	 nqGJknmRCh/+iYwJZMvgQ6nwi4CX1UsSBqMRI4CHT2PLhoR4Zz5a9KASBrmDpN+xHt
	 rurB8Z6Q7n5u7YlIeTOS9TbADrv7XlatS05x5pmtCaSeOW0BFaXExxlP9FSDsE0Xbh
	 E4oxNcWZO5xEQUSMC0KvFpel0ZbMC+t4pbXuZqHL4XVNXHIOKrxVIUsPXgBxJvGx8V
	 CwK7aEQ9VtEfw==
Message-ID: <a185ccec-bfaf-4f91-9360-a8654925fdd0@kernel.org>
Date: Wed, 9 Dec 2026 11:07:27 +0100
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
 <130d732d-35fa-4d11-b9af-b4bb5a0964c8@kernel.org>
 <5e167d9f-58d0-49fe-9122-a23c3b68e852@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <5e167d9f-58d0-49fe-9122-a23c3b68e852@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2E1A4120005
X-Rspamd-Server: rspam03
X-Stat-Signature: jofkq6obks5maop3q66ptmj933fc96k3
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796810854-622247
X-HE-Meta: U2FsdGVkX18PNrNk48q9/uckq99ryCG1ROpyH/QkqY5jS+H6yg0EWtXXjg/7fyJ6u3TiWy65wJmSLRhds8KsU/Y5GRXMd3PhA9AwjDjKt6dB5afz6U3k3mcc5UCcDJXpOloYg8KuQJ07pj2hCan6ooyMjSAf1UWDCP7QlkVhH6FDwAqQcY0G53CgMcmVWpWvB5j/RDX/DmLpFR6cMeU6fu+36DEm9R/o3bRbX0hMsgOnb5U3D0rtyvgLftedJmoQmGTuONYPUbvFXo4/1YdQO1PuPEC3VvIn5MNYlOavFi4jj/ZZNBjBdX/+neeLfpoFHQjFAirhPcbmJi34zOlQmG7Pd6HBA1M/lKLqN877Sz/pE9UYaSz315ORAyFZFXJyYNS1xKHh/DDtIA4VhcVlxMtjjIBorLFgrKTFZ55lF8GKtwPdzg0EPs+eGvBpY3kaM5YDGniUbueP0uH4d/iUZDYrDbU72rCbGLqF0veO5uZS4TvBPmXEXBmajd/M0Hl0hNPwxrFwgzHg0mtEnJbyiLFPGqCqfYXjnw0bQx53Irrd+6F0c0proTYhg/IBiZ0D3PIHXzlCwL6sGoIwSJaRR3VwvC+Bw7ZET0JwVGJbHLJKNaQyZXuybogImXMUr0BaeX1bW9nt+6OMsvb+WDmvaM7/Io4kXxLolD6aBWQkipvD4/LRk4wE+7VLMmlpNCSc+KFxjUKxnTIEWL1letsRKiW9nRJQAvZnnVdo+u3Nf5AntbR2xFBI2yLm1U5/axvQTITFIsRcFjvyOeFGxQ70wj5dysGRFJAsPYq93vzrOt6DJ129SaYSfnq15jVC/KFVsLUz2oLRyTofokdjXI2Is2kpRosIDLd8gfYzwvY+4lOAdIRbDJRnm8lUAxQT7JQHBYrjs7yzRjMMdGGFuB02u11hXheMsrG4HsokraWsjsjtC5E8v+1qh9kRdRM4M4nCE/YXVjfl7qkSpKEWwS2
 WWqYvs/5
 /33waW/ZYiLDgDI+jXkN7f6H78D++EhGUBRgUvPbfergHX+oFGtbKiFoVSyhDtRbVrYDkjY2vCqVEkI3DkSQBu+wySqvw8XvC1resJOCGjs2jl14Wu2SWVY2ul6YWH6awZNnkInrMXrgAFKR0kWEIF7ufWaSSnB4mJDZ8T7cORXTV0XoQm2NJefMwYO6MG5JVwtniel8sWz+43Ki16jwnS2I2/AgwvNKQX1dznxETwcyHgcaUH0CHn4zukqsUmML46yO5c2P/T+z6QhJsuZAO7z0tDSJe0hsOQgGp+PE+Uznc8RSQb73bIoeLkZQwy6DI0kqointtRWPNC8gAqp5BmUqNMtGc8FWbqOOqPLCkDw26XR8GX+gWwkCgnb9ZXF61/pltk6OMD77zf8xPdPO+qwYCppGRdGn3JJCh1K93n8dRzzt0VDDWPAQ23y1dmthLWkMhhaMfUAsqZLXBN4p7wbjHbtC9GlxadXNCZ147wk3TyR0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:46, Baolin Wang wrote:
> 
> 
> On 12/9/26 5:39 PM, David Hildenbrand (Arm) wrote:
>> On 12/9/26 08:10, Baolin Wang wrote:
>>> These are various fixes for shmem reported by sashiko, and most are hard
>>> to hit in practice, so there is no urgency. Please see the details in
>>> each patch. Thanks.
>>>
>>> Did various shmem testing: swapin, swapout, swapin-error injection, and
>>> the mm selftests. No issues found.
>>>
>>> Hi Jose, I didn't take your Reviewed-by tag for patch 2 due to some changes.
>>> Please re-review this patch. Thanks.
>>>
>>> Changes from v1:
>>>   - Collect reviewed tags from Nhat and Jose. Thanks.
>>>   - Propagate errors from shmem_set_folio_swapin_error(), reported by
>>>     sashiko.
>>>   - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.
>>>
>>> Baolin Wang (4):
>>>    mm: shmem: exclude swapin-error markers from swap usage
>>>    mm: shmem: poison the full folio range on swapin error
>>>    mm: shmem: retry swapin when the swap slot disappears
>>>    mm: shmem: avoid NULL pointer arithmetic for casefold flag
>>>
>>>   mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
>>>   1 file changed, 57 insertions(+), 18 deletions(-)
>>>
>>
>> Trying to apply this on top of core.git/shmem-7.5.misc fails.
>>
>> Against which tree was this sent?
> 
> Sorry. It is based on the core.git/for-next branch. Let me rebase it 
> onto core.git/shmem-7.5.misc branch and resend.

Either that or just for-next branch works. :)

-- 
Cheers,

David

