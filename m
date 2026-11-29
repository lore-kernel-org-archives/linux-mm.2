Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B77E0606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 08:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdcuzQH+
Received: by kanga.kvack.org (Postfix)
	id A4DFF6B05B0; Sun, 29 Nov 2026 03:53:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FF2B6B05B1; Sun, 29 Nov 2026 03:53:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EE546B05B4; Sun, 29 Nov 2026 03:53:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 60E246B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:53:31 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DFF5BA83AF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:53:30 +0000 (UTC)
X-FDA: 85487542980.14.91EECB4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2A97980004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:53:29 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fdcuzQH+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795942409;
	b=lk8J54t/nvKv8Hl6Vk/ZYypKhQbDlXjLRKOifXli2FHNnt+s1rBcGD1WiDom5xOTcXnzlC
	ZjV+k4BtXKMrmcIiLy+73ztgn841O5vVh0YqN3zpwBmAtTAN9gh8vV9hgor/vdIkandMN/
	FCwqWpdjf+xXVPwhqDO0S/LMW0XHxpI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795942409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NFJ6ipl4dWTKtT64iU2WloUaAsTZux+2ME8zsDiiLkA=;
	b=yULTrzwvEErJxUwjefWxKr26nPCjpiV7UE6jLTH76ijghH710wfZ5PPd3u/GA31fUhwgdw
	CcRbntczd8OFHy9TVV3ASAT6AKKAvtkxi45fBbctY8mc3BNMl8BlZdXP/fCvn1yAERzN5m
	S13yZYlZTPrABqBcfdhwc8+8NpvVv6s=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fdcuzQH+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4431601C2;
	Sun, 29 Nov 2026 08:53:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168EA1F00896;
	Sun, 29 Nov 2026 08:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795942408;
	bh=NFJ6ipl4dWTKtT64iU2WloUaAsTZux+2ME8zsDiiLkA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fdcuzQH+Lx+2L7DADzXJvYbVvvWdXYqlX6nvQvPKK/VbQ0UhMhI1jVh/cmRe2UDBN
	 20/1erDhA2qO+h/agpzQXY37lt6fbM6/ZfJoYNn0pflkjWjHklIBh7qq8OwozLKJi9
	 Nu5Frd5HIwyjqEQzAH7nAVa9oCuLYmJKgFUECh6suBnyhaG53M+1FYKxQ7hvSjJDpp
	 paVPTyZsig4f1FTwbYipQEFTm+P3Pjrkv05av5FBCweKZAMsHg7N6zi7ECu2yMKd6A
	 5b+5bUPXqUT/Aosp6znRMy1yd5IhDsEd341IgHGLrwxLd+2TKXVsA7PVvihsBgKpv1
	 3ymo8wOkfAUyQ==
