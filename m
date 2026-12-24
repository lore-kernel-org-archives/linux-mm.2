Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90FFB606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 06:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZW6ESr+
Received: by kanga.kvack.org (Postfix)
	id 9883E6B00EF; Thu, 24 Dec 2026 01:41:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95F2E6B05B0; Thu, 24 Dec 2026 01:41:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89C016B05B2; Thu, 24 Dec 2026 01:41:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 547A46B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 01:41:59 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BBCA640322
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:41:58 +0000 (UTC)
X-FDA: 85577931516.30.7FD1FD7
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf30.hostedemail.com (Postfix) with ESMTP id DCB2C8000D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:41:56 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dZW6ESr+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798094517;
	b=a899a+myajL9NllOTsNi/3CN2Pe/U7EwgF7/UhTOhbNLfWGUqNZkClZAxFgFw7DfeGPbP8
	Vq9wjGTVczJDncgRF4AD35ZjGIKS4uaPG8soe7gAtz6qc+NsiTWDbVMFdkDnd8Lm3njTPZ
	M5XDM0uZYj8Wzqc4qVKrvMnaU1K4QVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798094517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iZHB5nXUZuJL78McVzNzpWns+qmn9GAsiEq8hwCXCcU=;
	b=YCMZNC8+oTzpNeKZ/JbLEHf6eZod+eGOILLV7cCg5yw4zUP2lqLb7nQyzSui5dY59+zlxt
	LfSz4RkuK4hcDrbL8MNBLxzZYsPqqKPWG7zBi1MHVCzzhwJc7a/KTuael5WDdVxUcz/jVC
	cQFjY0579pChrUusBuS2fl4/Ul34u4o=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dZW6ESr+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso1558624a91.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798094516; x=1798699316; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZHB5nXUZuJL78McVzNzpWns+qmn9GAsiEq8hwCXCcU=;
        b=dZW6ESr+AWejrcymPa6bF7/YUSsAvuyLYXR4wSfDhdBtsYG787iIbjiTQnkTH2hH06
         nKbI9n6u+Zssutxeh/kv6iMUo8vw6uDmaQQV5MHUsQcr15Xl3GsZmcgYexNxp9GxIHX1
         V4C+QWLt/8RPFkhxYABfcyaluBYqvJujW2y2swp6RFwSfGtEpPFXw4iyA2qWUbdzfcqB
         5D40wb3tqPbFS7TL7jHCYuT9ZTslpjsX16sotuVhkMUPTlQqS8t9hMOmknP6GMIYwaLb
         96oo9INsKIc37Z2b/wIA0FEtBO7rfLcEIjp4pf+O4JuVawyFVdj/Jr4zjT5Qzy9fZmk0
         EFJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094516; x=1798699316;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iZHB5nXUZuJL78McVzNzpWns+qmn9GAsiEq8hwCXCcU=;
        b=Fs06N/aFtdhQCaqXEjV0jJpnZ3552yipCUJBQKnjU8XccOigN47DsjFzWbHaqT25pC
         h6UR6dQ2TwFv0aVKd4jkmBG/U3GRp/hO8LY57tmu+fX7Z82gCLv2PGcMciIJM24QIEOh
         suQ2Ufiml+HNybfvwiQo5FIZeovOXXd1MmpvLnvgBDO5mTjtmMz762bPndxlROHRTdT6
         ZI+aDrqQ0qv3xLqfF+/iuD1e0PQZ+uzKoMbkfESSqcgLzsE8HPkJhQKdOlmvXWBaFIta
         Va6aqUnHfANaByyyXQgYyekGgYljxjQ//umvba0zrnsTQuJuDupkfn5d6sANyHpnV4Op
         b1Xg==
X-Forwarded-Encrypted: i=1; AL+hErH8Wd99peA05KIatoIj7GYERpp4IQtAvKlbbXVxuxgDnHp8c3Coq/kTPI63zH8hCt3kRK96Wafy8Q==@kvack.org
X-Gm-Message-State: AB4q+uHMGpAExOsbgfiOFNdCQiXpO+79qON+QvCRtO82oTpYf2EKps2O
	YwoKu9A9Sv+JDw7WBmEcngIIbrEE6vi7LdeUqmFDRnVOY0lEkgAhn0kN
