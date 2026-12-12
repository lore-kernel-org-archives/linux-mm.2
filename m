Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FC9B606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UySow9m4
Received: by kanga.kvack.org (Postfix)
	id 610256B05B2; Sat, 12 Dec 2026 03:34:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 599BD6B05B3; Sat, 12 Dec 2026 03:34:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 461C76B05B4; Sat, 12 Dec 2026 03:34:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 21EF86B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:34:42 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A0A1A808F8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:34:41 +0000 (UTC)
X-FDA: 85534669962.10.D2A1FF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id BAFF14000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:34:39 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UySow9m4;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064479;
	b=JC21a0hBXHj3xY35j8qQOPv/iYtzO0zqNxsYAi/dLyFEKUWc7K6UoqTP91fqLIHucQdzdc
	Lhaftu3rOGKmr8jJvBPQy32kqf3B/aAJKpc/14dn82tEf5p42gXpo/JOntfCZFgaXaav1p
	Sfcn4bHkR0p5xfZ52w7+UdvqdxXn+qo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zgIwPSOIAjbSnysea56/etopd3HLaOszEgCmWkAst+c=;
	b=saAXPXHdSc6b3A3tlD1trpwp19VBN7eLtxkSiNRyIUEiNNP/aturkC5Ik8DWhqhl6g1M/I
	hzWlWV0W/OLnDBKRwMfPl47v64eixJ1e35SkdlgjP7mi8NRIkrPqYt4HUEj6HambBF9V3O
	lqzvC6WgsZCU6XB5/Nimr/Oy2Gsx89M=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UySow9m4;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 91ACE44DA4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:34:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CB2C1F01567
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064478;
	bh=zgIwPSOIAjbSnysea56/etopd3HLaOszEgCmWkAst+c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UySow9m4zP13syjuwoiUco+WhGlyB5HCYMZYtz/M0iSemeclAmdXRNTWijtoMAmQF
	 PTcSONJbn4pTDvDT7s0qLNl0uFh7jb+XqSgiNJnBqqpf9a6DZl70AxiaXxyvpRO2Qq
	 LsbKarzeVWfsdiRw+fL7tNO3IKXUNaeVUh2WLb207jmmjjKXf+lPlej7Qm/5mIvJUr
	 AKPinLZk53UHDMSK7c8NPI+c8Z1JxEz93ZmOueFAXtCt9WjK6SlDprQM09txc9Deay
	 BwtVZJLkSPjRJygaiCEIdZjmFJaMKBgdTuL3xfYMLh3FgG22XMq7R4+w3fMYz8+SKM
	 DVApBfg4raURA==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94959217274so200726885a.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:34:38 -0800 (PST)
X-Gm-Message-State: APuU4Z8gAQBya7vc6gGVCF4MMw0AGD3AtW9A727H0dYc2DDhZ+bWWWYL
	VspidkzXZpTmlPjt27487qJDV3KFy6dw/2m6JuiKHduG5uJNgwJLaqkZ9E0E4N3lXOPWjzPVKTJ
	R00njOfh6e4kVbELYBkWy/Fd6SQQ360M=
X-Received: by 2002:a05:620a:4496:b0:94a:d25c:ac3b with SMTP id
 af79cd13be357-94b003d4ba7mr67946385a.81.1797064477827; Sat, 12 Dec 2026
 00:34:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127061630.11290-1-baoquan.he@linux.dev> <20261127061630.11290-3-baoquan.he@linux.dev>
 <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
 <axoIR6qmK_2id9J1@fedora> <CAGsJ_4zXADN8h36DUeXt0VLh_X1DhYUAXMcN-oPquiaEfYQcQw@mail.gmail.com>
 <axo47ArjbHA9Yt-c@fedora>
In-Reply-To: <axo47ArjbHA9Yt-c@fedora>
From: Barry Song <baohua@kernel.org>
Date: Sat, 12 Dec 2026 16:34:26 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y+bh3H9jOTH9G6ChSLRffS+zqdo9bg9-Ovu1wd=52yhg@mail.gmail.com>
X-Gm-Features: Aa3M54r__xHN8-Vren7SrA3_YAJcnj2E3G_Dd-W5m_uf8aQrSm2vTHbMqlXLHQA
Message-ID: <CAGsJ_4y+bh3H9jOTH9G6ChSLRffS+zqdo9bg9-Ovu1wd=52yhg@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] mm/mglru: add PUD-level Bloom filter state and
 generic helpers
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org, 
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baolin.wang@linux.alibaba.com, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, riel@surriel.com, 
	harry@kernel.org, jannh@google.com, lance.yang@linux.dev, hannes@cmpxchg.org, 
	Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BAFF14000F
