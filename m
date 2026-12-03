Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1D96606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e+5fBfRc
Received: by kanga.kvack.org (Postfix)
	id 8F17A6B05BB; Thu,  3 Dec 2026 15:14:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C8646B05BE; Thu,  3 Dec 2026 15:14:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DEFB6B05BF; Thu,  3 Dec 2026 15:14:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4DCCD6B05BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E4F0F4014B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:14:43 +0000 (UTC)
X-FDA: 85503774846.17.FD6FE1E
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	by imf05.hostedemail.com (Postfix) with ESMTP id D4FBF10000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:14:41 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=e+5fBfRc;
	spf=pass (imf05.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796328882;
	b=dNX2QVaSyw35HLAuL4YVgr+z6+cA4LfBRL+3x6a0rylp9TtIGKn6njZe0/xlp7XzFG3JKU
	MlNmBISQKGn1RiitL0yUfUiymWQFpNZF3AV2vH+VrraDJQemEkPLsu3d1YXurRVXwq4zSF
	lneMM4anrr5hWG8q86DQgMUWp74WPKM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328882;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
	b=e81QvP5Hzj90O2Yh8qsI0qvWXjVplcJLORVpjnV7X37pcEztGRjC0QmNmgzA+BtYv88U1r
	ZbhCtBt2922MKkRh/7Mn22DulEA2PXffper6vHyQVW/qJSC8au4aVvFomhS3CDMUVB1T5v
	iOUTt/Laau7SyjOAuKFrzP3axSeKP0A=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=e+5fBfRc;
	spf=pass (imf05.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50e26763a4so48562466b.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 12:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328880; cv=none;
        d=google.com; s=arc-20260327;
        b=La02sPHtN6VPY2/sQZUdEuBjY2Ns5/SIAxvT9A8jmOevtuOx5TdWCt/UL1Elt5djM6
         9DIU381B26iYkr1q1tdQDPLeZ7ZeHxehyXS+cHkzCsaRswLsjRNOtATadbhCvbAP8zdr
         O0iusAa8AIzfzuNXmNmxgVUgas5DMvMzZgX2IKXDH/VLAWPT4IKj2ExBewOCH2Vdm5hU
         c8LyAKSeilBhSJ7Z0zZFne+SUYUBDsA/XrWypFcrWgUkqP9T9Bj6u3efQulY4pqj8muL
         f3WShV7AiguGXqdONOAdnAvKSpbxBkiThwIyMZv/d2NBODLmWhkFxl77rkqfFdRmV/2H
         LKjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
        fh=gLY7OPrxt/PKTLuFNgS4fxAg9KrqEox5r7hEk+InwVc=;
        b=Vb7293i0pP3JNyvU5z9YiGWrD1l0KFq4ARQ0Qq1ePY6vZhgtrarB3BWxubHvZU6j3I
         Zk+D18/O/5wZCfQJezzlsqctaHEUiuJEvRhrudNMI6HN2dcbZbGwE7MatD6kKSdpL0cN
         lC3nlEIjHdb6bbpC+ooNFYxXE1gn9h/S3pWg4lR4i3r0ms7WqpITr3VWTTVrd4ge6Lgi
         1zRonJp6hhK6qDFdHH4rBKZwSwXOHVLTQAI38fAHsjxzEH+VKssPU2iQq6e2bXuzlQT3
         2b5Kyx/GzQzROK1qfkEtuyKOjii42e18gj1avfFjaHdA85dbVjE+HVku3PE/J4Xh3bPV
         iIJw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796328880; x=1796933680; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
        b=e+5fBfRchxt2kGbPWeg3J/xgiV/+c3ASzLZ/a1kN2SmcwFacRmOPaFroFp/Y+SVWOU
         FN191YSzgslJY+YCb8R2ha2JXJgIdjTQ7ufQeoaTroRc5m5UT/NnoxwkBkKbPKMkvyaS
         RJ4MeFZe3BlLzWevP08LRKiOGy3PFnb0pddP2Vz+3DL/HVQJHPYHrWzWU/3gfT/DV34t
         eNU4fv8J95AmtVwWh8C/wvhYQFn4PjhzyI1TmLAzXj8R0q46zguz6K54YxTFKzGKWk+Y
         6+8PAhSWN9yYHib8KM2HLhnxmgPKPgu2W/8gfMbAMiNIdlnNScu8de0o65ZCSEBT822c
         KWIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328880; x=1796933680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCBkAPJmlcJbqQZtOmM/TxZu8euoMBW2pvdsgZmZOLY=;
        b=aNwCL+B8mwOibZBa1oX6Cm5gR3AB9T4Yp6DnlnFxlIrsvpxTqs+WxZzlPoQ/CGaLpz
         mjz3gf1cn/K0bzyzIcg2oHIcAmFSci8Tc63ajGFPN6yrt+2JIq75UqW7dci2HZosx6zd
         Jh/EzIIcJyJsM656GEF35gdWywTZDZkYKu/QIFWn2kdvkopFAy5gd3zWAxhPSW/4YW0S
         tkTAipo95XuF8Y5TDfTh7qvmMc5YP7Q2I1wMsI8bpbF3p/ZVtIDK+/sjdg26BJZ/JP/P
         D0I8Cuj5DYZNAdU2iJmC7o+DjyEwAHVZ5RfmNW2/S3kmkLK/P8jep+zlZE9LBQIbt6+D
         e9MA==
X-Forwarded-Encrypted: i=1; AL+hErEjkYcw8YLCo4swagH5wECAN0kCi+YpSdwvSSg7IRJo4l5r8V2Whqc6r408IcRCI9uOW0P8P7KNgA==@kvack.org
X-Gm-Message-State: APuU4Z+Uy1s9k+RkOU+s4Ff08+b5xbl6QbZmK3kPG2EEZWBSmd8iW1iN
	ItTgSg51uxlTDh4nb6Du/lL6oJ1wAntX4c9ULoyJkItd1P1EV3WY1dP1g0r61EbrQlpwI7Zhc/Y
	zCxAPqN/MIhBpX5sK+0vV8G832df/4YQTVj80rEDh
X-Gm-Gg: AZFdTZdaY3Si2lR9vNimpbIYfsPhNrYrlib3wlrWwiDxMqrfGn7ms5ojATWS89/tIbd
	ghFmR4b40JIotGaInz/UlJ5DwlwOL0aPRhj2vPUTG3d+GE/VfIi2aev5TBfH28dn8RJOX75wmW8
	OBbc7H30IUo4Lv2NDGmjvEsZ7VYCml+oLiMUrY2E8SKF9XRHWbmT8mSDi0T3dxZjtfwDNFbQDZp
	vqSjiQES1eH3pYZW7yeev/wx+ge356FjtnvDthmGJ3VVT5EoKkE5I0r1O5p1sILQyyCWkUshUP8
	KZeV6O6c3V9Z9P46HE0bsUHzL3uL4y1sG8pyK1x/l4h9rfRp/S1BjSgij513i1uO2jPJ2vG1BZ7
	gecuFoB7AcBp4kCdNjL/XpzTT34zL6D0ueMRaCyhpC4slCOxOQdmgDn4/L5Mzh9n6rMmse6oeyf
	FVdUIopCpLvssEcul+sj/6gpXPP7I5u+TBgU2aQWJVcJ+EgsdudXxNvZlTc2mYQXQyd893cj7fU
	WqbYS2babdTKOG0Wkbyzoda98mNV8IgXQ==
X-Received: by 2002:a17:906:1310:b0:c31:8984:7fad with SMTP id
 a640c23a62f3a-c513a999e32mr2897779766b.15.1796328880081; Thu, 03 Dec 2026
 12:14:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-15-jthoughton@google.com> <sashiko-outbox-245282@kernel.org>
In-Reply-To: <sashiko-outbox-245282@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 15:14:03 -0500
X-Gm-Features: Aa3M54pvUpI5wrOKKRuYBplUiy4-dxQK-mo5BlfVOOWuecThRQOzYY_mGMI7U20
Message-ID: <CADrL8HXXE7TA8TWc7-qyB4ukzoLi4mbe5VXgh5yydqd+_F26Zw@mail.gmail.com>
Subject: Re: [RFC PATCH v4 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd for
 replacing in-use PMDs
To: sashiko-reviews@lists.linux.dev
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, David Hildenbrand <david@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Nanyong Sun <sunnanyong@huawei.com>, 
	Yu Zhao <yuzhao@google.com>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: D4FBF10000D
X-Rspamd-Server: rspam03
X-Stat-Signature: fn3h4eb5es9g4ciudru711bwokh8h1gi
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796328881-845848
X-HE-Meta: U2FsdGVkX18wQkCzCUiYXF2tpxyemNNgaerbsHUItnXMIro10SQSWafZCFNk8/VZLpKpR8Tf4qp/4OhgmjXlnJg38zW482RpTLd6c4vHWtz63cIloDWOf5Czl4G4ywuvV328yApVVQLTrSoL8ourRax21a97jbPJiRAlt1/1S9EsJ2YyhA7g9/VKzkhGn0PaNQAWzYz+QJVVyeqB4JUzREZgh46Qff2X0CbwqvzDpSumRL6sCSERrDajKjEoE6REEOPQ+JaS3uhhzv/h8SvnbOf7kaP45VQ6wvwJCSeLNPzwcbmYaCNvb320T+w4PXe7l5G38Outac9l+oFzbrTQs5GOaM04LN6LQv48Btm1XCXd9S2/MSgTsAHYtiRcSd8XPUbg9crRRPW4nMnZFzucQp3KBD6fjC5EaNeddfv2AKojlzn8L6BX+lDJaqXyqM1vAb9ruRxe1p3fysgT7dicS98wEtf3PNTwMWaxTdyB7xAo6W8mnLO/cRR+JygzofthfHpmaA6pUI03Zzp+1ynAEWroF5OtTArMUYsGwafX75HTbIGmfJefLc+thJiQjmFpswDw4vloiQyrVeK+hPtihugmltfwCHNBHplswu7xNF3cFfc9GSjESs4tbTsLxlJnrdNszEcvM47SZc5IAWuNk6qy8wNVUlEWphw+LKOnG0A54JTilibz7XlGbiaait/RBkQ0Lw8djQHCRC8mr0M2F3FaUzA6W6bmD8Px0EtTN4FSKBdGo3yjgVvUKjHoCkNjFdUyuRrP/epycFqSJo1Mwydjj7Bd05qJoMVWs1dn3IFdUJD5THcJnqHg1TN4VdrU1TP523Fw+GmLQqgtamORe3Upn1tCSAnnrZdaJxyuPyVJlkL1FpBg+nGlwwhwojvQmHu4eHr0sUTpbmthv3E4gNtOK3V4NYD4/GB1Iw4ng06niwhO6n7cnSOEnrqfwQReN5iIuKf4jS98nZJFFbN
 a3IBt6u8
 I4tkDCbDsrecSGSLiGsgtSa6rpinYNbEhQAoWfLvl43KoiGPcxWoRXAR7LF4Sr673dQeaJyW3EjLEJB4c6LAYponRyC37UaIyI7KtnbC4yo87oh+KjJK7fP4FqBVxrsnVNN9yoWIYJnjRJp5i+sgvhUL2G4JYCVz+G38Nlik06Mr6SFlG8NkZULndTjLWIDZpMUI6Nkgj546QZ0uae1Az7dbS1yj4W1bFOLs2Y12D4EnAm8nM4IR0cGG4dQ+/G1LdY5UiQnukNlPSDqIvf+GmEbn6Vq33oUnNiy3DHuI/MQr5yZJl9rHiv6lK2tS3W+klphPZgi0XBrOIEuWzaOYVwMl4OnSIpelF3cLP03BVZJ/UqB4ueQMMbliT4hHa9C9WOH/UcZJnt2zQf+kG3UJbOIL1Fe1TLToCi0ntmf5DQL9qjYBZ9xukAPlyfwRTICZB4McSZUq2ynqX6aFNNqIoXSY7OoIpX826OEAHlx+v9e1+GYVslq9ailTXy9GabfBkrlPmLM5fhpsqyKNYLrgKNJL3Nf/RiJacl6+ArrErXqS69Y6s2IPRQs7ZTQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:20=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: pgalloc: unguarded vmemmap_update_pmd() breaks !CONFIG_MMU
>   builds
> --
>
> commit a3d7576c0c3addc7b2e755448281986800bebe5a
> Author: James Houghton <jthoughton@google.com>
>
> hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs
>
> This commit introduces vmemmap_update_pmd() to replace in-use vmemmap lea=
f
> PMDs with page tables in vmemmap_split_pmd() without faulting, and moves
> split_page() after the PMD update.
>
> > diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
> > index 9174fa59bbc54..37f930bec1dcf 100644
> > --- a/include/linux/pgalloc.h
> > +++ b/include/linux/pgalloc.h
> > @@ -26,4 +26,27 @@
> >                       arch_sync_kernel_mappings(addr, addr);          \
> >       } while (0)
> >
> > +#ifndef vmemmap_update_pmd
> > +/*
> > + * vmemmap_update_pmd - Populate a PMD that is in use by the vmemmap.
> > + * @addr: Base address of the remapped PMD.
> > + * @pmdp: Page table pointer to be overwritten.
> > + * @pgtable: Pointer to the page table that the new PMD will point to.
> > + *
> > + * This function is only to be used to update PMDs that map the vmemma=
p to
> > + * point to a page of already-populated PTEs that map the same pages.
> > + *
> > + * Implementations of this function must ensure that, while the update=
 is taking
> > + * place, CPUs will not fault on the remapped virtual address range.
> > + * Architectures on which pmd_populate_kernel() does not guarantee thi=
s must
> > + * override this function.
> > + */
> > +static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
> > +                                  pte_t *pgtable)
> > +{
> > +     pmd_populate_kernel(&init_mm, pmdp, pgtable);
> > +     return 0;
> > +}
> > +#endif
> > +
> >  #endif /* _LINUX_PGALLOC_H */
>
> [Severity: High]
> Does defining vmemmap_update_pmd() without an #ifdef CONFIG_MMU guard bre=
ak
> CONFIG_MMU=3Dn builds?
>
> Files compiled unconditionally even when CONFIG_MMU is disabled, such as
> mm/filemap.c and kernel/fork.c, include <linux/pgalloc.h>, whereas
> architectures supporting nommu (including arm, riscv, m68k and xtensa) an=
d
> include/asm-generic/pgalloc.h only declare pmd_populate_kernel() under
> #ifdef CONFIG_MMU. Guarding vmemmap_update_pmd() with #ifdef CONFIG_MMU
> (matching vmemmap_update_pte() in include/linux/pgtable.h) would avoid an
> undeclared function error on nommu builds.

I will fix this as suggested, like:

 -#ifndef vmemmap_update_pmd
 +#if defined(CONFIG_MMU) && !defined(vmemmap_update_pmd)

Thanks.

