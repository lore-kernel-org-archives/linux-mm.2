Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C866A606A339
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VWB4HPeo
Received: by kanga.kvack.org (Postfix)
	id E1A606B0661; Tue,  1 Dec 2026 12:17:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCB336B0663; Tue,  1 Dec 2026 12:17:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C93036B0664; Tue,  1 Dec 2026 12:17:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A02EC6B0661
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:17:11 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2B5B0140D2D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:17:11 +0000 (UTC)
X-FDA: 85496069862.23.2211C04
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf12.hostedemail.com (Postfix) with ESMTP id 310BA4000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:17:09 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VWB4HPeo;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796145429;
	b=IF1yIcj/9kotS4j2DVSyL0hwUKCZcFDCFUSHkoMT+hnYcwSCl8tE9EYC3Sn/J7mHgF7IA5
	emyPTJImPUP9eDnOaF4I+145VIq2075yoth6dFVpTkRrWyi5nQctdc96CNTuF148tpNkq4
	i5xBoVEjTB0UrrTzuEKHHzRzL0tq1V4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796145429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
	b=HqQ/d5T13Rt66zgPtPyDy1iwDNJMvrijfK0vLEIo8HZmMWqUXVDAaYdvHFSQ2Lu1W2vkvD
	kSRPjt+HEPm2RlhEhHUZuBliFaCXdzmK1tzKuAlk60Nf3ea2wDJk+pViqEn3HvffPSRhpS
	1aBkjLpVsPdftjZ8IqTnkqZvJy5gJIo=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VWB4HPeo;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55df91cf1e0so587011cf.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 09:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145428; cv=none;
        d=google.com; s=arc-20260327;
        b=hym5Cupu2pKc/B5kOKzCqQHr8qzGeNu0lcYL8sNXRYzEOt1jy0QUs3H1ESG4//NOY9
         ZwYG+emBiXIZKWemAk5IWTKs4dqccbp7I6WkXFJsIoTzv0aHx6XR7ttO+4PJ9I3SlY7Y
         vprn9sk1GlHR96V+M3QAuk6Uh3bhf6D7MIIJwFmZJEABdEsVKd8bciNBm08MWItee8Go
         biNQW55NfywXAp6hoR5eth55n7CMbL3wHY9zkZmrTaHn2J4OSjME4KU3XHi/2Px3m5iL
         iSKo5xa2GF4Ep+6iW/tI+b8h/vgtee3JGJI9e1u7TigXyU8a0rcHFxBXN59xrzz3yVFn
         c34A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        fh=ZKXJVrtY0lizFnzVSl+ORm14KtwWrZzOVgAYih+AnxM=;
        b=GOe9jyggcNBMjVU0sZMitBhw+btLuG6FUqe5LibCwUKgJTQVYPuw3nGmtvpyiH5Dnv
         tolehplrj81BCwWQp0FA38ACMV+LLVpQ9vQFxz0pIEtulhKp6IsbeqvfWXiU7GeEF2Vv
         TycvFn4xmfEShC8uYwZ80fHxVmA9NdoHuUm+dFM33GD09DFSouoHh1Mmf0g/nw2fA8vS
         6+uzYBkoBZQCFM0f8d/PtRMkj48mKfYSf/stoj4tr0nxoteG/X2OnJ6WlRlINtAsphaY
         lKe3EbFH1v4jW8YODMoUyuBwDLfoaX0WNtJHvQAgZ6hnYD9s8iNmRuWXXiWvN6yTH984
         v3lA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145428; x=1796750228; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=VWB4HPeoyCD02kX1nLE8jJyN8Rp3ysTmXwk76vbMPmkRDzVZFkrdqvbEDAx/IaxqyV
         ShOJWpnV0/giIJJfH03GjPvYs3ewudX6rIKBoh5JTB7uoqgHk6T7vXtk9hx8hMttu5ve
         P9FYmPEPb9bwf16hBxqGaTeRirDDMjj2VXMF28yuvHHIETq1UJ4SLgdxmUg6lui5/UUY
         YXc3gcgvfki3O2CQacMNIZ7db13PXqm81rZUSr3KcwFO91ookPUtr3GiXKwMUFn37Nh6
         bvSUqr6pX1+PQUW4yzteF4MgMulujstqhYcHRzQofGpBWVHf0j+GI/dllrKgenNaKPO2
         TOhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145428; x=1796750228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=KZ0CSuDAEbueDTiTw4bNlD8Po+Usdl3ntGm1c3jSrNYngfVrf3njR4WyoHLbKuY8Cc
         /WcR+0Mrl1+c4p3Y3r4dYGuKnP4qImbKETzLZ0L9+xTm+CYu4tt/SgUFDfw6i83Hj+VO
         sQTu8xh5JYtt/4uqzVXK4A+b7jaQoT46dSpMPAbBqhHhvup0Gq0pnMALeAoHnJemjVXW
         52P4qnjZxb/lPNz/Gbu9ica2AX/evi3QivtUoFwNRIsI9vPuXbMxaExN2o5lmTRNyUtU
         Zo+v8/4WDyrXs9VOlfVwJxA3MP/7pXIYRCK9+khJAHTXvDbAM5tq8Kubmi7eJjVx+oaj
         t8Sg==
