Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8CFB606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=axd1o7Ao
Received: by kanga.kvack.org (Postfix)
	id 9D4D36B05C5; Fri,  4 Dec 2026 20:26:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ACB76B05C6; Fri,  4 Dec 2026 20:26:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C2AD6B05C8; Fri,  4 Dec 2026 20:26:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 50A8E6B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:26:42 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CF822806AC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:26:36 +0000 (UTC)
X-FDA: 85508189592.05.5A25CEC
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf27.hostedemail.com (Postfix) with ESMTP id CDFED40004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:26:34 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=axd1o7Ao;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796433994;
	b=wmvN6hQBeRZzP7I9zZQWQMrFSe4Blx6XIYaaQju6ByqX8ABa1Zy0ITC+PiH0gwlV4EXn4L
	mSmJ8eXq7Gg52puBWR7TJOzXlScHlkIwFfzxIhs20arbKb6mfSXNe6HgKOCv9x1JugUvIl
	t3o3iEOpV7mn1mCc5iZmddpdRqxEPuA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NmzL4qfP77oOsEpWNOMVx3yvabu3tn8yuBzYvJ8ht8k=;
	b=lelyu/FBhYkCOPERipI1nqpYsEIoZPA7R4JXINIoOFJ9LI7sDmJU+xoifFa5SFtjGLdUcJ
	FDHsd9r+zaZXNR/DhliRKQ5jf56f3+Bjp6bE+LIsr6j6qIJ8Sz2/ouMtHSCosc5Ki9JbIc
	cIPvP2hGXEsQCfm8dykcl7hy60Ve5aw=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=axd1o7Ao;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so18815e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 17:26:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433993; cv=none;
        d=google.com; s=arc-20260327;
        b=I3Uf0ziJnowvPWimJIgEUL+YfBOrmDbIfPnYmu76rlUWG17mmtgBvrfOdFjkpNxigj
         Sphiaq/iTUYfs5Qv5qvi1NefRb4t9mqe7rnirR0bqGc8Dg5m2I8Ed+KNy41SXXd4iCzn
         URvykKQ5VB6WNgF+mLugMBIUMOklLCngnJTwH32X1WWh7QE9pnw9vWXtqg5NvAhNL3CP
         jYnx0RdwOgjl6hZKrq4dhqUP7fPrg2xsGYzoUVk88Lwz+Fcg87s9fJeZ9sVn3eulnPNQ
         oQBn+xa2EOvAoiWPBEWQfKUtWf7dUIcgHnI6Fa62HxdGg/t77cJR8Qn1UHRAFnjbc2uB
         dpZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NmzL4qfP77oOsEpWNOMVx3yvabu3tn8yuBzYvJ8ht8k=;
        fh=OVquiYjORUcBuuvPdV0uTbvAE22mJ9VOyCMfAapCyMU=;
        b=jw4zd80Kt4CoA/vemPdw5TRBFTA3IlxQkicKBvb1f0URfy9wVGglV+LPRwKok3cUJO
         +7nrL5XbO/6uLaiCj16Rc6NwUQQeGVbV2SY5bWZCoTNNO3GqImMAEElldjzNK7dHaLrz
         TwfE+qGl+QGlXjPHmPSV104yb4AzeNfYjLCP5LnDqQkKbkoaHCtNmHfBV9x8cDQ1sheo
         jOQhfQSK9e7PJirWcWSvvwoNp4IA05tNYfC2QKwA8Lz+sO7Wq0bI34pCoOnvntMku+YV
         ULQTeiFquXvg94JAxSedjJ7HQHT6Dt3mWdH5F3PSJ+QDGedoltFOtLbxxpGzJOz3lExO
         +Hzw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796433993; x=1797038793; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NmzL4qfP77oOsEpWNOMVx3yvabu3tn8yuBzYvJ8ht8k=;
        b=axd1o7AoC261X49IhTmEbEn918SRtE6XdzX6FePRN0PvqwdZJE9c1JV0Hv8X+HG1M6
         eRJiuh6pNwgXzxo0szGJA3iiIY5sEx+yOGn7ioSipX198qsC8nrOtFrKlf3J1slgk1bn
         scXlboxgwYCD7rXLz8O8JNkJrjREn6sW92xnN6lHOmpGRHA6M6kpOblnuVmWbUrP2ALb
         XAqAHX0vf4fhu2TD0ZFCSQiiOF/ESPmZ7+ZxvhYLrGOSA8Svz+pq+CWsjcesiKzU3kmA
         dv9IRravjPezpfMSkb9XLoxoQ/LeMI17vUsK+kjp1JlmpTIYLnw2FW5kRciLFrzxYgzb
         WTqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433993; x=1797038793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmzL4qfP77oOsEpWNOMVx3yvabu3tn8yuBzYvJ8ht8k=;
        b=NNG6TPD0k5hqcp/9qKnlg5adNtc2L0RnkKb/aPaTXyBpKPPNBdauLyuDC+X8zLOq1t
         +d1kJxtOmz3k7gRjjYy4xt4WxB2iEd+RtBKU5IShbFc36z1Hk29avv1pNnXCTeGjYFxY
         KJK2cbVAAkC75UvA3KfKXNzL7leo9R4fjBYzwgKuHisdyKwPEuRhEvvCA8SFEnKp0T7Y
         CZiSXOAmfZbp0yXea35o4p3tFDK3ULVRgALU4dfpIKIazSL5dRryTl++a2LLuWBP0BtZ
         9/h2R+dNN9Ddr1Jh/hZS3tALFx9OhFGvR06y8rLuHW5dosBqUfvN6AAg7HmbsBtiaV0X
         H3uw==
