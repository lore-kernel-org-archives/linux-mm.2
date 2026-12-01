Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E8A5606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 00:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=SYt+mmfC
Received: by kanga.kvack.org (Postfix)
	id EE05B6B00EF; Mon, 30 Nov 2026 19:53:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E91BE6B05B1; Mon, 30 Nov 2026 19:53:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA7576B05B2; Mon, 30 Nov 2026 19:53:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E8086B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:53:49 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 157F31A0B71
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:53:49 +0000 (UTC)
X-FDA: 85493591778.19.85432C4
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1F6B22000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:53:46 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=SYt+mmfC;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.219.41 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796086427;
	b=TSzyxvukIvPm0PV/EcSwu8qeY0Kx/Bweb4FqHP1NX4/JtCBrZ3LnGmJd5G9wLSOlVnWDfD
	ECc8begArP086u8Rj3O10AlxufFMSy8serIFJzP7k4MU1+YlPwAv4Poqj0Uf8NK8OtKZcJ
	JIg75MGf3Jt4motZYe4A0C2n828TG9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796086427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x9vWtRUN6wMy6HuMGhWpfFAIB1kQ+VKyiqs7oldfENw=;
	b=Ml6yc08FcfBUclTdg7A8DAM9rCsTTzROP6Xri8FPQg6P6Dbdil7DDJ5aLEbKyLxM/Bwoz4
	AjBld6CpM06b5uQfYhz88r+uWJ61zYPxbxxexOFze1BkKt9jmTFf1EkJfRlgAH3+R6gRO1
	Uq90ZXOXiuTUkVtXtr79dgSExqL5kiw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=SYt+mmfC;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.219.41 as permitted sender) smtp.mailfrom=jgg@ziepe.ca
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso145732276d6.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796086426; x=1796691226; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9vWtRUN6wMy6HuMGhWpfFAIB1kQ+VKyiqs7oldfENw=;
        b=SYt+mmfCel+asPZHqZeKNlv3SLqJfZUbXnt0+9JpN/wvIRKJOuP7pXqBB/ZshGUHQ7
         MkqKUyUTur3i+VOe+EsRAjLtRVCgSBJvMWAcwlYTcSr+4yhmaWpAx0+5CBZMlyYWSVBG
         0ER4V1LH9xIisEzZ4oH8cNG7JJKbO4jhLU6boDcjAChgsrbB3hzmj8i3ZfDck4Bg5Scx
         QDXr2LLlbEwoH02H9zRKVgZTVb+vTdUJWG0oe+3q+clmxPD+JRlEZhi9kxd/CBGp2Nuk
         gxNFaGUZ3tziXnzUFN9ySkxjs20QSDyUDiEQstBghO2NhPl5T4SerL9czjDGJvTrlgf7
         Caew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086426; x=1796691226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9vWtRUN6wMy6HuMGhWpfFAIB1kQ+VKyiqs7oldfENw=;
        b=Uv1H5ZYghVZvNkEtj3YCB65UN35N1PxRMVzH75aB7HetfMvkz+UHrjXEhz+0tGgsnR
         /ZkPxZwsbqZegV/uTBw/ry7jT1pDTZSCg40Jea/ZTiS4EQlL+vqTYkSILs4Q59hW0BdS
         7EGLQt2FtlWTiH+1ec7O5MRG4kZARqHH0W5r4A609nDqd0HREf06YJM13V/+zol7SANm
         ntxfkjaJ589q+PuyOerV3/UtD+h65c0/KihHxiangq6Ht4zfGhfRZ1cd3Sle6qSeuSdW
         D6kcp7lbXieVoezCjfr6IanqFM/m2FeeU27foyyN1KZwVq/Q7EuIz7KGL1FzjIBP5DL+
         xkSg==
X-Forwarded-Encrypted: i=1; AL+hErFs86N7or9y0BGjLefxUG5kn3UrMkRkvvBCDRM8zLkk21bj3PzyrHPn2mQBAyZRIP6wl76oxasutQ==@kvack.org
X-Gm-Message-State: APuU4Z/txoRiYwi9gJTO73bbK/MxKaHwNqH1AwVwy8IW9PhDuD+DQ8E6
	7EZpaHEL0GayQKrfsKj18dJe2/6t/7jlazN2+iRe6KzRYSW1A/J87amzNUZ6VNu3WjA=
X-Gm-Gg: AZFdTZd9rAGgw2E22Cl4LMthzEV1mwTcqizu8Y0RHUR9rg/mjqYOrCMouJJejxjSLq5
	8eztm86mN4NzvqFz3bBeqKtxxKDgqJ2nt/0BzXdaXg3GoyB2oPXc36E/WRZIaJ85l6Tqwg5vQ5E
	WtKGC/UiMf3HNFVdMTc5otToGkWeEUQADtyXl8iy7sXLSgMOn9B6v7Za780YxBcMdK5Gzmc7STO
	QTV22TEoFA583MdiCWtFfmEtsVdz/HgCDIfVTBair5B6F7ppDZbhXey+CnDZAtG+49Lx9+qzmJp
	Uc22MCgMX6NhX4Hel9K2eWmCn9Sm9K6CkcLMQQ326hL/zWYa3lbf+rIcoyHKchgBcTjNWeKssrt
	/OsAu7lLtP+jhhpYpfw6mOjeG6foM0js09dnOrI39Qu3qVFoF29PWHYh8yHjlf1hjAv+PajEetU
	KbLoBsBtJHfX4kfwxxAImCd8cVZif9nAFn80c836fMv2+YByKMD5Lp9ApDltIEjCKADJTvz++G1
	MvWI9Gw/UK60lG0MLspXXTBES+Ob5FGzyflaEptAX36Kp3Zo0zcCbpfSk3wsAe33v2dYAJuZ5rR
	kmGIyQ==
