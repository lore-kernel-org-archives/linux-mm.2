Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11ADA606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P13/1jqD
Received: by kanga.kvack.org (Postfix)
	id CC8986B05B7; Mon,  7 Dec 2026 13:03:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C79766B05B8; Mon,  7 Dec 2026 13:03:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B671C6B05B9; Mon,  7 Dec 2026 13:03:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 88F786B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:03:08 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 15DBE140989
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:03:08 +0000 (UTC)
X-FDA: 85517958456.27.7BB96E0
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf21.hostedemail.com (Postfix) with ESMTP id 05DD31C0016
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:03:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="P13/1jqD";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796666586;
	b=imXbcz305z6Yyyjd7iiZ5OizOpqI/8/eC7bjXZe3PwzRzXxPh6wUr27OrrgrVa6SDw7hJa
	3vzuFn1uEbnP/5JfT/OfzpANh/m4Jm56WwDYDpSVSJBn2nkTDF4bPMKIJjJGPgst8sOmqT
	KIOSF5u34+8jH3BlCoElf2/a5EbB+b4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666586;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OwdNQMtaWTEbFVDAO+Q6ycXCOOuwv2WvwafxbJGM3vM=;
	b=OFFLFNDNSlhyJ0F+vxfhVfDLhq3PC9WioTuRVdk1o+8iclPjMNKI0qHwjMThpREHP8UmBH
	PIG6aIORxEsimu1l7PYq1sQKEyW33kR7H0b6itA9QTDyu3Ax/Zm+gN8uLGGrKj3JTOf5Ub
	0hks21cVb/zrieDi4YHU48W+jWzyEVA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="P13/1jqD";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2efddf749e5so402595ad.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666585; x=1797271385; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OwdNQMtaWTEbFVDAO+Q6ycXCOOuwv2WvwafxbJGM3vM=;
        b=P13/1jqDYaiug2IQoiC5e/SJkGicrnzMJAlxpC8T/Pp+Hkcidhr8Lqlq50dymZn7Gr
         Zaar0Now8bEcAUJWYlnbGOOkMiO7y61o9OErRZAQlwvqbla4AKZd7e3m7rhEome1tr3X
         Y1Gz7FwssK6qRKYzeFt1QtFbH8m8H75SBkEfMXa1kaEYh//Macv279qgDBh3eIwTTHsM
         IHtOW8rcp5hx7NNu7okdklqPdoH0ykOuLO7ahkm9kOgopTE/tyGLV3NWA7ojQw8/bQ1w
         MKO8TkVqksBtnB8oOktBf7qZJB1TPkP7bpifgDWjv3D7e0lkBbThrQFZkXIcqopG8/Hf
         u3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666585; x=1797271385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwdNQMtaWTEbFVDAO+Q6ycXCOOuwv2WvwafxbJGM3vM=;
        b=lc048OrJy1NQoLBGuWlL4HIcwqd6dzr9WSvPZx9momD6nRq3QXx5e+yelkw3KaoUvF
         V/7U8KUSqW0ZFf1qnUOjfSvh5uBeaPQLisqyIgkgbyVG/LY6isPjA+0hG4/6rBT9w3NC
         ABVDp0S32H7bRWalv1MZ+rr0hYMvZQFAQdWdU5v+cWwDa/a1+W4sfgMTMEIbNdVYslbz
         ttMYbl5zDPZge6gPR6ODZHi7FUB46GYjf4QcRn7SBqgfa/MtrEu5VCWo0l4XqVLQBFPd
         TBbRLjfqsy6iNDMkk8cszxT1n1mVujEtLaP4+8rSQ+xhMckoPWsIxw3VsIVOP4yjUkK/
         kUvg==
X-Forwarded-Encrypted: i=1; AL+hErFw9r15VfHF21gTeeEnbinSk4JrPrcf3vSlhSbLasUu2Y7IU7zYLh36jHTQ6Ob2zdu9KreGZ7OUTA==@kvack.org
X-Gm-Message-State: AB4q+uFfGe4//u12710djBa7ngBa+O5cW0TaFgjGLsDzXNhWeGHGA44S
	dU87v0DkWs6mMPz8OCo9h7a53tgcXzF8EdWzwDxkg0TcGe0pxdIIwuFF