X-Forwarded-Encrypted: i=1; AL+hErF1LaAKFv2mrHXY4JKfFn4enXycsuix7jbTmoq3mYc+fG0kLffskxZU+DTAggBoX2ZfnpI4mFo37A==@kvack.org
X-Gm-Message-State: APuU4Z/smFLiPpizgf5eIA/0Z0caLMK+snEmX5etNnUDMsJdkP6dTwB5
	EQpwvuOfV7WR3ArQXaOPCz7laXZMZalAW7QiTyBDr1mHkLoYshiUnCSTYCiFY21WCZ5PTWH5FoI
	tlwLQLBKIErTv4qO5rKA8STw6w1hF/C24hPUi9iVA
X-Gm-Gg: AZFdTZdddq897a1rW/+oACF0rBqPRvHZgf/u2uHj9baV0hKS88+m6+93d3d3QftJVuJ
	V4st2h0KxToHq7hSPrDgfJcJDRZPVgj1pE5WuZg5gTAjIZrrcoXfz6NR8dx3G56tx75xdO2g/TG
	AYI6Am+pYp7wGgm9w3TrFZ8lpUsxDkncNRpivac8JnBObvc4zlniTGhL0fWuPCa5/XdMo6315GB
	Yd7W4TLgYnBrECufZrqIAP9tSohVq2c6VwG3B3jXBFyzyZidsMYeyoO/7c6l+1+/m0f0IcfFQD9
	bs4iQGYtnQ7TbDMIfLU17iCSwTSOrlK+TTqHGKYMrrsB23AbEbHTrrEn9zcwS1P9LUQzSwNEMn0
	ZqIjmaSoSOJ4ACAnVMA3Exh381qOZFgDxJ712Asn97Kvs/Ey5ftK5n1sbXHrPHWowRF8=
X-Received: by 2002:a05:600c:5611:b0:4bb:eaee:9854 with SMTP id
 5b1f17b1804b1-4bbf27b4424mr111675e9.23.1796433992605; Fri, 04 Dec 2026
 17:26:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261110053331.2708996-1-jiaqiyan@google.com> <20261110053331.2708996-3-jiaqiyan@google.com>
 <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com> <CACw3F51CU9XQDfUkdiOnb0OOMaQ=c=3vdrOBbAGipHdXmG0SUw@mail.gmail.com>
 <c6350a5e-29ab-602e-95e4-30063198d9ac@huawei.com>
