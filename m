Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 305B7606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcolU/TT
Received: by kanga.kvack.org (Postfix)
	id 42D286B05B2; Sun,  6 Dec 2026 21:17:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DEDF6B05B3; Sun,  6 Dec 2026 21:17:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CD716B05B4; Sun,  6 Dec 2026 21:17:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 036D36B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:17:50 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 72593A089B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:17:50 +0000 (UTC)
X-FDA: 85515576300.08.28CABBC
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf04.hostedemail.com (Postfix) with ESMTP id ABFCA40006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:17:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FcolU/TT";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796609868;
	b=bNjQJQW/b/aZ57sBaFpiIV8Wck/zB0XTP/q2Wt4ceqQaj/pvEEo2ZQqAEtv0gKwwK6AK5a
	JCPq9F7G/WnhCxxGiyx8lPnUA4czl1I1ukgBEdgRvdChBgrwHi+i7BHWIMCxm2+gKTNktt
	PLjwLT71oAdZaXJ5pwx1l5PULcN7Bj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796609868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nx+EFSDn24E2qs0TB0JkHa/AMej8TkBpznr+RnI05j0=;
	b=0oWEdeMXzwuLVeTpfgTna31r4zhTFVIOk8p8DvjihjIs4OtX/X5G+IURDUiT0w1ucb1dty
	zcicFLHIWtBC87KkYmrLOpsnUgfixiChcANSDuL9VXSI/Nc5/7BeHFEmqXOt5XHhCTc0xq
	z9ajpd6h5sdhhWIZ+ODW1vRR+TdtiHY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FcolU/TT";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02ee04378so25627465ad.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609867; x=1797214667; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nx+EFSDn24E2qs0TB0JkHa/AMej8TkBpznr+RnI05j0=;
        b=FcolU/TTDW5KHtkP4jRf05z+pQ7CoD7gJs4b0n4ul1NdU9Lw920O4iHsWJQp9OjC8C
         AVYbKm9bO4dk8iFdv3DQ1pQ5pnRV3PAuHC3MbwWU4KXirchca64ma0lAyihw+P01J+2D
         JXt9KEgQK2cLlqbvJ71fvmF69+T34z9IIdI6tByz3BINWraZ092iGUCFOMJygWj5XgZA
         M7sievdK3W2ewPyjDcdAJJMjD3TYAnM3ROfNxYbWeI1OVwD7GWHAMnqcFeb2lBFmQBE0
         2Ah4G4fu8An3sm8lWRzTSg6rC4bROIetiGn7c4F2zA0tQqM+4atO4CHROA8AIjmdLF2F
         3qXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609867; x=1797214667;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nx+EFSDn24E2qs0TB0JkHa/AMej8TkBpznr+RnI05j0=;
        b=mymw9zCFMJ+B/yTBHdQYqhuUhmh5E4tfhjf/LtRACmRkx4R7G6M7tewZEAgiaoz2bc
         ygqx2jLkcJNWOKs7cFGzWcu4ik/9IdOus4cSkwV+Zff8LYtdZkIP0wNcwLt1a/5a4CTS
         c227GNWvzejw4DIQ5G45h2dffG7Z6/tOWkpxVycPB2mmQoGNyWgy311gaj+XLs81dtd7
         MWgiMAHgG3GHQMX1PgCJqS57AaMLp9F2RzS0X07mE8/sJXgldMjDyML0EzHimUhf9XM3
         JtRI2pSFDXV3uBSCMpzci6gWvqY05ergB+CpJGF/LaOA0hdDeJQh1dXdBpDVMw4uDzm/
         z7fA==
X-Gm-Message-State: AB4q+uHNHp+4yCxN0LkAsO0YoUjKskaBve1z7CO3K3yz1qBMaSjgEvIZ
	4Ocjbf0pZQ+AEW8SFhs7oyUtjCPAOTN/8Jis7DBd4ki0gIRR/q2ql4NR
