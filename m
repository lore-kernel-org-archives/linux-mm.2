Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61B4D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADap3rgZ
Received: by kanga.kvack.org (Postfix)
	id 7AD8E6B05B8; Tue,  1 Dec 2026 05:50:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7847B6B05B9; Tue,  1 Dec 2026 05:50:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C10C6B05BA; Tue,  1 Dec 2026 05:50:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E0326B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:50:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3BC16140DD4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:50:51 +0000 (UTC)
X-FDA: 85495096302.03.1798E66
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id A06A418000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:50:49 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ADap3rgZ;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796122249;
	b=U4nX+JRJXX/BNOizE/MBc06pt6VJiRgJ5EPGaMzl+o4Xc2aepHL1EBQRImNeDEa4tbivTF
	hJUbNhJ63d4qIgSduwJIgvN4MsiwbcTwQjnHIu2L026pA1KrkqgNLCoAKc3YLec6X04awc
	I7ct6UfJRCldtsyf1GhsKoXlUw+GEdI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796122249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wPYbguI3jZPjAO4HQJ3wvdwsflQVCrxLK6IUq2RyYq8=;
	b=4HsCy9oB0LgVCjetmbEK4YenwcuNKmabvlaw48PP4RhIqSy9mx+9H9a7VRa0hR37molp8N
	UNIl7R2xlv/0qdSBzyGycmqf8X4+ej4itWhwLWPTvspsFWerKWZjVpl8UknWZDZuhytz62
	hwQ1tz5yKRQZmWdxwMPou/GHVu/E8GE=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ADap3rgZ;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB90B40BA6;
	Tue,  1 Dec 2026 10:50:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BB561F00898;
	Tue,  1 Dec 2026 10:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122248;
	bh=wPYbguI3jZPjAO4HQJ3wvdwsflQVCrxLK6IUq2RyYq8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ADap3rgZaHN1KH+EB/nSW/MMLPUGwWyP0RqAvmEMGjOmnmBCFExjZBXu7PDbhqhJE
	 T7vnABVyVf8pvt5loeAbgxdE4QZ0Wrdz+2QkDKE4JjUXuhvjr6kMrNV3vdc0H4yrFu
	 yjpy4oSQuF56XwjK5am5ZO1HVywwp4qvMt9rwpdOqw0fPiaesmyfj52r0cVNsXpXgz
	 k8vliDXO2rkksbLa5yKapio3IGyvmYZRh7+VED3AW4B1dVV9dAjdZhUOK8lxNbOoki
	 vTblVjT0bRV28x+ED4FHr2B2KkVc0SIg0VkEyaYkAaQccGs7kpDKuA3826VH/+EOtx
	 upHAwH2ehWjrQ==
Date: Tue, 1 Dec 2026 10:50:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Andrew Morton <akpm@linux-foundation.org>, David Rheinsberg <david@readahead.eu>, 
	Hugh Dickins <hughd@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: codalist@coda.cs.cmu.edu, linux-mm@kvack.org, 
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <aw6mQyI1XWAuPHG_@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A06A418000F
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: hy5w3ju6ctbkf8esz3xzdxo4tsxf9rre
X-HE-Tag: 1796122249-852843
X-HE-Meta: U2FsdGVkX19PcBhjPMzk6Hbv+YKa/iG80rJxyiHpKG99U3VpyG1XJdzg59quusymzcGlA5EHfOtloS+LF2SuEIIC05bux9mNtWF4KgKk+SR1DPS/acDxRKrrF5RoahkNV4hA3c+2NK9mL+rec0DpZR4GuHoYZ8+6/6Qgazee/MdSE9I4iFWSKHCtMonazU2GH+BLerVItMFT3q+/4xusPJTAmJr3HzSK0Zy7WGoE8X097staVgHV+b2DHq8X+SEnPiB1dn5HtlVLVyuelnkf31iN8H7tppaCLg2Iks4tccTH5q1gzYem8sH9YGxyiqkf1NKXsXQT+zrd7LHclbUIYFYKtiSTY2b4hQ6oaVLomUph4qv35QRYcMgjA9cLqJPZm3E8/d1vaotUwpH1FeAeSCgjy7F1vKjOgNpGMsKFrq2paJN9R8mFcH65uzucOKbEc8YR12xFsQsCgF1cRtvqJOGNvJFxli3mtaFvT7u4sXYoWcdQLR+veL0BPQhv+Srf5NrVP2dp5omc8caJGcZVBNh8OT57xBxDPwc/cn0x/lKlpqSj3mUD5INXMqJ1gzXgyEcaAkmnWZZRzKBw7og9ilZMoHNYE0ImgYyhLqpeRyQhrvJdWU7wA1qvxg6ARfZzWTUOB3UTuzoZyNadC7zkQwDz6zBZAaMGOGwNpfKpVv/IVrLNbKoroVTHQYNL9M9Nbt/VK3ja87Yy22Ys8xSACGIWhfp1uFlTgLWV/gOlrNIK4A9ArASCCh+tms4AKUpom6pLM5x21Et2XqBhQuVYHlU7I8BefnTkzZ3ZEIZLiOYXY7g7VLNVpZ/pI7oc6ULcR0T9rf5G6BzQxcIRnF+FjyQoy8NDZ9d6LES3zGP3DDXC6ytxN/GTcNnuAtJ9x6vkKkT9bFnGlqOztD1fU4AsVvLr+WphMj7/AJLv3MZskym7ESnZgIdp7KnAhEQRRu28IrcjXZQSXgYuPezdrHj
 SP0k60zw
 82AXpff4j1eDMJtbN6zGf9hVaJW/oBRDNS7ap4CzzStDWeNQlY0JRBpkeJr6LIlxjUAfDFBSIKcOxmZiMyylQ2ImWswg7Yab7YTJlGyt0I0p9YFo1czu1JhIZH6GSG7bR8279AXWkzvzdIY/O8CdVojr+XI6TYA/nH9bIZimVKnqKto9jOPiHdiSzKiHvWNYKswSWkXTvMDmdbOvzUTcfVwT/lmz80qt0ym0f0bbzFos5jkqSbthWNt8XW8o7RhOZGE+NSkBgKBSy2StvdPkLZGqY3FP/GOMeoX+3YV+G15J4Az+PupNUn++wGhLKdN0+ZLgzdd5nE0XvRPnU7yaKNFAWe2DXzgf0r1zbDm5LhT4UuCAyIbeddP2FnjEPfIP6PF1KJAdiWxVys0I8nOomF9mz21sj3dAdJLlzQc3q+nGy8wD0GdzFCdq5NOhtiCyfNOtMIaDM1+mwexfn1ijAcspzYrRcdy18Y9js1fK0RhfLi1HscCOUMRjPOiT/itQ61n8TZA9VsMR6jQN1qVzHGtJF6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jan - can I leave this patch with you to figure out and either take through your
tree or if you feel an alternative solution is better to handle yourself?

We can take the remaining 3/4 in mm.

Thanks!

--
Cheers, Lorenzo