X-Gm-Gg: AZFdTZcF+L59y882p57DsnOOoilg7WJBV8Ahbe3XerGbqURtVoMKqTFQosCgBGeCwdu
	GSYswdlN6Jk1mS8sJImfcdUnrSXFIpOK7IsecsIm30GZFnHEF1lCU9V1gf5jWjkSDn32d+AdQKk
	9ywJWxS+K1Btyji4OSMsY37LKEywQBA7DnNEJoCzefj9uCAsYweKjmPiMf/PnLFc1MpVUZU9h+T
	QICAfDzEFC2IIpBOh1+Yk6t3nbRINMKTdKx+Vrc7BUiVgHLGGyFl9EpyeIAEej9lLrpvgyx6HKX
	Y9Xi0MoLNWZrkih9rZPgwP3SVU9EoFNtWC/vjc0ElAQGfuCQfvz2WzLx3/NRaA/jHatLXd1z4PD
	a6vhXD363BlhYCf75WK/g+SXwXFTqrZ9jTBz5c7Ar3Jbdifmj3YyCBkbW0UPaq2OB4JNoMHHh2R
	UZ8f00GAjPdcPCaCBEwUOoIJr+PNA0koz8rkGKOvWi0bd4nD6Kf3YgDLQjHrvxYVJour47+SrmS
	8+p2GYISss+7pXLmXxPyQ9Kab79RsRadIm9VEQFFx/2k+N2yKGcLeLxvfrn+7dldotaIzPtjdxd
	1Krquj7wTTZHE3e6fV3naDU4dJGArta6ybuhZWvVGHcSuKr5EwBqe9NdcuJ1hZDTH6x+mA==
X-Received: by 2002:a17:902:dac7:b0:2ef:f6dd:87f7 with SMTP id d9443c01a7336-2f3fe7ac937mr1659015ad.7.1796666584714;
        Mon, 07 Dec 2026 10:03:04 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412c1sm53644875ad.50.2026.12.07.10.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:03:04 -0800 (PST)
Date: Tue, 8 Dec 2026 02:02:54 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Harry Yoo <harry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axbohjAHXabKe0Hi@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <sashiko-outbox-253315@kernel.org>
 <axa7lGfnhydarCcg@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axa7lGfnhydarCcg@thinkstation>
X-Stat-Signature: umf4kmhq6d8dfeh93qoos5qp1ojktzpb
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 05DD31C0016
X-HE-Tag: 1796666585-695510
X-HE-Meta: U2FsdGVkX1+gdRECeMbhVmDu3Pl9VTX/O78vuxaceulQcKTdj99KeNhANF0WWQqXKmPQMI7mWSKP2ImXA5m5crkG7Nbd3mLBDW7wrkpdiNe2rTld3MZmbWkXozfuyGe5Samkinw92sTxFgLpBDjGEycLyj3FbTI7I4tkMuY1gGnylsv+tckWEL64Fb5P58pGrGMVETJzKL2GofcZgLRPhzG1/jyPN1SZiPpWfOGMz+/41ZyT1PadOwKCR72qT7XNDwyQjIswbaBwlM9YFubDHPI9AcTIIyqIzaLKMxw6IzaxC8MyheS9QD71McvbiBIYyiM/4ngt+EZXM0idYaEMxVaifS9ud8SPP7Yepw4kK216eTb5QmUXOMk93duOnaaKhG4xQdd6CmqpkMndqzL/UgoLMqjGLCxgtI4rNcwvgF7J13Jin0V5Szt7EAh0c/5/IAS6hw1Bd9t4GC8qcGV0+KZ/cfcZfb6nThRRMoKjsUeI5eKjRaJJy+1TnJjO/QBiIVG8T6rZSUkULWqRZV7VX7DhfZH5I3Y3ZXujaEW5U2TarUV4lMsFphrq4AV4Kdc65tExEUdnuT/cahchEgpuVYJxvPQcNXSLyWtbX1/vG3tmz3xGAh5jNXzBT5Kd+BojQnFCxDpOMaxQQeQK11KprC/BYUyZq78dkW6F2Ho2el8pu4L6A2/6vmLf4yw3u6QoeU7KKbjzb3+NF7IJNoB0fFTmATQGvD4VvL6gwnGdHUoqpiMcGT8nWKV29/iDXWuOCcY/d8kByiyCIo5f+xIhdgL4YrMJtG911MoCfeGSipqZ/87G+xLKDh4mGLZ2x/jMGEQ13xq4T5KS8FQ/8DZWyLTw68PgMVJ7ji5hsEoLSKokswaDP3xZZQbainq/7ND9tiyA8DSpeebseGY/VBBPC1nVT6jFSUxbe7DUbWDLapd5MTPxlrgX00GQ3VFIQA0gKiEl15YD9XE4lGuX6Oo
 /QCnbwGo
 TeFJct5yGwZUpzJZbqdeIc2JGpl9sxaDU9P1t3KT+Y9vm5cY4tJbGpI+ZBu+3OTMWFIF9/DpP+4L8atJwuhFyNXX8r5wfiW0WYc3n2YYnhTF6QXCNTsBtEiAmGnYL9ZoHwB0jw0AcZ18s0TRN5DId8aUEsCUM17zWhJtJw8KRt0h7w7TEgHViUH3N4Ub6q68wBKbWMR3PNRwuNKpeapORvtMtwbPpCdR0ZHOB9BLipJzxGBRbq+C876nfFhyTYgt6Bxdev+TlWGaaxxdclWOCPUTdlpuRAkTmvK0SBu0Bj+Q23UEK5ED+nAy8TdcpF56nWpCCz9M/VBki0h4pybpnfmJNkHVyjmMtBgdq6rKDY9z/fQUp2Hy5btv0lVK2F0cca+qWGYr88nlOtwihwRt+AT3HpS7wpn9oKDpjbps5hlitqYJ7ZgEacTNyTFNcsm/SJR5j/yIgs1RmMGaken5m8CD6nblHPIRKVP1EOtlSNYHUMe+Bbss4WQ1LPUu5ciueheQk4pIEAP3IDm4xmA3TCBptaMEwoKue9rAMq2xaumZ9utY9/HsT3huwsFFh0KSozf6FvQ4fTKLQcJUXNVN3jbuw7Kp7iszG6co2iWJPS+BOxeniMrrMlY6StygSe/LNxuVJK2xqnhmt31wKbWmUQ5E5D9erGApqZXKRDnvElQiZIGEHJqGRdVhHXcqlFbsFqD1ODuX8/9iDU/t/OyhaqWhlwbUvumKs1NFX+dRR6xXrGrfu4JUpjPesGNuetmlhkgGy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:39:45PM +0800, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 04:58:32AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] mm: lru_gen_reparent_size() skips offlined zones with stale
