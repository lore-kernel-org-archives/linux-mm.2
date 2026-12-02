Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1ABD606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CUlpomjO
Received: by kanga.kvack.org (Postfix)
	id 059A46B060A; Wed,  2 Dec 2026 14:53:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00AA66B0633; Wed,  2 Dec 2026 14:52:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E14596B0639; Wed,  2 Dec 2026 14:52:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B6F706B060A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:52:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 534F4120491
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:52:59 +0000 (UTC)
X-FDA: 85500091278.13.5EAFF30
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	by imf24.hostedemail.com (Postfix) with ESMTP id 5DB75180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:52:57 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CUlpomjO;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf24.hostedemail.com: domain of surenb@google.com designates 209.85.160.178 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796241177;
	b=rph627uBIrFABW7TCywnzPBZyaioVQDyfEDomDy92wgLYhAFK8oBwlSH7butM3XnorapPY
	8OlnhyhPduxagGcQz8OBK7BBELRG6w+u3BoCBxp9AEbxJvyDgg1JIoqouJwifcfWNItdOi
	3mnsr2z8tDGgK4cLGxHSj9Kl3AnEi6I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
	b=HkUzenFyRCno1RRBgrG/Uju0aTxShUAlBoy0Q8Ucz0gQp4+cBgWsvm8v+wNmnL/1ivBc56
	kc3Al+YOPjY5DgvkEIJfUN1uFPWLyFDpJzyq5g9uDf2whzcC/tYqLQgnQk/6eNU8QKQbS/
	8JGWeple+cSKqLDjx7rhaN6IkdEw4rU=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CUlpomjO;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf24.hostedemail.com: domain of surenb@google.com designates 209.85.160.178 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-54492d8a988so44711cf.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:52:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796241176; cv=none;
        d=google.com; s=arc-20260327;
        b=GKTZ67o+Ny3LhTvFJewuBmoJGbDrTlYwmzeYmUiQ3AsK+Qt527bSB0R/QLuQjYVd9H
         xxK10I+4QQ26WmKixT7DovwIRpOKsCerV0b1L16gineQ1g5HUyIhI8xKrDbADy8ViadK
         KU97kg20BRzUlgndqIa+KpnbNm1j5XqYeOcR9TeOcHXyMWMh2hxSAH86xMu2nQRm5swW
         dg3LLLEEuKQUhGqx9KlbAr3mmWMnOv/e/NxhsUwp1UVvgBc96AACHKmgvtRWJvznrTWF
         k9+8NqbRPREtBVf6Yi9Rs2O/9T5En7wKl5scZY1IdTM4U1WiNa3Wbc9Kqcp9v6PSyQPJ
         24Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        fh=B5ApO+Sy3S0YjJiB7sh+MttD5E9ohOak2cMaMYRptV8=;
        b=IlO9dopcV5SdBo8ZK7szmbx2ZGgVP9czJC5LQTR+V3b5KkimqYdl1l/f32jlKXtqRu
         N1cn2gQoSSPzJJU+SLcAolKDCwxgG4ZZvjJiIIyC4kdBcI4ZLx6el1fexEAZt0q2UE0V
         DVNL+vPoujJunCWbXSXMMf7Ez/E/Ix7fx1q/NqDW4M3XmG7qD+aYMBSkDFsfNgWp8TB0
         7bAIBGy6pejAylQU8YeMbyQiAmd2uKZ6bL2RUCDs5k5K2zmOV3lCS3JxTcg4FMlIWcN2
         CkNFpoJXDXEJDThnHPmKQ41qe0y4vc22VP+a0lo/+mf1fha74DFggSbQiMzyucAAzo3g
         72Yw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241176; x=1796845976; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=CUlpomjOM7DYURExtGJdaNXnYVn274sm385JuQkR4Fh5Q8OloXx+TrJBvTlaI0xL26
         WpNCxabXB7PQYGI2shIANl5dJqXxJOwORnoapxqXQoh9mslvMQXbxi7BU6ENvMnQnpLW
         TT2nmO9mH5wRZbdBzgWB8ilFrRtRcqp4EFgeuz0i1z6O3oLuX+oyGkkSWyfhc4jKXntp
         L6bCinwZ1LbqZpo3rAYvo59DCHyLgAqti/kH+XmJWlzlZc1FqWq4DlqLDDdBpUEAbUbq
         5YkWehejtDlIpGVW67Kn4q9d+ni9rcEHTEy+IGSoncEYDoRYBQyj/Rz35Xlv/k54QIeX
         f68w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241176; x=1796845976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=UA2QI1IGw2tx8A4sHGBZh8/G+baoY8rZxaLgmVXgG1LN4CkKTzUzplnwlUDr8XGjA3
         5IDWEJPP9+urUEhC/8pj60MPhJkHxx985AOEnAG8CpwGtogiSOTLYbO/sGM1+04aYPyq
         5U1xJUmggl9gl/u5wGVJI/QqutwCGh0mSeuQmNMSlXUg6AidDvubK/rXS13bcZkfE8dt
         ET1bePwL+dgIqvxqejvqVsL5a56hlN0wGze1M39kAoOzDmqAUBwMWkgkPo69qmiL/tI4
         cPymrMuW5Ni8h9cGNOE2+tGxi6KasN86yn8iL3LKGuusEqm0248QM3YVDjN5dMSdkwz7
         a3GQ==
