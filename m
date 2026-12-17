Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8F0A606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LArpFGPY
Received: by kanga.kvack.org (Postfix)
	id D67D26B05B3; Thu, 17 Dec 2026 09:43:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF16F6B05B8; Thu, 17 Dec 2026 09:43:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD0916B05B9; Thu, 17 Dec 2026 09:43:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0CC106B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:43:08 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8E15C80302
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:43:07 +0000 (UTC)
X-FDA: 85553742414.08.59A0BD0
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf09.hostedemail.com (Postfix) with ESMTP id 96EF9140021
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:43:05 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LArpFGPY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797518585;
	b=M/xd1x3UwyWY0AYlUqpS2CjJxWt67BGZ+dsv375A977AE57K7MMDofTog+bcKLUV6jJ1il
	s7tRhusVzoVaIKx7SGp5yPlB3gkpiA9R9cuzgrc89NsP0M9MSeHrwjjQH4l91N4TiW03WR
	7UEMYZuAY1t2MiOTo+l1TyqcqhxSAIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797518585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ubkx3ZUWMc/v33H2ENWj7ldEKNlYdv3qWI8doWLOA/w=;
	b=Fedn2BCrpeUvbJ9W8wBC5faBnVPO7z0hKr434SQ3JpFAzqsD2cdZgWPTPjy3zDc+hPFUEk
	3Hx3od2Uy3kDSMk3lB9MZssxSb4xjIdEIZj+JaQq0Lv3PurSbKlsulc/LBPBXLzfJFPKy/
	K6qIwtirm6ToNLbX/JWWnkFLgGWD5vo=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LArpFGPY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f06ff94acfso5030115ad.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518584; x=1798123384; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ubkx3ZUWMc/v33H2ENWj7ldEKNlYdv3qWI8doWLOA/w=;
        b=LArpFGPYwlnb4U2HoHJuQGb/fkBrx/2Imd4zBP9vDa630JPt23qXEOPDPrxhkRTZKt
         tyR+F2J0wFjPpBf7ykqd3Zt7159Ol43YdDzYrfC2atTDIA0rr/r9EU26+dFsrmzwmua/
         eK6kfvxcpvfAKVd0zyonCquFjl/AW1yVuBavmr68F9+kg0BAsfGFuKifrhXD1hqv+zQs
         2volV/zjhmAa7SZ1d8PYGegh0ZccZ0OM/KpepRT8/Ss0hvjU90HX9OTo2Fif8BO/R7El
         FunuftkNRPeQs/mf/x0+Na51VadFYFVosiya0mBFm93HTVXhIqmMGy1maJ6hfiheH9OX
         4RhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518584; x=1798123384;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ubkx3ZUWMc/v33H2ENWj7ldEKNlYdv3qWI8doWLOA/w=;
        b=kiH6sbkBiwb1YBMD4rjFwEuKVxcE9+rQ6CNs/DLcgN9hPFOzqjeiaR7hRwDHPlTO45
         E2Jn+LTzUD1+iMI9N8eky17z3qupeMkU/ntEC+HN74GVKjEx2wjeb2DxN+87yytA0Y/p
         RJ84qJ8ct+BI//UM2Uj6ASWC87W46P8KFzcBk2XU3Apo55f7+3ySoGUvMWO4B2AMjoYN
         IPEkr1rR9o6hIX/Fguw2sGqVhuyPH2R6Lczj2Yzz6qVFh41dS+z9p8F3GBsx4ImwCwMW
         fDsdHZUA5B5kJPv+M9HL4DsZI/7R/qzc8wcq3QMPqG0QQr3T0unj5UPibW0IZm+Gq+4G
         W3MA==
X-Forwarded-Encrypted: i=1; AL+hErHCPK9tO9+vdVYELZLJuwEvamVaiGN17Zpl3HzrqI+8JVmXjmmQP7sslpbb6RopJaSbCDXDehh+Lg==@kvack.org
X-Gm-Message-State: AB4q+uES8I+DKY2F7dZfkLUfJUtk0TCFHWQOeVp2epvcEp0MJuTD3Mzz
	Hn7VoYP/Iu4m4kxPW//N6906EuF41g+Z9LhWnN4apG0p/5bzylQmKgIx
