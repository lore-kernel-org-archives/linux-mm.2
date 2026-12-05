Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B415606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpOnr/mZ
Received: by kanga.kvack.org (Postfix)
	id C057A6B05B5; Sat,  5 Dec 2026 12:42:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDC5B6B05BA; Sat,  5 Dec 2026 12:42:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF25C6B05BE; Sat,  5 Dec 2026 12:42:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7DCA96B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:42:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6289E1A059D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:42:14 +0000 (UTC)
X-FDA: 85510648188.15.DC1901F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 91C98180005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:42:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QpOnr/mZ";
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492532;
	b=QAAOPnCtEodxd3TOQ7L5OKaI7Mps798oPCPczN4GUHf92n9kiXvyH+l8yQnD6dTXJUG8Kv
	H+zbfayYJzixCVVULA5kSCPhrim9a/kwCsgotc7HYT933AToitgiKLjPw2sEN8QLJrpkXX
	F0npsfqvBPGTL3u3boB9GWaUxvbrJ/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jZt9j7SzbzRkX1W4F7ZP2hUOppGOtdSbS9SgDY0VoTw=;
	b=7WzrBiaMnYvQnLKb9p+D6TCj21v5/Kukv/iIBRaYDesxHt6AX1sy7KcfL+k3Vt+NcPMggM
	jtfUcVIwXY1eLv5MNfhZJ2n+UAQKUQGFT5V46tUNqDFqTk4zYxZVMPWBMf88r1bAbYxk7U
	0zAG9n1Bec7We+0PTPlXl291M4qXink=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QpOnr/mZ";
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF2F8449EE;
	Sat,  5 Dec 2026 17:42:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3B01F0092B;
	Sat,  5 Dec 2026 17:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492531;
	bh=jZt9j7SzbzRkX1W4F7ZP2hUOppGOtdSbS9SgDY0VoTw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QpOnr/mZw/aPfbU0Bte7Phwtqqw7wClcaB9YK5TLcFnxDej0KzlkaX9YZz3AWeiyf
	 ae/RQi04HlEKixNVzmfnNqAhHPendRh2OK+7HTf8yFEbx72BAD/RAfbELpdiUmEXmD
	 NyzvmZwioi4+OXG2ljQHLJ5UFlUyCslZUI39GeJDQOpmL6OgXg8judYNamyu1FM5SO
	 Au5944oPyXwLtfI45W9d66mRiWTadkzMDp2sU3SEBhc9B2eV21wxpexknxfqrkmLZf
	 YNWmKLzJjp8s2EgzyUvyp4Zmf1OeF7OQZl1aUzHdIl+DD/9Y8kXZgHvu5tE5MEKEIw
	 Wt8gHicCKATeg==
