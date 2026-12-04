Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3768606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU2+d3To
Received: by kanga.kvack.org (Postfix)
	id 3029A6B00EF; Fri,  4 Dec 2026 11:16:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B20F6B05B1; Fri,  4 Dec 2026 11:16:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1535C6B05BA; Fri,  4 Dec 2026 11:16:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D19976B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:16:10 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 581ED804D8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:16:10 +0000 (UTC)
X-FDA: 85506802500.04.B9003C1
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6BEBD14001A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:16:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WU2+d3To;
	spf=pass (imf26.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796400968;
	b=5Ii/wYz5rMTah9MvOOn56/Gr7wgtP+hbR7DLa8Xk/RXEwdeh9Q8k/a8dZl4/m0kV64RHxb
	C8EALaukxmKuSR5qbSrAEJBYKT6jGwGWgmi34JQkQX1zrujjfDZ1uVpz+5D13GCNMOEyKh
	L6MagNxq/GdMXNI+BkAHPi0L8Wtdjyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796400968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
	b=8NAHuUr/fhC8kAUWNMA/ScPJlJA7fXTIetKkaB6slo1d5JC6b5r0cT1DMnY7B4hjpgIvVR
	s4XSWPsCJWMadMg9lxtTR0N5f2odBJE82NTeZLi075jWp7DdRKMCDr9h37G3u0N5aJOuiE
	H6tmXF38Al9Z4fIhnZr4eQMjIeUEWX4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WU2+d3To;
	spf=pass (imf26.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so579228a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 08:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400967; x=1797005767; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
        b=WU2+d3ToUKKskBAwPOlqVdD27F4Wqt9Wr/DcONVkFBn61wqKBZdLDE9hdfL4A+uEer
         lJvJwU66fZFi15kOSAbsgElZsa/kxKHG47xmXwyKAbY7+fKASGAFhrLYgyLMGT3yIZdm
         Z52S9h4ydPZ+c6ZuSVx8d9HlC493l0sIp2Vrwe6Y8484mBXyw1u0ppFbuCoIa/HHG9Oo
         AyATelapGku5Hz2w3FfuTOQMXR78LQKDlt3EWSngTmNUNnYOHLbk9ym9kxO8DgvzDogp
         UswRgqQdOdfkIYuGUugXDo29trY5WjvAQOopI8hSee95yxIfxzMCLedI980TZbYUtWPF
         LkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400967; x=1797005767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYnwTnzqCNGUpSC93ZsXPiMmrFIXNdLlvNjXB4qV1MM=;
        b=WVaZmznQpLZ2EBsDj+WgXHMB0wgzTDIAH6lpcrwXxYVGP2rG8RCU/wem/+7OSwYM0s
         QXSs+DMWTb3X1F6FOGXXYviTo1sTEDOQZcFi5dbSknq+IFEF61QCQSzMoHf6PfFVg2p5
         W8q7HIUsALv30NkNzVi54Q6OfGO9X8kxS7n6D06Or2v6DSAMi+/hm20K5rh165abhs+a
         cYJb5pc8XSiG4M/wUJ2Jqc10yO6va0XRiwwXbqKLbxBsXw6QVpAUoKjeZCLWt5XyWB13
         uWUn92N/nh3oADWYmzcHjI9KvWk/4ZNkvGL9bwB1NLKmI3qWqbTVSr2liK4Blp4yLlAn
         dGiA==
X-Forwarded-Encrypted: i=1; AL+hErH3fejVqyJrCmwJJMdpD7iDxI/8C+vfTGoj/Lj0ddSjhIYeWjsf34SbTIfnZksh1zsWcqKr97H+jA==@kvack.org
X-Gm-Message-State: AB4q+uFq3O5l64pWqS4lZqfZVsUmu/ldjqtN+hEI+X8aORBlZjByAmjt
	tjTVGbqBttEdgLhvHmx3C5pP5y5/5zT9T1o3GKujN+hZCmL48FkcbhmN
X-Gm-Gg: AZFdTZdF1PXVXJyW3oiV6GUbwRu1zDQa44a/2ZL+tGsJDgZmzKoHczn8eYjWsbyEFp/
	1QYtb0LTIjl4nnGJ8cN+HCTGc5QrIdoGVKN74PBo8ZabTUnMCEZc97hWFbycby3IhsCuI6Sd+pY
	ZscIJm+6zEtGWD6zGY6w9wKCdCBOx66hvlNhB1EmRln17GJ0m2mDxifYWzJ8CqMrfQWGYu42fV2
	x4/r0RZ98pJkBqWrhDlDmPFTZFX1TMDGj0waInKx/cedyqZ/EPPBDWZnop/GMwNST/sRDExyhnS
	8maSTImPpvTdHopl2aNdPu7M36XJpLKHokaCtxpigPHMpZnLoEDx5g4XawYj6AwxPvNY/bf04Yp
	4wlgzpzUijscOezYrSliY+zt9hg8BvhmdTOxKJLuhWbe+9ylGnGbUcQoxw4Q34NG7OEaprcIcku
	1kre11+iJHu8DZDX7dS1lDjaohXy1oGn/73FwPJFLZq7NXonJ68PnlTJF+w8wviOw82tFNu7YVd
	i9I5selAc/p+ju2+TNy/lI+gj54nW3FaqaTOR1yk09UNxDa7PfB83NXjWGdsM69cOVka5GhutGy
	DTqozdSIFZCq1WrJCRIcEjZJ6cEIeGy/UR9eimLPre43+0AVfM+lflc9HgvO9e9aN4GC
X-Received: by 2002:a17:90b:4d09:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b5e0537631mr2148688a91.6.1796400967217;
        Fri, 04 Dec 2026 08:16:07 -0800 (PST)
Received: from KASONG-MC4 ([115.171.41.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm10575433a91.8.2026.12.04.08.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:16:04 -0800 (PST)
Date: Sat, 5 Dec 2026 00:15:43 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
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
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 09/19] mm/mglru: move add/del LRU size accounting out
 of lru_gen_update_size()
Message-ID: <axLmuOpz0tq3eZHP@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
 <sashiko-outbox-248630@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248630@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6BEBD14001A
X-Rspam-User:
X-Stat-Signature: y1r454fpnfdxxixqong8jag1ugyzfiji
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796400968-967436
X-HE-Meta: U2FsdGVkX19RC/Q/7+PxKv5SwDLrQpLSB8QuZa843uIIDIbk5kFmpqoVxFI12M7pp/3bqsuwXkw7GHn1vH3s5/zjEi2z9Ze/fXlUNq3bnMoUKqUasQRCzCeOlEcZPxEHDTzpaRrHYYTB70LB9uLCIwIuFV0SKwaOHrog4ibRmmTYX4amrxIOuocok0WEHY+Ytg70W9wAUzmDWYfvgMK5doB2Kbdw4XDYlRf16ko7vwQNkY/CHSc8ekdCU2gi1j/ZPNaoKCpZbYy+hnSSK7zR2ZA9gJ9vSNDK3M5NiTzsnNG2DBiy72tDWcD7JMveNqQdL2mdjTECtzsfha5Xd97iA0KLgOIGMw2Y8wzZXwWTNV+5EJQw1Sp+RDJ8J/NqCQquxAbKb7e9ocgXogRA8/EEsSWLOWFK0nJodm8tijuKBKTuxRoCfi5SjpGrUVkczY/zzQ/sf+nWObhqegavAb4en7QPlNh3nYMH51Vc6Mnfh7kk0IcPZLkvvECMy770MV/7XYatf1NvM4hzBgWMcrroAc7shQJLGQYw6YVMG69+s1vWuv5+eswsqhEMg+o+JiC6mAh4XhcT9+UdQb/fT6UQ/smQNdPENC7pe+ciPPfHhY/DpZoKV72U9Is0H/whEUVZ6g7+VLZalacNBqhbNKdO1AwWDBw/+zsRf4Cg2dBdww6TaJIgjL1pyl0cq0TdzXz88dQ2BdY80JQBMAtAozo2YP3/v1x0miipkLeYRqPc6yw9/WJLt/qI8ptqEozuHIR8zerqfH61WmkOfE76DJiPEltz0Y7ILcXIa/9l49lHV7Mz8zZxb2WzaLikgIIBca1Y1IGdueYTpPFHIh4IYdpKR4jSLVX7QwZWcBNYDyUTjlHIlI4xHd1LThawxKfLIk73BdM3fhTi1EFPfA0cv5Gnu+SgRQGtdZ7ouyDHQV0Vcn8jbV86+Czd3rmcpUOXNxcQ4EQA406+Cfz/gQIIPNS
 HdPmurMa
 GYU1o7Ke+a6MixRmdiuvLYn+t5EkIdEExRsamsNngxb2E/kDJpcZsltTj3GK+Xf0QM2aVP8sXZPvxjKHEGqydzc2l3m1aMAjjRXmFhFBCZE7LbUauXspUW05ZgqEcwaECjwx3M7m2WXntsWqLaFT72Sq+DtjojpaI9jBNNJEpHyiAsGSQRtewjZ9dN7l7Dl/0Wr9xNzqHXrIWR3EYG7fn7K6pBOIfngSaT14KKC4mRhMU4qho+ACeDqCMVZRj+uADudrzEbXXCeufw6fuS+CyNaCc/VqpaSSP005oBsot5rWlVHq9PEKO33bJk7L4XMpmGizVvz5ahedVBRQmAbiZrbF72xN+QAo2hZZQ/pnXMHVud99GyctR+LBvO63RzEnh473ZEsUnOWR1PlFZvGFNnD+BFOF2xvKPiLmBCUAhAJYhtuH+bH7CzttQt8nGbMBeublSMiiiekYeEETZhMcHCRWvF1wMkL/1JNdCDSFTdtuvB43qTe7zNAI0Qujxgmreo3YsFwwsFkE7JqYzx/63tBIGnkDwKfzFooNG9FJEhkkh1J4x+KforWJTllhRe6mLVNsCP6KaR3I/OkIem374Ym4zI2DWWBvd+qOlpoJtKfAY+Gm39bJs90E4PZdMLRHDfuOhddGEWWXjweT7jKB5D9qF+lTGP5To7xiMyMUlRcCDi+wwVEnhcKqpzXKw+AtEu2Sz8KJo4sWwImIbzsMmRLPx7rX8rNLwa98EITu+cdYovp4Q9OoAHN2Tei2LwroXzlmUPVPk+eOW5rXlCDauhJ6guNyeOTwtg+Ex+ZMwX1jRAczTc++B4EviiedjIBa0ho71a/5Gas2J31MzokjDOHcId/uErdsi++b5F98937hS75jYWTHFWFC5AphGA+e7IIAn1fZCJA/pMtJUuAzjuIrhc6iHSK1HZGwAZ/gc8L3FoHVSHh2Of434anB632wYXcHSFPfZnpyW6ro=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:26:34PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit message omits motivation for
>   lru_gen_update_size() split
> --
> 
> commit da4881038784ea625ea8045aa76a7eaaebdc650b
> Author: Kairui Song <kasong@tencent.com>
> 
> > mm/mglru: move add/del LRU size accounting out of lru_gen_update_size()
> >
> > Pure code shuffle, no behavior change.  lru_gen_update_size() now only
> > updates the per-generation counters plus the promotion move; the
> > addition and deletion active/inactive accounting move to
> > lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
> > and can apply the active-window test directly.
> >
> > The unevictable case is untouched: unevictable folios never enter
> > lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
> > before.
> >
> > Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> > Tested-by: Tianyi Chen <hi@tychen.cc>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> 
> [Severity: Low]
> Could the commit message explain why this split is needed?
> 
> On its own, moving the active/inactive accounting out of
> lru_gen_update_size() duplicates the delta, lru, lru_gen_is_active(), and
> __update_lru_size() logic across lru_gen_add_folio() and
> lru_gen_del_folio() while still passing -1 to lru_gen_update_size().
> 
> Adding a sentence noting that this prepares for folio LRU refs based
> active/inactive accounting and making folio_inc_lru_refs() lockless would
> give reviewers and git-blame readers the missing rationale.

Hmm, OK, I can mention it's preparing commit, but really, I don't think
this should be reported as an issue at all :/