X-Gm-Gg: AZFdTZexV5BxE7Kz7hOnEYnaV50diJX4CM7Uw+tbfTeO/KQhTd8kHUirwQyjbs/xE1A
	dADzXlzsB9aOe+TC9u3nA6h0Ds7uJy6LipoubpA3bOeBYGN4Lb7YAdwPtLhCoyaHJZ8comcQqai
	B8I7tv9LHWjdWeV2Dxw+RgjiwkoBND5UEVa9wLgO61AtO0nwDWedSZZQTrpQZ/J9zo3IY5X1ciD
	UPoxm3FZeHgZu2BF87GaLtp+tAWZzhClnPva1g3B+zQnAEp0/GJzXxl9d0muGG8PDMaX1MPYG+W
	2VvUJaP91/9tiNY4wJNecIEr/FNjIUYRqe6iWF93O0/YEaUKrGiZSPZMcfxWPS2XBLqEGAdJIp1
	/9OE7a0mmSz/G90BGJwKI7/6WHmfLRl/KItOg4yZFfQdphxIFwUnEf+bppQ7+AsbwHgTEzGYD1V
	TI69VGi7bPkcaErnqD7Si37tUXFJVoQYuCpJZvOyFPBSwnqycOJtlatgz+HMHbZaGPYvEadvGwy
	EPi/+px0Aafj1rzdCTGRFvFBlpudrkjl0veuL6NCwCkk6/GO7xUH5W+V/vWt5c8q1i8fqohY9b2
	KrzY/TJd8WaUhp0NOfrQ5sAnag1kJyGIOpguS9rMW3ki
X-Received: by 2002:a17:90b:3c87:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b5e06a52d3mr8152745a91.55.1796609867166;
        Sun, 06 Dec 2026 18:17:47 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm20376805a91.8.2026.12.06.18.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:17:46 -0800 (PST)
Date: Mon, 7 Dec 2026 10:17:32 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 10/19] mm/mglru, gup: mark folios referenced via a
 fast helper