X-Gm-Gg: AZFdTZdX9wYCCAFSBBQSTn6eJTuDw1jwQvJ6z/7syJz1Y948Cjey+EsG9D/HmPAkVRQ
	YBSIttm+9DQAIsHtpqukHJwkMsrbGbtddCBTIvI0PDjkRH82QoLTm4c8p4f4bSSiTG6NAOD385z
	JGtPfjTA46eEjRbK4lwTzhydLR6ruoeTqnp+SPyytwrNpkoQO1QpvTqeUOpAUeB7g6Q0K/VmYV/
	LerPwvF8YRL3yrKHgPQiTx1gJhWizO3WehrKTFBwgqVPl1bB+YqyQb430eiJbbDwbJcR1HZBeN4
	xLkEtZ6Od47XupKiYoZZLnevvkSME0b9e8DmuI8mJCJ2SC3EFJKMK3uff5UIBtwK3cckuZYZwjx
	MjQ4dzaubZwWNKRXg3mau1cLePcyNp5QXWIwRPXtlqpioTCw5jJawBCJkbTP6YHs4ijpXRT3NtJ
	jW82eQFkpH6ndexVIkE1FEao2mQ6xkQgHjdz8hh0TujZKXoEeHe4cyfQfs/8It+FxIPd7Z8HQyO
	PfxJQRyoqa7J8EMUCiumyOS6rMYNTitcUTcfkow2mfM7iwJVMrv3pdNDSpCFYLgmULWjgWR05mi
	3M6wywRmbDvXqXlFQRHmf7gIir0eES4nI/qJMwS7r/59lgWN2cbBJfIg6WHp0jOxalCNZZ43sBv
	blqR1I3RHpR45RalXu8yYMC8iP7AWHLZyCOIf
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr19319945ad.67.1797518584295;
        Thu, 17 Dec 2026 06:43:04 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a6e197sm75342975ad.37.2026.12.17.06.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:43:02 -0800 (PST)
Date: Thu, 17 Dec 2026 22:42:54 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Barry Song <baohua@kernel.org>, Ridong Chen <ridong.chen@linux.dev>
Cc: Zicheng Wang <wangzicheng@honor.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Ji Zhang <zhangji1@honor.com>, Tao Wang <tao.wangtao@honor.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm/mglru: guard the raw PG_referenced helpers
Message-ID: <ayPAIgHwz5mZ7zEY@KASONG-MC4>
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
X-Stat-Signature: 7e53i51sfqrruzee9dbjts1gpkir85wn
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 96EF9140021
X-Rspamd-Server: rspam07
X-HE-Tag: 1797518585-230111
X-HE-Meta: U2FsdGVkX18TrzZSivgPjhyihGC8wPax8CoMQ0ZkNoQJ7Qg9/w9W+vCcqgWtLGXA24z+ELT+7TSFzfxcSf7I1n4ugXLBSxzrwJaHonuup4bT+gH2ET8A088yLaHMGlEpvbkyn10mnXEsNZuSOKC+75wPolFKL0zyka5k30fu3e7io4cSb27E56HYsKITaha2dCiqcrlTh5K1ODBVoehbdVtoZAsT+iMIorZdmsqC3brIKqxCFjUJN3h7Ujr/ShNTs3/VN6AANKtFFrmvwPY7Zc46inTC8K0rycn207G2e31ibvRx5CHaVwInQdx89uu+npRz/ADo1fV5ut1bNg/sp4g/toT56gSLttUmCmTieUdyO8YOQ5Nrqowx9KUqda6gelGX6ZY1h7nZopeET1S79R7H84aQnGCqICFDbAOFZBSYEwRVr5G1u35ojXrkKgs/6Q8MhXcI8G0sS+102+bNHHO4MoPq1VFmeSEAVTXvYmqENPW2eubPnhOK4OJwb34WjC3qoQ/ewFxvuEV7LCXACIy+PyoPCeRUwWRXw2UAtBUGTSRlM9Gebgl2IdFKylVv2rs2uYDhn+7eQSGHaTRcpAjK5lvAUxO3moPdJHZiuU0wcQ9QxUv2+MQ0pbSzPr3FJQtyYtVFid+meVhVetjUkQL3G6TIWzgzHoAeR/fNBmqh68O39JdD92MI1+W7l9cjkGneyoamoZc9QbNmOcIyJtDEGoUhq/RxDpo0twi1QC+OwqrexKqaJCRl376F7VeWpoKYqu10hl/jxFt3buIOwocuKwPlQKxLEzAdrGxSvh1J7h2Qr6SpYH6RsT9joZ8LCZ69iZwQAHEyhi/Trf+xFOCQLgYrUEGP+ywDBvVpkKSBFYKz2yK5a7dhHoI/wbAtrQRP8nKB31bLI83cDz5x7m2gkG1/qvmYFyW80HadwiA3VipIyfT+wPD6sMCuhe2Oov4yo/aIxkpvgKry4on
 yztb3KXa
 val324oADSlNIV3KyvPaUQVRtaYqD73Dqz5VTrQoL5JoR4gNeaQrjwGEsYiHeTh7HcPvtAuionuSouKyuLXNnk9cLlnIKb53MC2QuUs+9CcCDM/BbqHlDIILiR3dwBzEsBPQbh/zGawqMe8iUQWdYoAKSbA7oa21lJhxizprmsAHw6sCRI8HEUeZB7gNs3lMvwQVO1l01IUPpmX5Q4YBfRci+uKpiXPfP7y0Q0/Uz5tZE8QgJoPb5fZDilkyjtTvyyVojxGKNUVHFydZ4udHcdM+QfWLnImd3ZXGj1meYe48HqB/z+/5ouq7Y/9DEBxd2NGdXs+Wnp+TefGsYbQDBv+gMccT+/okhu/5UGiJ3AXGRRNTBAlfe3CO9jqJpCpabmq4B5OAavOWSIEFPVQn2QdLGgsQpovWzNhSkQ9vCZ85zSvtrcHutxvG1ak2qi0/VpWOXHO/kRerWNwE8zNuSCY2NE3Z5UPkQ1DUnAg7teQlsK1j+kUApDYWSSirS+V+exQzNXiUwBxJ+nkLEErB1nz1TqtvBcL52Yy7eVFmhh+QfvcZLsJhUZRQbFJEW8zYig+RvIr/Wyut3gHlWWSuNTMhBO50mlRIT2em6ZBEFuG88cgNbcEsqIffnq/Nn1x6bKbz/QxNomfBUotJcz4pAigajeBDkSHfhtkDOSxiM84j8/QZcfmfbh+0s8J8/L8lYvlAbRMtZvsmMPM4RdUYX+er1q3yEK8v13wzVSaQuADtsUslh4pWdI4EfeTAI/HpQMzxD8RvH1ib5ZRbxYlk44cmlzxBUULD53c3VF80QC53CNWpUmsUsi+KWtUw61It3CvHoeoAZScTMa6Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:36:00AM +0800, Barry Song wrote:
