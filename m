Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2FE4606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBT8l7T9
Received: by kanga.kvack.org (Postfix)
	id 910996B05B8; Sat, 12 Dec 2026 21:23:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E5F96B05B9; Sat, 12 Dec 2026 21:23:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FBCE6B05BA; Sat, 12 Dec 2026 21:23:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 513B56B05B8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:23:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B09A2804D1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:23:27 +0000 (UTC)
X-FDA: 85537363254.19.EF5334F
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf30.hostedemail.com (Postfix) with ESMTP id B893080011
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:23:25 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nBT8l7T9;
	spf=pass (imf30.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128605;
	b=4Sc24F4J8kpuwsQf8WYMnb76L3C0LSg5lAhX/s6bJQ/V4sX2uBem8aJfqtfqiav33hDzY0
	6GlkUi0DAxQGrVZr8SmsGy2gXeVcpFa2SSdv7SHeUIEe0KM3nSRgXCayzD8wlHQtwHkWRT
	q3tu8CNCU8AIsuNogbaRdU2Hst7bZu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=Jo91u3AWkFoAMjt1AQH5kIQbkE/vfZPoBwxCACZX6d8=;
	b=OjI7po+wJGxUley/pcud16i7N+5cXsn2rjERxFTt5FMViEOPIQh1lc+k/8rzjkgJc8ThCY
	p9/d44uDCADCZ15nQqFKVNivDmp3kmZDaoChBanQLDA1VB70SpfbCSDPyIljdYknFps9x3
	7LbIPniXemAybSG49xu9IXAlxbD/xNM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nBT8l7T9;
	spf=pass (imf30.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so1860007eec.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128604; x=1797733404; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jo91u3AWkFoAMjt1AQH5kIQbkE/vfZPoBwxCACZX6d8=;
        b=nBT8l7T94SgHBUo75H6+aXwDBpD/LbHeDDoRcpDi5GyujTqSHxIzAV2m9cEn6TWkQb
         hrHU96NOcQ0oBGSy5ywjpBCVVEMytnVMJzx6ofDnZEE2NtxoHR7YQokvGxu1HEraaE6Y
         /dLhJSATF3O+YWwNolPBjWmwtkxQ6xPZmE3NlCkvOO+j4VTThiJlrlyd81/KtUxvp1d7
         ysZ4FN9ou2tIuQpIGsKnySVrqa5hA+f+J2besBSzsHbd80T2Xpt/sKkwNpdSyZYSDtbg
         wNaup+JMcy8uT5WAH/IgbksUDpmVZ7blwXunVKMAq3jShBSuzskVerKGvVme2WnpnZsv
         C6Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128604; x=1797733404;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jo91u3AWkFoAMjt1AQH5kIQbkE/vfZPoBwxCACZX6d8=;
        b=bbBdBiUeg9JZ/sRC6Y545IoGJaPwAISExjC36js8bKtb0ZmWh8zsVBjB6lkRRU/yez
         FB56hJAqyOSFnL1qzqjMwli7WmJWrLyqCRmvPTRLWDruJ3BFXhv2UtCYDkUu4u8L/s9y
         Lq3nr2OLgMULGMrkkDlh+TDESFBerwpFTM8x1W1qROWddjCnEgaAn34HvZCyeciY954I
         uDly0uuv9NmUPpRKGZKTnhf8OYcHIVwULoyfNWk5XoQ6Y3pPSDwQDGOZekmyiw3rW39n
         5Ul4Lh4lIZ1xenAWKXR0oq8qMGJ3IBH1grxMRRosBr1rvinRbIlFsxRRVZeUnrTWLhNC
         buOA==
X-Forwarded-Encrypted: i=1; AL+hErGdarCgNbdlCYV48wG3Vq6eAHm1+/ZG/cnxZaX0fO9lXgIN5i39u5OcQ5kdXtDPJ6vlAEfPHxIMJA==@kvack.org
X-Gm-Message-State: AB4q+uG9KRZsZDlQtPs4Z955iL/qi+93Ek8j/GT4y10jDcaSAkXPdYHt
	Yg6ggg623wckpWb1ws/Z/cJDV6RgjywQ7uPLsv5uNtG9qJHnCq7rNEYD
X-Gm-Gg: AZFdTZd7/CbZGGPxokqQd77z9vNHvOb8g8sf1icoMxDDUu3gPKYE7dTWEldjcs3p4Aj
	fQg4elrdeYmvT8nDCfIfWCOvCP/rWDghqnEL/FjgO+bQmNoe/vtpIWIUvObgkXHtwBaT8RZ5y5A
	+tQ5GtVNlboWnlQg7qNphRC6iYqm4T1LQcPL05czHx/rURPBqR4bK8kuJmbwfkdA3ewasvYtAYq
	q7Sj6OL5jaQ6tsXjsoZE4V2gtFTDVT+lEPyN+M+6NS8hgCHW3+0EIV22u6a7Htcfltv24ZO5zxY
	MsNbevBWHNhiBjBp6XoMmJbhrlBa4fLNoCefGRxMd+pnKMmmwt5QT8UIMTF2De85VdHShRzruHL
	gwrbLmD6ESQsbJF2s/+CLzWi34cHcOPf9I5+j+Z4eimaDLANYeOQo1oWtTfyBqkgW/7D6jNxCnB
	oQYh671PUC+5NGO95RDZRE7NZX2vrFMlRHdsiRHjdjNiUmIBAeGCXtxEy1JZmOAxOk55Ffa0052
	JeN8pVXvzOWJYCa+Sr6uBC+U1hh94yiSG+weP3pz7KtOhwC6VMYAyS8AZSCA5+YtGP7vSmzxFJh
	6lo+IfZqUEspJrec9J5Sv5NUzxAAehUC2wsahv0Z/POClk3N4A==
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr4425972eec.7.1797128604582;
        Sat, 12 Dec 2026 18:23:24 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm21943237eec.6.2026.12.12.18.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:23:23 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:52:25 +0530
Message-ID: <y09tudge.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-6-songmuchun@bytedance.com>
X-Rspam-User:
X-Rspamd-Queue-Id: B893080011
X-Rspamd-Server: rspam03
X-Stat-Signature: q3z775so8q35y7azpaahctsu9mqce56y
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797128605-202810
X-HE-Meta: U2FsdGVkX19mmMOdAG1lMzt9J1ix07q16stAm51Mxh8HP2cwFIOvpCw+JwUZlwc5NpYlK2K9eHZZ6lijoVCkQ36T4BBYWZsdWRpew8RpyzHE7j9M62SbojVMIfTMhFKBogrPV/liGEBbmiPujNW/GF8Pe3Tp1pIce7rx8sVoXwr3vBvR515Me7BQxWUurWcYgwIZCiSZ3HdzYXKg9SWL0RNNEr+3wf7mprL0b2kizrwiY1/HjHfJN2a+W4Z+hvc8IitRLUjdKb5dGmxSAxHLeb7kN52PgHNqitoVRSef+O4oh0+7ZQ76HkYGpfkn3U8GiEUTeIGlShRsX7uoDXDD42R5T9+K0CS9rhp4euQFjw6Mh9AfGZl87XzvW+43g6SLLX0fKL2xi15SqVqC9WHfaTFFOts01NzlYApJdxmWMsoZSldWOuPjOo0IAnzd8cYUMkgh38ysP9thM9ce7ZdYSYdaH2vk/jmd+LlDsQ2SQ6eQung0+I/wxBkj52Zwg5TZBnG0xVYhstElerqmhd5/Hc1nugy3NJ/fKZSRTmZMofx4HHJxaXxfrz3kNCjJ/jrSLoBXd7ZyJWtB8jdlFS7PSpcFkJQGa9BTDgwVJNx1U+6zXErUvM4MEPmgx3g6FPOGiu9tTtFjuwoklm71KqOdQLuURbwK3kCHeKHZmVHSa6LkjUuAlQJfQieSc/WgwISBLH8ZwSgncru0cNI+38BUorH5Smw2k22rxXqbMbSJQ6s55DIa66SBpAi+3L/9ZMwFNFb9FP5WMH6q0i8Xpjr2DUlbKaS42rZAkSuq0Lzc8BVMGe1eTaBegB0gMn5mBBzw5MjIrZGuewL+R/n0mWjkzhhp+zl9gjx2wqQE4h2/yPr62WEyHuH8LdntJefNyAjRonkwKbVdVgN3j4qsToE9CE4YYfB+BNPySAtRkS1D62DH0BQmtX4Rt5eMQWz4I2dw3VYHQkyYyKYYBzxalLJ
 +khshi/g
 J3ExJdb0dLQFOgU0T8Mxha9dhTyHBOmn9abjIfs8KoeZzkvDLB2tmwQVs/IZehrfyNqHkyq+L7DuD0ZAXTKvGej2aNTUk4WQnrOmBLEchmsvlsJIq7VbQvo8nx50MvLA2bKxkA1RDkbLETmoPqTkMLsomZdCCwzEAotpkXyoXlDEzWCoGhlpE2yH6MEmbo8ZcA1RIBffxB4bopEK+AYb9pRslqUEa0IseKC5bMzpL4NJOJ7wpxBU/mI4aAHW3oZi2h4L03fsYQ2G1TbPqXgcN1h6ru/KON0b6zx+gpom+KJTJ4Pv2RJfobkN2LxP/rYhH0sW7nDDf+O4te33CjTkc8jSMVTESIhN6JrV6gc0MOwzx4crjCwpPHHhaxSuf+kxZ2PnqnHjM2fIBJzJeiuNwXCUtOmuRNSVBYSGljxpb7tBGpX1oCPSG+9/mOi/EtwzFPmZR0ayKq8ojzIpKTraZMEFFgb1s29Bw4qyXw10WpDxYJLmvJH1Hy+YrYMhrTnxSPN7gk0ZBMtiJoci1QpA93lF6/zIYqPVNj7vMNHYhxX42pHaYrnEwiA9zpXQ8gMNvoGkjGlUDg7hIvQZcEq7W0UqtnpfCP8EDZg6GjSPtdgTvorQKg63tY9JQrU3BSxl6l59/ctjjZte9pENI37rW5sUnKC9uYBBohgtmiLA/UX21EMeyy964z2KlT7BE+z/xxNrQPutBd2Q3X53u/Tz56NtZSxUk+GqQCYRA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> PowerPC radix vmemmap population has private implementations of
> vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
> helpers in mm/sparse-vmemmap.c.
>
> Remove the radix-specific overrides so the common helpers are used
> instead, along with the per-PTE ptesync in
> radix__vmemmap_pte_populate(). Since commit 4edd70ee6a7d
> ("mm/sparse-vmemmap: flush_cache_vmap() after hotplugging vmemmap"),
> the generic sparse vmemmap code calls flush_cache_vmap() after vmemmap
> population. On PowerPC, that provides the necessary ptesync.

Sure. Make sense.

>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Note the removal of the per-PTE ptesync in the commit message
>   (suggested by Lance Yang)
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
>  1 file changed, 26 deletions(-)

LGTM. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