Message-ID: <315f48c8-a85f-473f-bdf2-455d8dccfbfd@gmail.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-10-64f81c876c15@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-mglru-fg-v8-10-64f81c876c15@tencent.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ndnn4wb8hio7re3cqxhm6obo4wanu13c
X-Rspamd-Queue-Id: ABFCA40006
X-HE-Tag: 1796609868-832946
X-HE-Meta: U2FsdGVkX1/pHYwjPjGVtqDvsXL0OeZScmDWkEnXUAF2pLOQC7j6jd2HiDkthYaE+9A+9x71rHuTBtp36SOPZGMy5mKsma1R3QDeKyLfHU0eHj9lyEC9iTvQK8WO8y855igNkjXnXjvLv/SJLsFwG6sCYmaCqiUt+TIIwulETYuX0aEtTY7t6apa3OVfT0cyOlPHM/S5Ox48eHC7G4iMwG6tGTXxsQoMdPSYhOt3LhlfOlsqNxqDVjncvcocwGkZcnjADvGFgujiD/tKfbjhJAgEZ5soHQQ7p2poGOaVUrhyp2Dd8TZvrRP/3aNBZOzanGMXejocs8xJD/nLL63TCXT1oxZSS30lQM0BP0M6TIrrgNJV86Eq7vPtNUvCmEiCN4bUfrPLJWE8dI/DvPES2dYgkfc5H0+HN+QMXY/CcwofL0pK118Sot1RX9/oLyfW433wx9XNU+xwrhfFn6eQnxM7RrX9QMlrQ7Tv7XqeVfhMeKh9NEKvoVuPVYcmQ16hvtfyIiuu/7QLtVZzCpYGNoK87YY3J+u9nHYFbZEQMoN6dlkWUNVvC0OMNruhXv50DU5YlZXhKtDz7iMRMtGSULDfbbnaavKnrrSDvc4cwvpBaOxNaC2MBy7/aGWzJgX/cEsSdquQ/YYQBsyGwlNrJSEmPjCuxMWShxVMHtsyjbx9nj67XMQnuEeEzAEdRk6o0CPGrfcsgj1reEv50s3r8eoF7x1s/S818xNMqDV94eH6I09MUDyHhm73xM6PDr6YkY68u0H6jRNNfM1jAD7lNJimWCxKsxjt/wTka93zUEUvKT9r5vyTzcW78xzCxiENGu2IjEl4jOco/9uUcfc3UwTOo2QsDigMa5nM7yL8nPe4s7rfEcfvAEDqCXSFWiJav7JAm/n2JZOaDGH46i46xS70CKDir2eBgNqqBBNNEkSlXkDvfBuvXgktvw4dNIV5S8TaSso8epx/0hcmk0o
 6GSD39jQ
 TYfQ0tmFiOaUn7sQzcWUOFZaUg08k//H3CvTGEg51AGZrzxtWKO4XVdH+hG6d2rwuyk7PbGedloT6wQ4xk7kudYloWR1GE0raXVW93DaypQ8lzGXskFHH5UfdDyQNKOtrqr89L7WkGMIWfnsXzVrfKWJ59wk/XzwMBixI3ifpMugjzEl6Txao73W0/x+a5WiVJIrMQGZIxaOOo79SjEczcT+9Y5Gc0nRso6GMtNQLGrQlwwEDupzpslE/G48Du42fYcotwrnvpnRn/jMrKal+9dcEjzDwy9amhF1efebgdiat8i7phlCEg3uocz0NsamxKYClNWowVOZcBToIQUKzNsbLOQJCyVtIVtExk1Fl9AYlIRqqEtWM0UiocaKD54mwgnJpPLh35+B1MY045g4I1fHyHVsafNr8cBC6kWnCn4hGeZBkTWgoDVU5GOLSJ1EN6UaRwMo1Ivg9TGoabFKf6nE5BAgqmgB17O6oGNG0y++XES5GAA11gqDGabQlznUQdBMYIQe+QjyunOisPVLVIIqwID9VA7Cm50hwyaAAEtmJlk2lf85VrFzlhT3mbQPgE63zL87Vg4fxo5yfqy9CdUVrA7C7IjPHmsiVocTyUo5/VP13btyv4WicwTQKPFCdKkYAk6Pk6GTrY+hnWLHheHy5FFwR6ybv8mvdR+yCbUkLCSBhQdah+jhb8hGo1zJIH2hP/NS2eim+gJdfEaFe3UtvyNugNFs7TAA1iJjyg3dzHUTnFYgnWx0tzm/IZEnQzv4yse5GbAvrvE+pHoOdTQSrLfUeCjOlQnnJZI8jUaRyY12HBfSDiK5nBCWkZLBBf8z1L4hlo4TNGNeRhikHsAD7QwMgIo0vQ13Gcxi/Yksbg0kivEI7aXzHpgTIW5ODBTHZ9uMPtti5JAZMsNPS6EJhUj508SVH23Co2HYhNy2fzyw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:02:41AM +0800, Kairui Song via B4 Relay wrote:
