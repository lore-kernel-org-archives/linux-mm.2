Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C556606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 10:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgFf8JHV
Received: by kanga.kvack.org (Postfix)
	id 21EDF6B00EF; Thu, 24 Dec 2026 05:47:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CF336B05B0; Thu, 24 Dec 2026 05:47:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E5EB6B05B2; Thu, 24 Dec 2026 05:47:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E08936B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:47:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 61EB7A8787
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:47:19 +0000 (UTC)
X-FDA: 85578549798.28.9D1E518
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7F8861C0009
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:47:17 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JgFf8JHV;
	spf=pass (imf20.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798109237;
	b=jOQgZ2CYRd7sFnYZ1ryQLcJs4iGzFmPLvEUQUEwFv2GHQ9uFUb4pM7FS9HNVkwK0r0ZSBI
	gxcB+qqjM7VJQ/eqEVmcwmeq5oLmJDRDCxm3jO/qwCjLYhIWtlZNfDSq1+dbcRXq9i5vo2
	PWc+tCIrxOakw0XKzQ9JL7hpAfGHPf8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798109237;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gXrtbq+Tlcw6QSh8DGJXHM0XJsQucfBG/+Yyhg4cmsM=;
	b=vPAwegoWI9OgorSoz1D8tvmzrq74mmOU5zE+Ju3pYQBc5kiqhZs1T25ta7MvuCczQqkPWr
	azGbY53ZO5rHreWb+tDpvfnJUuXs2NVOY3b+YHW0wh47NFFcbnvr6NIrRCSXK21YzsCvQQ
	19jz9d+90qyR6o3S443+kdtO5isGMdY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JgFf8JHV;
	spf=pass (imf20.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF1E940B37
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:47:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922EF1F000DA
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109236;
	bh=gXrtbq+Tlcw6QSh8DGJXHM0XJsQucfBG/+Yyhg4cmsM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JgFf8JHVJ/9lYP8vW8nU79oBWcOBw+VEnX3POh2BnFgros90VzhUaGDIV41X8hYC4
	 cbR7QOEgLflSiLkUF4RwkIwQJZQfEHNe3Iku8jz/rrJt8MHgRFEceDlrNViGSIhr7j
	 iVNji2f4YDnZapJGJG90vfElc/LF7TkB6td8qvEjSlmPUMwWiAErnvSY0RnwAJUyme
	 ZS4I0zNbQuBqwHIXVTLjyY4Z1bib7hn+0nfyuomxtAcHwuSMb/H0Aql7bmtKGlu1if
	 qEmt2/WcFjrMYn8OIr8shEWGpZQQWiRxj/p3x9F8hKsoZ56VQvLx+uFMmn87J5DXMQ
	 D+5xcf4FLLfMg==
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5608e3fb864so29921421cf.3
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:47:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEV1g/kWgIuU3XYj77qvog4824xkCzh8G9kq38jdlZnoovk+0w6pbC/NxEJKPIlTgB7pAGzOItPxQ==@kvack.org
X-Gm-Message-State: AB4q+uEqDGJ0dRTSUXagahICbU9rzprS8inrQH9PINbClrUupMr8zOtO
	Ubod8Mvgj5g9/4Fzmi35v6VpjCdW8QUlC46Fg+UyR4sVddL3+U7SJCtcQs0eDpdAZyl+QIxWkQB
	WRzv/OjYmCInU/sP41oPCP/w77EA28pE=
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-9562cca570bmr1579736485a.56.1798109236017; Thu, 24 Dec 2026
 02:47:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224034938.2193023-1-ruanjinjie@huawei.com>
In-Reply-To: <20261224034938.2193023-1-ruanjinjie@huawei.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 18:47:03 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yrxvZm932S3pHGQ5nc+DbS_iQeDG+8e-PQMacanTFjCA@mail.gmail.com>
X-Gm-Features: Aa3M54rGAI6eP5kNOe5wGAo63wwLumMAhxwI9cJiUcO0gW1ZeKKhGqASMxeNWpo
Message-ID: <CAGsJ_4yrxvZm932S3pHGQ5nc+DbS_iQeDG+8e-PQMacanTFjCA@mail.gmail.com>
Subject: Re: [PATCH -next v2] mm: let mem_cgroup_get_nr_swap_pages() accept a
 NULL memcg
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, muchun.song@linux.dev, harry@kernel.org, 
	akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	cgroups@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7F8861C0009
X-Rspam-User:
X-Stat-Signature: 5hw7gkuzrprguoiug8qyfmj4qjnn5sw1
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798109237-868466
X-HE-Meta: U2FsdGVkX1/0Q62XItxg0R2Z7iqh7z3E7AGkrnFq0MzoNxeNPCe8H7Iimnz1oVBkbxaC3TOuAlBdIXVM99Na/dQjaAKVEoTF2V0MYKn/6675gLpUw+2HEzU26AD+izhy0J5Sa6aRNTbCMTmf9f48y1P6fNdZS2SBRMlQAihGkTy4BT5G3D9NTAkez+A2bUz8SYFlUJXkqO+2yI0oqq+Sek6NTVqjLIhJfnIhR4pC2LNbxMUP/7yxo6MYzr6zP0CEJf1tJ0ssD2FgO7w0cNtV8B1oMulHAHn9mOXV/p2MUOqsLgH4Qy7WNTKsVntKTVbMMMVhfoAIPt6yge55xr8/LBzQ81M6Ka1IWABj4werHufXtAex1EWynXPXL4VeZt5ep6Iyfr43WquQjac5sJTpaekOsC6jeFJ+EJdAr80bVc5r5mRR9k+U7eDNNN4Paf15WTmtG1hDxev7xGkJAWAmlgmb71pkMBL8C/9MknciBjX6rzmtF7+V/ONjy6NFUvrzV1AU8eKvlVZ8mSltQJ1P/88yQbAjBLWGjqBuIKAuGhsGuzoZRCCT6Srfs7FM4nC1GxCNP+H3eTs8WnzKJTEYCr4xcF5wGkWKs7rHSZVNW9QH+0bpYhUKVegBJ6pscNxopMIM1W/NG19elw7IT+P9THUCEEzvCCn+96Lz4R9xry4lv9lhvbyGD1DyfVBXPkyOSq/PuCmE8jPJL7gpEWOqczh9bV16MG2cTPxoteoDjutb3F7kGEy1k1IUoW8yalsSes1HnkInzU1JP4+x9u7FCUHA05RCa1R76DRwFZ15RY8OtAhTtiGv8cLe/rNmFv/f2TrXTGeCWn2HkX5sxSe5LwkfMjZbfqE9dvvytYCnS3qSs88z8HNPpyvYV8kTNNpR3TT0BWa3EbZtiKiroPH8j6V58zbSD4i6cFp4clAPddNAfh3+VyJ+ansWL70f/kHjdZeyVCbosb9aYepxe+1
 PUZMsz/0
 1ZBzAJ2sQFA11OLvve2CFdl2+fQrBGtbF3JYMJiExYkoy7ieV5gDbK1w5/vPRA3U//on1EKnIO4UE4icb2rTrCe8fNBV1HjV9IO9LIPPCoR8hdsJzsFo34/MAbEYF0MuNCGteYVJDz+qYJjFJagGsnCsXczlZRzzPYjOiWe44IuYKhM5PV3JxUKiC6kKUPalgJyrb/O6joN96iPDaQvdmzmCWBJH89M6SIru35sfFbIj0/b2Jy9sefV0/csb7U4ZYSCBQA9Cyo4qboBE9GbR1CbREan2+9goB36XMeNQhPLB4OTqk+1w2o0K7V9kGy0TktfrelcvKoK6KqHgVKX3Vuz70PbsWLaT6x+DI24YIsJ9eoOBBoiXLDVw/KHkIAGiqWIMEhjgx4g18DlGHws/3BMYuCFgadLWfrXXLEOr0FIHX5O84/G+cKxnD9EbrBEWx/H3lngAkp4JXXrAjlX9M/dWflE/tc6HjYq6+aYUJDqz9f4+9NewwC5OxusWjrPOrF96t1qLl+aYRLNMEWL1Aa0PqsCGqKNPTap7iGfNDZgfE2Bx0vvdC9vQ2BllQmaXNq5FgS02XYNFz1K5gkDkHdO4Rnla9wGRj4bJR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:49=E2=80=AFAM Jinjie Ruan <ruanjinjie@huawei.com=
> wrote:
>
> can_reclaim_anon_pages() duplicates the swap-space check for memcg and
> global reclaim, branching on whether the memcg pointer is NULL only to
> pick between mem_cgroup_get_nr_swap_pages() and get_nr_swap_pages().
>
> Make mem_cgroup_get_nr_swap_pages() return the global swap space when
> passed a NULL memcg, and drop the branch. Callers like get_swappiness()
> and workingset_refault() already pass a memcg that may be NULL when
> memcg accounting is disabled, so this also makes that contract explicit.
>
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

