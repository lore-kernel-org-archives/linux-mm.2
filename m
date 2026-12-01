Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21F8B606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 23:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=azefrTrA
Received: by kanga.kvack.org (Postfix)
	id E8FDF6B061A; Tue,  1 Dec 2026 18:03:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3FD16B061B; Tue,  1 Dec 2026 18:03:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D08A76B063B; Tue,  1 Dec 2026 18:03:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AFC716B061A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:03:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 17765810C0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:03:23 +0000 (UTC)
X-FDA: 85496942286.04.34D34B9
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id F1FBD140015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:03:20 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=azefrTrA;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of surenb@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796166201;
	b=vxUiVQMSvMJ/TKMsblrsIfr7Iiz3xMwEfvIvQLvMZGRU1u3U889nTJ8EC7xAj9a5UFyCUi
	dMrBJPA0CihwNIC46dUHx2ghPZ79qxjvBSl3ydAe0d0aDfdJdfbpIMCfkmkmZhXu3zyCRQ
	dzWz/uml+y5lS0WyHlsJhTATgmCUyoc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796166201;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
	b=aEOTEDgwNqMR7YbjMpsmlSkKnRYI1QE7gMm+TpYgz3f0PYarg6Ic2wd72/75F53XFR1cDm
	0HYpKq2t6K/wcYBHz1FkLUW4ig2nen+5AIXtNdkfG/2J9BK7N6wTpMqIqd98kU6Wr3UhJN
	HjFr6BAPQD5jjmRdfMGCm23jnR1O7d8=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=azefrTrA;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of surenb@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c7445cf85so2611cf.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 15:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796166200; cv=none;
        d=google.com; s=arc-20260327;
        b=dkCOf1ryuSHNdBsVX1aw7K8LF/qFJKfrPxnNE8dOx7O3/FjrJuC1DArf1HeRZDg7s/
         dV3CEZikpfnGVnEz1QZIms7/3k5kxb0us6hNI8cQvgegIDkgu7JB7DUGcUG2vjQZlrm+
         g47ZhH2fM/UQI5u+dVDfcfNgqGaqWrZqfO13wT1pzie64V2tSZ6ZuAvf99mavIc+SZdL
         HJ8UEP9Nbr/1OeoziyBDtDTFnvL0Mwx5BehWQPkVPxX+Xfy8wWP+lIGOUpv9hs8+s7i/
         TnQaO1RdxSwEVWgM2TePXZgMQcdyN9z7vxAOOsQw/7vVwUsioVZvxx6CmLGz4f/hmKYr
         EIQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        fh=t2T4gZn43L8Y4eXzR+wsSb8p1viGDMmsO6+Sb/ZXY28=;
        b=CiLpr2zVum50miRrL7mTO4eAbn7FL8BdTjTPn8Gg5bYtrvoJdmaNVaVLJVuyFYCP/t
         0qT2X2Fv1TTzDj902w1ZX77fqOBKbLJjtLKLTw3Ai747sNTFZNisCFBq5os4Yz1nSEaR
         +DojQf9/tdNpmH7uECxxbOjDVuvRaXtba7+Zz28r/4YebzAPS38FcrNvLSs5Tv2kzHlO
         M1DWD4vDbfKngPYy8xmDab9PNFzrvrFrMUliWOWlC6qRdBUMk/2rzvPTzHxbRPF/gB4j
         cJHS24ely7pUBpS1VmE4heOJIwhw6LwFWw/zE/3Z0fM8X+niLqdtf49S4GGKIiw1TVGZ
         APFg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796166200; x=1796771000; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=azefrTrACuMSfP2jIGfhtxX5h4GRbWFMSKjauOIgq+dg+lPIwc08v/styQD0BrIDeJ
         /zjdc9rJReIaMFKctm4Sp7I6Jt8vZmLbMAs11yxSiCuz6z8ljKG1R3hnQi0UbUjtR7in
         foiPivAAQoGtgqrBb60+Qzf2xkwMu5twVyR2V2xfhLxisMQVkVHp0zyfhmYtQg6+v7Rh
         gC+ewBK00441nKHBMoSQVCQ6kQm/sXPfoSWtUcghVspU5YJ7T25n44ufqdnxS9wbrQFe
         wGz6u7O4uJTb8yN7IWl47CshcdPG3z+hso/9LEqiHQxF6CL+wEJbUa14Twz8+/5Iv2NC
         SJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166200; x=1796771000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=vZbYJDH52W3QSCEPvXMQi4q5krvolJ1q68MK5eKZ1LbhWSNABQo1NVVNKLknuGQ308
         Q1YCuqyGQaxAndszqv7EBK4HXVoSCsmcCpqoOc7ktffdq20bs96ykSdGRGaudCNS/FH8
         ZirmnxcolIdHqRGtJVuadewPhION3saAh5PmMtoyPU87stJtcWJE7/xFrY5l9aEiL5qU
         dcDE9mHKefVNg1Pvj+MvKxYGMp9BeDGUnP7FULMkhg4QsIMcYsyNzBS0eIH3CXm1/9qg
         A8p7pohyT2+6FRhy9Ej/84HcaTOygtflQAJXez9O7vcmCRPWdx5d7+4+s4SJ1oHDrJDB
         ytDw==
