Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8A46606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8762WTv
Received: by kanga.kvack.org (Postfix)
	id 0FCDB6B0672; Wed,  2 Dec 2026 06:14:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D4EF6B067E; Wed,  2 Dec 2026 06:14:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2C066B067F; Wed,  2 Dec 2026 06:14:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 86E2C6B0672
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:14:15 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1A9311202A5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:14:15 +0000 (UTC)
X-FDA: 85498784070.03.3B8A06E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 66DF8A000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U8762WTv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210053;
	b=DpjRxQpXX7WVfGY/tTKCkV/D3lQuNOpJS0ZDvC0mITtPc9I8NpON56pX0z2kCs2w27nVtW
	iUKlEX7NfzpA+LwdViJ1dXesZt9uEVf/YcJUb4qrgqXiEd4WqWCRxNixxotvP3VFtV2sW4
	oXc1H4sW0GX/fNlg/owoJ36RqsZykMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d7Uvzzp3SR8Q0ESf0LGAjLXxxd8UGwcNk6ArtMo/JQY=;
	b=VTCuoEPQoHOlThOLhpThWjAjykuSLVFzDcM+ZyqBqv1MBlHj20zFqT128OYEgQieWnT7TB
	xA2p6zZpVp3Zi+uVZ4IO7lV+dqDzpbIzXU7kteVlovguK7EEw8FncGPRHGf67qMNBSjCRj
	bf7V/6JhrPkre4v6bMdbSt2SgWc20EA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U8762WTv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4EE6844321;
	Wed,  2 Dec 2026 11:14:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7491F00893;
	Wed,  2 Dec 2026 11:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210052;
	bh=d7Uvzzp3SR8Q0ESf0LGAjLXxxd8UGwcNk6ArtMo/JQY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=U8762WTvZji08h7Z0UB/Rh7lXRv8u5kZn/6y/VKO6J3G3tsaU2y44zIj0lR4TTlJs
	 d+5f8c+b7CH3JnxxAzaVzlBwPLP1V9Mc7pCyIn67CXo891Jx9dKa0hTk4oNKQfAB9z
	 9g7DbfU1d0gkg9CK6J1T0ob6C9x9WZmD9jrftOYg5AXimwLPL30RBFAW4IoH++B/Xm
	 rb2BLARgeQ/B/12CKYzP27Mc+iKqLln5qUE5uVdHHaOrvhCV1YTAXE7sfuZBrCuDFV
	 o3fIOWoRuVX0vqqSb6PlzsR4a+urNwZA/UObisMPwYCGajlGwv+PEGDyroyvgSTwJD
	 wNUxfD17SNywg==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: rppt@kernel.org,  pasha.tatashin@soleen.com,  pratyush@kernel.org,
  graf@amazon.com,  kexec@lists.infradead.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
 be reserved