> On Tue, Dec 15, 2026 at 5:43 PM Zicheng Wang <wangzicheng@honor.com> wrote:
> >
> > Under MGLRU, PG_referenced and PG_workingset are the low two bits of
> > the per-folio LRU refs count, so both bits clear does not mean the
> > folio was not accessed: refs 4 is 0b100.  Treating them as independent
> > flags has already bitten twice [1][2].
> >
> > folio_set_workingset() already warns when called on a folio still on a
> > gen list, where the raw bit is part of the count [3].  Do the same for
> > the PG_referenced helpers: move them from page-flags.h into mm_inline.h
> > and give the four mutators the same guard.  folio_test_referenced()
> > keeps reading bit 0 alone, warning free: it is the classical LRU test,
> > folio_test_lru_refs() is the refs-aware one.
> >
> > shmem_get_folio_gfp() marks a freshly allocated SGP_WRITE folio
> > referenced, but folio_add_lru() may already have put the folio on a gen
> > list by then, so convert it to folio_inc_lru_refs_fast(), which raises
> > refs from 0 to LRU_REFS_REFERENCED without promoting and does not warn.
> >
> > lru_get_gen_flags() is built with CONFIG_LRU_GEN off as well, where it
> > returns -1 unconditionally, so the guard is a no-op there.  The other
> > callers never see a folio on a gen list.
> >
> > [1]
> > https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com
> > [2]
> > https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com
> > [3]
> > https://lore.kernel.org/linux-mm/20261209-mglru-fg-v9-17-9a20fce0c70d@tencent.com
> >
> > The changelog was prepared with AI assistance. Verified with x86_64
> > builds across CONFIG_LRU_GEN/CONFIG_DEBUG_VM and QEMU testing.
> >
> > Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
> >
> > ---
> >  include/linux/mm_inline.h  | 44 ++++++++++++++++++++++++++++++++++++++
> >  include/linux/page-flags.h |  3 ---
> >  mm/shmem.c                 |  3 ++-
> >  3 files changed, 46 insertions(+), 4 deletions(-)
> >
> > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > index 01cc4da50da9..b09b2054458a 100644
> > --- a/include/linux/mm_inline.h
> > +++ b/include/linux/mm_inline.h
> > @@ -261,6 +261,50 @@ static inline unsigned int folio_lru_refs(const struct folio *folio)
> >         return lru_get_refs_flags(READ_ONCE(*const_folio_flags(folio, 0)));
> >  }
> >
> > +/*
> > + * Raw PG_referenced accessors.  Under MGLRU this bit is only bit 0 of the
> > + * folio LRU refs count, so the mutators below warn on a folio still on a
> > + * gen list, like folio_set_workingset() does.  For the classical LRU the
> > + * bit is the whole referenced state.
> > + */
> > +static __always_inline bool folio_test_referenced(const struct folio *folio)
> > +{
> > +       /* Under MGLRU use folio_test_lru_refs(): this misses refs 2, 4 and 6. */
> > +       return test_bit(PG_referenced, const_folio_flags(folio, 0));
> > +}
> > +
> > +static __always_inline void folio_set_referenced(struct folio *folio)
> > +{
> > +       set_bit(PG_referenced, folio_flags(folio, 0));
> > +
> > +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
> > +}
> > +
> > +static __always_inline void __folio_set_referenced(struct folio *folio)
> > +{
> > +       __set_bit(PG_referenced, folio_flags(folio, 0));
> > +
> > +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
> > +}
> > +
> > +static __always_inline void folio_clear_referenced(struct folio *folio)
> > +{
> > +       clear_bit(PG_referenced, folio_flags(folio, 0));
> > +
> > +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
> > +}
> > +
> > +static __always_inline bool folio_test_clear_referenced(struct folio *folio)
> > +{
> > +       bool referenced;
> > +
> > +       referenced = test_and_clear_bit(PG_referenced, folio_flags(folio, 0));
> > +
> > +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
> > +
> > +       return referenced;
> > +}
> 
> I'd prefer not to increase the LOC in mm_inline.h any further.
> 
> Assuming the shmem.c change below is handled in a separate patch,
> there will be only one remaining caller of folio_set_referenced()
> in mm/vmscan.c. Could we convert that caller and get rid of
> folio_set_referenced() altogether?
> 
> Many of the remaining helpers could probably be moved to mm/vmscan.h
> as well.

