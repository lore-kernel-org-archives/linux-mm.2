Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5405B606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVKEZ+hi
Received: by kanga.kvack.org (Postfix)
	id 73DA46B0658; Tue,  1 Dec 2026 16:01:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 715F06B0664; Tue,  1 Dec 2026 16:01:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DDBB6B0662; Tue,  1 Dec 2026 16:01:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DEFA66B0680
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:01:27 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 48183A511C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:01:26 +0000 (UTC)
X-FDA: 85496634972.27.8130902
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf27.hostedemail.com (Postfix) with ESMTP id 474644000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:01:24 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YVKEZ+hi;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of surenb@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796158884;
	b=s+lR7yaeMHhie6gTg0TIEfjtOoCEDJIdXleSQuZSTl8DvVtrZr8eUUkD3Hq4c1AIFq80km
	VBYboZQhz/ehV9w4GrR8JzUF1qsWhCcN3MBCHHJ3mGQzSk+evZzrrOHk0N5wyz6vW/sDKY
	jkqp2kfG9d2Nf+vaVJ0objfXLT4aAjg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796158884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
	b=IEyinLzYNLbdv6Xmv8NmWzPdALZoEnV5vX4Mdhc6StyhIgW7EF7NbUXVFN3ZY3myr21JJ9
	Xhtqg6v2v/UVtJEiN5i4yHKHVaOP0XtJlVhajmIo+rQpMjY90tA6k2lyfG1ud6q1UHWcQm
	3fM/jEQ+MKroGMl8WiwJcbf8wVd0aWY=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YVKEZ+hi;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of surenb@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55be673e029so10571cf.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 13:01:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796158883; cv=none;
        d=google.com; s=arc-20260327;
        b=YrbR1+GoDoRdi43smf0yEuAjtSTST533YOlblKx6fr3MhfU00vn4cvOQTICml6dsGE
         CyPsIS1QFgY3Z2eMwqz2cBOSwsKDk1ttrO+b5DlvIGG//v6BXd53J9ULRBp7gJPLdIcW
         o38IOPH3vOW/yRMamzVOU7GjnJQGSAWEjMNW0fTlGm77dMJvrac0c5OmMqThAKMke+Ca
         qSLFYsXdyFUX6imEaI5FDjKbQtZL8yRxF/VG1vFYNbguSZfPTe4tXwHAxRcEgeptYztf
         1/xWX5vFWWNJ+Z1qzXUZFoGSddmOuDeGS/bxTTlQadJtEC4FDxt9D5GPqb34VDe4BsEb
         FBHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        fh=itzGA+s/CPh/0EYWhe+9k2nC1CFiwJ0mCTjNfZpyGBs=;
        b=m/kQNwdnCfCQ1iKemi+JlsGdZUeqrKGIUGLOM1227reIIeEmLDVFJiijT11XhxZA4f
         9Sby2fduNawzKZF+Pvcq1aYCGtv7vusHiX+hZsephrAOymiyO4KoLdgJPqXwH14C9kcI
         sjt2+es95QU6krjWhjnlAbhRq5xEgxUmYCrZGtFIyqMupa3v+1bwSrQt+T3jphtH4zHc
         qFtR4NWhE1GUAkgpEykHgLS3AtDcnrV+o8mJSCA00iiiDULdrxbNKe2IqO4fpSm91qGP
         UH/k2yMqMBZazyqy5ZEpfQkAlLzDnYaGJubvGvIo+e2DlVhf4vQ9Lk5Bo7x0g04qoHSX
         Hs5Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796158883; x=1796763683; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=YVKEZ+hiy47wYJdP2+FA3m7GYX1SMAU0ilxP7/L6HwD2Txg1KvyvSAA6xtJKLje10t
         GZhyM1DIifbXZhij2uJUMi3EWAP+Gr0LEoJqfL6/GwEKZbzRRhhFF2zfhKXbpl9F/AKo
         t6aP32YA9beYUXNRO9s9+W54F6dr5i3Zh85V//F6OfQHwjtUJYZ24Zhokg6RE2GvsJY9
         78Fq9TWSVzCgRXBGL4tg9Q+Ce3aQ5nlfOe2Xjx+5apLNRUeEqoHhtWh6xaRCEveqTw2v
         bTOwn2lFul5RNZPDZYHU8AH7ch9TriqS0132PssFNRRz641N3+N01pKjoVbelfO471fr
         qxTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158883; x=1796763683;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=i2WfO5mJ4WJG8+lF4dPc1IjyQVpNH1ETpk6QOECRXgZ9u3/X1QbtCJwg4FNQ+/3zk7
         2BGRaDRRdSwwa1v6oAb97Fb98u991cbcuM8LrUFE1jXRbU86pB2/la02k2kOpNu9ekjA
         wG9p2eTIwrKxzlWIwuvFOic2Xvg5GS+cF8PhrDvTPgUyWT1p7TxFgqoAPXZarV7Oc0fE
         PA/ougfrNl3+55/DQ8IuXzXtx1AmBjai/Jl5PIFv9//8hD66M3uN9YFbKLOJ8Oan0alM
         /SJ7OCQ9wiIt/bypRCC3m+I1XblMFoLEhZkcQTz8foBa6G4MTn6jw4qKjIvvnTCytCKX
         DZBg==