> >   nr_pages
> 
> ^ This one is already discussed with Qi
> 
> > - [Medium] mm: missing zero check in __lru_gen_reparent_size() causes
> >   redundant work
> > --
> > > @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
> > >  	child_lruvec = get_lruvec(memcg, nid);
> > >  	parent_lruvec = get_lruvec(parent, nid);
> > >  
> > > -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> > > -		for (type = 0; type < ANON_AND_FILE; type++)
> > > -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> > > +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
> > > +		for (type = 0; type < ANON_AND_FILE; type++) {
> > > +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> > > +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> > > +		}
> > > +	}
> > 
> > [Severity: Medium]
> > Can for_each_managed_zone_pgdat() skip an offlined zone that still has
> > non-zero deltas in child_lrugen->nr_pages[]?
> > 
> > offline_pages() drops zone->managed_pages to zero via
> > adjust_managed_page_count() without serializing against cgroup_mutex or
> > lru_lock, so managed_zone(zone) can become false before reparenting runs:
> > 
> > CPU0                                  CPU1
> > walk_update_folio(F in zone Z)
> >   folio gen: old_gen -> new_gen
> > child C marked CSS_DYING
> > reset_batch_size()
> >   applies -nr/+nr to parent P
> > MGLRU disabled -> drain_evictable()
> >   lru_gen_del_folio(F)
> >     child[new_gen][Z] -= nr
> >                                       offline_pages(zone Z)
> >                                         adjust_managed_page_count()
> >                                           zone->managed_pages = 0
> > mem_cgroup_css_offline(C)
> >   lru_gen_reparent_size(C, P, nid)
> >     for_each_managed_zone_pgdat()
> >       skips zone Z                    <-- stale +nr/-nr left on C and P
> > mem_cgroup_css_free(C)
> >   lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()
> > 
> > lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
> > filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
> > Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
> > skipping Z leaves parent P's stats permanently skewed and still fires the
> > VM_WARN_ON_ONCE() on child teardown.
> > 
> > Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
> > lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
> > __lru_gen_reparent_size(), would handle offlined zones without touching
> > unpopulated ones.
> 
> Uh, this is far more unlikely to hit in the real world IMHO :P
> But fair enough. Will adjust in v2.
> 
> Planning to post v2 ASAP (realistically on Tue. or Wed. this week)

Nice. This will be a conflict with the FG series though, only due to
code shuffle, and to resolve it just need to change the WRITE_ONCE
into atomic.  Should be easy to solve. I can send an updated version
of FG by then to cover a few trivial other nits too (I think we are
completely fine without them though).

