Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B481E606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g3ayT8KB
Received: by kanga.kvack.org (Postfix)
	id E27DA6B06D7; Fri, 11 Dec 2026 06:43:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFEA06B06D9; Fri, 11 Dec 2026 06:43:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D13D16B06DA; Fri, 11 Dec 2026 06:43:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5A9EA6B06D7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:43:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D64431209DB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:43:54 +0000 (UTC)
X-FDA: 85531517988.01.D4830AE
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	by imf17.hostedemail.com (Postfix) with ESMTP id F1D6E4000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:43:52 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=g3ayT8KB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of glider@google.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796989433;
	b=yntp5jGoB+/p1q4dzxr2q+SkDuTG1R3HyRB2jlfX0krvFrhYmAx4Rxq2ZbT+cDBDX3d928
	A6E0aXl/vS4BjhZB/OYRkfRScbSEpN4px5cyxijw/LhhhG9i4pNe6XLhcfS8TgJo9GNeav
	3s9NksL79ZZS/7l+vi6IV4gZhtKZof8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
	b=kpS4eeSoSwcxPtgSmDX4unAFLb6iYbYd7ZOiL+oV0uwKpwoa5jM+iZjTOYcokIRyj52Srl
	vsqXxoEixC1lKSbEzAUXwOc+D1ucaWv6t7M1r2sxl02Q9eCMU7MC7zM8OzWhWpnCwUJ7bm
	OPvuMPoe2dw5JVmu2Lq5TQya3dydzFc=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=g3ayT8KB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of glider@google.com designates 74.125.82.42 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1770773c88.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989432; cv=none;
        d=google.com; s=arc-20260327;
        b=WT/2/8NjqR7GPmGqkVoK5q41r8mWxKry+49E4bUdEHz8+YOB83CQQDnasUycL0ln8y
         S/md3oMODDEphjjduKZAa5uR5hJ6FeZito+bltQnAV7gPf/RjobTW27GwS7yWHtJnPtF
         jwbwddzXbqmdk5CfD3DPm90uZWCk3/nxNBuWIopzdXMxdlpbaTXZp/Wtr9HQZJpVTXr4
         oC1jpcLDX7gjF0hCZULT3rsb7+riudp4IIBWvBNQkf43CqARwOFpZci7S1s3nb7nBxk1
         ROCO7THyqP5W0Z7TBPH98CjH2EDkVRt8cbM7dFoFRf/qzjlTzDWtk4f6OX6b6iYUm/zZ
         V0GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        fh=dvHofGVcWPXE/hQ4gFRU6C7j8FUXLKyM8+rBczdnV6Y=;
        b=fiHMLnQ4Oc+HcmzgJdbJctx/H2/ddl1uL7MkbBZdmMiJ0JhJbNA0SDLijLSmrbdZ25
         a8lTUkO5RMsuZptTpIgS2txTjyjD6jq6MDQophb1N2ChX0X7TTpyQerUH6kgsemA+00j
         L55UK9Q46py4Bmcr4Xy/jtMY+S97zLZ4PUfXHtp94N67PrM132b0HdpzmxRToVINGLBg
         SqFjGC96wYZOoZ6u7eXnqGSVgnRlt6xY75IplOuJn1URy0xCzCKqikKn/cnD79ALhknr
         Yw9qsbgf6IpgG1U9xP0kbMZ04SIzQUgdBb7zGf9xmNZrnS4mICrwNCQs3LIR5jbzGVG5
         bOEg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796989432; x=1797594232; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=g3ayT8KBnR9GEt6eVOoMN7xlHq+Jqw33VZ4jcNbVuiAWWt+sVH8zaUohkXf+F8pXDK
         VCfCOwG8kRuxF2J2j6eNhpKobtAQzR43U0Nolgvk/iIXO7zmWLhZHVx6qscB5TlVzIMS
         GFzaWRikSFG1xzWGls1tWbELWTSGdKUwKc8TayPq3vOTPi1+NDL6VdvFJ5NlR7zTQr54
         eyE4s5fDRXAyRzehqM1u7v+yy7RPAoCwN2dJ0qiKX2yUQOgP8S7oQ2VW0SPjEceYyKzW
         kXOGi80o45L0oOJV907iyz1ZxNXubIdyI/YuyDynapE5qITU4+Qg5CZ+V+Pm55c4dJII
         ra1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989432; x=1797594232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=dNn6Js62pFrUcL7/wzBsNQ5nUxT8set2Ol4Uzt6KGD6mZpVQ1SZtYW3zH9PDPChYqU
         qtTIAUVq+QAcH6y1iWyLEne52OvpFf/q2/KKKfzfnsteKFK1UPXjZEloJKt5ZB6n/Kxd
         qYXNUQ9zQ+x/G1ira9LJHYdwfLc1iowurPDITLCurGU/gvHgXAib1Mahl2XotICrVD4T
         U9aG4GDD/o+XvxsSVH+RR6MHJhV2qQwleZa5vmKCJ4KHvPtryaIImPjnjzZES1ZQ4rSJ
         7jnTRjrvsUj6kuTOIiCNKVza0AOZTTfkl9aBvNlzIMSOr3opUhWAMy7LOFGHpT1ENEX2
         0a3A==
