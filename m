Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A46E606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 03:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ADcLI0p7
Received: by kanga.kvack.org (Postfix)
	id 7B02B6B05B0; Sun, 20 Dec 2026 22:21:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 760D56B05B1; Sun, 20 Dec 2026 22:21:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64FD76B05B2; Sun, 20 Dec 2026 22:21:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 145026B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:21:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 53AB3A12D8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:21:29 +0000 (UTC)
X-FDA: 85566539898.20.3B2E458
Received: from mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	by imf31.hostedemail.com (Postfix) with ESMTP id 215B720005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:21:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ADcLI0p7;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.30 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797823287;
	b=QVOGRWi55d0SYrNmbxgoiY0j1QJVd19lPMoWkFo+/eFbQvFt3tnrw6/QmXq2M5q2+s9stT
	998gel1/VdFGDocmJn7/457cZ0yvf9YTECNNOsC/9TlvWqcLeDQn9BEDsMHK9I8jmYk8Y6
	F9HQc3NeqsBztmNCWrk2xkt6akB0w2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797823287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NWuSVSRsnN0bf+GglHDpLDn3Hk+m9ni9Sf2p7cI76RI=;
	b=biuZtUF5R6d5qv/ZrCZLRaFSvRFb8JVvfqMD7pv8wrOUsa8ml/AGfZgix7T6n6AABA0koQ
	jL6myJfn3DvHqH5viRKdkYsBBOWcSmtWFWZgEhbpjf0rQmZH85iKQ8TRL/B0XqAokiAQng
	tUnkkvjDUZWqaf+2MxrwuWxqAQA+bP8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ADcLI0p7;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.30 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+oYpvELi1+MPqePIHWzesE31EJ5CC2FP9vd74P1Rfqw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797823285; v=1; x=1798428085;
 b=ADcLI0p7tw/YY8biNs9NH3uJqVAEfL4CjCXwuEC8OffLTNglMRZ2fMI90raPIvyPAujuDugy
 PDNvc10FVhW1gRsPs66NGgBZCSZibaswyG1hADe5IGyaJN7jFIhWf8s8+LlWU+mffrlvLxzoiP8
 /cjXov3vQmgIVD1YY2Bf/OAw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id a5bd4795e2d7d3d4;
	Mon, 21 Dec 2026 03:21:25 +0000
X-Mizu-Trace-ID: a5bd4795e2d7d3d4
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 11:21:21 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Gavin Shan <gshan@redhat.com>
Cc: Barry Song <baohua@kernel.org>, linux-mm@kvack.org, david@kernel.org,
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
	mhocko@suse.com, akpm@linux-foundation.org, kasong@tencent.com,
	qi.zheng@linux.dev, shakeel.butt@linux.dev,
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, peterx@redhat.com,
	fdeutsch@redhat.com, shan.gavin@gmail.com
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
Message-ID: <ayiWOz45MNwzeFfe@MiWiFi-R3L-srv>
References: <20261221010121.157247-1-gshan@redhat.com>
 <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
 <b53a3769-56be-4957-bcdc-506996197889@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b53a3769-56be-4957-bcdc-506996197889@redhat.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 215B720005