Hi Barry, Zicheng,

I remember Ridong once mentioned he is working on splitting out the
MGLRU & LRU content out of mm_inline.h, that would make things much
cleaner, let me add Ridong here see if he have any 

> 
> > +
> >  /*
> >   * Referenced at least twice. Unlike lru_refs_is_active() this is not
> >   * bounds-checked: folio_inc_lru_refs() evaluates refs unclamped.
> > diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> > index 0da1f1ec2e23..e9ffee7f5e2b 100644
> > --- a/include/linux/page-flags.h
> > +++ b/include/linux/page-flags.h
> > @@ -544,9 +544,6 @@ static inline int TestClearPage##uname(struct page *page) { return 0; }
> >
> >  __PAGEFLAG(Locked, locked, PF_NO_TAIL)
> >  FOLIO_FLAG(waiters, FOLIO_HEAD_PAGE)
> > -FOLIO_FLAG(referenced, FOLIO_HEAD_PAGE)
> > -       FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
> > -       __FOLIO_SET_FLAG(referenced, FOLIO_HEAD_PAGE)
> >  PAGEFLAG(Dirty, dirty, PF_HEAD) TESTSCFLAG(Dirty, dirty, PF_HEAD)
> >         __CLEARPAGEFLAG(Dirty, dirty, PF_HEAD)
> >  PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
> > diff --git a/mm/shmem.c b/mm/shmem.c
> > index eba2a22af9a0..ea824ae5c513 100644
> > --- a/mm/shmem.c
> > +++ b/mm/shmem.c
> > @@ -2826,8 +2826,9 @@ static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
> >  alloced:
> >         alloced = true;
> >
> > +       /* folio_add_lru() may have already put the folio on a gen list */
> >         if (sgp == SGP_WRITE)
> > -               folio_set_referenced(folio);
> > +               folio_inc_lru_refs_fast(folio);

Looks good. It could only be 0 -> 1 here though so it seems fine before,
but good to keep the convention tight.

In the long term we can just delete PG_workingset & PG_referenced, things
could be much cleaner by then.