X-Rspam-User:
X-Stat-Signature: y3cfhft3j8unzh7drrnxqi4ooa55n5cm
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797064479-357660
X-HE-Meta: U2FsdGVkX18KqedbW6uVO4EXWNOuoJ8SuCFyVZKu9bLbDJFa5OyF+6WcwQW9IwWzqRsx12JdoYbtaRvH80sO1JddfUWJ7i3ajG2zMuksIPB3Lyd11bfje9cGehBdfCektXZtfmnbX+ym0Hh/DRM7R+Y/rAlbFXxVvh9+m/J8Dgw0HErnwSpgfOgTW/Qy7cHiSincE7apXyLh/BUi0KtUIWKdFm4LIia9lCleUUJdfhwJ/mu07EsFfHmDtX+/Hh7cJG69aB/KsEPIRTbHtyDfZFYlwZNmEzxTLb+lm2YtPY+TJAKGloyH2HBCqWc3Vp9GZ/SUlNedipgBR3/he/TCc7rkzY5FZ9UEAYqcT7ahEjEOFK+gu4h/FJRtV56L3zDDrhrTcwXU5FnxZdEM5n8vifgoW45WdeEHtge0r/Tr5Lg3igSOCndmhm8w2O1Q7kmCISffu3fcwMhgIPXWkb9LdmsPx7zelvFyl+LjrsE/fWNAgn6d0O7+gyP30R+Ev01ENGqMIUmRzpxlk0jnTHqA99VSFavUR+ms/bYYk/YMXJB73cyU4Mk1GDDOHQgVcYsoE8DliaKKLkOVksHrTb9CBzRmDbfmriLXeI7P2Jxo2mbfQbxZQuAGmtfnn2aNdT6fbm6BvENe+mtbA3Xd3RjF8zi8arSi4eIbkz8lPQEzqhGsxxBod2Skss10h5JElSOIsFSNko8fGoGXM6u8ofNIycNwJT/Dz6VHjBKkP85h12m44NivzRDiP5Eqexkh4URFc9jaTnyQIXd5gc6rDAQvG8hqB2Vr84w+4SjJj5e+kY4F98wH28gZI3jxIvk9CLjHCmjKzfW0rSxObO51gtJ1TBbluC5ceJYtu1htyoHgPfRhv9/D1R8EjV95RaVgHNM+FaH6akUOrpzGRxEsBT3J4374jDhZVgntXGEP1BqJxcBGEPrIeTgA9V5y4CHfJW9dKDAC7vMVyE3aZQLlDYJ
 +HTLDfvb
 ukYs3dyyDWG+ZE8A4aA/O9fLnuAaiuK9AH4yW0aQ4CyjnnwCLyssYebViuu90J97DyuOhO530yCqCvkqljweCofycORlEMJ5zttSX530FkG/O9cZd0y5+fCRr6GNKHTlb9nY5Y7w3IkLK6yS3i0vgHFHtI+971WPvWVfMB/L9uaYzfgLtIjqaPEHLclnDZ/1WtS4LW7bR2TaZej+QrArc+DTIKv4bcNAHW7dD7GYEfg/jYJNLo/2NajOvUzcy57RJAZU92vhqkXSpNCE08F6cFUoQIfyHKVxkkmTvey60bBelDTnH+maqgwBzqYp99Fm+rHMF9/fPbJr9QTwFh43ZG2ln679VjrZMxU+DRQB6Jb9MRpDchlU1eVUznL4gQmm+iXpMbUSS24BJVEvdXeWcnpcTuMfKECubK0SG4B82G/xamaV+fbBxitzQF9xmIclRP5IVLSjqFeD4NDe+aiBug8v/EV3qp9AvDgrUiuzgOa0A3ptK0k21cXqOpS7B4SzzHkS4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:32=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
[...]

> > >
> > > 512 B is still twice the 256 B you suggested. If that matters, a shif=
t 11
> > > rung (256 B) is a one line change to the tier table. But I would sugg=
est
> > > keeping it as is because PUD false positive is more expensive then PM=
D,
> > > it will cost 512 PMD walks.
> >
> > Sounds good to me. Perhaps we could start by hardcoding the PUD
> > Bloom filter shift to 12 in this patchset and revisit your
> > follow-up proposal once this series has landed?
>
> Unless you are only interested in this patchset, but exclude that
> scaling Bloom filter size patch, I suppose both of them can be posted
> and picked after 7.5 merge window. If it's that case, I can hard code it
> to 12. I have no strong preference in both way though, just need write
> down the reason in commit log and change log.

I'm interested in both patchsets. I just think it would be good
to make sure the first patchset can stand on its own in a kernel
release with minimal memory and CPU overhead, regardless of when
the second patchset lands.

Since the second patchset is a bit more involved (dynamic sizing,
Jenkins hashing, etc.), I guess it would make our lives easier if
the first one could land without relying on the optimizations in
the second.

Thanks,
Barry