Message-ID: <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
Date: Sat, 5 Dec 2026 18:42:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261205165318.114891-1-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 91C98180005
X-Rspam-User:
X-Stat-Signature: txdoka481guw19dyyi8bwz3ma5bxs4e4
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796492532-418547
X-HE-Meta: U2FsdGVkX1+fbtVtpMbwvCtHjzxwFW+lnHjymgHDONm/9qbBH6q9vFO7xUUOQdebkK4Jaodb0QWXhxzm2xdNx2YFZS3VLon5X03f0MbX3ORVA3QoUgbnoY6lbkTGcDRGdHMDb8j7T3pMbyyeTGeAGqw3zmXiIqB7Mlmlbc9xHX7NomyG33pbX/CIEW78you0Ap3dxCXGWP4duzCg+4lTW2eibh5xIV8wU+7DLdN5Mcz/SQM8UBksUP07lJtCh6rgHjAz85L9E1BRlYdmC7+GAEcD90htGVbW0YHkgQwqCkq3XvecYXYLOVEyGk6RMECcOtuVuUPRLkaff5o1roiSFLejavLdi226qMGZLX1xCSiNkY/ieiHJR1tzZCz6D7HL64e7/d+Vl5gSIAKUG0BUtrgD239tRoRVF02CfguGz/VHFyAIeGYicz2EQvDI3JTvcfmAmc0dt8RRJ41RhY+LiUHGy5hW1cpESqaDrh51IRNZZcnATHZFd7bGi7ISKwHYWR4MzFZGoKS7wXAlNfI3v9Burd38iAKE8CKhDZaa3uPuvPwntX7v7C5m0ysde2yW89QpxkgwO1Ov2PCUW0hA/7FMigQr1JLYo9ScJ3P/ZANWVwmALRPUu+H0aTH6+ErJJ3u373lmZ1b383wKU4TMaqR+1p+vMWMhjqC6Q7koPuKAoJ+G2kXzgP/5f28WmpqGG9yiDQ55IgG4RgQry8CdHbWatV8vaUjULsK1LYJ/aYc4dpeSzlAPeP4Qux9M28VryiaiGLCZurztdzL1pH3KJMrTa0GsaJ8i6VYi3+xkpppLm5zdxJ9hihRRANyAsLF5ZOE2Y5NdCT2BeqKq0mXQuLHP+YFUdjTe0gNmG2MuPgUOYflJ2nd+EuR4FDfSHXIeQViMFKSQLTUw0TNtXBhcJhkUyRu2cI2XpC0r3HCfPIhwXiHNwNPnCSbwiFTctp224AGOCgx9xJwnJSXmW6/
 QKik0n9w
 0nn4Nj+uZO3qJF8uOWwEdgIsBH5YU+ZRMGikgEd/DiOb9CBrL/HhjyExXBEvmX7Rq35X7RtTCQJ5xVHU296PMMr27GArIeemwwb56gAr5SFt9RRVGxyt7S5cCyyqLnxUOrPkWJKXOvvio0FOJbX2rVRnORSOimkvYoQzxGlulX5HZfrH2q/5DadLvc7u35mgWzuyzLlMqFVcMhEKcdViHhh4kCeQmlW+5PnJcZHMmSe4tD4vXN/qGPeVEI1cOk4MwT+kNAuj0NpZUkxW/9DdSfT2HacRFqF5AILalPE+qF4sT9pI9Gzsqsbg6gkc16zXlcTw5KGSwZk8Uj1PsvPp5M5tgo5iY/JKwMwNI7d1DY/wuV7a4UJtjhKNDFcgJxP/Ej1fNt0ruoTfp1hAccwOA5mQchWYJlN5BehtRYGfTXCy0sEIbucgIKV2HH4kk5X0R46deCvbLNZjxEM/398x1lIAXtTOQCuZo/zp1kzhp9vm1mLJFPrgHtFVWwDTtZIIzO3NSRBJo6oN2KqBQSyIbEw3JnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 17:53, Jose A. Perez de Azpillaga wrote:
> shmem_swapin_folio() allocates the replacement for a swapcache folio in
> the wrong zone while holding the folio lock, usually with __GFP_FS.
> 
> The zone check doesn't need the lock, so allocate the replacement before
> locking the folio. The folio can't be split in the meantime, since we
> hold a reference to it.
> 
> If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
> after the swap entry checks.
> 
> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

Thanks, this looks pretty good :)


> +
> +static void shmem_replace_folio(struct folio **foliop, struct folio *new)
> +{
> +	struct swap_cluster_info *ci;
> +	struct folio *old = *foliop;
> +	swp_entry_t entry = old->swap;
> +	int nr_pages = folio_nr_pages(old);

I assume this could be const.

>  
>  	folio_ref_add(new, nr_pages);
>  	folio_copy(new, old);
> @@ -2427,7 +2427,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>  	 * cache.
>  	 */
>  	folio_put_refs(old, nr_pages + 1);
> -	return error;
>  }
>  
>  static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
> @@ -2546,9 +2545,10 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  	swp_entry_t swap;
>  	softleaf_t index_entry;
>  	struct swap_info_struct *si;
> -	struct folio *folio = NULL;
> +	struct folio *folio = NULL, *new = NULL;
>  	int error, nr_pages, order;
>  	pgoff_t offset;
> +	bool replace;
>  
>  	VM_BUG_ON(!*foliop || !xa_is_value(*foliop));
>  	index_entry = radix_to_swp_entry(*foliop);
> @@ -2637,6 +2637,10 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  		index = round_down(index, nr_pages);
>  	}
>  
> +	replace = shmem_should_replace_folio(folio, gfp);

Could we calculate this above and make it const?

I'll wait for Baolin's review before applying :)

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

