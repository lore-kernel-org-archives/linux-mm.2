Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91639606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gndBoHFE
Received: by kanga.kvack.org (Postfix)
	id 536836B05B0; Tue, 22 Dec 2026 20:17:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50CA26B05B5; Tue, 22 Dec 2026 20:17:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FC376B05B6; Tue, 22 Dec 2026 20:17:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 158B76B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:17:47 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8F4381203BB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:17:46 +0000 (UTC)
X-FDA: 85573485732.27.E90C8A0
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf07.hostedemail.com (Postfix) with ESMTP id AB94D40014
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:17:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gndBoHFE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797988663;
	b=0MXN1tkmHpGDQ5TMT8nxoTeTXX4cw89yBJrvqIvSMNJ7ZTb6QacIDQ+IpHhm2B1jQ53feN
	E2hQsHoDPGlphYdHAfqKd1YzKXm/fTvhty1axrTEM2fIMm0NI47vQ9e3oqNiA3RE3GW8TF
	0c1AwiGX3Ru9aONp/laJdeZAi3Vzp4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797988663;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ryfv9TaAu7UhBp9Bi6uyxq0mf+RG7oSEQkk8YBvgaBI=;
	b=55mvOerGySOsf+lKkORtkWZoocq+v1kUqDelPmrAj9BmVjhYFe+xevKbLy1hg5MJzLFyHL
	WXvXMHkJnvhfdZY4eFPIl1xUdsAp3FqmLrAI2atDYHLevfKEr+NeHgiPDpsUISqQs8bD13
	nep32cDIsKjGt+ssI0VvAb3k3XpVagQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gndBoHFE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f596345d15so7623585ad.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797988663; x=1798593463; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ryfv9TaAu7UhBp9Bi6uyxq0mf+RG7oSEQkk8YBvgaBI=;
        b=gndBoHFEO1v5lNuk+yVCOsXMK2KXXbAPjtLIS4vI9wUxVeh1Cs5aMiSs7d13ZqnJl2
         2LP/xiMyaarpLwgwlNlFU2ZdiJKpITm03oc+dPZT7iiqr74gM2Kvi8oppWXwU8rgAOv8
         IDK0Zsyve5W22xP7QK9vE3lGX4vlfY8OR7LxaSP20ECCOVOGguDjDd8+d8f0JCNCjfrp
         1aJp+PktNcMiHxLu+RdKxi3IC8jNb5wJeKeiSDuqYgrC4vsFAc3/aj3modnO1SprkxfM
         lDr1Gm5QdaNsd2fKUWsRqQ2CBvUDS8sHh6Nkee7m/6Uwy0oBkfWDQ1WFU1BJUBhiUQd7
         NIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988663; x=1798593463;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ryfv9TaAu7UhBp9Bi6uyxq0mf+RG7oSEQkk8YBvgaBI=;
        b=iBtJfTgw+tLz33Y4hpIVQPYbvFZ+pXccm+4NZe+OY2HY5ZRk/Nsa6TYBIIhMnMuxRX
         /oYfEfca1Zw4t8mpjFemYfy2PM8xoMMg/1faYkiYMQzSZCK6VqHJ1FjJbRPk9040MoHr
         FGkwhlXTJRlsbTnMRmJ8HkXV3YGZ54nzk17YE2QywwgqVDjLe8qZYGGlFBSLZ0IhYEXU
         FDC8fSgT99jIalZa9+MQzFHU6wai88glsPZTUlvF1B5GVphfSJm+3QSC1xeo06sKxtH/
         9E0wkeYybxjj+3WSBZLegNhD52/ToOhw604vXAVNZEVNDsEj+GqOqCYGWc9/jDSvOAms
         QLUQ==
X-Forwarded-Encrypted: i=1; AL+hErHfDHKyhIp+o0O9Kb8jdostVfOR+pEvzUfss5drhR2s9dpk3vMfX8dNqmxCTBoWw0txTj2gMrYtlQ==@kvack.org
X-Gm-Message-State: AB4q+uEIUxb3fawXloOR7oCd/ttJcSVgub4f5syHxDPfgmoA1LSvcnJr
	XNzhUQzDPScBChQygWgtJRPUHjXRM3T9my+2wL8MQbba72iE+VKRgX3qc/a45S+b1LM11w==
