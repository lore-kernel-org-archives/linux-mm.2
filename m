Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E777C606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dfz68/js
Received: by kanga.kvack.org (Postfix)
	id 104866B00EF; Fri,  4 Dec 2026 07:10:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DBD36B05B2; Fri,  4 Dec 2026 07:10:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F33776B05B3; Fri,  4 Dec 2026 07:10:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D0A386B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:10:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5D47E40373
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:10:24 +0000 (UTC)
X-FDA: 85506183168.13.FCC6FA6
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf15.hostedemail.com (Postfix) with ESMTP id 47A17A0016
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:10:22 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="Dfz68/js";
	spf=pass (imf15.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796386222;
	b=pUz/wN6HE5mgblMnHDc7/5TRkCtZDzHYQU67WKgvMnzUJT5icsAofMJPv+EIokzHK5fKeb
	8DgnfTpRBpsUROfULrx7sf0U8Fb3OHuDyahwXkC5URGa0Q00B3+5jC/M4dtQuV3cSSJgc2
	DxrDXorjLMPbllJGmlkguIXlvztBazU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796386222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
	b=V+tIrgAmPySJIksSz0L12mxd5mi+kpzF1BlHHoOeArdp9IfbK3QTd37RI/NAkAh+oHDj+k
	ih69EU5F34JBV/XMR/jCgfGqJ8lohzGLNuw97eIOt+xE/7fxK+ZKGYTMKy8uhl+JSsQGyP
	WKsfHkXPMrO1zkB+xYUyqvEZzZeiWzc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="Dfz68/js";
	spf=pass (imf15.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b467581b98so6589265e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 04:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796386221; x=1796991021; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
        b=Dfz68/jstixbSf+0lCtmdIGw+Q+pBtiFGX5jlq9Q35kDZpIDhaKT3LG3tYsnWeVkbX
         qoJhHtMRWc4VTbFRQ+e9SvdfYWbmrTM11vA1cYYi1EiPaYexxEgHYR7bZREfOI4BSyBO
         K8Mrz34RwTs4rWy/xGsZF+Gp54D59bs7pfMp11eZv4x1+637s8uG7BmHoujsNkPSWran
         FdluiKzLnrgYeZDO1sj5gDTmnaTwjjvJ3FjJ62B+j1DqjI/s/Bsuk6LZfMhrfxJ6mmDP
         /l9jQq8b8iETIzc1Mvz13pG5gwvfZ67T6oArZAXqCWsBHp/gVfIhAfbyJAvSVSSMcpLE
         GjKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386221; x=1796991021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
        b=T9MITjXxX/mBG3hg0Bn+oeTao1KEuQQlpEdahbiUbHC7p9lmoezN9Qi6tXrv6Mtf2G
         /5n1K4IkoTJYBaRT9j3xwMFxVp7o6F/9za7nh5JT0VTZq8MCgNWChfgmjXpx3uaeKDEA
         leK3Li21wMGezhLP0rfEUXlNGQx3kfXwmRBmCqQiGENiWWcGQa1C76mf6XJB9SgO6XFi
         TTcEVWPXaqEyei3lXYCdN9+zirGMNrgPAXlDoJOOl5FCZB2n3Wk7wTsyUwEiUIA1uygJ
         EFoPO194l3WYdmc7YLsirND0Z0fzqt4mud8hU5G3Ru0RH8y0dvpESdOPEx1ZwRymvfP/
         kLYg==
X-Forwarded-Encrypted: i=1; AL+hErGkJfUx8VIQO1n95q7qlck+SLBuUU9MsBH1rqutOAtwkxHx0iNv+k/re+//Z13JThKNhQvYHBcbXA==@kvack.org
X-Gm-Message-State: APuU4Z8vjv1NOOGCkmfLewr7N3owq1XG7mteURjjuIE22KpZiH5Y5cEM
	LtIrRkufWCFfGAwUPTB5hxpCH+c85r3ayV/hlY02UvhNG89blDk3klSxVdcRBDEgMns=
X-Gm-Gg: AZFdTZe92UtA3BZNLLNwlWVwFt7x6/PzwmzlYy/EFPd29ifG0puhIqv572mrzslD7AF
	+00Hopgp1vewR8J/h7siZ8pgUO4wDFZnMmkOPxnStMvjGpoK+nRb217KWA8zi/Uq9SkTu1P4whv
	bFDTcuG2/C3wJyyfflAJa2RokQj/Wyjl3tLdJsBSOyP7g4Nq9Cda/b+buDKCY32y8BT4vfpSNau
	Kn37bV5axh3jLejAHdcCAGh8D9MMxxnhuxjOjc703bjjF7W0tg097Eiy7OaRU5gyKTe2c9zLoZ4
	VrtZNRpce6sqhUHO63g+E9KJEYRHECMUb2S7F8nfEf0SeQJ4BnhmsoFVdzt96UmwO7a+PrQ2/1B
	DpoxVZOYp+eLDLBbd5LJ7HhrlpNliC7NJ4ec+6p8SFcVPQJ/NgV9DDC5UhsR52xIeU/ylbRXNBf
	dYlWGqiDjkahkoeRKWEVNe4adP4SpnGBqoaTyl4NqOHmnTq8ENoKCJXwjN4JJXVOaCFWPgI+cUz
	f4klA/oI8/Oy/w5XWoe3AqYjdli85m2mxsSbUHREc/hZ/oMIz5n6YoVZKmLOfpqSSNnLUsR2jKV
	88TyHLwsKDdzDO7HeN+OTt2vzxDo0lHHNVSbbfNPTw==
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr34305175e9.21.1796386220771;
        Fri, 04 Dec 2026 04:10:20 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm47208565e9.7.2026.12.04.04.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:10:20 -0800 (PST)
Date: Fri, 4 Dec 2026 13:10:19 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
Message-ID: <axKtq-b62IsP_pab@tiehlicka>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
X-Stat-Signature: njhbpqq7akbcta7xobmwkrfjkyxeeqgm
X-Rspam-User:
X-Rspamd-Queue-Id: 47A17A0016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796386222-808316
X-HE-Meta: U2FsdGVkX198M9z0enpQbbeshVkpQuzqSxPL+ylenAdmmTcPCfpxYrX/nUqjjWJ5u2BTLcYfEqVIZRvG1b1Wg7944LqyD9Van7tYghGMQoT+dQRwxhkeBh4tLP3JNp4hx6K3QixdX95bwq/BSc0iLcQvDRj5MpMAGxDXyfA4TCGe84EMXC5GzvRlIxSZT0wnHQun/9IwaMhyu8tyezspNjUSpr3VKBvvzzeFkcObTElxq+ZIyj3ddVEX8LM64GFTM0Ht3K3faOg3LK+fpci9HT/OLy8XOTZ3zBls8dYw3rJ+/a/pJKC6ch8xSK2rQ8RB//DP38LQXsBZY/vc92jdergWBy9aJuKiYvRsSjCECEcHiGLRv8ryHJbmipzrwFZjS29t51bbl7y0uAiYamosi25OrCJzeq8KrTPSTWjoDtunLikgllcsGV9D/CLy/J+RdPd5P9rDVVQHXZjeizhtHjttRHkVeLENnV4ye5GFO0F1xrNS6iYIT/xEZHQm4rHhhqTErPOZzCKsWW9XBR+bXKKJYE11hGypAmnmPFC13gEBblTsFQBkY9s4+WWJueJ3xkGJf8GHr6F2D9nJrOBDazHwbi+L1+sTcATwwSwoyj2HIfgNU5rM5ESHMveI81MZnk/MczclRbT2vzAr+d1Ux02oRqY59/f9+TWntM60PUeT4z8InycM0xH5xZJoHEDcVxHoDdMNSftt57yOo8FbLLHxbzfPsNYs6RxipNBEIaV3wIrAkMJGaxvHDWG5Z6gL0AiZDpYalhoKqkDRcVO0DZMc4IPKrtyvngrlW+CY5TVxA2IbfezJjbD3Jht5rhLXQmHnDjnv+uCP0u3gpyPD6SdBbCuyQU8ZgDz7nDDxDwiojAj3VjYt2rWFRimJOYa6FfWABP6oimtXDqWoYwRKO+xstFgPR3ffQjLgWd81QiJAJx1fUvZ7I0qrmlE9Qcx0iRwNiEtnJAWMvU19iY1
 vrgYbqcI
 ho018Szvveb8MbgGvIAF1eCnpYnti9Z3Ylw02Usc4O95Evlp/a24wFjwn4trta6nakgNsM0GemK9N7mFe0sUdcWMuzmfkXu7aNvsQT9YhGXNpMxlfzfUhqXv3QXdbNojuSg+0C29F47Fkl5OMVUiOpy4EwjqksBT9WrAGGwW0D14lmjb+L8DT/Jafgu2BAdtXSOknxi3xqrw7ZaswSESPaE0Vdkxnlf2nbIcW/GYqalQhnx9wj47l7coVVyrgQvmZqqFPY0shJhEb1ZvqhYcJLGX7Jeq6l1r8Jt9FrEaS8LICYXiXh+SUD7OZaomR8edGx7vb5U5t35/+6xU7AUB8lVTxv/EcT8UfjJZriIah/ggqfEZKECEweeCM8tb4nC347XS8NWHiID/AHGvhrqg8scvDfFN2mbcjhMJTlHEZdYF9oDNZdbfsIVlBD5tUyV6QIOMNXI0vRP4jNKTpR+mdotulhkyqRVxjhmwrQI3cah7ZQ1y8bTYi54C2nOLkSYbc+fnbye9iC/VmOSCks8pum+iftscvxL96IRewi0mYEfwzWG7omPOakJCA8+G2T2TjsH/JwwNIDZu+CRJXe0kaZOShfFfDUNGZknr+9UQCc2syUIKg19TIDLKY5bvEolZ8MGq++0Hm61dhzv+G5Y9/pKrmLjFI/y6/FOpAlJXKTppgDX+XiZHX/20md5ST0F6H43pBKqLsjb4vqAzk4JviLeBPeA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 01-12-26 16:04:19, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks!

> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 4eb8aebad2ce..1607165b4c23 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6866,6 +6866,7 @@ M:	Michal Hocko <mhocko@kernel.org>
>  M:	Roman Gushchin <roman.gushchin@linux.dev>
>  M:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Muchun Song <muchun.song@linux.dev>
> +R:	Harry Yoo <harry@kernel.org>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
>  S:	Maintained
> 
> -- 
> 2.54.0

-- 
Michal Hocko
SUSE Labs