X-Gm-Gg: AZFdTZcxbG9rdYDswEvVcjcjzZb9zYYT1ZCiTTG+0C8xmLBr06UPqyueyV6zov8nq4D
	OSMkPCpxvwhH9G8jQp4dY3lCDpgMFWKp0L0h9Qy4/TyHZDFTXSn+Vbj6WjJrfvROZFrqA2AQuBj
	L6+QrpfVbSthugENWGTaDzVLPu864DE8m1Kg/ba4F/tQtnVHmoujl/3Kb2AKOxnMUasapSh1xcr
	tlPdTpuBddR9h2jtoemwMWG6oOI2JnF7MwNX/6ClxoLHRr6tXkaO9oMn6u8sCMSMQpO0a8Ss0IU
	D99ypk1H8r9C18iaw5/M0MOqjvE4eWl0KXeFoTy1ZKdwYlyZ2XCc7hqlFqFexNDkU8WuO/C6UzT
	2hNWCFFD96cBnC6vgomBu3p6SBaSuFZXW5QFjj98MN5OyOVOVk/yhZ015zJSHnAsNYkFL3y9Nnn
	d+J7eoJeRTqo1R2A78bdGVGtS/uFmwmwnu3NCD1sxFp9ifY9pgibWCMFUKt3lmQmnrLSk/QcqTJ
	2TdznYroag5GVpHe/eWdq6hgLGjWvDNz3DrhO8TEpsTH9Zb717MUNXYqmik97/4Taq35yblD0vH
	afsj1g3RKqMs9uJZ6xG4cdsE9GWlDRrvODdS5/mTzwsc+63amZnfZWKLFy4Z28ToR9ktUxeo4x0
	0ZSPeL96UQ5o=
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr6906834a91.43.1798094515629;
        Wed, 23 Dec 2026 22:41:55 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe7c50692sm7201061a91.7.2026.12.23.22.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:41:55 -0800 (PST)
Date: Thu, 24 Dec 2026 14:41:47 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, akpm@linux-foundation.org, 
	linux-mm@kvack.org, kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, 
	hanchuanhua802@gmail.com
Subject: Re: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg
 boundaries
Message-ID: <31e594d0-b923-4ad3-88a4-86646709fef6@gmail.com>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-7-baohua@kernel.org>
 <ayqir7OxbYQfKgR1@KASONG-MC4>
 <840a4c12-931a-45db-87db-f76af5e8b855@gmail.com>
 <CAGsJ_4xYr7wpWjvZeK6od7v5z5yVXZUVeqy3S_gtCYAUoEQx8g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xYr7wpWjvZeK6od7v5z5yVXZUVeqy3S_gtCYAUoEQx8g@mail.gmail.com>