X-Forwarded-Encrypted: i=1; AL+hErGwML9S4oYHVpkaAhS3ETDFzjgbwP2Mdo9d3JlrQVqiPhH4RkqvMuzpKQndBQ1zRhb+D6T/aMuEtw==@kvack.org
X-Gm-Message-State: APuU4Z9OvHvRZPST48pE7IkiNIDFc2DcMgq/BFG5FPJnEXgiBybNnbHS
	+RMzWvKpo/TeLsB6sDySSYKG4Khaq6ZOhZwGa324FK4wGsleQ+9Xi+xZOId1Qy41S3mPh/x2BIl
	IATRlA7+T7i5+BjTY57Cudc9n4PHSs4VKu6bwQhqv
X-Gm-Gg: AZFdTZcr2eRpeLfh68+FbZJSeThR+GXC8E1lmayATNj4O9diJU9GIVuO5aE2Z4vCMKF
	R1nkm1Mn9V348zh/FqLBs4zRv8NtupPEmeU58278vO84FmwTVoB1RYaoDi/GnkkxMZ3BmqxYBdl
	GyfIenMELsJBCQFjq2mnWMHSzqRxTAYy+gHN5tfVnWCg4WWZHbkRoT3Tq1ToJqX42c6ZLhg1RgA
	IhVgLGi7L2T2/+dWIi1zNS5FAoCsFqActhc8oY1FAJS/HZfBAOD6LMlXwtJXD3HINhlbFAap2l3
	yIQ/wPJ+UneBjBl/MlYiDiwUFCGy/6yvzWqvFKrBKK4unvaF23auFW6LlYAnZfBeDp3+A8bOPcn
	SZFdWo4NnNxSkEiMG5iRc4KXT/7JIPBmjSFK4pxeNhi8IMh1hOJNtZyMm3sxvSeMospEN+NmXT5
	ndM7s8Qih7AoPE5IeDTrJ/NnKimYY=
X-Received: by 2002:a05:622a:5817:b0:536:78de:775f with SMTP id
 d75a77b69052e-55d8909c85amr187818431cf.15.1796158882574; Tue, 01 Dec 2026
 13:01:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com> <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