X-Forwarded-Encrypted: i=1; AL+hErEEg/vj+BlaC0K94mKzuuZ9xBAyLLIjF5x3Nyhch8foc/VI+IaFnYPv4vGGnPUeeRI+mcrKTXscLg==@kvack.org
X-Gm-Message-State: APuU4Z+gQSw8V+Z3nqx8fkcqdBoCQROqtS0IuI0RIBG3ZRigPffH3CX3
	H6mb0cFYvxv3IY6Yl1HijOlBOQykNAjwWJ2ta298LzHdLGf0cCkK4sbxVgjLHffvR3JMdVAYRFZ
	dJRFgBcSiik+GXVG8Ec+XRX4GhGCUwFQ4x17RxKuR
X-Gm-Gg: AZFdTZcoz4FAqTTV8gZufVdxv70A1PBbab5A6SSvWptmEt2DEZx/JJGN7cC2AnfCHKb
	0gIP3GUl1phe0KlG6Qg4pasG5I2u/IF2zg+8WnybUAZrdhJLaGFuYmI8BtOmyJxopBHgXgSPUGr
	GYofD/DrmTgIKo0IYRoEiDiLoOrgYBo4LFjUOzrRhnIMvPPRF7kxXI5QJgMqi7ekxZbkD7oa6Le
	9N6LPG7ejvUUnaAJ+uuyq4p57mENFrehvZzZSk4nc0oENtfEn3iG/PC+lF8efqTjB/2IYvAPR1J
	ZRHaXqiFA317xuROIdJZsoMNaKD5gKdDWAsfp9opbZEAs2Fc0wPU3IO0PQZRJKYXEfUiTPzg4W5
	COjaZxmsXc9TiN7h0/0qH8wf0gVSPCMGU2Wx1gnmXBwL/xFDM2Fbc9eoUp5zPjKgsi2FIfTmR
X-Received: by 2002:a05:622a:4089:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e1af10c29mr107601cf.12.1796166197939; Tue, 01 Dec 2026
 15:03:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org> <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