X-Forwarded-Encrypted: i=1; AL+hErFZHPPOyQTf314+zhEVRXrjqyqJ5b10op1DRcyw4quqWjVOeyVrA09Ua8XEeHun8CggcpDHQ2gfDw==@kvack.org
X-Gm-Message-State: APuU4Z+p9QyKwtmGXYCg9gt6MHxjOjVt/9U9sB8uRlptWAFtkWqimdly
	FR8/8+nWvh2E55Au6uhi21TCogQol9oDg5srHv4s4D84qaEnHGkmQlqswCtsS/+UBGyi8PbJG2x
	FCWZjxGcc4dy7l1yDRZq9602u7aTL+p0h+DOTfvTA
X-Gm-Gg: AZFdTZfbzzEinjKPsuC8h0B+M6Rd1V3OPMUrPuQ41JutwDxwMyMwP31mfMyZI9pmxxB
	cw2LhRvs+yhCnwlzlQ34ncM06THXFCJL4RMo5w6ki9nZDeBAeSVwivdm8ykGHq7J8gZLEuwStNS
	g2S7HE9HH9Gfsp3cgIlA7Fv9buyutW+3NoowsV9XaKhauvvsek18lsV8M4TGalnXX1E6/5Jum7A
	BLBOQrYMA4up6XvpN7zOQ5g0Kg+j1ZK7hWqekleKfXhsjd3wdk4mQaP48q7i+9PL7SwNk7qCiTf
	3Wt9iajK6FuIBZaV6NvfaFZ637sR7bBTdbxgqaNdEuNLKCaawrMSgooeqjrQN+hLWYiBHekMf5b
	6kLn0qg8ouqk8JN9SoJNUm5yvi2QpxD+l/bGIlKETGnJImhuo1q8Rx6mKiq8Bv1Zo62lDsL4UoW
	673M9VA5+jMPfnkb06Oe27D4KiT94=
X-Received: by 2002:a05:622a:4d9b:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e2748df48mr613061cf.12.1796241175725; Wed, 02 Dec 2026
 11:52:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org> <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org> <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
 <axBwH0Pjt7kyHr4D@gremlin>