In-Reply-To: <c6350a5e-29ab-602e-95e4-30063198d9ac@huawei.com>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Fri, 4 Dec 2026 17:26:20 -0800
X-Gm-Features: Aa3M54rnGYRRe_wqTJYrWuBKP2CJ78kzNvzBwcqsPgQQRWo-NLnzmDudlwhsELM
Message-ID: <CACw3F531bLgkWSDA69jLAd+cM++G+e88Y5MSWYZtC8-yOfvWwA@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: Miaohe Lin <linmiaohe@huawei.com>
Cc: osalvador@kernel.org, ljs@kernel.org, ziy@nvidia.com, willy@infradead.org, 
	osalvador@suse.de, jackmanb@google.com, hannes@cmpxchg.org, 
	nao.horiguchi@gmail.com, david@kernel.org, william.roche@oracle.com, 
	tony.luck@intel.com, wangkefeng.wang@huawei.com, jane.chu@oracle.com, 
	akpm@linux-foundation.org, muchun.song@linux.dev, liam@infradead.org, 
	rientjes@google.com, duenwen@google.com, jthoughton@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, vbabka@suse.cz, 
	rppt@kernel.org, shuah@kernel.org, surenb@google.com, mhocko@suse.com, 
	boudewijn@delta-utec.com, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ejy36xehacwqpnuuxg1ghk7de6mdmnkf
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CDFED40004
X-HE-Tag: 1796433994-207944
X-HE-Meta: U2FsdGVkX1/cud/uKwMnUa+GDDMSXMzvji5KoRuks2nV8R/ZmJm+JwszNEBSK+smtrhQMIA1/3QqTZvKKbtq+sg37/T4+fwYREbYhEyie6S6wtDaT8LitveqvydfU05NfM4sddWm+toMhcM2bLWLE3da/LNSa6Q9bBxvnKW6DfcHMLcz+QQ//1drVLKoJCx28R/ZsBIQHzLqpX5jL5/kxgqVWuyH8erivdNe3ZVfgp57qhEqI3FtlNw4p8MY1IFVwfn7YQ25C0v7ETOOen+Nm1/ofjyoC2fju7oT+/tO1QaDTn+KEqeK6cl+FYl0+uoB2HyF4cNLkRuoc2sZO/i1taWPuQo11ISzn6DsBzy/GJWzXK4kgsSZCaqN77GQu7amkvx/+9gzKwS1ArTPnLjySzmiqkcHTgvFBHsbTCGlXkk1XvkUYV+TagIOej9dT11s3Ofz+b750bGzgAQoU/12bkqv6chzWoBq6GJ1Vxu3PRmQqoFDCKrdtI0nI3j+qciXd32Gp1/yih6wpYdV0MXGtHMEmuXQx9y91aez5XJrKbOiXsA5oZuoUzxew65/DyKJuevGYo5xj73ceztTR5dU5E4tAvonSg6NjZHt/rJGDv1gJ+EXispm5p2exx1i+LCzjwAsMP7XVT80dk1tUeUSkhZVHTHVudLWKHIt0dg5rDsrzMLVO9FTrIsFXax15PyN1sl4+0NG2C52orPIO5nkjOTtc1OgiVt3c/6ul99xoKSWnLVcI8OnuLJPJAlboNjPh98ERCPBOekPTPktLW37vFNFw4I6VFsnJ1ZfGkcwqWEDibqYVay+/f/uz13msys7IAd0NuqeTpnWeWIvMoXsMup72vBIBK8yOvF5Eqg/uLLwLo0AYvQl52sI8vL+sKh3eWf1Yyv2BMQdXTQAqCAHpy6leYJxcw1nYFzyCe8sCBWoUVq6Xadonf5Of536TIWEE8/nEM3CKVoQO7h5GZH
 tL4VnhK0
 3Yg+fHhAV49jJpkJUzgzPjWy2Jn8VCwXdg3FuJcaqQdS5aslR+1iGS667uoMPTbuObz3iBxhDykG/phMgEL5vw0WTs2Er5Ckaoq0PiKdblkNVdjD3T9C9N8jwTpJuz8lexUUmIIIFxmQy/2QpaT1kFicIK8A+vFgqJp9dEGpqDRSmmq5z/jlLRl5jIb8b6x6C6aR+BGupIo9mxuvZx0EUbLy1fmMIT7QmzCWQvisUMrjF2GWHgFbHnzpuyPcBM71uH/QjjwN+YxQY8ZZ9/fANCGc3d/qzW472tnZvFjQpsUa5FeuJo3LTcwhHAiROrWuDDEAGJqMPNOUW/LNVggPbPHM/RsFjDF3rj3ezKU2HjjOmQXcaGsGM7y34Jq3mojnS68sfzbjUgyRf/+wgLVRGUkKurYObZZ4Zz0l8oBEVY3fItwVr86eSG+tvOtQcvBM7TtvEdzvtugNXvyU1UuJk59iCR4+i2Y1DHUaK3I+teX2CHj7NxX554TDfhMYsfSTHonv6hJkc7szcLwlJgGmzHzrfbKDv3yewkMJ7XL54kiPc5c1y3QJf+QE2gZlosjpT4LVkxVoPMsxTyD1s5B99Eh8k9GWjZ54l4eZL+VeHw6o//Z8c2kpBrHwBfpZk1z6hIQkwkKf/rWGNp7Eu5BvUUF4TPqKupa/HXzYdItcpdRYxU2XKJ5DJKYIig+7+vMIQVQKnNMI0TfOLFDFAek9SIImLn/16K6c0qSf8hNvCq89Ok5yUgZ9QV91TCT9kVu6AHpOlaal6LMaMtWhQvwKGztUNx7ED0QZYNspk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:19=E2=80=AFAM Miaohe Lin <linmiaohe@huawei.com> wr=