In-Reply-To: <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 15:03:06 -0800
X-Gm-Features: Aa3M54paDkMx8rEq-F90lYfvb4BZkhsdjhTf1H67zqb3CF6D5ftnkNNbYgPh8JQ
Message-ID: <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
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
X-Rspamd-Queue-Id: F1FBD140015
X-Stat-Signature: tws9exjug5dct6rpcst48dij4y85u8k9
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796166200-974606
X-HE-Meta: U2FsdGVkX19owvcJoJrXilnmI7dpOcqvewVnurDulrj4bNv3qD8lH6FNUv6mgLaxuUKQFW4y85j6AU1apWdttveRvgjpQXxxNekuP5oGfQTt52TNlV8xFsm8C0VhV/55JCvr/4I59c2cj0hXP7xyO4+EtzFurPuGEHzR7ev1F6Aab+6YAElIPEL0wMMFMSdDU5v87HR853+IrbpGEEXMty+WwYGzOTTwvdXZRQPYtLEAwNr0IuS/Cv9roW5Cvr10QlnvFi7UGWUHlwVAUta6lp4PKE34eXlQOavW/K7S08rpr/QmqhWRphd14X8LmwbrpLj/KjKvTfA+/lBmp5gFR1W7P7iX9V+SjrDAyeAIUgVMfEK2kLr8NLLeXt+hAU+K088xskNfGCDoGO04l79+cjriZmzH9o25QK8vM313Oh0DFUCWY/rUuqAbEkGYrJm29hmfBHbcF2ymKxJcT0A9zapySNCWK4Le/k4i7X9I9Eo42TZL2yPzN+2Ov8TGrQaxKtOABmzhs2c9n/QCI9l2xf+kcOCghUM2G/sQcNEchAoTSP+JIBfSek1btFxGaoRWWK85hryJsa68FpetaOveOFo8Bf0+y201mRtIbC6XisO03+F99nA+wo/PqZ/OscPfkZmyAj0oOE4OgVAMD/t62FhOwzPJMf/oGcCLZthYlBnCJUkrX2WKFVotZK14kgdN/YfWQ+R9dgedBKwH1+mEFIRZ/tkhdlm+YOMCLMwo1CUP7EiF1LfP87i7/Sc80KIjHSiq2fMX5Ma/9HUp8zicvFViVdvNifxVY3rnTYd0QjGiiEVOn6tnKZ0pYnc4AfwWE2fGT+rU/2K2y3GNgp/0VHrwEdpDv9C8wSV0yE9yjtnr1xKU1+Fw/vvLnO9J8GVqy4PD9SXbqI5/9+CqN/qxTy+veCaTvdUyW9Cq59rl8CP/d8a14AdbuVY+ICuD8T1Ti2w6yaNbBRHfaw4GMr6
 khCQlSFN
 x3HVwAhC3R0K1vODbzWIK6UgVEuX3+y9Yt/FB1J/K6ShdH4OOSoWw05k9mwIjF8DUaKUHQAJVg6nLQcHoxQXQXNFPJPkE2LCsxwRy1WwB53fRxfaUT/622qekQaETrnjBTXC96rCTlV2QllFG9o8OefPXb4VbukddbjL/LbkiHIc9mgqV1u98fdcyJm6uYzipJ6jl3K0ODtQrmjfA4R3tUWi8fxRQ9LUfUHAWo3DoOl2wDejtOvoGwKiJZ6xwx1eRBqRiQM0vbHQeSIxU019VO1+RfjZfxtxE5CoyzT0AUoH/NhrPoaWLm63AQwdvu97bwpOEGhU7DIJrhVvBQGsG411k910sFwTLBHDf1fjtIYuiQFl17LNrgEyGXImbO9T4Z3oRONmBhMGb4FvW8U+k7vXb2vXp9Q1IjynCvxcmct3XS2+fo1dGnUpIlMAAC1xCvsh/PiX206IswLqNt92NZgsph5cx/BHQPWPOrV1Im6gnUL/0WB8NI0B4ww+i5ozz/2MZxVDvTHypyUH3H7w1RjhtJV4+OQbbb4Fqw4fS/mTXQp0NsR0HYvcJsX2nBE4SZkSV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 1:03=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 12/1/26 22:01, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >>
> >> Hi,
> >>
> >> thanks for the review!
> >>
> >>>
> >>> Right, it does not block on contention, it is designed to be used in =
a
> >>> fastpath with a fallback that would block.
> >>
> >> Right ... which is similar to what the hugetlb scenario wants. trylock=
, if it
> >> fails give up.
> >>
> >> Just like giving up when trylocking the mmap lock fails.
> >>
> >>>
> >>>
> >>> Completely agree.
> >>> This patch does not introduce a new trylock functionality. It just
> >>> exposes an internal function, namely vma_start_read() to the outside
> >>> world.
> >>
> >> I disagree. It exposes a reasonable function for a reasonable use case=
: try
> >> grabbing the VMA lock while it is guaranteed to not go away (munmap et=
c
> >> impossible). Just like trylocking the mmap lock.
> >
> > Ok, you have a point. However, the way it's implemented here isn't
> > what I would call robust.
> >
> >>
> >> BUT I agree that making this available to other users that might just =
abuse it
> >> is not good, and the use case is likely not important enough to optimi=
ze for
> >> this at this point.
> >>
> >> I'm sure we'll hear about this again if it affects real workloads and =
I'll let
> >> all of you figure out a better solution then :P
> >
> > Perhaps knowing how the VMA is guaranteed to remain alive in a
> > specific case would reveal a better API.
>
> It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
> sharing that the VMA can't go away.
>
> That's very very special :(

Indeed, that's quite an unusual way of stabilizing a VMA...

Sounds like this is an outlier and not really a performance-critical
case (I might be wrong, so feel free to correct me). If we get more
compelling cases, a dedicated API sounds reasonable. Ideally it would
include assertions for the proper locks that stabilize the VMA.

>
> --
> Cheers,
>
> David