X-Forwarded-Encrypted: i=1; AL+hErEkFGKS4owR75QMbSd1yryKyzQT2C4BDKjeS6KAHh0Cq35XTv5u8QIw/CxlGvBn2C9raY4acibETg==@kvack.org
X-Gm-Message-State: APuU4Z+Ef7/n7eHfcWCEzMKVs9+fUQXkZ74aRasMIwY5h4Bpi9lYZ5T3
	lErUUguThzjyuezDQpi7pgHr81QHvfGWkKoHQevob5Imi1q+v271p534NVXdhp6g167O7r+fhpw
	30KTtyNBQFtvb3nYICUEHduvXC46qStAeSPhmOWWf
X-Gm-Gg: AZFdTZdK0UExreiNtxMcpRPPbQcFlOSmoEyTAbZ2vRwzAemwqV+Ada+hFfT+ndpjk1L
	cwIhGri/xyiyjCW5g5PnuuUMiCK44t4MwH2MCKzmT+SZT/ck/q/PKWWL+N+0iO/RYkUg3Dj4qLN
	sXLeE+5+GkLePo/h3RMGHc/xl1z5JuoaA9wS2CFLPM+Quwa87cs/zxY3DjiXMl43MGrD62U5EIt
	wjKeBPk+vquZnqHMA0yw7EEGUUxolzHEEf14gSORj/rsMimU+AwqRdASgo2EpDMDd6t1e5XH2mO
	Ewix6c7h25M4gwCn/YWzQ7hOQ65xmo03875RDZSERiCv84KebatVdmnmIEUjW7XJ5/EP/dw+n2V
	4MyfvUlvcajlk2ITjySuTE+IVFv3A/A17qks66zuRgO06Dr4y6T/9Dhz/b4Ydjg0gfbrLi6bV5l
	OjPxTbU76z+brX3XMtbcQLYlKqP6k=
X-Received: by 2002:a05:622a:5a12:b0:536:6ea4:e6a0 with SMTP id
 d75a77b69052e-55d89047302mr91707591cf.11.1796145426922; Tue, 01 Dec 2026
 09:17:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
In-Reply-To: <aw7zsnRt4sNq3Hqn@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 09:16:55 -0800
X-Gm-Features: Aa3M54q8stYaf1zURRXPIc7b_mjEd3--d91YFfVCQpQZXibta2aCovH9nUGwFmg
Message-ID: <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, 
	Adam Litke <agl@us.ibm.com>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, 
	"Kirill A. Shutemov" <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 310BA4000D