X-Stat-Signature: tggunqmgwng7tiupffb98y9o9ybzm9io
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DCB2C8000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1798094516-63469
X-HE-Meta: U2FsdGVkX1+AEB+EMc8gwsHYfi66FWCQe8SMo2s31Qzqyow4kYlup+Xhtrpfjl+VEpjsDkBJt8LYXN9FLB0LW3QlIXIEH42BA2iu2MU5CzMjmHL35kMglKeDXunYizChm72GSEKILe1hacoHgcpl1xD4vh8qiL6JW2Z3qcBhhNvyhHSHJfwIVeVp5r0KwywB9RAeBHTuhLC7oK1eMUJnAeETvo3AjN0HX7YGW66Ng9CQYzOvNqOyrK2hTTg6PlTuVZgzctYN8XQIQd+4wpWVUTaSztq+9XDKzgsUFVKxwYxc+I199PfG74s4DsTsCq+qX6CVIGcJ2Q2JW6EYVE6uflKrEpCCh42Vb5H9bKLaYlf1VFa3CpOPxHV6M3SNgRHRQikQ6aAaGXdRD9LA8j7zRYO63xjsoMk7k+haMv1fK7SLyCjkjvR0ukkcHQcSGtNHnoftI8acZu6R7Y9ZN6+fH9okTMU0huS/CZPuKce0m39Q11Gxj/sIvxKSjV9X/8b2F6apZtq1RPeTFJDioVq4B3n/GQ95Cywt+cltvIThvKf8gGyuetrCSJ8Os5u+d7Ix4nV+S36FiTdTANanEtTCVF/mqTNj6NqorGCel7g6PtD8M1ffSDpKMGhuqZK6izwcw7mU987Scp3BppJ4OQVIFZ68q/GExQZqfTC3Ibblr18PLY4LNrbs9WCCpCKiAyulHjw5DjJFiP34fXt9QAc9aZd7iyDu+b72/Om4hPBVj+6pWIPM+Sg05jQv7Et+zdbRMdgpvX996izrL9xBvOVk8N0y/Gg2dy7orp56XE1VmOZECON7YjkGf1auqq25mfyO04T0406bEfL2cgySTDMRpExycfyEEZrfrcSFuvrNy/dgDuNHnzun8CTZQiScQUYxRvfnBCu0eoqsqi1C6NjmiDGdtA2UXkJE+UMVVLJ1TF7blnJNC+yR+M1da1Wd2+QHfACqPODwf49HR79M0OG
 b9/bIXf2
 pBakHTYql37kPXtIMbCfiK01bZdP8zt7LwM4KExmxBEt4BPt1Yruo8qWzxQ68C5YFuikG58iwW7uaXpe2Aw9JwYio/pkFd4f1WQDmh6moogLMYgF+io3IUrD9BgcLthFUkgU/QlEiLY7+ANhI6VcOwkLfhtRaA7x8FdY0UG8eLzErkwqawE+qozQtXYID1r4ylI+tvZHSljbwqNV2bqaKrqkLxY6Habcr4k1LS/D43LdE41Jv4RTzUeoAylbEpvpaATway3IlcLoC1AMSKa0Tu/niqVgyN7fmspkovUYlrbKYqhQNAuWR1qwimugCfdFNZf7q69bDnA90mGLREaqef6mTrOua3UoN/yC6LBIpoujjHhKriAm7ahK4jl8XDO7A/OhfqNVdgnKG0+DywIuZiDmH3iZKMZSwdlui/bveIgIICfokRtcRldJbJ5GNXtj17sBZrXxCszMl9+YbBdL0mMDiqtjw+Rp3CwoWxSkiJXL3JoKzmU2XfoTpmzJ55Chx0ZqmS/IAIRbKFd1BCEhZvbPYK/OacSypk5WEcIxIkydCwOtoooG9gqXLCwbRKTcI7Xz1LNT/ka0rnM3eZYuzgYIvnrFMqMQd42q+NzCUUimaL3GYgalopE683uSSgrXTfCWpO0m09k1HxJMI4XbB2EaKX2mvwz0vI5JLG5ndIZ7XPOwPgYolO4tKLpGYNpDknjuSO5sqQN5WN98vl9Wo0+RObyoO0804O9TAs0o3378K9KI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:08:54AM +0800, Barry Song wrote:
> On Wed, Dec 23, 2026 at 9:17 AM Vernon Yang <vernon2gm@gmail.com> wrote:
> >
> > On Wed, Dec 23, 2026 at 12:20:31AM +0800, Kairui Song wrote:
> > > On Sun, Dec 20, 2026 at 02:02:45PM +0800, Barry Song (Xiaomi) wrote:
> > > > Shared libraries are commonly mapped by hundreds of processes
> > > > belonging to different memcgs, especially on Android. A single
> > > > file-backed folio can therefore have hundreds or even thousands
> > > > of mappings, while being charged to only one memcg.
> > > >
> > > > Currently, MGLRU skips such folios when walking page tables of
> > > > other memcgs, missing opportunities to discover their accesses
> > > > through efficient page table scanning. When these folios later
> > > > become eviction candidates in their owning memcg, MGLRU may have
> > > > to resort to expensive rmap walks to discover their accesses.
> > > > The cost can be substantial for heavily mapped folios.
> > > >
> > > > With the frequency-guided promotion infrastructure, access
> > > > tracking no longer needs to be restricted to the memcg being
> > > > scanned, as long as updates to cross-memcg folios are not batched
> > > > into the current walk's lruvec.
> > > >
> > > > Allow get_pfn_folio() to return cross-memcg folios and pass NULL
> > > > as the walk argument to walk_update_folio() for these folios.
> > > > This falls back to folio_inc_lru_refs(), which handles promotion
> > > > and accounting against the folio's own lruvec.
> > > >
> > > > This allows MGLRU to better exploit the efficiency and spatial
> > > > locality of page table walks across memcg boundaries, potentially
> > > > avoiding expensive rmap walks for widely shared folios.
> > > >
> > > > Retain batched updates for same-memcg folios.
> > > >
> > > > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > > > ---
> > > >  mm/vmscan.c | 23 ++++++++++++++---------
> > > >  1 file changed, 14 insertions(+), 9 deletions(-)
> > > >
> > > > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > > > index 9c422f7594de..300d822c407f 100644
> > > > --- a/mm/vmscan.c
> > > > +++ b/mm/vmscan.c
> > > > @@ -3792,7 +3792,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, struct vm_area_struct *vma, unsigned
> > > >  }
> > > >
> > > >  static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
> > > > -                              struct pglist_data *pgdat)
> > > > +           struct pglist_data *pgdat, bool *cross_memcg)
> > > >  {
> > > >     struct folio *folio = pfn_folio(pfn);
> > > >
> > > > @@ -3802,8 +3802,7 @@ static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup *memcg,
> > > >     if (folio_nid(folio) != pgdat->node_id)
> > > >             return NULL;
> > > >
> > > > -   if (folio_memcg(folio) != memcg)
> > > > -           folio = NULL;
> > > > +   *cross_memcg = folio_memcg(folio) != memcg;
> > >
> > > I think it looks better if we just drop the check here and reduce the
> > > repeated pattern in below helpers?
> >
> > Completely agree. I did the same work and PATCH #1 does it this way.
> > see [1] for details.
> >
> > Whether Barry integrates my patchset directly or lets me send the next
> > version of this series is fine.
>
> Hi Vernon,
>
> Thanks very much for your work!
>
> For patch 2/2, I'd encourage you to send it separately, as it actually
> fixes a pre-existing bug.
>
> The existing look-around mechanism already provides limited,
> opportunistic cross-memcg access tracking through rmap walks,
> but only for folios belonging to the same memcg as the triggering
> folio. This is rather unreliable, as shared file folios may be
> charged to arbitrary memcgs.
>
> However, it can still hit the bug you describe in patch 2/2.
>
> For example, when reclaiming folio F in memcg A, the rmap walk
> in folio_referenced() may reach a VMA belonging to memcg B.
> As long as the following check allows it, we can still perform
> look-around in B's page tables:
>
> invalid_folio_referenced_vma()
> {
>    /*
>     * If we are reclaiming on behalf of a cgroup, skip counting on behalf
>     * of references from different cgroups.
>     */
>      if (memcg && !mm_match_cgroup(vma->vm_mm, memcg))
>          return true;
> }
>
> If some neighbouring folios mapped by B happen to be charged to
> memcg A as well, we can discover their accesses and promote them.
> However, the Bloom filter feedback goes to the wrong place.
>

Thank you for the explanation. It is confirmed to be a pre-existing bug,
and I have submitted a separate fix patch as follows:

https://lore.kernel.org/linux-mm/20261224063133.2723749-1-vernon2gm@gmail.com/T/#u

> As for patch 1/2, I'll integrate your changes into the next version
> of my series along with some other changes, with appropriate
> attribution depending on the final patch.
>
> Thanks,
> Barry
>

--
Cheers,
Vernon

