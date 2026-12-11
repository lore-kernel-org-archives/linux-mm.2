Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7073606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Uc5NHT7V
Received: by kanga.kvack.org (Postfix)
	id C7FD16B0675; Fri, 11 Dec 2026 02:38:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2F666B0677; Fri, 11 Dec 2026 02:38:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1D846B0678; Fri, 11 Dec 2026 02:38:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 492E66B0675
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:38:29 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D8046408E8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:38:28 +0000 (UTC)
X-FDA: 85530899496.28.DF1BA64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 1B9F140009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:38:26 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Uc5NHT7V;
	dmarc=none;
	spf=pass (imf11.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796974707;
	b=4L88mRO8ZxPsfZBTS8qHeqWTNfLrafUEIGII8WApipOvJGRAIJcmbqazaBD4FqPC66K98Y
	69vIpq8v48xq2uaqmE0g0LOWg/Qpg5gXc7EGZZw5zVAaoksSUTwmSIBrpwTrcYaL3kTFsh
	4P/KfgZis7Zc0TLKHt4uGsX7x8KC0M4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796974707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I053qOC8eqVt2d8WWvxQwbTfkEBuT9c8mEFC7TDod1w=;
	b=o44ZiuUpRuSv3XozgEYbNYKPERORPERMUwyFrt2ditFhzCYcILUqAkcdBRAY9OhvPdOzbv
	kO4wK1TFDvrj9+tpsDhdm+BHsL+e+7ESpbPVU2w3v7DoQ7lastApiWutODi7JmLlRyKnM5
	OFtgwFuDKWZzKuOQ/yEcQ3S0zPCEFqc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Uc5NHT7V;
	dmarc=none;
	spf=pass (imf11.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E37B4085A;
	Fri, 11 Dec 2026 07:38:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A612C1F0092B;
	Fri, 11 Dec 2026 07:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796974706;
	bh=I053qOC8eqVt2d8WWvxQwbTfkEBuT9c8mEFC7TDod1w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Uc5NHT7VyYRgcU2ewQ/jbuydxVAE09ZHxbkLuw4/jwoIqHgAJO8NpUatLK+6wQZNw
	 cs6GDUCQLEXynCRd1AUrkNi+6xfb+9qP+OZWG/KrKRGWoeA9NkD3D74D1xWdm311EN
	 V+SgPsiPg+xfBHCZlqGYIYukRvhYFd1YqQk3fYxI=
Date: Thu, 10 Dec 2026 23:38:25 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Zicheng Wang <wangzicheng@honor.com>
Cc: Ridong Chen <ridong.chen@linux.dev>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>,
 "Shakeel Butt" <shakeel.butt@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
 <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 <linux-mm@kvack.org>, Ridong Chen <chenridong@xiaomi.com>, Ji Zhang
 <zhangji1@honor.com>, Tao Wang <tao.wangtao@honor.com>
Subject: Re: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
Message-Id: <20261210233825.5f4a420baa118aaba1755dfd@linux-foundation.org>
In-Reply-To: <179697436667.1765650.960225189218678418@honor.com>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
	<20261127031110.1034854-2-ridong.chen@linux.dev>
	<20261127031110.1034854-3-ridong.chen@linux.dev>
	<179695513296.1693072.7105032761120722304@honor.com>
	<95880337-69a9-47af-afd7-b06bb80bfb56@linux.dev>
	<179697436667.1765650.960225189218678418@honor.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1B9F140009
X-Stat-Signature: 9cxghscmfnp1usstr7yxrudkebat7oqx
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796974706-959608
X-HE-Meta: U2FsdGVkX1/P0Dw7zGM+uV3lAJquc1riWgRJdpEMRIP1O+iXMni6aQcg8RYbkKXoHFPfDtlVsfigy8XSPMDBCCbIz0ykBN7UWPmUYnBsgkl8LD5L9JK6kzIBwLf6kV0ev7fnG03EMP3FSFFZTGMZSwZ4Cgu/ubW0X7hkC2lJIVZqWeHR0T4Oys53iN4PiZIxKvvFzWe/4kewXYiureQp5DwTGWLQath7ThpyQ/NXzctIrQnptQHOosvDqsVic7JtV4whaUp+Mz6dtD1Dc4Vs8sCJdyzXxOpTbeYip25YGxhuxzrhwXbv46CWFomx4j2+9AkqKZAqQEpb/2SQ8n5L9u/jsiERNanbpSeNUruerVxgmBS4E+KldH0UL/QwmCGfyy8aOhd8A48I0goUkh9TPN97L2/0bZbKM4WLuB57EMnrvqNEUSpqDeTDGwuJ/y30jJ5ep/XXTBzoJtF9Yl7iG/xk8r3pRGVxKt12z7pcKdONaX4ZqoKF71T+tNtEv45A6FnsXfcYCpee0nV6Z6jzwQZh2gmJCIt5REt3TbvoDrO7E+64phZr7U/k7fE8PgR8GLzUwz4f0+sIGeWZHiBUyefDOjEUQ1px2IQ2zjanwi9qm33lgJ9lRZd0DxiojrkWPUaDbIZqxx88UEdFb5/HkvH25lAy7efi8UHLrJyZAxZUHVoOh5/0+IglnvD3yIzVDDmZ1hmpWhh307a65YLOLL1HI9pM/fSUiWD03bPfeqqopgYwwDNRAEAihYziDvMJBqXtK+95A/jn861/EwDtuVhiEPTZ1hvu1h7Av8h/soi6m8nx7MI98lFmpJbeAFt495CPd04W6AyHOhXk5I1zBgubSsvirB0z42DvjH7POtNk4UI+hNsq1cxBSkk9CmQzFFY8qUTVInFsZU8qXfcWSiAI9rt/nKKGzaMLlI0n01YPz1DzFGwH7PGoEpU0wtsvvxfGmBWOi2thf04kiAz
 SATVNnqi
 wkHAgcGGxsbXkE1ov5rLEQkSuUYFx52YdA8Q9Wdo+b5Frr97u3qOWXMjEsbe5/Ol8IlB+wUYgidI5g+n9SzhdLo2xUF4PQN/zVM206yIyM6UsFYmRQaFrAFdZbjm/a3BnEfa4jtshm4FAqX6JJhU3rpQS1WjmD15wrhvHXAvVaPU1L3KGRZx3yfFo6d9Nwix5D1KYWj7VOEtcIG5Px72Xb+roHXH24xFVf5xJIzYDGrzB81vkgwo8aeWdzluBYeWhDX6CTK9Dy7zELNAsCs0fRW9G04P/1Q3NmOP82HKp9tTaKUOMCqvi60LW/NtUJNegkCp8NSoXk9t3GvtFnLyXf03VfPZugz4ruLPd+t3aqQg6k9vJDhVke8xaDDi2chQVJtlV0WLbh3kR4rC5UYdS2LfxpWT0R36H5Nl9n2Ei+NMLBIR/P6RcIalcybudLyAIV3Q4GEKTzWH6+yDHU9ROBIWRFXa/YMESF4gE+ojaHQ/gwmCWPohJO9stROYGcwHgibDHyW1CXWVwjKw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 15:32:46 +0800 Zicheng Wang <wangzicheng@honor.com> wrote:

> Agreed, and thanks for confirming the preconditions.
> 
> Andrew has already queued a fix on top of this series, so nothing to
> send from my side.

Actually I haven't.  I did so for testing purposes (and I let an email
leak out, sorry) but I wasn't able to measure any change either way so
I let it go.