X-Forwarded-Encrypted: i=1; AL+hErEqRHbNLXijd6cYeF7o9k/TCX2byjLVYY6uXCp0Nzg4qChhYf4DXvfsZjt03rIoXc/+QWIIeYJnaQ==@kvack.org
X-Gm-Message-State: APuU4Z956PgpnvyAjICYKjcfblCg00myJZETzZstrPw9WSCrbj2RHAKz
	KDtFQHTx/ki1j6k7Uw8zyd2BVSVs3amyNhtmS26BFlXJ2+TmEx5AG9GF8jLhS8AxZlOWHGD+d/M
	ZA9GhmD7JVfIbXmkTPPas9wfaL5buH8K5JfrV5nNn
X-Gm-Gg: AZFdTZcgdGQRZn4bwoI/sSPP/7q/v7PLnmujX2k0L5jzOSYU075pPG+4l/MVPxjB7Zu
	rRInXYbzt7uhi8SQpZu6FXiUi1DapF3bHL5cBG7u/OMh7j4tXsZuRcN5aK4+NA9c0U3W+FNJF93
	lmvOwiiAuBjDMO/MgK3ldJD6c9khpqC8aeT1T/JCktD9uIlG0FbQ2dlhPli0EiEeqrPWrSQbEHL
	6fUlocOexWBBDY094TDUKM58ze9OkKHp8hOqVzCUeTPMG+IViV4RFzR6HvE/mZ79ICFV2Tf9Bxe
	Aun7oFrEyYyT5Vm/U6Et/M/iq5BJWKrCgaQx2bQAZceojcOsVaNIrJj/+PC8TQEFXqAG6PMlZWe
	RQCFaY9A8UTg13RLUYrjR/GpwZniuhp2H5v5lTO5e7nfxAWnShpWuiaMT5LeB5vPAjbPLt/u1l2
	J3cvAkqZpUabDwaeMhfdpzNBRZhs2aOevHZQ==
X-Received: by 2002:a05:701b:2903:b0:144:eaa7:2763 with SMTP id
 a92af1059eb24-1b614db9501mr2063564c88.16.1796989430967; Fri, 11 Dec 2026
 03:43:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-2-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-2-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 12:43:14 +0100