In-Reply-To: <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 13:01:10 -0800
X-Gm-Features: Aa3M54on20LBUA81GLfFAyF9UQtZ3WhWp1ra5T7_a-TScDQkSeyAoWxXBMvMEWg
Message-ID: <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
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
X-Rspamd-Queue-Id: 474644000A
X-Stat-Signature: 1w77tsnfp9sr73ewtrxzmqok4m1arrex
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796158884-303368
X-HE-Meta: U2FsdGVkX1/8IVYhogW8yTsOlDg+B88DT2ishq7bpkdP+ir5Ze1krK4qZxjUHAGkYvLR6Vd1zoR8XA54WpSS5Upr3A5FNwvk60yDlB6DjgaGq5YIVNmIgv0PVd2BqztaN3Rp08ZmRUeBYyVEws3ZbfaFrYYf+GLdie5naF1fvGvS0rPcvLapckt+mfRhnN6PgDf2IUk6ctUBWB9/vHOGOFhkFwFXSrA3ukrFlyv2JxXGPqUipx4OPEtDm74K2J5fqaiLeyocADfiNIF3BA/3iIcpwIQzCF8dIAsA/68y2X/r0/vg8TOSrcl1qUO4mdxfKGl2ddvfbcxiKa/Hb1TWHKbhb+iJFrPqdHl+U7tPlDPscCPov3SR5ulvLVumxjtKDuMiO786PuL1sufwEzsPJE9+a382dRqH1LCwJ04Kc8VUNJO1a3Sa5xnJ+ANGVzFeZcm3RbxyUIu6C8RAVqd4AfDX/pKvYLj6W7eptX6oeF6eLGrv6s9bUSvZ3H5V3dOjp5eFh7LO+eOgn9pbcrAWiabTc3x+TRp4qEIG1GElu8ZeaYO8zLoX3v6+ps6R7z2S687J7DjeULZDkaSD78MbkKxdGWKaWk0jhn0Vnj0w5ikzp0qzKONyUs4ZTtvcqbeo/5hhumtq2EhznBmLM72FHBKjmoiEdMPTdg5bSk41cNFgClK/1Zm6S0x+sRguD+aISn5n2BUfUlSPQ/irQL1ZTrB1afTizhjbNV+NYcpQOJdQjF8eT0h0vNc5Q/zEjfgQktVd3muCSxod7Trz+UFZGZqhAKZxsFs72XwagYyTmS5kWTfbfQEe9k5NoJihOZ1/DzlQCMwMMJycBCvoPe28MwS9EtmnDeJIPA4xfsN+q789F6ySntUyIQoqbMYEwt9+Ys+GpJZkWBqLYx9UvZVdQDpPFYNeOZzkQ5vgzgO1GWWsRAXo+pvWIb+Jl7UnOH86yKxhdjDJqj2d0erL5IV
 sIV3LN2q
 YNEYxs66tgK5hf2jb1S7WweMxFD0Sax1eDCkyUZUWFvLmaHHb5DfdC2F4xLS1dZpy5PfUstLgHvGkEW6E3DSp2ouOYIiYrzdxMe80KnkiFdESmudKzy5rFtrCNEQTlFIi8+r9vidGtIdlBKhwOoTnD4q0oNK+IPz5K4XR7C3Eg6Tnq+oU0+5kEc224vU2q/MsdDOVXLVViH2p+WO/PpBHXJD9vpSaHaPuBR9Du79CNAvZtV/FUYS9s4t/xquRRoSjvls4p3t768E19kDPqG1vf7hQtO22vkRxrL9tCqh/R1RMbyo01U1x/op3Wwz4bOj8aRPCFtqazKBSCNYJ+9h+5T6Wb0WQjP2FOkWempjZq5CIZLu6fBDBevCMTFPZkh0OMAtv1uzAz260MLHwDHRtuOmv5Qvjy6NDIpz/ynMq3J2t0a7NO6UkqXqiQ5gPuwxYfs8LHXv1fJ5rll/nNZHBY8e4cVifDiJZ596sHmuMXioRrNQMCr/I4By0iwcCQy2fX/sYOBABExx0/Tgk9H8nndzhJWEAErbmfzNhh7+h73HkOsHAbtBWTxfYBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> Hi,
>
> thanks for the review!
>
> >
> > Right, it does not block on contention, it is designed to be used in a
> > fastpath with a fallback that would block.
>
> Right ... which is similar to what the hugetlb scenario wants. trylock, i=
f it
> fails give up.
>
> Just like giving up when trylocking the mmap lock fails.
>
> >
> >>
> >> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock witho=
ut an
> >> mmap lock already held. For now I'd like to maintain it as that.
> >
> > Completely agree.
> > This patch does not introduce a new trylock functionality. It just
> > exposes an internal function, namely vma_start_read() to the outside
> > world.
>
> I disagree. It exposes a reasonable function for a reasonable use case: t=
ry
> grabbing the VMA lock while it is guaranteed to not go away (munmap etc
> impossible). Just like trylocking the mmap lock.

Ok, you have a point. However, the way it's implemented here isn't
what I would call robust.

>
> BUT I agree that making this available to other users that might just abu=
se it
> is not good, and the use case is likely not important enough to optimize =
for
> this at this point.
>
> I'm sure we'll hear about this again if it affects real workloads and I'l=
l let
> all of you figure out a better solution then :P

Perhaps knowing how the VMA is guaranteed to remain alive in a
specific case would reveal a better API.

>
> Thanks!
>
> --
> Cheers,
>
> David