X-Gm-Gg: AZFdTZc6xh3cb/bjbqD18nPyOVNn6pAZZE9ucOvW45sSOMJcjxmNy6Kgjsgo7irI0hZ
	BrYJOQIxVZ44rZ94UtfEFoyd2BoZVY5ybpdUP4+Yi+CMpI/RJ4suJLTe1dWmcTkTtsr3I6Om7Aa
	pjIP5YK5A/X5s0M/cYVTQ7t7fgHYEOcJgOo7LLwBGgHTEGcVQEJxoaKmjykgV7aBvYQR+kPh/yN
	+E+EKro9ye2TTf67wTwpgLzzkRkDOWvoCo4ER5xw2y2eH7ORP40ODxbOVbJ4U+SVvI6cBXZRt/l
	+sqj7yD1Yiv6wHc+mnVHrg9wYxBtC4jtXUtnRc1xfxSWRPEJ9xnhT4blW7qMcSr/YHKG0zziL6x
	tCggg0WxlwJ+sloGQ4W6EXjktWmt/PvOofzlE38NVM5PmKA3Z5bPJfcwLn7rn3xJ7FGw3rU4O/C
	6MHsGI8oNexi207wq/C6f37PkNgpvhtAXg/6ehWw/wMIDK32ABVWynQnawGgkmM2TPEFkxysK4Y
	lyc/1r8y/fEv9+xx3rytVFeOyqh+3jlAbQHGwD7Wcx9sRj5ADXz3S91AbowvMpOlX1msw8vm28S
	FA18EkIRhQo3XWA5lpa4aqYefOisJaacQ74UuuCDc4dvSHi4sCE/uj4NaXO9/gWylgTIP+z7238
	BDI0Px38iyX4=
X-Received: by 2002:a17:902:db04:b0:2f7:2ec8:a778 with SMTP id d9443c01a7336-2f7722e78cemr35207555ad.17.1797988662431;
        Tue, 22 Dec 2026 17:17:42 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm78698925ad.25.2026.12.22.17.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:17:41 -0800 (PST)
Date: Wed, 23 Dec 2026 09:17:36 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
Cc: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org, 
	linux-mm@kvack.org, kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, 
	hanchuanhua802@gmail.com
Subject: Re: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg
 boundaries
Message-ID: <840a4c12-931a-45db-87db-f76af5e8b855@gmail.com>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-7-baohua@kernel.org>
 <ayqir7OxbYQfKgR1@KASONG-MC4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayqir7OxbYQfKgR1@KASONG-MC4>
X-Rspamd-Queue-Id: AB94D40014
X-Stat-Signature: z4imts5tfwuetjer5nq8ej3wdoxbrr1u
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797988663-599990
X-HE-Meta: U2FsdGVkX18YIsZ9FJQaHEXLWGrvPvkBViMjJmKPRHubD3fG9tRqyhGPHnHmGEoFVhQkhTNZIavSn9nPPg5dDnpg4WDi10LPbPvhyBSWqtwt3UBAzxPVHHdPdTEb5lbgPW4VTPsc7RqVmfbwnDRtV7S+b0RbWrbB1RJkg00nHjj/LHn7yZ+Tx48qx1H5lZFBa6rgtodi5LF5IFyHaKJHoTomcaJ6p/32zx9m3TR+6iCLmSmtmQXHkw0IdVu6L0YM9QXGGr1X8dI6qElOk0x7nKMe24F233R4c6C4G6wST1PPwM9qosIiERVXuFRso3NwolmvU4EayapR6v/Gj/pKrxX/WY+ASLPnvRFB8iUsuhofC3aCQAJcxKgMqW/XpsZpgscuS60AaXUl/XPVpfEYSySUWTCKZmhnuaewmn78pkvgoIulTsDl+H/FmUmiNG8SlR9FJpqfePPU5sq4bi2X0A/emTI6UxJ9DLxm7+2cuNecHrkqsQc9/+23pDuB7gQw9lcFLpke7le/wth6VGZ9dxlboW/h+Mel4N7pvxsTSgAjj0hd0MysKYbZZGSIvDE0iOI/Y9UdCPAoOwsoIRw3MMpyxjuXIeFxxM+I5TTi6xnOPt6aFMlEErCedVNJ2A4g2I7CxZACDxtTt0ge6fX/jTJ0gsYTbLyPyVBtkmbH1de2FvL+vSWcTpdkot5H1BKp3Xh3YH+2Mukb5oveiGT6b4Ir+GsyQne/lArUIE/q0cwBX2SxRw5mq624a59qUmL5qrVE8wwwYwcr0Sn/53sRMqsoJZRX0oGaywxCiLVw+WzYWbvsmAjziw10TwDFdFcucDirQeyfWy9So3B30NoZI1HkleXliBSluROHr+VbYmTa/FZPVJlRcQFx95ntO5d5f5ccDPYdHBYYpGZK5FJnJNRicy25jVtjW2fFeYw01COEBP/qq6swP4+6fzW4cpPou6ZSX0abJFxdlr3s05q
 gz3M4Z3J
 W+pi+2cR2wgU8FbPDH5jbYikICXab/mIcUxxaGgPzJz/xetbz3PeWzGd3V1W2jKLMEULi3O1Vli9OLvfwak/ofIObfpLA1DtuVgxIdaJWmln+Jf7+/EXvLMKWcTCQSzb6S7KTryFGvsPJAjgsTaLwsh0dUQoffi8hyuspyWdpYvlOpkM1KyjKvjUKubTpzdDad2jgbmRZHl41mbum9rZ93NKUWSxGH+vE8RuyDmaBQZb/vjBN2x9j6u925QdL4mAFL4s0U0y7G/8ozUQH2WvEaYhbEW7EAg8Ms8AVSOwTKfVmOj39dMeN+Pu60SoYZ5BUZ8WGAZ7ygpbvZA0B1WCxILOoAIz4nuR+PLEpm4qE2KjSmB1Psbp4Sn9kbF0bOun3AuYwCZox3z+btR1fQgjJVH5IlQ1Zy16Eo/QOI33HOUtxEGO5bfmYvYr3uwm+N5XgkHkKNUQNIY4ymtHdvSMAJxVch2OwDyBLZt7+0LlPOKsrUbYfhDJ+CwQbdmpmu9t9g8c4FQCW8dRCt8Io8oSylmFJRwNFyUPDWHKy9LLtw/IpFBqsCuHIRTogzLPbcYOb/6THM9BCP5NjztR4i0BoSd3zODNDf6YB3uz2P0ThXso0kUKbM5AyDF2flEkz/nBtZ3PU7QeYULgc+vwsJpCzYcBFgIkZAW/hoXof9DighWdkXHyaxFkoAhmgC1Ded0vwPdPqhTZ7yNFnK3iKMHEp9wG5rzXy4pv2XyPL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:20:31AM +0800, Kairui Song wrote:
> On Sun, Dec 20, 2026 at 02:02:45PM +0800, Barry Song (Xiaomi) wrote:
> > Shared libraries are commonly mapped by hundreds of processes
> > belonging to different memcgs, especially on Android. A single
> > file-backed folio can therefore have hundreds or even thousands
> > of mappings, while being charged to only one memcg.
> >
> > Currently, MGLRU skips such folios when walking page tables of
> > other memcgs, missing opportunities to discover their accesses
> > through efficient page table scanning. When these folios later
> > become eviction candidates in their owning memcg, MGLRU may have
> > to resort to expensive rmap walks to discover their accesses.
> > The cost can be substantial for heavily mapped folios.
> >
> > With the frequency-guided promotion infrastructure, access
> > tracking no longer needs to be restricted to the memcg being
> > scanned, as long as updates to cross-memcg folios are not batched
> > into the current walk's lruvec.
> >
> > Allow get_pfn_folio() to return cross-memcg folios and pass NULL
> > as the walk argument to walk_update_folio() for these folios.
> > This falls back to folio_inc_lru_refs(), which handles promotion
> > and accounting against the folio's own lruvec.
> >
> > This allows MGLRU to better exploit the efficiency and spatial
> > locality of page table walks across memcg boundaries, potentially
> > avoiding expensive rmap walks for widely shared folios.
> >
> > Retain batched updates for same-memcg folios.
> >
> > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > ---
> >  mm/vmscan.c | 23 ++++++++++++++---------
> >  1 file changed, 14 insertions(+), 9 deletions(-)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index 9c422f7594de..300d822c407f 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -3792,7 +3792,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, struct vm_area_struct *vma, unsigned
> >  }
> >
> >  static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
> > -				   struct pglist_data *pgdat)
> > +		struct pglist_data *pgdat, bool *cross_memcg)
> >  {
> >  	struct folio *folio = pfn_folio(pfn);
> >
> > @@ -3802,8 +3802,7 @@ static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
> >  	if (folio_nid(folio) != pgdat->node_id)
> >  		return NULL;
> >
> > -	if (folio_memcg(folio) != memcg)
> > -		folio = NULL;
> > +	*cross_memcg = folio_memcg(folio) != memcg;
>
> I think it looks better if we just drop the check here and reduce the
> repeated pattern in below helpers?

Completely agree. I did the same work and PATCH #1 does it this way.
see [1] for details.

Whether Barry integrates my patchset directly or lets me send the next
version of this series is fine.

[1] https://lore.kernel.org/linux-mm/ayqir7OxbYQfKgR1@KASONG-MC4/T/#m58d1cb12cb7e7626c2aa06a7bc954077f809dc0c

--
Cheers,
Vernon