> From: Kairui Song <kasong@tencent.com>
>
> Introduce folio_inc_lru_refs_fast(): raise refs from 0 to
> LRU_REFS_REFERENCED via cmpxchg, or just set PG_referenced for the
> classical LRU as before. No counter update or promotion is needed,
> nonzero MGLRU refs are left unchanged.
>
> The classical path is taken for a folio that is off the gen lists while
> MGLRU is off, not on lru_gen_enabled() alone: while MGLRU is being
> turned off, a folio can still be on a gen list after the static key
> flips, and setting PG_referenced there would bump its refs count.
>
> That check uses lru_get_gen_flags(), so move the helper out of the
> CONFIG_LRU_GEN block, it is now built with the option off, where
> LRU_GEN_WIDTH is 0 and LRU_GEN_MASK is zero. Keep the decoded value in
> an int so the subtraction of the offset-by-one encoding cannot fold to
> ULONG_MAX before it happens to avoid -Woverflow error with CONFIG_WERROR.
>
> This helper only aims to be fast, it exists so the gup fast path can
> stay a fast path: folio_set_referenced() would corrupt the MGLRU refs
> count, of which PG_referenced is bit 0, and folio_inc_lru_refs() is too
> heavy, while this one only raises the count to LRU_REFS_REFERENCED and
> never moves the folio to another generation, so a cmpxchg is all it
> needs. The new helper doesn't account for refs above LRU_REFS_REFERENCED
> but that's fine for now as GUP never used that or anything similar for
> CLRU either.
>
> Convert the gup fast-path sites. No behavior change for classical LRU,
> no regression for MGLRU either. Just prepare for the following changes
> by providing a helper that follows the new convention.
>
> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Link: https://lore.kernel.org/linux-mm/20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org/
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
>  include/linux/mm_inline.h | 58 ++++++++++++++++++++++++++++++++++-------------
>  mm/gup.c                  |  6 ++---
>  2 files changed, 45 insertions(+), 19 deletions(-)
>
> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index e88229aeb641..0f3d1fe0e0f6 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -127,6 +127,22 @@ static __always_inline enum lru_list folio_lru_list(const struct folio *folio)
>  #define MIN_SEQ_UNBOUNDED	0UL
>  #define MAX_SEQ_UNBOUNDED	ULONG_MAX
>
> +/**
> + * lru_get_gen_flags - Return the LRU generation number from folio flags.
> + * @flags: folio flags
> + *
> + * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
> + * -1 if the flags indicate the folio is off the list (e.g., isolated).
> + */
> +static inline int lru_get_gen_flags(unsigned long flags)
> +{
> +	int gen = (int)((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF);
> +
> +	/* The gen is stored offset by one, so zero means off-list */
> +	VM_WARN_ON_ONCE(gen > MAX_NR_GENS);
> +	return gen - 1;
> +}
> +
>  #ifdef CONFIG_LRU_GEN
>
>  static inline bool lru_gen_switching(void)
> @@ -190,22 +206,6 @@ static inline void lru_set_gen_flags(unsigned long *flags, int gen)
>  	*flags |= (gen + 1UL) << LRU_GEN_PGOFF;
>  }
>
> -/**
> - * lru_get_gen_flags - Return the LRU generation number from folio flags.
> - * @flags: folio flags
> - *
> - * Returns: A number between 0 and (MAX_NR_GENS - 1), inclusive. Returns
> - * -1 if the flags indicate the folio is off the list (e.g., isolated).
> - */
> -static inline int lru_get_gen_flags(unsigned long flags)
> -{
> -	int gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
> -
> -	/* Exclude the legal -1 from the unsigned MAX_NR_GENS comparison */
> -	VM_WARN_ON_ONCE(gen != -1 && gen >= MAX_NR_GENS);
> -	return gen;
> -}
> -
>  static inline int folio_lru_gen(const struct folio *folio)
>  {
>  	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
> @@ -493,6 +493,32 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
>  }
>  #endif /* CONFIG_LRU_GEN */
>
> +/**
> + * folio_inc_lru_refs_fast - Bump folio refs count without promotion.
> + * @folio: the folio
> + *
> + * Raise refs from 0 to LRU_REFS_REFERENCED and leave hotter folios
> + * untouched. For a folio off the gen lists with MGLRU off, a plain
> + * PG_referenced set. This replaces folio_set_referenced(), which corrupts
> + * the MGLRU refs count, for paths that must stay cheap like GUP-fast: no
> + * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
> + * everywhere else.
> + */
> +static inline void folio_inc_lru_refs_fast(struct folio *folio)
> +{
> +	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> +
> +	do {
> +		if (old_flags & BIT(PG_referenced))
> +			break;
> +		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
> +			if (old_flags & LRU_REFS_FLAGS)
> +				break;
> +		}
> +		new_flags = old_flags | BIT(PG_referenced);
> +	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> +}
> +

LGTM, Thanks!

Reviewed-by: Vernon Yang <vernon2gm@gmail.com>

--
Cheers,
Vernon