X-Rspam-User:
X-Stat-Signature: huuccr4d59mub5jhujfgs7bjkqja6ti9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797823286-594692
X-HE-Meta: U2FsdGVkX19ZqL4hAdk/CBlKy044w1GOVc9YANvKI+Hr6zOUx6EFmowavMDRDmNwjcYV7ACJgbU5+PdOrOCEtQwRXwCg6nI2YXO1Rpxb+T+d9Ezf1zFzWFApZNM3kKhyMy9GjHyOxkJ7StgybnXVcMGUhUEkpCozSRidD+3XpMTZXQa/PgFlGyhpKRFj+IwQWdRT65Bo4DxB2/X72sEqGmfIXU4Jh0auGTnuK+TCOUxzCtLu98Rd1w59K7sTd9WTpVMpVsCpxQXRrkxv9ivad10exy+76i8tvY9zY7OXLh92OMM0wHkpEjDwecToE8f1qUzxeXq2AoZgfeTWnq6uoSYsvhvkU784EcJiAcmIv10eauGN+qeeJsNsh2ZhZi/SOtBTodS46fW2C3vHpsx0/YgMwa/i4J213ydGkGtRVkvRXWf4Ab1jgPxLqWAebfxutgS716MNNH4pG4xJtTdTUSPOIgx5R83ZOkUk8uf4kmLuxk3sD8HN6QNH6lcrlojDr4xX72WfFUPc/74YP8nWwKvZYTWU5hJuEi1t+tqD9xE1TUc/zP9S12dEilaKH/el/bdmClChUzFp1UAA9nyvzy9DTsd+OHYC6qIaYxqwIaFg81tVlHb1xw/UUxAT57pb1hzu7KMPG4vBDnJ4Kvg+7WMLj1NgMieycJ20RdFqvNeyM5NbN4+x/178tK83wV6ynZA37j9Dsl1O7nStvbMWII+4Y6M6t1QuVHDjmxed31sNdVPTKWJFbUb+L3d71dH9x7TYUE+S5ij7MZ7TOE/uz4Q/crlcr3YsLk8ACwU5YALt9G+OrmTPtVsv48XwEgJ85P0SXiCMxcCSLz+VxdRsFR8SXELMc8RCwhQKiCgr0Ph0pazd9NciYz9PwipxQJvTP4tpNByXifya+Z7YHkl731aNTaWRPbt6nVnVk7mOzQWY2JHb3ij3n0YzJTpsv/4mKPQiycLG9F8swPIKyo2
 qiD4qKzi
 z7jRo2AwrJBZYZ/DpLXQXWVabpEJYuIWJNp4qp5hW4dRWws5CB8jOKUoWlJuWbeMggXfoMmuCHXq+xozTwnCh9Og6eYS6qR6Flb0P765w53djSMtKfibDoGyicFSe7bcc9qYwF9bT5WqYLsT5OLAdNxPZ1kKrxLkfG7dXoWdBODfX83+N8zKwcehI8hLMTJlP6QZjVWmW1oyIqz3sNrE5chN+1Swz+lPACWKUucSonty4/1Fdd3flRMYsIzp4P+QjufzNGyeBLaWeIjIYwTUuxuf6RKtYNMpUdRjpxuvzvu+HASF8Pyqqf7sksyxVms8F1ueXvpAC5rxaS8Obx4zdHfqTxZsfEXVXtR8SRbmD/Puua9dDgwY4e3WDo5OOqQMk/cKX7lwZfBHrc/jPVUoapR+8odhkbFa0ejSPQdRcCacCsffAY0MF0GlHkEowQu7IalDiiZJDcNJtoBxowbmlJXXp/HJhKGsVmQ1OF6b1L6RS1CjREhO4TqLASwvjvkV54CnG4zupXo9TegxVw5sIHd4brlKpsWZVhcBVNhtZGfwg3KQZwGcj0CtDtYpLG83y8DAOXCndt/Ll1bcWXc/2jO0gAceA/sPYjPX13h0E/GZ7jYHubNAQCOXliWKD+nxXGpIuoP5o5NhQVaVdAQqIKFC4plokJ8CTboV640/qdbDjAnSVAeUb+5Q/fnsqw8Ilme7MrsXt4ETagtznniSzNrG3FQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 at 12:37pm, Gavin Shan wrote:
> On 12/21/26 11:22 AM, Barry Song wrote:
> > On Mon, Dec 21, 2026 at 9:01 AM Gavin Shan <gshan@redhat.com> wrote:
> > > 
> > > There is performance regression between linux v7.1-rc7 and v7.2-rc1 on the
> > > workload, which compiles upstream linux kernel (v7.4-rc7) using 70 parallel
> > > threads on NVidia's grace-hopper (arm64) machine. The workload is put into
> > > a memory group whose memory capacity is limited to 4GB by 'memory.max'. The
> > > commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
> > > folio_set_active") is identified by the git-bisect. The 'time.sys' bumps from
> > > 17m42s to 43m20s due to this commit, as the following statistics show.
> > > 
> > > grace-hopper          prev(6cbdd9726fb5)  post(6cbdd9726fb5)
> > > ============================================================
> > > time.real                  1m42s           1m54s
> > > time.user                 20m15s          20m23s
> > > time.sys                  17m42s          43m20s
> > > pgfault                   88,639163       86,123877
> > > pgmajfault                14,122409       13,282367
> > > pgscan                    79,976508       88,642151
> > > pgactivate                19,406347       59,429531
> > > pgdeactivate                   1973               0
> > > pgrefill                  20,281314       73,771169
> > > pgsteal                   39,485398       37,409181
> > > pswpin                    16,405654       15,037986
> > > pswpout                   27,364492       25,034661
> > > workingset_refault_anon   16,684391       15,284005
> > > workingset_refault_file    1,575057        1,789412
> > > workingset_activate_anon   3,703734        1,172488
> > > workingset_activate_file     375772           38907
> > > workingset_restore_anon      802809        1,172488
> > > workingset_restore_file      197765          360263
> > > workingset_nodereclaim         7097           30323
> > > 
> > > The above statistics are matching with the changes introduced by the commit
> > > 6cbdd9726fb5 where all the prefaulted folios are tagged with PG_referenced
> > > by folio_mark_accessed() in folio_add_lru(). This causes a true returned
> > > from folio_check_references() in the reclaim path and it avoids them from
> > > being reclaimed. Besides, the PG_workingset and PG_referenced has been
> > > wrongly treated as being equal by the commit in lru_gen_folio_seq(). They
> > > shouldn't be equal as extra accesses or references are needed to promote
> > > PG_referenced to PG_workingset as we're doing in lru_gen_inc_refs() or
> > > lru_gen_set_refs(). It means PG_workingset has much stronger syntax than
> > > PG_referenced in the MGLRU design.
> > > 
> > > Fix it by putting the prefaulted folio to the most inactive so that they
> > > become eligible for reclaim from the beginning, unless they are really
> > > active (hot) and promoted due to it. With this patch applied on top of
> > > v7.4-rc7, the 'time.sys' drops from 31m09s to 15m26s on grace-hopper
> > > (arm64) machine. No significant improvement of 'time.sys' on x86_64
> > > machine from the similar workload (compiling x86_64 upstream kernel with
> > > 60 parallel threads with 4GB memory limit) is observed.
> > > 
> > >                            |---    x86_64     ---|  |--  grace-hopper   --|
> > >                            v7.4-rc7   w/ the patch  v7.4-rc7   w/ the patch
> > > ==========================================================================
> > > time.real                  2m15s      2m17s         1m44s       1m30s
> > > time.user                 46m29s     46m12s        20m43s      19m56s
> > > time.sys                   5m39s      5m20s        31m09s      15m26s
> > > pgfault                   69,862879  69,962103     86,337818   85,336517
> > > pgmajfault                   879259   1,028847     13,219104   13,114315
> > > pgscan                    12,269202  11,241585     86,592992   65,297162
> > > pgactivate                 7,417443   2,684173     52,727864   18,494109
> > > pgdeactivate                      0          0             0           0
> > > pgrefill                  12,162582     560835     38,834787    8,387390
> > > pgsteal                    5,890211   6,059571     37,967408   32,216680
> > > pswpin                     1,099748   1,270668     15,062860   14,756183
> > > pswpout                    3,366730   3,557115     24,863093   19,671482
> > > workingset_refault_anon      761392     887002     15,306522   14,944730
> > > workingset_refault_file      911354     910008      2,943197    2,004202
> > > workingset_activate_anon     149325       7698      1,039350      324700
> > > workingset_activate_file       9640      12457         46911       25996
> > > workingset_restore_anon      149325       7698      1,039350      324700
> > > workingset_restore_file       34005      46964        296825      180914
> > > workingset_nodereclaim         3712       2176             0           0
> > > 
> > > Fixes: 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace folio_set_active")
> > > Cc: stable@vger.kernel.org  # v7.2+
> > > Signed-off-by: Gavin Shan <gshan@redhat.com>
> > > ---
> > > Hesitated to post it for review since the deliberate tagging the prefaulted
> > > folios with PG_referenced is dropped by Kairui's (v9) MGLRU-FG series, which
> > > is being merged to v7.5.rc1.
> > 
> > 
> > Yep, that would be the case for 7.5-rc1. However, for older kernels,
> > I think we still need your patch.
> > 
> > I made a couple of similar attempts [1][2], but your approach seems
> > better to me.
> > 
> > [1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/
> > [2] https://lore.kernel.org/all/CAGsJ_4zY5PrYgbFvY96R+52Tftp_eVrMkSbf_-2b3Tw0r6FgBw@mail.gmail.com/
> > 
> 
> Thanks for pointers, Barry. I wasn't aware of the attempts to address issues.
> The logic added to lru_gen_folio_seq() and folio_add_lru() by commit 6cbdd9726fb5
> ("mm/mglru: use folio_mark_accessed to replace folio_set_active") has been reverted
> by [PATCH v9 07/19] in Kairui's (v9) MRLRU-FG series [1], which is hard for
> backporting to older kernel to address this performance regression issue. After
> (v9) MGLRU-FG series is merged, this patch is nowhere to be applied. So I don't
> know how this can be gracefully handled.

Ah, didn't realize that. Maybe just leave it because it won't impact any
stable kernel. And I don't think 7.2 will be chosen as stable.
> 
> [1] https://lore.kernel.org/linux-mm/20261209-mglru-fg-v9-7-9a20fce0c70d@tencent.com/
> 
> Thanks,
> Gavin
> 
> > 
> > > ---
> > >   include/linux/mm_inline.h |  4 ++--
> > >   mm/folio.c                | 18 +++++++-----------
> > >   2 files changed, 9 insertions(+), 13 deletions(-)
> > > 
> > > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > > index 71fa0596ff6f7..fd10b03a19e15 100644
> > > --- a/include/linux/mm_inline.h
> > > +++ b/include/linux/mm_inline.h
> > > @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
> > >           * +-----------------------------------+-----------------------------------+
> > >           * | PG_active (set while isolated)    |                                   |
> > >           * +-----------------+-----------------+-----------------+-----------------+
> > > -        * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
> > > +        * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
> > >           * +-----------------------------------+-----------------------------------+
> > >           * |<---------- MIN_NR_GENS ---------->|                                   |
> > >           * |<---------------------------- MAX_NR_GENS ---------------------------->|
> > > @@ -327,7 +327,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
> > >                    (folio_test_dirty(folio) || folio_test_writeback(folio))))
> > >                  gen = MIN_NR_GENS;
> > >          else
> > > -               gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
> > > +               gen = MAX_NR_GENS - folio_test_workingset(folio);
> > > 
> > >          return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
> > >   }
> > > diff --git a/mm/folio.c b/mm/folio.c
> > > index 7a3394e7c5dca..7d37ddaa32c27 100644
> > > --- a/mm/folio.c
> > > +++ b/mm/folio.c
> > > @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
> > >          VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
> > > 
> > >          /*
> > > -        * For refaulted workingset folios, set PG_active so they
> > > -        * can be added to active generations.
> > > -        * For prefaulted file folios, folio_mark_accessed() sets
> > > -        * PG_referenced so lru_gen_folio_seq() places them into
> > > -        * the second oldest generation.
> > > +        * For refaulted workingset folios, set PG_active so they will be
> > > +        * added to the most active generation. For prefaulted folios, they
> > > +        * will be added to the most inactive generation, waiting to be
> > > +        * promoted if they're really active enough.
> > >           */
> > >          if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
> > > -           lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
> > > -               if (folio_test_workingset(folio))
> > > -                       folio_set_active(folio);
> > > -               else if (!folio_test_referenced(folio))
> > > -                       folio_mark_accessed(folio);
> > > -       }
> > > +           lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
> > > +           folio_test_workingset(folio))
> > > +               folio_set_active(folio);
> > > 
> > >          folio_batch_add_and_move(folio, lru_add);
> > >   }
> > > 
> > > base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> > > --
> > > 2.56.1
> > > 
> > 
> > Thanks,
> > Barry
> 

