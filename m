Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E184A606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GJ3bnrxZ
Received: by kanga.kvack.org (Postfix)
	id 020BF6B05B5; Mon, 14 Dec 2026 20:11:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F14D36B05B6; Mon, 14 Dec 2026 20:11:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E03476B05B9; Mon, 14 Dec 2026 20:11:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B99296B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:11:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2B8F216048D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:11:35 +0000 (UTC)
X-FDA: 85544439750.12.910E6D9
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2CB5B40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:11:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GJ3bnrxZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797297093;
	b=6cupgr1hKR1n8TKeTpEGqmx0o44b4pfjNHJYNrad0uMLoeQ6YUEgJUOpMHv5tepzo/WusY
	Q5WBTFSZl38K9fxP4Z6Qb2xiECGLIWBRK/X7nU7chaZX67QtxMJL8+6QTYP7lWJNcccKVr
	5z0OPj4JuFgHyQmTypktge/ZUWFfsIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297093;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZhzqW5YplZf60C4L9qEriGIty2oFkrZ+ZruKsqCT1d4=;
	b=ZniCtIrV+cjOFXJGWKoMgodLDwOJDNLphS1Z4kbwNDUbc+7RPCwPskbuQ5jCzf5sP8nL42
	6dsWeVa5H8JZbx7bXUN1WQRErm2709zoDrvjg5X3KaXmazJM4I0jcek6BglPPPZSsdiZLb
	T7t2KK/mE8S40J2+wMukFbGsrXt+794=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GJ3bnrxZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=T+k+7THn86g7gx6Stz1a9CxU5kviTTs1t4BIfXMsCqw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797297087; v=1; x=1797901887;
 b=GJ3bnrxZBgg8hyGfp7D4fqJ+Mqe90fdC5Es6smhvs5vEEWMUVAwDuFTwoatpUmIGWxMnqbmr
 EtX4dNADKrc6hbaaNda93GL2Ean+m7GmR6LZx6B8moLjhggzOvTXskVuQDvZWtvlJ06ZnaOYs2v
 PN2CBvlWV0MrhhDa18Aop8x8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 710c5ed6f4dd84a4;
	Tue, 15 Dec 2026 01:11:27 +0000