X-Received: by 2002:a05:6214:5541:b0:921:ba34:26fd with SMTP id 6a1803df08f44-921ba3427famr24246556d6.47.1796086426227;
        Mon, 30 Nov 2026 16:53:46 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0c33fsm306499136d6.36.2026.11.30.16.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:53:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYC7s-0000000GuGc-3S2G;
	Mon, 30 Nov 2026 20:53:44 -0400
Date: Mon, 30 Nov 2026 20:53:44 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Hagen Paul Pfeifer <hagen@jauu.net>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/hmm: refuse secretmem VMAs in hmm_range_fault()
Message-ID: <20261201005344.GB1856591@ziepe.ca>
References: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-Stat-Signature: zq9ny1rju8hybu36557pceedshwugip1
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1F6B22000C
X-HE-Tag: 1796086426-448777
X-HE-Meta: U2FsdGVkX1+hZqsnjjybnWz8VD5VX94HJNlfx7kJQhEd07rYgBn+oJ3aRVgY+SOprvjYZjRVi1giTybVeLoy7DukFcM1MErM1oZDpO3O/Gg334Do228ZQ0rI4PgK7YTRkMFF/XFSxFjwPbp2pbkb51Q9cLAE0lAyPtSqdsYsZFdqNnHlUl37azEriRZvnsDAvrBCaiQZTNWx9UjlGRnHb1UvkYQTBFdrceg7Shbp7gi/TTWilkqONkD6Bs9eTl08dfra3uZ7BlObLPZLJ8kEs+kFeFN2MovN/vfptRQezlbYCNaE4/mPoZjQltfM4XQTHeHaLURZ73Px8pLvoaW6oMSOOVYkls4KC+MTANCMM2U4QS+m1IsWHFsE1o3ATOAPRM5TMSq+x4ZhSM8yBwZRorF5b9Owu0AHKs8hEiHafn+Zs37r636F3CbgfHb+q4O2c6pLWxuz30PxBU/waLSz+JNjN8mMELqQ3jYablviAHqU5pSZGWPZGxYvvZTMzPIFGh+olu0SbIbWkJ+oz3LULgZ9c3PVfHyp9Uo2nU4/+k7FOCx2oeS/6Bb7kdC2jX/oro1vq8bVJ9+9Qn0qc6DRq+bcoWQFqYSjY8dFoDGdyKGpJRnfD3KxQm3vQSt2JEPSqMjIhW/OtaVKwGJ2mAzx0Qv+PqHkUvcyzjwb3xvuSgP1p4k/97umn2NlmzqqjfYULuoCnspJoMdNpjwTJ6otAUqhkiObwt9RmnoK2VItHmemEhyhbjy8J1cfBLh7+xSD90jzbSAdR8VfXGElVYWrcmMtt3LOUOqrI0eNrUbu+wQFgdZEKMz7rkjOp3KuxSipqSMD6ei+8iBvg6+M581Y+EUTaGuDWaYYluD5Do30dPpCXfvyhR2jbNrRK59CNwugglJ4dJKKLRcH3zfB9f4jygNb70yXcGKOyTcwYRv2PMR8cYBihzLq/RHHv/HQ8TClxX9fwhKd9ybJIL/zW5f
 OhzvN1kY
 9Tcv843pjbNJaU551/6T+olPmJW1M1g/AJUEjxYIHm1w2NFt30V54MNqefhl39ufO/IuzUasN9nb4iR7Lvv2zjtOeEheMDeqlYwgE8UaycLhPSZjGkYA4LWgwFuSCUCaYVVyUtfvugdkJ1PFoBQMiHHnT2Ner9P4/fjGognOsOGJjMorP/Y6X1D3P4LqbPHO1m084lIAS1aZdcmADlVJ9+M+A0LR0xHZ/SbUtsJxV3kYnw+5dlLw7k1+hxDldHPqFe209/s/s+P4w6dhxXcP/kw+ebeY2t4KGmfPsGenCpkVtWNR/bkOEcOHhoEKXOpDH2JgVhKFYmPSI700qoPBJcKM3kKfLOGMGqkisEEEqu1NcRdMjzhWrlF2dQ0C/NlkVBp3uNSXd5gIH+XB2i328MyjzREhbPEixUctidvSmLZBwqDkUN6roqQ/YbZQa14Ks7h2gEZ3aXDAKJF+Qshfbjjqqydi0AjWgoMxRzey8YUv8NSu5r3yd9HGiIYWn59rgxwOJrN6zaDfiISqkD53gpJjhkmx+VJqxODsaryO0kWmPe5+9+4y4l3icLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 09:47:02AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but hmm_range_fault() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, the rxe ODP code accesses the folios through kmap_local_page()
> when copying data or performing atomic operations on a memory region.
> 
> Let's fix it by refusing secretmem VMAs in hmm_range_fault(), just like
> GUP does.
> 
> This has low urgency, as it requires registering secretmem with a driver
> that uses hmm_range_fault(), such as rxe ODP.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> On top of akpm/mm-unstable.
> ---
>  mm/hmm.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

