Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6A32606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wKniuWJr
Received: by kanga.kvack.org (Postfix)
	id CAA9B6B0613; Wed,  2 Dec 2026 13:04:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C82706B0615; Wed,  2 Dec 2026 13:04:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBF6D6B061C; Wed,  2 Dec 2026 13:04:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 95BBC6B0613
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:04:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 185DF1C3BCB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:04:29 +0000 (UTC)
X-FDA: 85499817858.24.C749FCA
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	by imf08.hostedemail.com (Postfix) with ESMTP id D7EE316000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:04:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wKniuWJr;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.140 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796234667;
	b=SZOLq5R6RxF9/QqIAmYwIq8KgEEMHVXDiup6ut2KyA6vyg7e1Ezm+RlJM9VtnRp1/ZM/3t
	i8QigVCpaE0je8B4oQ3UTk222fY/6C+NId6xMHfg5DTbvxefxiUipu1e2UeofUqTToIYwT
	LLBd2YQCIpzRiXAAqdSLz0xK2syqMI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796234667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XYueRIT3TIVnADbfsUlUCmPTa29ZEnCW9StP2LMtbz8=;
	b=aJ5ayuzjBjVMr9MncBJJzp6tFJaXqr7M5rvf1DSKLIZIj8YVmRHI1TYjN2kVW7MFnLjZPn
	IIpGlO88SDRWx9m0haIoWsLB9VvF2x7RVgKUDJgv+xOA5Oq2Xd4s+J9iFe9T32xWQYJoy2
	WQbUm1k+SjJOZsrnOxGZNIavp6XYVCI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wKniuWJr;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.140 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=XYueRIT3TIVnADbfsUlUCmPTa29ZEnCW9StP2LMtbz8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796234665; v=1; x=1796839465;
 b=wKniuWJrorelA2Vpk5SH+/vxvbJI0z5AFNiQpkC2sQnzCrZeNd1jW8NAolfJd/3Bb+w1YTqc
 B/1wZG2goUw7l7082tGvzxbf80sMBfvXuk0X1OVVcf0w3uXyHrI/pOUwNfrd3fI5XCs3WxVlYyY
 q3wCOkTNfFAV7B7yJy2KQQmY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2346007e821d0d4f;
	Wed, 02 Dec 2026 18:04:25 +0000
X-Mizu-Trace-ID: 2346007e821d0d4f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 10:04:20 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
Message-ID: <axBclzdTGie9Szz2@linux.dev>
References: <20261202102818.1317130-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202102818.1317130-1-alex@ghiti.fr>
X-Stat-Signature: zpn9bjsq53qui4nqa6m536etzhti48bg
X-Rspamd-Queue-Id: D7EE316000F
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796234666-473471
X-HE-Meta: U2FsdGVkX18/kbktWj5XtSyann9y0TmYruY3yGojyzU9w+BXZsksyBV+QPc6GYM3eyAcHFzEUwZGXnMQnIOo8t1X/fdz2mw+PRoDjShqVd2QzJacJvsh8O7yzDZIgSHxUBpx4hVmGekyGBfe3LKe07AVHkTytkBX7WgNuzorvNSA4DwtKdS9wbGGZZDqYIBMICuuC3jXCmVpp5dBUC55PUAbTP8sJ22Fxs7CIoRbd9dGpv3hYxpEPYAmg7bu8EfG3uiwA1hstFJqpbwO4KxqbYxbkPfKnFtWfCQ3cw9tykm1+Ybu71lm/2QsQoFWJjYmZ2p7Lspmxrwk38iZCHBH9LCkbT0adPd80PEkYtnEhgmJlE6isuVa5v12N+ARmuwmeyIrhmyPG76hrRxQjo3G6XpMleqYmwS/IO+nFBeBXtWp37zwsXDVFV6CJiZJtfekTj7dsFQciEdOxrQGnl0pQTCyXildMiyKdr0HkuQllrsmr15iMymEPyHKEAx6Bs9wD1BKmxqlPqERSCNNyn8LoVAhxL664JscEFXkFuxns5toV2rnoARNFfMaWD/qnhtFuYYFWPumPSv+NAqsCxLQ+W11CPIxgdD8Hf69HG5Qgaic3JVOENkuybbcUpgCcHfbwT0yT73LIc1y8c113X5LHLYFRIFLYbslc1VsfZqBehzl6/C7nyLd6dSK25Z0HgfWT38ErfV+hWBQK/g+4IHfEVlJzRhP/xQ8Gk1W8gJ1FLuhBOm5I+mVSOOoCMiXWjNUjt45O8YcWkNEh7O9Ka2MF1N4MiXLy+YJ0MOVUQfTf9mI5EeZ+Ihou4eOLsEfrwMUYV0A7s0JICdzyxwuTWlCJTMn/V5SRFqz4jSv6wjT9KBL7md6St50yRvvMzTbL9nFM7GUJQ64CfwNJGekNXBK+0B7q8FSonkT62e1hBxaa5stxb5MqGvDJ3hJ/bcdlMZ0pkibaG653GnhEVuuV97
 oirhNYlR
 ZMiDpPVdS0XZV02LJGwxoTBeWjVhkg0sCIMpD6KGJlKMuo/rRZhqPqk4rEPC008GCbs5yqLfzGDdPI7hSkgVIiX0bVLxBNPv3z2g08ek5YuUQOqsebprsa8s+FDnqvKEoaPE1RGGT04Koa6fEPH+gbayJwt3VndgOda/T27/ZvrP0SsB/tJXi2LW+i4n8fU3SyiHEVTmw9WXVriDxV2Iuox9IIgR6s16i+munWJUUKpwp0V1rCknMVcpr3F3HLKh9MN6O5znL2ExfowDI4kxHp6FO12jKeNSZDYcCKG0l0pd4yZqVSR1dCIoS+5Hxh3D0nCs+JKaLR+SXfMK9tmqT4t/j+SQQ6gMPfJh/5EdsXJmVrwOkWr7uwI6HvcDLf0BEnlNor+rt2sJZ/0aVmxJ6LgW3shdgDBc6im+EHIxCDHvV1OGgS3NLPD42QmpvIOWzr+R/OKB0WhxOjdpUulcTkY1DIxOqJ4lwHxpq9LJ5AiBOllq0YsiMdFD3vxxqAXcgxQgpEYyQTMkc8Q614nDZgdrALDG148pVHUDGwvIB7+Wttw1/PhXjpSolWu+4W2XYeU+NHbCWDYgf3JY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> stays allocated and charged as a whole, now partially mapped, until the
> deferred split shrinker splits it under memory pressure. Until then the
> process has lost the PMD mapping, and the TLB reach that comes with it, for
> no memory benefit.

Isn't the actual problem higher and unexpected memory usage? Application or the
malloc implementations do madvise(MADV_DONTNEED) to release memory and expect at
least decrease in RSS. Why not fix the cgroup memory usage as well by
synchronously break the THP as well. See
https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.com/