Message-ID: <2138e080-9c9a-439c-ad3e-c8c5ce2f0395@kernel.org>
Date: Sun, 29 Nov 2026 09:53:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: document the vma parameter of clear_young_dirty_ptes
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129014129.57392-1-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129014129.57392-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cuawse4kz1hygibm5dkrm91wdbbu3cgr
X-Rspamd-Queue-Id: 2A97980004
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795942409-840253
X-HE-Meta: U2FsdGVkX1/LljJF3lhGrqaMqRvjaBttmHXYK3rLVINVcLR53ubaa9l1D+Y+jmp6qH5mJ7qugwnFiX3XUCAhXZfWMhDu5hw0odPPmDf04lGgHh0XF1CnQ+9cVQo3txqTosKqIxDM4btkyFoVDivWaSIFY/yoluZlnWHHcRWMBVHCT0CzqfSCAw7wruS5ZSYrp+ALjC/44UxTh9HyL5EgzRPoSJD1E+FubOB4GCTCfVracM7noNYrK53XSh1k0ByER+oMm+bTAaJ0x3v4LOhXlbkaxD3gA/iN6MtunMDfNeFWYi4lWI87hfgAa6AO1Txg6H5QxJzxnCXCZhL6h8UQJNd2H4kKZa0mJ7wUgR07TX2SUQZtrOYZvcBRR1xOZtZV/e8sJV6eAYGVpSf4JVGzsjMMegYssjcfrlfWFArtQGMLGec55czyRfLesgL9/c3nEr0SvRB8XHI3Um1V4/3JjNx/EXL25cZOgPUGBUFTPBkTMT1BCGYnU+/1Zggo2JiUilOpbb9cz6xbjSkON9ax5boMxeTfEM2VE2od877niFiP3DehiTxmBUsOtKz8jxhgPp8YhODf6AR51vH5OLiqiRqjrIP5+4bLvzPB47n92+pFMwdfN2Le3Q08jC5Z6k9Owc/QqvXn4fGPApPGp5B8HnXS9J2NFP/x5wO9IAFDRp5nw0RTAzkU0VT2/EJK3a3Xy9aZ7y1o3sKkzeXhnKuadfq+NcbISc1tyA4KKvEsmz6JkkGkQBH5xF6ewzdHiYrYKG/1HDE8mtF0f+Qdq/7jd6MR2vNIXgbrPDuq82uaHHA3h722ulTP28Pjbivsp7Fb6WnNpI2rTMaP06hKI1/lI3zMK3aEWa29B9eibSpbOFl7ymM3/rxjKSqJLl3fcVUS4wZ47Nk/IzQYd5+/YKeW/5qjUULNcsvRWjZYbGekg2sYHYQxpjiqxpV6PlRsaAgqtbj0I7g8w7FbkKTTafO
 2Z23AuID
 HfizABgEygHkrz/N7z2snlEE726drKSoEh8SPHQzQPf8+/W1w01ixiAMNhLSbJ8qT79K/K91P1tU3Ol2eywBGU0Br9sBvt6d7wG285yIrxTFgTSVgbr9l0vA01ekM2JJ47+DipWwH3qbA2F+SJkLuoOTCkENffmZ55jc2PyvV5DhNM5SSh6GeP9j8qfZunpdKkFaoKuOh44w9uc8+5jA7niYiaJ8SjgclsyFphRXvOIdyuZiisaYbd+BipxhnK7BKoFQwNZezKwg0cvpQjbBRJ/5EwiNKODB20BCBbmFY9F9F2v56xwo3FVYYByuFHma3/s826gDHf+XwQ3gjzyPH+tXR33808WQi/v08IchfM4kfLXOZyOrqHPbpfHeHcSdChJ+gIUOuCSd/RHXQknPKnQaTkheW4QB1ii11XlNZMuiERrzFAF7FfnlTS0Y9IMY+mNtUvBMVCk4N4BXylVlVLmd2MYt0gFRZ7pC4/Btm64yjhyQEcJ2C8nXtSTO0GgQ7Ltr36TapcG438d/cNULGLQw0Jb1K8+rN3y+6bLZoaBGIHV6hBnowevH6ytlPCKnFQ8Od
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 02:41, Nikolai Dokutovich wrote:
> The function takes a vma and obtains the mm from it.  The kernel-doc
> still documents an @mm parameter that the function does not have.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  include/linux/pgtable.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 66d369870a74..c8932dfea8cf 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -658,7 +658,7 @@ static inline pte_t ptep_get_and_clear(struct mm_struct *mm,
>  /**
>   * clear_young_dirty_ptes - Mark PTEs that map consecutive pages of the
>   *		same folio as old/clean.
> - * @mm: Address space the pages are mapped into.
> + * @vma: VMA containing the mapped pages.
>   * @addr: Address the first page is mapped at.
>   * @ptep: Page table pointer for the first entry.
>   * @nr: Number of entries to mark old/clean.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I'll pick this up soonish.

-- 
Cheers,

David

