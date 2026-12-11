Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EEEC606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=IMukQHwF
Received: by kanga.kvack.org (Postfix)
	id 78FD46B0670; Fri, 11 Dec 2026 02:32:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 766EA6B0671; Fri, 11 Dec 2026 02:32:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A4376B0672; Fri, 11 Dec 2026 02:32:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4B8C66B0670
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:32:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BD1871208B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:32:53 +0000 (UTC)
X-FDA: 85530885426.26.C54A9B8
Received: from mta21.hihonor.com (mta21.hihonor.com [81.70.160.142])
	by imf16.hostedemail.com (Postfix) with ESMTP id 217BF180003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:32:51 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=IMukQHwF;
	spf=pass (imf16.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796974372;
	b=zGsul5csJ/hA/2FJ5IjxxChBExV5tYVPL2neWROmel5/hJqFhkef/+XCCc307uYzg8MURQ
	SHOgOyEco48Thqr1NFFfsfaji6oa0Vtb5rSqYIPrekFInrrYXNDgyG2sOJyF9B4biP/hUo
	o9e/rFbjiFnGUzkaepJRo4t+o0FqyF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796974372;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ukh7isMrkjBjqW/EF2uVAfCGgsn+KyhvHsHcDH/TUCw=;
	b=mLJBPxMlNXdzOUkYI5moeqju2Srdl+BFPBfR/vPT+KX3ZCNejE3b8oAlCh83gKtwqisrGL
	tVHNNhoYdPieQpCcDiSUtOUTjGjj1tMnX+Qu7zr/qtIGUu7lujhELSoOzpimeT8rNFll+S
	FgSOd77k/wjzhusmaIOVRwhn22HwiPk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=IMukQHwF;
	spf=pass (imf16.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=Ukh7isMrkjBjqW/EF2uVAfCGgsn+KyhvHsHcDH/TUCw=;
	b=IMukQHwFR0BDjqimbBGlsdsZCiBt2X+Hvquk2Lz0c/OsDfM5KlDqPn7I+fONfFGbA+/4tYEFl
	mEClSbERdjQV9bX5wYIw9LQ2Z6ld2HucfMXzWvXZV95q2bb5SYKPWWPX2Yh4mVHWgbZ8s4P5o83
	eHHo39qAaAv3RJ0mMJNYVyY=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jm1WM3K6dzYmrSl;
	Fri, 11 Dec 2026 15:32:47 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:32:47 +0800
Received: from honor.com (10.144.5.36) by TA012-1.hihonor.com (10.77.199.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:32:37 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: Ridong Chen <ridong.chen@linux.dev>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He
	<baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao
	<yuzhao@google.com>, <linux-mm@kvack.org>, Ridong Chen
	<chenridong@xiaomi.com>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>
Subject: Re: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
In-Reply-To: <95880337-69a9-47af-afd7-b06bb80bfb56@linux.dev>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-2-ridong.chen@linux.dev>
 <20261127031110.1034854-3-ridong.chen@linux.dev>
 <179695513296.1693072.7105032761120722304@honor.com>
 <95880337-69a9-47af-afd7-b06bb80bfb56@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Date: Fri, 11 Dec 2026 15:32:46 +0800
Message-ID: <179697436667.1765650.960225189218678418@honor.com>
X-ClientProxiedBy: TW002-1.hihonor.com (10.72.0.137) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 217BF180003
X-Rspam-User:
X-Stat-Signature: zwnddj5ppyxrwo3izuc3wethj5r7yak3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796974371-317067
X-HE-Meta: U2FsdGVkX1/YfjFRtgDaaXbuGaMr8+TC4Zd2JhlXezquhdqqrxPLMVE43YW4Nwgu+MglKHq8TSnL1NbFaSq40PbDM7ulpRmOl2DGwJOpyvEn+0P0XuC1R1uEzoqLE7xpsV7nQcHgjf6ldI7/0htCBH37NSlEyUyh4A+BpXE2OufZfcp7WY/2asPgIowfNDMxj62bn/N6BGQo265vQ0r4zrdjGB2nG7esbR1625wh7B8F4edz/q9q871eAx7JRkJqv/dehiBMpbeSwU/2+cHdhtNqLfy6hhKP6hpbsH6OwRvMvAlYQ9ECC1bQcPo1UVJJGemC+3GdOUzJACc12cEwRcIlPnoatOaHBJ6okVicIyl/Hz0NkVWr42rA+WXjIUMDS2fHpIilVzmzztCoOhqHogG8ApubFuBTJ662ncx+FMsqPDTuYFJEKYoQMsn27nZk3LHOvbifZb0+V+oc4Akln5kJBpwGbYKBQ49RxpvCMVgk7lhs16h1pDPNUaZhTaiLw05XsEiQUHoXXX4zYFriPAiO0jozJQKJdRnA2Rwr8pGZoaawWilZAZ2StdKq4DROrRve0/gNycGd5o4GKpF5WRUp6RklZ9kAkiEY1r4mslq09V8H5S+YYFOQM2AvGAOzxmc/8MBAsBkzNWXZDEdUVZc365e6hQlECFNv1+Rfg79OUO3bdGNpyQm3kyP0aWDYMIKls4Uw5iBYYpsjESg3PFrWE5qZOoWrjBMJUP5WUWAwkccn+jBJdQzumn/3O3jvngwZ0QxuGf7Pp/YxbA90JaKqYZJEbzMA5vxEmGXMmWDVVd2vZDGxGNN345UV/Y2oXyac630FXO6BP4q9MW6Ztiq2MebhdRe5WwFOv3FvHqhj5IBMjK43ElsUzncklNgfZut3PsM0SUlQJ568GFQT1FpDBExt76lb7UBEChNmDVT0FJzU1/OX5BouUufPs63kIN3tMy05CRVpumK7X2t
 xLVVWiPl
 NtguIds4n3SIZUD2P82K9gNBUvKflKmsnCvz87FHeLP05OxBaeXanOPUpgVTqXX2BoZPp3nUZmCUnAk8/2HpBmDhDR4LKZuU5vqkntDX6RIZDyGdSuqOzi0rcEAnqopcKP9H1k4ESZ/HMiO7hyji5Id6nI8wcuKUiMck/MY1eBu2fNB7NxlKhUChT3+lm1vQbz7iWbHusCqcWNNQG8nO1p45L/Iqgr3X2yKvw82p6f8zEe0sKG7yR+2lqc9hh9BguN47wTfrzHVpGWQiUJHVkGDBKKbKxU2aUPz8RK2xSfUUznWh2SIoGVxcW3HJx/CbOcgYuRW3/2Zgll21T9I4AnssQlfRZKY7xMHpU5AlShMbUL78h3+48cnWR8gmx0aeNjg6XuPIQE7fdjQtjeLpztltc/MvwOaMWBTSj0E3ikUE6NCBlp/cJt+Ho2ZlCBBhp3LFkfkwSxY+VuwpmE0IfmfDMGPTcokUGP0pGJbzJ00Lwbo4tGD4HDHx+4YI/QT3IlIfkh/PpKym2iEE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Agreed, and thanks for confirming the preconditions.

Andrew has already queued a fix on top of this series, so nothing to
send from my side.

Thanks,
Zicheng

