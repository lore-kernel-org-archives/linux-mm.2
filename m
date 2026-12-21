Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47FCD606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF7VYyMN
Received: by kanga.kvack.org (Postfix)
	id 51C946B05B0; Mon, 21 Dec 2026 04:07:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F2876B05B1; Mon, 21 Dec 2026 04:07:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E2B26B05B5; Mon, 21 Dec 2026 04:07:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0E35A6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:07:55 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 806B3C14B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:07:54 +0000 (UTC)
X-FDA: 85567412868.03.A6F7035
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf17.hostedemail.com (Postfix) with ESMTP id A759740014
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rF7VYyMN;
	spf=pass (imf17.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797844072;
	b=BaDtLKm4W8k6QeA1cYYF+3uKmLOhSVl+H1Cbad+2tPFbjcR3X6rqgpf5hYwKcFvMcpP8Yx
	VXroCT5eeT2rtRV1vQX4OP2SmA2kHnJknm0QX7bN7c1/Kh7MslNhou2ZoBNzM/3hZ5jQ97
	UFf0dWgRS6m6XtBAfezvyhCyelaR+q4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797844072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d+oH6Ber1BJzVHc5MAw88NIKiT56pTPp6tdb3czIGSs=;
	b=6kWgttrmiLtD7fOgKWTnt6tuc7D1wWu3z0Cto6pjt6PmGXqCVBEUjYiQTblPtnJKv/6K1q
	NmsLQk44f0sC7qRjGPACgqrvq0Pz5N/8Zz8Wuzl9BbPjBDVvhQgy8t+vDJLUX4gRTKpwFx
	ceqoWwMW3G8sTWkx2M0jGEqA1KjoIfc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rF7VYyMN;
	spf=pass (imf17.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so722806a12.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844071; x=1798448871; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d+oH6Ber1BJzVHc5MAw88NIKiT56pTPp6tdb3czIGSs=;
        b=rF7VYyMNLAH8/yZPrLiL2AxLaPxWju2Eq9F6l8vg3Dp8cGzkzAvJ7ofZvDrHrwsobO
         mdG7i/zUZ4FU1MP5dZoPcvG15relt4oYMnpR52fwpHZ7WQYxUSDkUCt2oYZhplr+vUwk
         aYIVhLMz8ihmFud4/3K68lcbmEin8r9uo+Y1x2Kglxk1AiyUx902VPZ3OqqgW9mKNdK6
         JG3bddDd+5CZD/fUIZLWR/XfP3RhKcTAUg6AjhD49Eb+/Ty7gd3QhsruUhLVghcRcwG4
         dzhk0HMw+k3wrnn7xCDs99MzMybikpri4z6OYL8PysJm6mXzieSCxn9EIEFiQgXLZvQp
         9f8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844071; x=1798448871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+oH6Ber1BJzVHc5MAw88NIKiT56pTPp6tdb3czIGSs=;
        b=QCCiE2KcXztfk4FlZJOS6CW0e2EsEQtSxz7vcs5sRJEtURpYIMcAOn4d2JOAbLRql0
         yV6r7Jd4961uqS030N6A2OF2063C7q/5OUNbfePKBF5TNfhk5qsdX4CwuCGWqAJn4veR
         mOa0FpT5qjg6TgEYjoUY92/lAaaYXj+G7G4hyS/b/9el0VpeMmKwpvM7gisjSahg8j2J
         IW7YERiqN4Sa/tsPL2nSV2etTEsVGwTURJi/Spk00Z5AubqWE+sBh++Qp0TAndX5hVfs
         HB7xr9wEEK36QHjBbMfJSI0cylbWftspp3okIyO5FFYaIvcHqFZDjUzhy2S8c7+HXvWO
         5N0A==
X-Forwarded-Encrypted: i=1; AL+hErFb8/nBr6nKqWyGx3jqy7AlLvcGI3Ar8BUUOIQT8KxUtiHo5AHNNCvzZXoYAqV8KI3ol1JzDaK7tg==@kvack.org
X-Gm-Message-State: AB4q+uFwVDgZg9DmmGT/JurGw/KnvUP347h6O5owV2CiEdffeP8EHi6Q
	FjWoSh0JuZmYW/AcQSpoXStGO6Kud0TurD2koG3brOAbanx/sAiftugX
X-Gm-Gg: AZFdTZcK2jluJ+y5UIKruzDZuz1jSe6/DzabGUenqRCGdCV5cscPDr7pSWIRqtUTpRq
	zTAv0itPEKA2w6vEOV4QeDIVmgkFYzvqLm5Vzh/xxdhYuKaplDrmHR7YaiNOTzljAUWSKfdXZdg
	ErAQOl9BY5r7fkg/eiD+n9iNsezlSgVeOPVT2355UgLTxiloEvvo00jpDjyrcWAKi1MtDtQsclH
	4CFeMW+RZmekzxP65xBf+KZsg81yOBnUgSdsX/gxtCQVKRGfyt6WrToNGFekEzPUQz/LdDO220e
	MQk0Qw8QYbZLoZtcjgLC/CJ9+pwbOo6FqpODF/piTIQmVLbyrJs8yLnhfZ1B/LP3Qdgll33/uMD
	70UecmJso4J5h4qKNSX7PExXofaRlBgHDYVuA7LM6PpP+aypSdSexRIzFPhpgc84sJh69HA4LHO
	lXSbz1JG303Ashs7LUx4a6tJfSLqYpQm9hC9Ze32JGs4JjDbnX1HQIbVJbXllqaQLgORQpdO/a/
	wE/C5KkxQpJZzxA4Y46AGW3XznGnRLI5tZ2EmadXJK19ldKcLbVcOQDwi56/zRFwcnTWjZNVyVQ
	Xlp2ltEtm0NN0LEXFPyNPCTNqdGuo+93e3lf0+xtPDPgt6inFKIRTwapopDCfx/pJ9YcZSb8Yg4
	oswgUKrtYcd7W3RkCMKo=
X-Received: by 2002:a05:6a20:a111:b0:427:e9ea:b65e with SMTP id adf61e73a8af0-42c3dea015fmr4945620637.21.1797844071443;
        Mon, 21 Dec 2026 01:07:51 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d090324sm5127492a12.4.2026.12.21.01.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:07:50 -0800 (PST)
Date: Mon, 21 Dec 2026 17:07:44 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Zicheng Wang <wangzicheng@honor.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Hugh Dickins <hughd@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Ji Zhang <zhangji1@honor.com>, Tao Wang <tao.wangtao@honor.com>, 
	Kunli Lin <linkunli@honor.com>, linux-mm@kvack.org
Subject: Re: [PATCH v3 1/2] mm/shmem: use folio_inc_lru_refs_fast() for
 SGP_WRITE folios
Message-ID: <ayjsPpTFuhadFFbk@KASONG-MC4>
References: <20261221021644.2890982-1-wangzicheng@honor.com>
 <20261221021644.2890982-2-wangzicheng@honor.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221021644.2890982-2-wangzicheng@honor.com>
X-Stat-Signature: 3cr3wjb5rnj57ssyzmtsijjisiqb876t
X-Rspam-User:
X-Rspamd-Queue-Id: A759740014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797844072-790854
X-HE-Meta: U2FsdGVkX1+biWGY90mHw5MgO+Z7JclsAm98kXXTMw5PlQJ8xdoqtpWdkUbxeWFD8A66eGP6usbyJf6kbqBvsQOidTbZvwoiP3wkdFL7f/tzF9bcUIb3cfjr+F8gk8eAeMbDy5nJDdIiX+sn5rV5OoNRExLmqyu1OH/HskO/NLenTNcttCvLEGLyFfhFGwyzrH4vR4LdiJfhcq1Rlq3MyeH/zUhw8cVTlJ4fIiKT/CGJio8GCDlJf7prIbxdKnFt04aITFxWb4AsP4UiYSkoiAB/9lZ++gKjGrB1yHNoLtzlRfqEW8B2ULG+1MXXWOwScEPoTTyUcGnqpgX5+7/NrYiyrwRwHWar6qfeP5FdWb6RiKnnk+98EVmIMmn/3OTBCDntvFCu4dZ0rMf4WIXN5jY8ras4atLyLvXiCGHyw45S1xZMFFcRSB07Tn6ebwlSmJcCuqMtYC6GBnQ1Iov7pAYvG/TG9NEb0A7Juv5g1tF9eCIUB/s6yNFVmOrvNHpe/1YFyqSLRNbtnikz4vG64vOUQJ/SscfufQxZ7gNfrU6LFeQXJNDc49qJM24RQNF/rw78ti05fzO1tvJxc9WpfooRWap5rbDtlTaZOQ7WTaKy89hwtHeY8P3iNwqpvgNDcQZf/AeAikbwbKfbvt8gXad79/UyIHwZRFvtgWgLRM14QXyUEdPDKMeQIEPbtp14gu8Rb6P0SO8ArEEPwkUy1eDEwTu9zn5Vh2awTH1SxAZB0WRydmhACusfBmXqIUIfSSZ2u+OIPfm3iEpDJOVhGaI45DMePDP6YOVNvrOoXivnAQMBqcRStTjw0Wk7riNl0CaWNzPlBVQVo/71j3Ee0evrEiQlQWrybAaBromWWwoD2BCNV6IHqFryo9w3YUDHGL0D65s86TPM0IGvGbMPNPsYfc63OMwXwHRi2jDViXhLiQbKNSoN5TwDL8UtSUrXJYb2ogeI8GzDzw7Jy07
 Kav7jn6m
 lPMu0kWQz2ICrMHU2HH//KIRtHCl0OR09ZwkQujq3tEB3GeQTaBCCWktbeg5+pfVbLWre7LQ0dXd3fS/2ZT36vZ/sESEdQMORAFV6JMB2JbRrUoyTMfIK9CrNwy85fxnOLCVIVWFwDLEorykSh6YYzfuNUkXAyLIW7aYpyGkyutd3DlmGHbEWWCIrXFcWJ8VPUinbEHqj6gxeENY2U8WEMWb1e+x97OVOPcU2NxKMCriZw59wvInpkqeNutQeDcY8Joas+6Y61Dbaeh99Qslgba+YWivp1dl7XdvC/G2AS0JtuGeYSnNlHA7dFjDdH4eSznhiJhzV92uSvRkt4aG7gyVOxPnu56GSnxVBHrhydRi+i2IloREq4IsWSGJYre5G7RteZMQ46sVfmG/cqSvrUnTd4L1bTg032/Y/6NCfChUCIoiTUYKeGzfMLf/jE8xa56qIxAArLLTcurHjNCFm7zcM2pTC9vdKpQdox3KZz98NR7B3PH2r4zHt+6f7Z/KBNf0VXJtJh5fRZ2dRFFzWrdpamLYUqwHu4oo8FpfUtN7J9SqZSzKrnINK/V1CWns5d+34NzVgOm2B2uL4+6uDQy2kFUr/+D7P7eTSdHH5veJUdg4QkOnA9nqYVWdZ5hpimWmhoMeZIg5NeWJJk20HtMsQTWAhhHsv7p/FyOOiszaaxt3pMrujwIcXaOzKGCUUxLjherMO0dbBRwIvRJ8x30TiXOJZkVOaEJ8y74xptBAtlNukqkaQGR4izDIiYFp9ZUaXPqm77ia7UGvk7+dha0pGDdmKBSmKxLqY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:16:43AM +0800, Zicheng Wang wrote:
> shmem_get_folio_gfp() marks a freshly allocated SGP_WRITE folio
> referenced with folio_set_referenced().  Under MGLRU that bit is bit 0
> of the folio LRU refs count, and shmem_alloc_and_add_folio() has already
> passed the folio to folio_add_lru() by then, so the raw set bypasses the
> refs count.
> 
> folio_inc_lru_refs_fast() raises refs from 0 to LRU_REFS_REFERENCED
> without promoting and without touching the lruvec.  The folio is new
> here, so its refs are 0 and the result is the same.
> 
> Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
> ---
>  mm/shmem.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index eba2a22af9a0..ea824ae5c513 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2826,8 +2826,9 @@ static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
>  alloced:
>  	alloced = true;
>  
> +	/* folio_add_lru() may have already put the folio on a gen list */
>  	if (sgp == SGP_WRITE)
> -		folio_set_referenced(folio);
> +		folio_inc_lru_refs_fast(folio);

Looks good:

Reviewed-by: Kairui Song <kasong@tencent.com>