X-Gm-Features: Aa3M54pdyqWe3u9mW3OADFyMfS2-mHoUSRciKgBR3HdZhkvAoKZVYVA3rQC-t0o
Message-ID: <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
Subject: Re: [PATCH v3 1/7] kmsan: encapsulate per-page metadata access
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: epo41mwyeywdo73yu6jgzk7aumsgs74h
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F1D6E4000F
X-HE-Tag: 1796989432-852530
X-HE-Meta: U2FsdGVkX19HJf6sZTwXZ28HrSNlr9Gd/dhgpYxRnURsc+Js271J1KyvfPP3pCxYhaKj5jQmgdn2PkEeZgli0ewTZSYDnf7sfu8G/Ck6YX6fmoSEtEGeX9SA6w8BIUOIojqf6uweOBuyW2ZZWLqZzJ1YCQsgylfnsj16W2kJ9gTFAn2RgrWiwj/kzeUv7EtFW+kxjtqg23UQkPbkOfUkzfLoYQKfuO5Gm8qCtRUiX+rlBZAPdh0PEKZkyP2HNwFmK6joyYwV0xioMwOKCemurEIjUoQ5eAZAU+mIPvCJvtq2i9WRCSt00whI64rRjeuQD6IqlbYXwAs0lOQmf2zXHQIhF29RY15pvK8vH+ctHkcOEUhM+Su7q/F7kTQvhxTtKo3bq5yfAcsHkdihGrBIH8thw64sgcw2L6N2Kaok72xBxGCAnRUq24D+2e8HiXxXCinESlSE3CI2bxhf3jj5c7vBmyFMxseEaz7vjHUqJ6PLioJXP2l/TL+6TirAe8HNR1VBizfIvlNn1+ntiCTFDzduW+2GDU19KD90xIUC9K54r5a+z5G1bm83gSPTuCB3trtvmCMec1WKh6Lk77VTVVuaWqEk0d7kGBBm76BFpVv/KzqjSLNQm/bVQbeJ/TAwrEwQqg1W+C8uFaI57HCoKknHN4lzuGzQa+oRiYziQs7fzLTN8aaA04PNPxV56JJl9jceOyRIO81u+gLtC4mbcK5JcqFN6oFkgF4xqh4YNszybWvlOoSgh/H7KWGJq6GXTI5F7sSeUqsgyz09J8lfPseuVvUlAPxPzIpOwPvauUKqXnZcUo3shuLdlvdQDaZPklXiM9rI4Yd5CL1XeuY4OoL594rWlqjL4o1ZvskMjQY7vvWcyoSdQje2pbyaDc5XhRPpB9/53PB+4MR6NjfiP5gXd4fBRuZ+hFYfOQ3yxl+nYS5p8xDMD8c79CG8LSkiHGS7GUT7YvmDZMSQfA7
 me2n7yci
 XwYc8WYJkVlrx01j1aBoVsdwKIq8nZpRxAOlfDLsaFvT2GgUQuFsNDcYuB7hktzfFf9luE+6eMjao4InV2OcclZSgUMjEwgCb37+HlqclmdlAbaTxfKEF036BIXMXYS353fGmF/vUo5Lq/x18TeIpobdE3IPePxtaXYWjLYHXyn3pUPfBi3LO5YplJFSBtWN7DbwuTCg57wRIsHTvt/VJu9+IFuMEm9wfeQWzk1Mlz59pKHvpEVHqM9AlzA4GfX2q7f3ord160hZWy2VZzEazj1f3QrKH8d46kmg18wlrD2C+ZCPtrDK9yioW/wXcHRy4glwyY2pb9E2aqqK1M3dxO/0X1uDThJgDiCXM/iZtV8eDuE9oyq4EquDFDHdfZaASsav9hYxCsLX8dNmjOoi5Errf4bW1O0fHrN31GGhlfbdXUh0h2kPLAqd8B4+RnigwldQGq0EpphIoxPZoS1708qeshD0EPVPyUzcUWZvCXs78M5cw9klGvSrB4lgheuOUx4BM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> No functional change is intended.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>
(feel free to only fix the nits if you respin a v4)

>
> +static __always_inline
> +struct shadow_origin_ptr __kmsan_get_metadata(void *address, unsigned int mask)

Nit: Can this be named kmsan_internal_get_metadata() instead?

> +{
> +       struct shadow_origin_ptr ret = {};
> +       struct page_metadata meta;
> +       struct page *page;
> +       u64 addr = (u64)address;
> +       u64 origin_addr = ALIGN_DOWN(addr, KMSAN_ORIGIN_SIZE);
> +
> +       if (kmsan_internal_is_vmalloc_addr(address) ||
> +           kmsan_internal_is_module_addr(address)) {
> +               if (mask & KMSAN_META_MASK_SHADOW)
> +                       ret.shadow = (void *)vmalloc_meta(address, KMSAN_META_SHADOW);
> +               if (mask & KMSAN_META_MASK_ORIGIN)
> +                       ret.origin = (void *)vmalloc_meta((void *)origin_addr,
> +                                                         KMSAN_META_ORIGIN);
> +               return ret;
> +       }
> +
> +       if (mask & KMSAN_META_MASK_SHADOW) {
> +               ret.shadow = arch_kmsan_get_meta_or_null(address, KMSAN_META_SHADOW);
> +               if (!ret.shadow)
> +                       goto lookup_page;

Nit: Can you please add a comment here that we assume
arch_kmsan_get_meta_or_null() always returns either both shadow and
origin or neither?

Alex

