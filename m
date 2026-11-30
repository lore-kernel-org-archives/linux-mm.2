Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 519E3606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW2xZYS1
Received: by kanga.kvack.org (Postfix)
	id 6BAB26B05B2; Mon, 30 Nov 2026 13:36:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 692516B05C0; Mon, 30 Nov 2026 13:36:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 581846B05C1; Mon, 30 Nov 2026 13:36:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B5BB6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:36:47 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 80C78A8930
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:36:46 +0000 (UTC)
X-FDA: 85492641612.07.18C10DA
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	by imf08.hostedemail.com (Postfix) with ESMTP id AD9C116000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:36:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IW2xZYS1;
	spf=pass (imf08.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063804;
	b=7pRj9GiSSOMJWdmZBEKGWk2zc1wwXP1o5XEKJu9TL+XoD3nU8M1Gn+NcGmbn9BPzCxRSXv
	y0vBCmR/KnhEJzl71npSc95o+S99NDjCwp2AOZhfSFHlor1XDJvXrtX1g21cnyZxh7EQ8J
	HYWq3xcFaCtd/5VRiccAeg65T9BK/QE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8a0gmYOJFJwxERemNIvjy28wDQTUxXViDetkXjYI7hc=;
	b=xu1Ja+L2lq8hUJDz/AiylN+1HCfUtMSj7QGpnkat73596Ii/nezxksGgzvjyHVpmFUBILL
	YVtqzV1QjkKqnhOGG3R3S+gr43KhnbEfk3zUXJKlBXFNH/EQ0oMEf2Erb0WNVDD6mtwrBY
	ykBf4ydsHIQkkdocajDbWiVBiGX1NkQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IW2xZYS1;
	spf=pass (imf08.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-716c0217635so12858633eaf.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063804; x=1796668604; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8a0gmYOJFJwxERemNIvjy28wDQTUxXViDetkXjYI7hc=;
        b=IW2xZYS15KA+wrjiwmQ+vthZuY2MEQwXM62fqNVQ+r9LWfvADCyhK8I5Kpp9NlEcUR
         4gL0zSAA7exAQrpBevJo9NZoiWrl7n9j770pHOB41f1tIlD4yBCbdyq0haNSC3tc8/yA
         JvFdacM2QZHZla+b0fc6jtI4I5LDxf8EUDOTiQv6h3D5PH+LBERofXtMBCYDNcQf/hzh
         S4yj4Nfvj6j9NTGGvGxbDdSbHl/zUiVHd2hrPv7AlJtjfsPhkcgVY3DDUY4ViHxySBv9
         kvvEc6cnvmlxHbHmN8Pcfrv72Zw4LB88vJxqsbItYX5vI3BYyLVu4jwhZ78lV0eR96Hc
         vJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063804; x=1796668604;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8a0gmYOJFJwxERemNIvjy28wDQTUxXViDetkXjYI7hc=;
        b=Nwd3dEI3vNExCxrjmpLmzIBoUh1GNGhF57JYmdFIBIrQO3bQLx0MlgWHjd0smUjmbT
         QAvJHw8MUdyv7AgjBr7p35KG4JZQoCL2RpEjb6NcjrWvCR1Z09q3nJ4um00dF92r+P+e
         4OR7yHMAyF2m5iJDHONXp+FvYOb0EHHbpwT1ES5fzJ+EQn1wWryA05VNC8spdBsEaN+r
         uCecHcXSpVFDmT6+VadRS3GsKZTQWUwZ039GC//+c0LbmtkAGO7T5LGehWhP6rS98FiU
         qvGomMRNIKnFZjy7QjCfwDqpeJc1Uq/C8zh/QWzK8QgfaNziBJ24vS3Bom5vqHBnfNwp
         EgpQ==
X-Forwarded-Encrypted: i=1; AL+hErEdmtcVM2iWaTY5kP+DAiufEDenpMsbLDpQCN0mfna+wuc6Qz7mTrU+cMVi33fv/meF3d5cmlqKug==@kvack.org
X-Gm-Message-State: APuU4Z9rnTLO0UZofAbZDOSt8+7q5W6sfjw0f4MWmChOSlN4X6bfsqXJ
	vCO9XdLLmfYOn16xZhEf8FFtarspqtLhiMB573EiksbfK0RGC+DZmbw1
X-Gm-Gg: AZFdTZdhSoLSwH9Uv9njVbYs3R6GEmlHHMJg7YQpYQO0uOcHnPkDm9o/HntSW7yOeZR
	6CTv8XabnRwxx/FQEA9KYPjgqYjvQhQ6X0tPWFYO/bFp7iaGmaNNmVX3jwA6jXzsUaX4up/XK6u
	0u/qFfMQz0deFpZ/pmR3l2D/Vtwo1wfw5dhIxkofkLxvX/GesoX5j5oB8iw9yMKztWt5XZ0Q+Cc
	ziaj6iGUl++Iqo2sOMWRqArEsgkuCC109ddu6Ic3XkJoVaAEtJpFJxzD1nM4HQfELe56oQijVPH
	PNte/eteEZZxWHCNhD5hGne3cHIl5UpG5+STsELl438G2DL9XUpqop0oUEo9+yVFtf0KJ4eiw5b
	zr6+UZ8apEW2xky8OBQ+urxBAQsN5753LiS6FdfaSE4qShR1j+am7cXcIhv6zGYXRPUYzQEeq/2
	XeXqK9FziPK/XdgbJ2IYg0Q9hSo56+xP8sGz97Ip6oS0Ex6XHa8P7euYGHN/MZ5420vdS/qPwxO
	nYeXMULvnxpsy8onpDvYkA8Zf3yq8s2Tq8V4ECNV/OMpOwEWSX1B7vznRRfGblPPLUhuOqp1DMS
	0fDZvXu3KsbG8/KO/lB6JgImvNZDajwTfFAtPYbvCTfjCS9a3dYEwWcVOzKHSQ==
X-Received: by 2002:a05:6820:8583:20b0:71a:e761:698e with SMTP id 006d021491bc7-71b39468c2emr14204160eaf.12.1796063803583;
        Mon, 30 Nov 2026 10:36:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b6b680b66sm16212773eaf.9.2026.11.30.10.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:36:43 -0800 (PST)
Date: Mon, 30 Nov 2026 10:36:42 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Barry Song <baohua@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Kairui Song <kasong@tencent.com>, Chris Li <chrisl@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Baoquan He <baoquan.he@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v2] mm: free the swap slot of a dirty swapin folio
Message-ID: <aw3AUYhqsYnYUejg@devbig011.atn3.facebook.com>
Mail-Followup-To: Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Barry Song <baohua@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Baoquan He <baoquan.he@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>
References: <20261127142357.1112193-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127142357.1112193-1-alex@ghiti.fr>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: AD9C116000F
X-Rspam-User:
X-Stat-Signature: wjsmexoh1aaee6yi3k1ixp1ojkttoqms
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796063804-196877
X-HE-Meta: U2FsdGVkX18ZhyRkRoAKpdzo6lrWT72iMDBz+XJeY/BwG33l7VVuQgRvB68hpJj98gHdyJ0pIlxLU/uMKy3RvOffWlXyrLGKVMmdwyyb4oktGr2yE1MGsdKRO8YUHdiaBQAJU5F7FgYpNhmWKVkZzBQ4KsUHwZLRditzpuKOVLfzVlNt8hLACxUnhVanINbS8n3a+1/0wM+wgyY3A3BjvMQLxjmytQv9V7yhYgGMJq38fnDfjVbCjkQVy15mzOPO8Lv0WjT1IxAgl+NG84zd9acVumX37MwFkCBafdjz2cRJLm5sKr+mwYuudvP33iZGEcnRrkDVCF7OfKQqc/7jwPqi1vWRWhQnUxVcRQK+yJeJ2uQUGMmiZ43rX//pL18/v5jrOimrlFzabw5ttIyHXUlRt1Mg8PdXPKrjJ8VbiItrnsM+NduPaAUKu8v+b8GBISxmcUwX/CkA26Dn/rnVskai2RFVjv7rQKR0rQuG+xTSPKD8ymH60E2gZWv/FLgUObjiQPf53EJQkco+4HZHXlZPvRoK/To9Nov8Bbc0qCzUhyb2FSNQScdt4enk4WxvA0mv85D8pPpjgZKpllaBKWZ1zmJWi6dAcYcZMvSSi7yq7S5S1SKPgM1ZKU+hEGhN7gB/UfTZKGE1xm3DQ9PT5MVbXO8I09IbCz2PqnEUYkOJPfg2npBdAx2WnOT8iA0nXuy7ZumB60skCKLT3KkWgWoBlRDFKCwT0HMLOXTdASzYCfZoAlzZ31Y79VLLCO3aer/H6fahicKP2RsbcH+aCELB0CZASInKClEzg5o2inFVSiux+986Lycf8Z6LcGkiqOBJ7YXS3wsGhl1AA/lfkeX7pheD4oTZXKyBEi/piisr5uedhX0JClsG4McQ8xIGCQ/5C9mvoOdjXPc49b0zqTvPRUK6DDPhc+aELqzscJhAPFFDMZ25wcSNs6J+lFi2/ZkQLM+YAU5RFnXOH14
 3Dua+cSl
 Cbdh/j2KcmNVO+8p66DXn76tkC3OoMqgv45cgoQwY/zbVqr4oysJTyVYM2wytRm9hQA7g4o2ofWfWTOpWKtVHhPXjuzt6anGKcroX75mXQ7BNzLNxCPSZCKEuKxEQ203TplzBDYLr10jxxEtbWb0YhECRi1ra2LL333A1UGc/S3thaOpto1aMe8PAZ3+uon7FucI6gEsscbpBe7mOPaCbqcOq0C5d8hgoYt1wDLHBx/643MgkEyeR7CiTd70SkhMJMVQrlDLtV7u1TA5dRUGvQoxojqI9ATDJVDKetZdXCoHn18DW2vwGYLH9MEa1IcNJRfo47k0aiuNyo6zJF1Vpx4hnZ6tVbR74QQ7oEn7/2cgilpqOZmdTTNFEphd4mYN5DGSFXLc+rlH2FnucGUz1rgOQToXlHgu37Db5sE1rEBrLm3LRchHnzIGxvmbgD3yXVw1Y85ZO7ZaD8unRMVzqlKo5OdLqvS9L1TDwnxUUMkChd3G3M1oWeAdTlyOaU1sxk32RWmwi0HZK9VvXdkyLCdzT6p+kyHFAS0W15tjIBnqHy1ej1iU79pXCEU+R4+5gWJnW6r47l9pMy/jD6uVQ8qiqxutSACL7nbkWBk9Ie2rcj2fd4nPtSi3CKFzhy3rW/H/6Cs6ZkVToCwSSwRFLUlsfbWAkWazzec4DlvqDa95HPxHTjjxOexCNks+iyS4GnzXQdYWDmU+yMhfVhfw3hF3Mc//70q+SHV71g6bTuu6K626ZQ4jFIhgonk4AXDkDSpLgCyKLz4/gDdsTkBAyXtxaqXGAQIuzpuCX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:23:27PM +0100, Alexandre Ghiti wrote:
> do_swap_page() frees the swap cache of an exclusive folio on a write
> fault only. But when the folio is already dirty, the copy in its swap
> slot is stale: the slot only reserves swap space until the folio is
> reclaimed again or its owner exits, and the folio has to be written out
> again anyway.

[... snip ...]

>                      base            patched
>   exit time    989 +- 24 ms       502 +- 28 ms   (-49%)
> 
> The cost is paid by folios that keep cycling between zswap and memory:
> each reclaim allocates a new slot and adds the folio to the swap cache
> again. On a kernel build in a 600 MiB memcg (-j4, defconfig), this is
> not measurable (mean +- stddev of 5 runs on bare metal):
> 
>                        base            patched
>   time (s)        592.4 +- 1.1      592.4 +- 0.9    (+0.0%)
>   sys (s)         256.6 +- 1.5      257.5 +- 1.4    (+0.3%)
> 
> In the worst case, random reads over 4 GiB of anonymous memory in a
> 3 GiB memcg, so that about half the reads are zswap read faults and the
> task spends all its time in the kernel, throughput drops by 1.1-1.4%
> (mean +- stddev of 5 runs on bare metal):
> 
>                        base            patched
>   reads/s, 1 thread   37310 +- 182     36889 +- 77     (-1.1%)
>   reads/s, 8 threads 291937 +- 802    287954 +- 373    (-1.4%)
> 
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>

Hi Alex,

Thank you for the patch! This patch makes sense and looks good to me.
The numbers are also really great!

Sorry to do this, but I just have one nit below...

> ---
> 
> Changes in v2:
>     - Free the swap cache of a dirty folio even when not exclusive (David)
>     - Make the comment and the changelog generic, zswap being the common
>       case (David, Nhat)
>     
> v1: https://lore.kernel.org/all/20261126094318.244973-1-alex@ghiti.fr/
> 
>  mm/memory.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index d477a4f986bc..c83c67cb759b 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4711,9 +4711,12 @@ static inline bool should_try_to_free_swap(struct swap_info_struct *si,
>  		return true;
>  
>  	/*
> -	 * Free the swapcache only if we are the exclusive user and
> -	 * this is a write fault.
> +	 * Free the swapcache if the folio is already dirty, or if we will dirty it
> +	 * immediately afterwards by writing to it.
>  	 */

I'm not sure this comment really helps explain why being dirty matters
here, which I think is the interesting insight captured by your commit
message. The idea is that dirty folio == swap slot is stale, right?

What about:

	/*
	 * Free the swapcache if the folio is dirty (it has diverged from its
	 * swap slot) or if an exclusive write will make it diverge.
	 */

Let me know what you think. Regardless I think the change is good, so
please feel free to add:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Thanks again Alex! Have a great day,
Joshua

> +	if (folio_test_dirty(folio))
> +		return true;
> +
>  	return (fault_flags & FAULT_FLAG_WRITE) && exclusive;
>  }
>  
> -- 
> 2.53.1-Meta
> 
> 