ote:
>
> On 2026/12/1 6:39, Jiaqi Yan wrote:
> > On Wed, Nov 25, 2026 at 11:16=E2=80=AFPM Miaohe Lin <linmiaohe@huawei.c=
om> wrote:
> >>
> >> On 2026/11/10 13:33, Jiaqi Yan wrote:
> >>> At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> >>> becomes non-HugeTLB, and it is released to buddy allocator as a
> >>> high-order folio, e.g. a folio that contains 262144 pages if the
> >>> folio was a 1G HugeTLB hugepage.
> >>>
> >>> This is problematic if the HugeTLB hugepage contained HWPoison
> >>> subpages. In that case, since buddy allocator does not check
> >>> HWPoison for non-zero-order folio, the raw HWPoison page can be
> >>> given out with its buddy page and be re-used by either kernel or
> >>> userspace.
> >>>
> >>> Memory failure recovery (MFR) in kernel does attempt to take raw
> >>> HWPoison page off buddy allocator after
> >>> dissolve_free_hugetlb_folio(). However, there is always a time
> >>> window between dissolve_free_hugetlb_folio() frees a HWPoison
> >>> high-order folio to buddy allocator and MFR takes HWPoison raw page
> >>> off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
> >>> be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
> >>> and then nobody takes its HWPoison pages off buddy allocator.
> >>>
> >>> Another similar situation is when a transparent huge page (THP)
> >>> runs into memory failure but splitting failed. Such THP will
> >>> eventually be released to buddy allocator when owning userspace
> >>> processes are gone, but with certain subpages having HWPoison.
> >>>
> >>> One obvious way to avoid these problems is to always check
> >>> PageHWPoison() when allocating pages, which check_new_pages() only
> >>> does if page sanity checks are enabled. However, it is against the
> >>> past efforts to reduce sanity check overhead [1,2,3].
> >>>
> >>> Instead, keep HWPoison pages out of buddy allocator when freeing a
> >>> high-order folio. __free_pages_prepare() already walks through all
> >>> tail pages of a high-order folio to check and clear their flags, so
> >>> counting PageHWPoison() pages in that loop is cheap, as pointed out
> >>> by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> >>> maintained for THP, this catches HWPoison pages in any high-order
> >>> folio, including dissolved HugeTLB folios.
> >>>
> >>> If any HWPoison page is found, then after all checks and
> >>> preparations in __free_pages_prepare() succeed, take a shortcut to
> >>> the newly introduced free_has_hwpoisoned(), which only frees the
> >>> healthy pages and excludes the HWPoison ones. __free_pages_prepare()
> >>> then returns false so that its callers don't free the folio again.
> >>>
> >>> free_has_hwpoisoned() iterates through the pages of the folio to
> >>> identify contiguous ranges of healthy pages. It uses
> >>> free_prepared_contig_range() to decompose each healthy range into
> >>> the largest possible chunks of different orders, which are then
> >>> freed via __free_frozen_pages(). Knowing the number of HWPoison
> >>> pages from __free_pages_prepare(), it stops scanning once all of
> >>> them are found, and frees the remaining pages without scanning them.
> >>>
> >>> Sanitizing pages at free time (e.g. page poisoning and init_on_free)
> >>> may write to page contents, which must be avoided for HWPoison
> >>> pages. So factor it out of __free_pages_prepare() into
> >>> free_pages_sanitize(), and skip it for a folio that has HWPoison
> >>> pages. Instead, free_has_hwpoisoned() passes the new FPI_SANITIZE
> >>> flag to free_prepared_contig_range(), which then sanitizes each
> >>> healthy chunk right before freeing it.
> >>>
> >>> Each excluded HWPoison page is treated like a page that
> >>> memory_failure() takes off buddy allocator: it is marked
> >>> PageHWPoisonTakenOff and holds a refcount of 1. Its alloc tag
> >>> reference is also cleared, as is done for an order-0 HWPoison page
> >>> in __free_pages_prepare(). This allows unpoison_memory() to put it
> >>> back to buddy allocator via put_page_back_buddy() instead of leaking
> >>> it.
> >>>
> >>> As a result, memory_failure() no longer needs to take HWPoison pages
> >>> off buddy allocator after dissolving a HugeTLB folio. For a free
> >>> HugeTLB folio, or an anonymous one that becomes free after being
> >>> unmapped, try_memory_failure_hugetlb() and me_huge_page() call
> >>> __page_handle_poison(), which disables pcplists, dissolves the folio
> >>> and then calls take_page_off_buddy(). Since the raw HWPoison page
> >>> never reaches buddy allocator now, take_page_off_buddy() would fail,
> >>> and memory_failure() would report MF_FAILED.
> >>>
> >>> So add __hugepage_handle_poison() for these two callers. It dissolves
> >>> the folio and then checks whether the raw HWPoison page has been
> >>> isolated, i.e. is HWPoisonTakenOff. It doesn't test any HugeTLB
> >>> flags, because the folio may have already been freed, e.g. by
> >>> folio_put() in me_huge_page() if it was a surplus folio, or by a
> >>> concurrent dissolve. If the folio's raw_hwp_list is unreliable,
> >>> __update_and_free_hugetlb_folio() leaks the folio and the raw
> >>> HWPoison page is not isolated, so memory_failure() still reports
> >>> MF_FAILED. As free_has_hwpoisoned() already holds a refcount on
> >>> each isolated page, the callers no longer page_ref_inc() it. Soft
> >>> offline keeps using __page_handle_poison(), because it marks a page
> >>> HWPoison only after taking it off buddy allocator.
> >>>
> >>> free_has_hwpoisoned() has linear time complexity wrt the number of
> >>> pages in the folio; the worst case is when the last page of the
> >>> folio is HWPoison. While the power-of-two decomposition keeps the
> >>> number of calls to buddy allocator small, the linear scan of pages
> >>> to identify PageHWPoison() defines the overall time complexity. For
> >>> a 1G hugepage having 8 HWPoison pages and if the last page is HWPoiso=
n,
> >>> free_has_hwpoisoned() takes in worst case 15x the time free_one_page(=
)
> >>> takes for a healthy 1G hugepage, measured on a system having 56 Intel
> >>> Skylake physical cores. The cost is nontrivial but far from triggerin=
g
> >>> soft lockup, and fair for handling exceptional hardware memory errors=
.
> >>>
> >>> This commit message text was reworded with an AI assistant, then
> >>> reviewed and edited by me. The code changes are my own, but they
> >>> are reviewed by the AI assistant.
> >>>
> >>> [1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-emai=
l-mgorman@techsingularity.net
> >>> [2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-emai=
l-mgorman@techsingularity.net
> >>> [3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
> >>> [4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b=
5da5@kernel.org
> >>>
> >>> Assisted-by: Antigravity:claude-opus-5-5
> >>> Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
> >>
> >> Thanks for update. Some questions below.
> >
> > Thanks for your review, Miaohe!
> >
> >>
> >>> ---
> >>>  mm/internal.h       |   3 +
> >>>  mm/memory-failure.c |  52 +++++++++-----
> >>>  mm/page_alloc.c     | 170 +++++++++++++++++++++++++++++++++++++-----=
--
> >>>  3 files changed, 183 insertions(+), 42 deletions(-)
> >>>
> >>> diff --git a/mm/internal.h b/mm/internal.h
> >>> index 9b8864a8540a..3ccbf7e4439a 100644
> >>> --- a/mm/internal.h
> >>> +++ b/mm/internal.h
> >>> @@ -1195,6 +1195,9 @@ static inline int unmap_poisoned_folio(struct f=
olio *folio, unsigned long pfn, b
> >>>  {
> >>>       return -EBUSY;
> >>>  }
> >>> +
> >>> +static inline void SetPageHWPoisonTakenOff(struct page *page)
> >>> +{
> >>> +}
> >>>  #endif
> >>>
> >>>  extern unsigned long  __must_check vm_mmap_pgoff(struct file *, unsi=
gned long,
> >>> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> >>> index b215312f261b..b456e0996ecd 100644
> >>> --- a/mm/memory-failure.c
> >>> +++ b/mm/memory-failure.c
> >>> @@ -214,7 +214,40 @@ static struct rb_root_cached pfn_space_itree =3D=
 RB_ROOT_CACHED;
> >>>
> >>>  static DEFINE_MUTEX(pfn_space_lock);
> >>>
> >>> +static inline bool PageHWPoisonTakenOff(struct page *page)
> >>> +{
> >>> +     return PageHWPoison(page) && page_private(page) =3D=3D MAGIC_HW=
POISON;
> >>> +}
> >>> +
> >>> +/*
> >>> + * Only for a HugeTLB page being handled by memory_failure().
> >>> + * Unlike soft_offline_page(), no HWPoison subpage makes it into
> >>> + * buddy allocator when the folio is freed, so take_page_off_buddy()
> >>> + * is unnecessary.
> >>> + *
> >>> + * Return values:
> >>> + *   1:   the folio is dissolved and the page is isolated with
> >>> + *        HWPoisonTakenOff and refcount=3D1. Caller must not take
> >>> + *        another refcount.
> >>> + *   0:   the folio is dissolved but the page is not isolated,
> >>> + *        e.g. the folio's raw_hwp_list is unreliable.
> >>
> >> If folio's raw_hwp_list is unreliable, I think it cannot be dissolved.=
 So
> >> above comment confused me.
> >
> > Ah I think "dissolve" is ambiguous and confusing here. For
> > raw_hwp_unreliable folio, dissolve_free_hugetlb_folio() does return 0
> > and deemed "success"; however, nothing went to buddy due to
> > raw_hwp_unreliable. How about I say: "the folio has left the HugeTLB
> > pool but the page is not isolated."
>
> Makes sense to me. However, this does not always hold: when hugetlb_vmemm=
ap_restore_folio() fails,
> the raw_hwp_unreliable hugetlb page is added back to the hugetlb pool.
>
> >
> > BTW, I am working on a change to free_huge_folio(), which can remove
> > __hugepage_handle_poison() entirely. See
> > https://lore.kernel.org/linux-mm/CACw3F53Q-h0jHH_JChMqojp6R_Zwx4DuD_Mte=
3Ve5CWc=3D01Z8A@mail.gmail.com.
>
> Sounds like a good change. Thanks for your work.
>
> >
> >
> >>
> >>> + *   < 0: failed to dissolve folio.
> >>> + */
> >>> +static int __hugepage_handle_poison(struct page *page)
> >>
> >> ...
> >>
> >>> +/*
> >>> + * Returns
> >>> + * - true: checks and preparations all good, caller can proceed free=
ing.
> >>> + * - false: do not proceed freeing for one of the following reasons:
> >>> + *   1. Some check failed so it is not safe to proceed freeing.
> >>> + *   2. A compound page has some HWPoison pages. The healthy pages
> >>> + *      are already safely freed, and the HWPoison ones isolated.
> >>> + */
> >>>  static __always_inline bool __free_pages_prepare(struct page *page,
> >>>               unsigned int order, fpi_t fpi_flags)
> >>>  {
> >>>       int bad =3D 0;
> >>> -     bool skip_kasan_poison =3D should_skip_kasan_poison(page);
> >>> -     bool init =3D want_init_on_free();
> >>>       bool compound =3D PageCompound(page);
> >>>       struct folio *folio =3D page_folio(page);
> >>> +     unsigned int num_hwpoisoned =3D 0;
> >>>
> >>>       if (fpi_flags & FPI_PREPARED)
> >>>               return true;
> >>> @@ -1376,6 +1437,7 @@ static __always_inline bool __free_pages_prepar=
e(struct page *page,
> >>>                       folio->_nr_pages =3D 0;
> >>>  #endif
> >>>               }
> >>> +             num_hwpoisoned +=3D PageHWPoison(page);
> >>>               for (i =3D 1; i < (1 << order); i++) {
> >>>                       struct page *tail_page =3D page + i;
> >>>
> >>> @@ -1394,6 +1456,7 @@ static __always_inline bool __free_pages_prepar=
e(struct page *page,
> >>>                               }
> >>>                       }
> >>>                       tail_page->flags.f &=3D ~PAGE_FLAGS_CHECK_AT_PR=
EP;
> >>> +                     num_hwpoisoned +=3D PageHWPoison(tail_page);
> >>>               }
> >>>       }
> >>>       if (folio_test_anon(folio)) {
> >>> @@ -1425,34 +1488,20 @@ static __always_inline bool __free_pages_prep=
are(struct page *page,
> >>>                                          PAGE_SIZE << order);
> >>>       }
> >>>
> >>> -     kernel_poison_pages(page, 1 << order);
> >>> -
> >>>       /*
> >>> -      * As memory initialization might be integrated into KASAN,
> >>> -      * KASAN poisoning and memory initialization code must be
> >>> -      * kept together to avoid discrepancies in behavior.
> >>> +      * After breaking down compound page and dealing with page meta=
data
> >>> +      * (e.g. page owner and page alloc tags), take a shortcut if th=
is
> >>> +      * was a compound page containing certain HWPoison subpages.
> >>>        *
> >>> -      * With hardware tag-based KASAN, memory tags must be set befor=
e the
> >>> -      * page becomes unavailable via debug_pagealloc or arch_free_pa=
ge.
> >>> +      * Pass FPI_SANITIZE to only free_pages_sanitize() healthy page=
s.
> >>>        */
> >>> -     if (!skip_kasan_poison) {
> >>> -             kasan_poison_pages(page, order, init);
> >>> -
> >>> -             /* Memory is already initialized if KASAN did it intern=
ally. */
> >>> -             if (kasan_has_integrated_init())
> >>> -                     init =3D false;
> >>> +     if (unlikely(num_hwpoisoned)) {
> >>> +             free_has_hwpoisoned(page, order, num_hwpoisoned,
> >>> +                                 fpi_flags | FPI_SANITIZE);
> >>> +             return false;
> >>
> >> There is free_page_is_bad check above this:
> >>         if (is_check_pages_enabled()) {
> >>                 if (free_page_is_bad(page))
> >>                         bad++;
> >>                 if (bad)
> >>                         return false;
> >>         }
> >>
> >> It can return early if bad is true. In this case, free_has_hwpoisoned =
cannot handle
> >> the hwpoisoned subpages. Is this expected behavior?
> >
> > Yes, that is expected and safe: the whole folio is leaked if any bad
> > check fails; neither healthy nor HWPoison page reaches buddy.
>
> For order =3D=3D 0 folios, HWPoison is checked and delt before free_page_=
is_bad. But for order > 0 folios,
> check order reversed. Won't this lead to divergent behavior?
>
> >
> >>
> >>>       }
> >>> -     if (init)
> >>> -             clear_highpages_kasan_tagged(page, 1 << order);
> >>> -
> >>> -     /*
> >>> -      * arch_free_page() can make the page's contents inaccessible. =
 s390
> >>> -      * does this.  So nothing which can access the page's contents =
should
> >>> -      * happen after this.
> >>> -      */
> >>> -     arch_free_page(page, order);
> >>>
> >>> -     debug_pagealloc_unmap_pages(page, 1 << order);
> >>> +     free_pages_sanitize(page, order);
> >>>
> >>>       return true;
> >>>  }
> >>> @@ -7059,7 +7108,14 @@ static void free_prepared_contig_range(struct =
page *page,
> >>>               /*
> >>>                * Free the chunk as a single block. Our caller has alr=
eady
> >>>                * called free_pages_prepare() for each order-0 page.
> >>> +              *
> >>> +              * If the original compound page has HWPoison page,
> >>> +              * free_pages_prepare() has to skip sanitize at that ti=
me,
> >>> +              * but now it is good time to do that.
> >>>                */
> >>> +             if (fpi_flags & FPI_SANITIZE)
> >>> +                     free_pages_sanitize(page, order);
> >>> +
> >>>               __free_frozen_pages(page, order, fpi_flags | FPI_PREPAR=
ED);
> >>>
> >>>               pfn +=3D 1UL << order;
> >>> @@ -7141,6 +7197,69 @@ void __free_contig_range(unsigned long pfn, un=
signed long nr_pages)
> >>>       __free_contig_range_common(pfn, nr_pages, /* is_frozen=3D */ fa=
lse);
> >>>  }
> >>>
> >>> +/*
> >>> + * Given some contiguous pages that have num_hwpoisoned HWPoison pag=
e(s),
> >>> + * free only the healthy ones.
> >>> + *
> >>> + * Used at the end of __free_pages_prepare(). Even if having HWPoiso=
n pages,
> >>> + * breaking down compound page and clearing metadata (e.g. page owne=
r, alloc
> >>> + * tag) can be done together during __free_pages_prepare(), which si=
mplifies
> >>> + * the splitting here: unlike __split_unmapped_folio(), there is no =
need to
> >>> + * turn split pages into a compound page or to carry metadata.
> >>> + *
> >>> + * It scans every raw page of the compound page and causes nontrivia=
l overhead.
> >>> + * So only use this when the compound page contains HWPoison page(s)=
.
> >>> + *
> >>> + * This implementation needs rework in memdesc world.
> >>> + */
> >>> +static void free_has_hwpoisoned(struct page *page, unsigned int orde=
r,
> >>> +                             unsigned int num_hwpoisoned,
> >>> +                             fpi_t fpi_flags)
> >>
> >> There are codes for order =3D 0 in __free_pages_prepare:
> >>
> >>         if (unlikely(PageHWPoison(page)) && !order) {
> >>                 /* Do not let hwpoison pages hit pcplists/buddy */
> >>                 reset_page_owner(page, order);
> >>                 page_table_check_free(page, order);
> >>                 pgalloc_tag_sub(page, 1 << order);
> >>
> >>                 /*
> >>                  * The page is isolated and accounted for.
> >>                  * Mark the codetag as empty to avoid accounting error
> >>                  * when the page is freed by unpoison_memory().
> >>                  */
> >>                 clear_page_tag_ref(page);
> >>                 return false;
> >>         }
> >>
> >> Can free_has_hwpoisoned also handle order=3D0 pages? This way, the hwp=
oison-related handling code
> >> can be centralized here.
> >
> > Yes, free_has_hwpoisoned() can handle a 0-order page. I can do this in
> > a separate commit, not folded into this commit, because once we leave
> > free_has_hwpoisoned() to handle the 0-order page, its end state will
> > be refcount=3D=3D1 and HWPoisonTakenOff. This is a behavior change from
> > today's: refcount=3D=3D0 and no HWPoisonTakenOff.
> >
> > The end state matters to unpoison_memory(). Today unpoison_memory()
> > only calls folio_test_clear_hwpoison() as the page's refcount is 0. So
> > after unpoison the page is not freed to buddy. In comparison I think
> > the new end state is better: after handled by free_has_hwpoisoned(),
> > __get_unpoison_page() sees PageHWPoisonTakenOff so unpoison_memory()
> > calls put_page_back_buddy() to free it to buddy.
>
> This sounds like a reasonable adjustment. :)
>
> >
> >>
> >>> +{
> >>> +     unsigned long curr =3D page_to_pfn(page);
> >>> +     unsigned long end_pfn =3D curr + (1UL << order);
> >>> +     unsigned long next;
> >>> +     struct page *hwpoisoned;
> >>> +
> >>> +     while (curr < end_pfn) {
> >>> +             if (!num_hwpoisoned) {
> >>> +                     /* No more HWPoison page in [curr, end_pfn) */
> >>> +                     free_prepared_contig_range(pfn_to_page(curr),
> >>> +                                                end_pfn - curr, fpi_=
flags);
> >>> +                     break;
> >>> +             }
> >>> +
> >>> +             next =3D curr;
> >>> +             while (next < end_pfn && !PageHWPoison(pfn_to_page(next=
)))
> >>> +                     ++next;
> >>> +
> >>> +             if (next !=3D end_pfn) {
> >>
> >> We reach here with num_hwpoisoned !=3D 0. So next can not be equal to =
end_pfn?
> >
> > Yes, we can take the block out of "if (next !=3D end_pfn)" and remove
> > "if (next =3D=3D end_pfn) break" too.
> >
> > One thing I want to add: unpoison_memory() on a page whose refcount is
> > 0 (its ghp =3D=3D 0 path) does TestClearPageHWPoison() without any lock
> > the free path holds. If that races with the free, the scan runs to
> > end_pfn. So I'd like to make it visible by:
> >
> >     if (WARN_ON_ONCE(next =3D=3D end_pfn))
> >         break;
>
> That reminds me of a scenario. Is below race possible?
>
> unpoison_memory            free_has_hwpoisoned
>  get_hwpoison_page          PageHWPoison still holds
>  if (!ghp)
>   folio_test_clear_hwpoison
>                             page_ref_inc(hwpoisoned);
>                             SetPageHWPoisonTakenOff(hwpoisoned);
>
> PageHWPoison would be cleared while folio is still in PageHWPoisonTakenOf=
f state.
> So the folio is leaked. Or am I miss something?

Thanks, Miaohe.

Yeah, I think the race is possible, and the page is leaked: it ends up
with refcount 1 and MAGIC_HWPOISON in page->private, but without
PG_hwpoison, so it is not PageHWPoisonTakenOff and a second unpoison
just says "already unpoisoned".

Before addressing this and your other comments here, a heads-up on
the plan: following David's suggestion [1], I am splitting the actual
fix out of this series, and will send it to you as a new, standalone
series shortly. It keeps the whole high-order folio out of the buddy
allocator if any of its pages is HWPoison, without the freeing part.
The order-0 path in __free_pages_prepare() is left as is.

The "free healthy pages" part of v7 will come back later as a separate
series on top of the new one. I will address your v7 comments there,
when rebasing it.

[1] https://lore.kernel.org/linux-mm/b6e83318-7964-45a5-8fca-5ff9c755d5a3@k=
ernel.org

Thanks,
Jiaqi

>
> Thanks.
> .