In-Reply-To: <axBwH0Pjt7kyHr4D@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 11:52:43 -0800
X-Gm-Features: Aa3M54rMWpJxVegjKfMQ5LO8ZxONfimaSi-WHg2FMqG5P__3kV17tgoGqLJdRcY
Message-ID: <CAJuCfpHqpf5wqDKW6VGr9GxoF06KEhQ6+FkeG0iuOHxs0VSigg@mail.gmail.com>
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
X-Stat-Signature: fm9bkjc6fbr1zaaqi6aa16j8f7t7f9dt
X-Rspamd-Queue-Id: 5DB75180005
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796241177-66589
X-HE-Meta: U2FsdGVkX1/Abhdk9n03s6BOutJwpC5MzMl4YY3mm9s7+IDHXtbOxX3NoF7nOkhosnge7l6Ejh2Vw6JOB5BGqByt3oEOziAaMsDG4d32K1QdFq5ayEzyqLhaBAP31O4mMuzXHrNELXGIwhXoARRBJ9WmkDXlRRySE4NO798fupoGHWXs4gOjCgv5dkaTprJ2FJa8yXGQc451lHZSDRxubgranT2MGMcYpB6bnn9OSGa1ay85U8ZwUBo/RDuplWW4RE4qjosxUovY5Szzg5dNit/UdlbGOc4+ReEJifeRpZ6MSz7KzROGobBpzUGB0NKn19xw4QVN86IyUg+q4c0AjFr1aRgu+anvO9Jc5hRqcX8BYtjMgFywxqGNPExjWJ8coWMwbkCoTr5tllH/ZZHEx3d3gda8tojEocKhHEvQLSO6lRkg13BIIM4dI18GBjsYBvAVrHFQgabjnDGJ91UiHV3uftsu+686IIx6bCvb8h40YktIh+1llhS/a8zirbwOYWam6Z3QBrXMYUSFXI6ggqgYIBRvbCJMGj1/Vh7AuU56iB44fJlIkSHEz21T+lPxbQJgNM7odZT1m15epG5H4Cw3kZ82UWp8hPJ4225ejrHD9ZGF/gOJion3GYWdhl3pQnWLHfOQQRNhQ5ZjkYAOTwlROxC5eug9BaGTBRpAZ2Po7Ziy494hZgCh/IuOeCCnzY/JMDtqaeaNEko4s0nMXJcVIAym4NQtaQlkvg5l+MgvKcdL0YlDOtMcwe/nA5s4eSzOc5NSa+PRueA+PczUuDtTr8RvgbfUZW6qsGTNc6H+Kuwrl1f5OuVdMaZNSRgwQD/8GU9G+KjJE9HN9hvms4zZCtlUKMnpZOZyb/sODsElQ9gCBU9dEHTaWye4rjRLMlj0X6wohDRXfj3Vq4tW0tpdXEB/CcPSwCEHnwjtZsIcbpl2DfDD3RNjnwWQdVcp6wJF4wNVXpgDPn0xCeX
 5bgeHweY
 /xbx8pBq/p6I0U/3z75bvgvn9ZcLo6O0uyAhWFUJhc1Cf7S+UTWg3m5uksPJUxhIyZPfLH9G5vDZdkc83Y9mQb+GCRMdHGIQHWZZTHSsAgurGZQsVHFSXRw0NHM/cxBQ+/F1fHiOg+mFyuUTGd7uWmiRc8MUkLz+yyEv025UmNTIHnTKta19bFDH59jTtC7qC7Yaw/O6WLAs2wgzFrpKlFCfU/xeWWX8rP605DGo3TzJKe8cCR8bFIHxRfFr5QdpORTpQESXEzp26pxqKBjdmViLw5VX8CtDTaex8W74qo/UfTwVsRIofVbWLefz6+HVZMNZ0sQbkGbqI2DkRZ8CkQnEunv9nk5xm9EEE9C2M752sC/i1RKvfd8NfVirnHR6gt1OSvRF6csXsa60V+ehiGbus47lSBP/XtAz7FEaW04FMXdXVhPTLj0HS0Tydix2JWXt6+wrSPbkSDBztkxhg02mvN5WO1OQZyO4+8gsXHgbAJnFt4I5/VJJWQgN1vbjXYfM04887Y/AQXAC7tHlMyvWbWaUKJKBD+G+bbGaeAPDWxWt7D0UhO0zwuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:25=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Tue, Dec 01, 2026 at 03:03:06PM -0800, Suren Baghdasaryan wrote:
> > > It's hard here: we hold the i_mmap lock, which guarantees for hugetlb=
 PMD
> > > sharing that the VMA can't go away.
> > >
> > > That's very very special :(
> >
> > Indeed, that's quite an unusual way of stabilizing a VMA...
> >
> > Sounds like this is an outlier and not really a performance-critical
> > case (I might be wrong, so feel free to correct me). If we get more
> > compelling cases, a dedicated API sounds reasonable. Ideally it would
> > include assertions for the proper locks that stabilize the VMA.
>
> We've literally already seen a case with BPF doing something broken that =
forced
> us to change core mm. It's not a theoretical risk :)
>
> And it ends up being VMA people who have to deal with it.
>
> So anything like this would have to be explicit, i.e. a variant of a VMA =
lock
> that takes or at least asserts the required lock.
>
> Hugetlb is obviously not a great example as it's doing a lot of things yo=
u're
> not supposed to do (their own variety of 'VMA locks' especially) and 'get=
s away
> with it' because it's historical.

FWIW I'm planning to do some long overdue cleanup in VMA locking APIs.
Just need some time outside of work, so hopefully over the Christmas
holidays.

>
> --
> Cheers, Lorenzo