X-Stat-Signature: foooatn45hbydyheedke9ue4uufhja4n
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796145429-985193
X-HE-Meta: U2FsdGVkX1/w+SKLBqcBJXdaweB6QThUfdHSoH32CxiXY6mXqSLdMyetzKHvLNS0M1hwbH3+dJ17Si7UIfLsCuKiHgOFQdO7NeYe9/JWiCkuBGuEng+gKWl7Hk9WXz9PuDMeRnDgdbwobztNFQwNNmQVpv6VBzl8QuDToFQ30faizOseNMsEwtCS2IBzpqqNlRZXHqZ6wLoKxCxvXPNXZU7+jxuVdTd4mD21dewk5zlhayZcVy+SdfDLID5U5EuQPYfhq6tcnzcmYKTkJQs5FWFitQVkJ14zWaptL5qUSWW96pLXL2Krza68zjf/u/qwcBYH/mlxcTGqsMKZOt4C5sodxCZDrs1JADAc20nBIGsurRGYqsNpemMvp/rSUqHjcOLU1lBJ2ESA+G3fytg0zODJdsbpwpTNa4CRkLsCHUkY5l0ABK4yymADC5oQ9tTKtq4ZAVP9HbLDOy0sJejdoz62jSyouZHQ4lCZbs6YIjuAVbWlwmt4hMhmo+/yPawxgrT9hiMj8wkaNlfV8gG8HzDcyhWPHzpmWM5u5seZBLYfm0QUy8mlPLyb7JIGKX1WAZhGcXVzTgo33h2v66JaFfdCDw2OU3J4ESi/Z3W/jXK7goDZD1tb/Y9vmoZCQuqsVLHnT+DRJvGmaIuWUwXyeaEfxvnlv2c5ow6GoRKuty+z/3BHeZyFbgTBft+Ap6fnAWKD8aJb5l/Ys9+d1DdkMChphqOzLh961Sx6O3jBnrQBBRh8vt+UNLNB38eJqDkpNioUX2SMU3yEV53GLGSXS2539U85tz2TEt+wGOQw5SPf/zKWhd40tF5zIgpeH662RkD8vzOc4lnv8fMkndqxy7UPPLnzrCzHsyrtHjrJyC7yrYU/99E7TLkn12tJqW+T+kMSBoOqUuB8bh3sWEe/2ClvD/A9YxZtw4Ki3xbL2w2CKGQKUV73vg8ot1hU40WWLIoc0SehxyIiwGJ1hi5
 oYErrF++
 CTJ6Crk27vrLDa+R4lOHKqS64NcDa6wXuNzG/GzACAqzZ2RapKIbyZHTDDiM/OtXYwbJpEI1z5drq3vAdy1jO4kSX+zqR2wEuRQYKZyomRIf6u9YHc9I57a8JCvQuPiWSsZfPYhoqJcBVknq2Fm/recQhrGrncWSNsC0onn87jLBu37TUYL5tqp16S9HxBvg2rLkAmOY23B7ZS7Sh5l5GjlsWSdS1NiEbU4JlMmZNx8MDkwtZZpuRvttFcipCDCS45ouUFfOVkW29q98r4bkckNFBzZeWQioYjgjTQ0HMRMLxZCRWFwTekiEAu/wL5+W06a6UQXtju/KViUOX6wqB2oSri/ZQvhyQJPk6K7+Fhi4CW+heS0L+HJQF/tRaQq9sK10pRw0Gt1t+q+i0s0fbU/3Ggs9d0glIBR346p32nJ1CebdWjVqPqZESFCFfdA+HVZ+lHiwgkmR3PrWD9wlrzZ0AlcH6mSRoMtYkMr5BpKX7G8jtecjYc69G4C+uVSIGcP/y2oF6az0QyPMwobg75V2S2CjO/Sci/9VJApKOx/zDzSSQhvO7YXKFTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:51=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Wed, Nov 25, 2026 at 11:33:17PM +0100, David Hildenbrand (Arm) wrote:
> > huge_pmd_share() currently only shares the page tables of another VMA i=
f
> > it can read-lock the mmap lock of the corresponding mm. That refuses
> > sharing whenever that mm is write-locked or if the mmap lock is
> > contended.
>
> Is this much of a problem really? I'm not sure this change is really wort=
h
> it?
>
> >
> > mprotect() holds the VMA write lock while changing the flags and the
> > page table entries, so let's read-lock only that VMA instead. As we hol=
d
> > i_mmap_rwsem, that VMA remains part of its mm and cannot go away.
>
> Ugh lord :)
>
> >
> > Add vma_trylock_read(), a variant of vma_start_read(), that does not
> > require being called with the RCU read lock held, and will also not dro=
p
> > it itself.
>
> (As discussed off-list)
>
> Hmm you're not adding a variant on vma_start_read(), you're creating a
> completely distinct API for obtaining a VMA read lock, without a fallback=
.
>
> And one that relies upon the caller getting things right re: dependent
> locks.
>
> And given what we've seen in BPF recently, it turns out people already fi=
nd
> ways to open-code things to be broken so I fear what they might do with
> this.
>
> Also note that all VMA read locks are trylocks (yes I know a lot of the A=
PI
> stuff here is a mess :)

Right, it does not block on contention, it is designed to be used in a
fastpath with a fallback that would block.

>
> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without =
an
> mmap lock already held. For now I'd like to maintain it as that.

Completely agree.
This patch does not introduce a new trylock functionality. It just
exposes an internal function, namely vma_start_read() to the outside
world.

Sorry but NACK.

>
> So overall can we drop this patch? It doesn't seem critical and hugetlb
> screwing itself over by being built as a series of hacks-on-hacks seems
> like a hugetlb problem :)
>
> This seems like a perf optimisation rather than a bug fix so I think it's
> safe too.
>
> (Also not really all that worried about making PMD page table sharing les=
s
> likely, that is a cursed broken thing in itself :P)
>
> --
> Cheers, Lorenzo