X-Mizu-Trace-ID: 710c5ed6f4dd84a4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:11:23 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	shikemeng@huaweicloud.com, nphamcs@gmail.com, youngjun.park@lge.com,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/swap: update stale comments in get_swap_device()
Message-ID: <ayCTuzHNTGI8irA5@fedora>
References: <20261214205942.73554-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214205942.73554-1-baohua@kernel.org>
X-Stat-Signature: 4s9uckm349rwd9yjfohwhq6dybduu47z
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2CB5B40009
X-HE-Tag: 1797297090-207670
X-HE-Meta: U2FsdGVkX1/DfzTUGM0vxvfPSg2+0usqyau9QfzFMewS1DASiReKhmVXcNdahZUeRYLgcJkubKaIgfh02UkHSvsgkSxWJuDcgKpP6yaA2yeSGRXiUhYwv7voYb4UffomhemV1qdxZBfqbu22s56ZrCKff9zFhIr4ip+4JO6PsUtAVUXGQk7peiZwa2HrGZ9V8Buv5u/bQJFp+LZDQBiMMVaJ3d52tu2mN2f2azcwzZLy5LkhZEobpWO03Nn6FcIqtEyLef/n2WlTz9DzpzOGntgPtFxzWp1Yjd51RXsaul51q3UTYkVHg/SfLC1tGKr974qH0+iscKZpga4H74Yg+JXxNtVSgmIapEu1Q+KEacPx4iV7ADc0AFHKH2D0TBWu8LXbA3v9vejqtcJrjL57H4SPi7HmF4IsJvM9QaiLqhXr8DplU1V+lcHE6X4WcMF4KEJZOmviAEZ7kH/bw8QAu99F4iiz7d8ITcePo/RIcuPZDRrd/Ku6FmIM9xtR1tEnC7fiRpz45HSgiaIfqlP2LB/vg//f30ETykgLL3bH+pAeq4oIK0yRbp8oWIL8AEj6ReegWXsu/J2/xQ6Vv+xpKjoJ4PZBd5zyzxkBJ5872fANb2IM8tTQUJoblHEULmrnnk+MgU4Ad1C8z6tt5Dxq79DcLhHo2ghNHsZLKYa5WN12SIWMmuwPjL6bGdihrB2ZNfdfXqA8C9bw0qPivMgDcTTzJcJdTB1FodLDdryzLMWO5szEKEkvtTUQr/MzdAXFSOeLWNiMSMPIf/AYLLOQE82N8zWwNm6fNHIVYg8t5Uqs8nT8XDKd7E35LC1dvmRhIYBub67Nolwy74gLouXp8cpayBgfOUJoWVypmIPmyfMppQyKBDkU1OXMVj9DWLmtT7WAmOijAjbsurgc+fwz81qCCy7V2NtyiXi/sWTqHFEIN139/jvQ7AScWi4HjgHNk0FVxOlqJBNRLghicrD
 e5Y2rTw7
 L4lAhlO1omERw+3MBzZ2d1A39Uvn0tsTYa46zrC98G+tSCNFHvjj70ZrWPkZYVdj+226Dy9HZ5KVTyAQOQlrpr68JbMPTC/1umhCILh3swlma82dU6wyIMSDvbf40TntMukjUoqiRSP67bYDkh7pespkzXc7piV7xmwnXbV48LGc0E4+3eBHnw+MdtOBPSdXyM0Se6CbqKsGY3ouFH398o18Ugg8GsV4Er4LCRR3y3KNuWe/aQ8m6syHpguPh0T40d+1RfMEHOWvwWG2sftUsxJyRQfsMTgNQZ3vvWVDMq9/cWq8GQbHTQ26KYq3/PsWZcHJGpPnaKW9+z+0OUtB0y5rdLC2OINWx4UWn07yYTsMJd3bUcICbZaUGyg61MWGprMPx0d+b54Sm5tdiK7/pD3gM7EOX9ETNx3vuUura65KEyfV5NhJaRPet3adwvwFdkS5jIgmVXL5RH4ET7jpipZww3AQVSOQT+TMxR5c8WZPVycfNuuEuP1Nb04kh06iGZbW0XJFlFLaaAMciXONrU4fBX9op5JVf9Dn2QLxbxluk4rU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 at 04:59am, Barry Song (Xiaomi) wrote:
> __swap_duplicate() and swap_map no longer exist. Update the comments
> in get_swap_device() to reflect the current swap cache insertion
> path and swap table implementation.
> 
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  mm/swapfile.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc..29a53951b628 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1950,15 +1950,15 @@ void folio_put_swap(struct folio *folio, struct page *page)
>   *   do_swap_page()
>   *     ...				swapoff+swapon
>   *     __swap_cache_alloc_folio()
> - *       // check swap_map
> + *       // check swap table
>   *     // verify PTE not changed
>   *
> - * In __swap_duplicate(), the swap_map need to be checked before
> - * changing partly because the specified swap entry may be for another
> - * swap device which has been swapoff.  And in do_swap_page(), after
> - * the page is read from the swap device, the PTE is verified not
> - * changed with the page table locked to check whether the swap device
> - * has been swapoff or swapoff+swapon.
> + * In __swap_cache_add_check(), the swap table needs to be checked before
> + * adding a folio to the swap cache partly because the specified swap
> + * entry may be for another swap device which has been swapoff.  And in
> + * do_swap_page(), after the page is read from the swap device, the PTE
> + * is verified not changed with the page table locked to check whether
> + * the swap device has been swapoff or swapoff+swapon.
>   */

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  struct swap_info_struct *get_swap_device(swp_entry_t entry)
>  {
> -- 
> 2.39.3 (Apple Git-146)
> 