In-Reply-To: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
	(Chris Down's message of "Tue, 01 Dec 2026 22:32:11 -0800")
References: <cover.1796126791.git.chris@chrisdown.name>
	<58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
Date: Wed, 02 Dec 2026 11:14:08 +0000
Message-ID: <2vxzfqwgue7z.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Queue-Id: 66DF8A000E
X-Stat-Signature: aisonabqo6bhopbtk9ecx14f8zwoh1yf
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796210053-415160
X-HE-Meta: U2FsdGVkX1+0uTf++atqOUjyTY1Oz5YxDttOY/0SgsEXL3/FLEwIFfFIbx7YELz0PJ4dQtXBxnjNmXsDsQaJ+acb64p7q07s7ehx5zzW4HvsdAV2yxeChhonH3ufX1uG9kBQFkbB24WqFnFmMUj00N4kVm+1P8n/Z35qzM6yBUo9kCAoWjuC3BVn/EXFUDdEfT9sawNnzwCxUZIYHX8YOcl1d/ylUEM3qOB2qshILX8PWYl+56D03r44jacZVMS6OiUk7hhPisEBvznmsFkGXBlC7tvvuiYQVlJiio8ES9JaZcmt+A/JpFpKoZpuqA911MLPTk9z7unTi3e7PMUUoX1i8AVW13jrp97fww78wh87iEUCYyWlqURZqRCAAaRtQP3YsGRoDMoesLx80xe/+3OYNdISeL0A4wsdrK+AN/cnkGD+E8ONXrtsxQV7dg9TJDQRfvySaI6EN60AkQeUJ7N7hneeJy6JLjQtMDm4Wlp09iZmpLitF6iHa4Gwli4ctAJqdubKUBulm1err14xiuEuWZc5fdIobvXssU5NRrDENXBtX8FS6vYu+FehFfvLZYU4GLeazrgltzdPb0FC7V4jxylVPX5MQsjRZQm4fYIrJZ8OdGIk1HCe5igpG30nUuCBB/6bWPNAuCem6Da4s3tHkcPETB2hr0YcNsTn6GvrqEaoXMNMQ26EYkKZjBVNfVtVE3wImQCYZmPoASS/GZNbasahDAKuM79hEfeuj33mQsUWIzo+KEtaQYvC6hwnUdly+uGfVZBXdaHAfbATKggr9vKxpnq/GFXXdYuQB7TXZL2RYtFo6l5C/pAKzaYv3RH/8zv3QgUvtqdL7tWdLPe1YW+lHKSKc6P/ZTCSzFMMntwXYZvqty4Kvd3fg0ilji1jf4S/ovFKF9DB0BbAKECujO4LiYQr+0IG/91D6+Tg/SX4+7X2O/R1J8NlFWjpFTlFLvyqR/+4qswcgox
 b6HoKUS1
 +0qKChljhyWuP9EqNvIsLen5Pw1dN1X+SBsxjBJBT5jzgcwjlgVMkxTg/Ma3c+TXZYK3n1FK6z15YSs4/bSFPjvgIXu0PcdlCEmqPQ7pkl8nj3RpgIHJW0qZhjyY3F2EifKRFCa2bEiWpk2Z9z2JUiBRfrgzTxCixVEW7wd7HUZdhSTCparLW9zDjjAXurEoElCvtMe0LzR5sIA56rtoH7iv8yB9aBdEhR7ckicMVo/AYREDfSyF8ibPo0jT94ChIRj8WrF+Mw6EmMsvLksedYTKXdUZao/QGVEakxNo3dKg3Pequ0vdmTxdroaUeu8UqJnUbe0dGoIpIjLdJv2JIs4d1rUAolQiEVyr/2uuM6+nghq3I+oq9yG5zigc23jPg1oJbZK8gM4pMVmDt3LGwKeEIFx++4J3/WjAYXhjdgy2XRgzY1OQj99xZ/9isWdU4WEhAWmArEM9gaCf4VwQ4GxHgkA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01 2026, Chris Down wrote:

> kho_preserved_memory_reserve() reserves each range of preserved memory
> in memblock and marks it noinit, but ignores both return values. Either
> can fail when memblock has to grow its reserved array and can't find
> room for the new one, which is unlikely but possible. The boot then
> goes on as if the range were reserved, and two things can follow:
>
> - If the reservation failed, memblock_free_all() hands the range to the
>   page allocator with the previous kernel's data still in it, while its
>   KHO user still expects to restore it. A memfd preserved through LUO
>   can then get back pages that belong to someone else. Oh dear!
> - If only the noinit marking failed, the struct pages can be
>   initialised later, wiping the KHO magic, so restoring the range fails.
>
> Let's return the error instead. The walk then stops, and
> kho_mem_retrieve() logs the failure and drops the handover. The boot
> carries on without it. Ranges that the walk had already reserved stay
> reserved, since freeing them would need the same array growth that
> just failed. The rest of the preserved memory is released like any
> other free memory.
>
> reserve_mem= revives its regions from the handover before
> mm_core_init(), and relies on the walk to reserve them. They have to
> stay reserved when the handover is dropped, so make
> reserve_mem_kho_revive() reserve its region itself.
>
> Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
>  mm/memblock.c                |  8 ++++++++
>  2 files changed, 23 insertions(+), 3 deletions(-)
>
[...]
> diff --git a/mm/memblock.c b/mm/memblock.c
> index a450092a80fb..7b29b657a348 100644
> --- a/mm/memblock.c
> +++ b/mm/memblock.c
> @@ -2746,6 +2746,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
>  		return false;
>  	}
>  
> +	/* KHO reserves preserved memory, but not if it drops the handover. */

Nit: I find this comment hard to read. 

Perhaps:

    KHO reserves the preserved memory, but that happens later. Handover
    failures can leave it unreserved.

Or something to the tune of this?

Other than this,

Reviewed-by: Pratyush Yadav <pratyush@kernel.org>

> +	err = memblock_reserve(*p_start, size);
> +	if (err) {
> +		pr_warn("KHO reserve-mem '%s' could not be reserved: %d\n",
> +			name, err);
> +		return false;
> +	}
> +
>  	reserved_mem_add(*p_start, size, name);
>  	pr_info("Revived memory reservation '%s' from KHO\n", name);

-- 
Regards,
Pratyush Yadav

