Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECC6F606A692
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPhK5oUN
Received: by kanga.kvack.org (Postfix)
	id 05A586B06B9; Fri, 11 Dec 2026 04:51:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00B096B06BB; Fri, 11 Dec 2026 04:51:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3BB86B06BC; Fri, 11 Dec 2026 04:51:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BB5996B06B9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:51:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1433D1C4025
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:51:02 +0000 (UTC)
X-FDA: 85531233564.29.7755602
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1A7D8A000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:50:59 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kPhK5oUN;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982660;
	b=fXWntnDmurk0uhvxcwLsusHi4IeZpzZSnWNbB0MotdG81A4c9BupKXQHK5ZOo1KKrvDFAk
	JwvVUBiT6C3Q7P8Ms0+nN0AxsDbB3mizGowSXCpWs2Q1Yzjhc6hedhC4lvZzVN5xW5rE/z
	DrjJcG/zVOTK3QdIngzZxh722hpM/aA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6OQFJwVnN0q1JhD3nSXM6HhErgTu/YRs9AQ2bZk0T0g=;
	b=KM//gb6baro2/V5uqaisRvWr09ZnQCK2lVyTRaYNJmonQkTSTzHaBPPtist1n9NX8S0jrX
	bXEp+6cnJKjdPzKuhGXxsa90QlC+QonIVHkNayQgHuaEAnp1aUeL+F5/1KKiO/hRWEpyK/
	Wn4A22oc95yIPx1i3CcRKBPyb7gl+GE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kPhK5oUN;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5330895e9.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982659; x=1797587459; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OQFJwVnN0q1JhD3nSXM6HhErgTu/YRs9AQ2bZk0T0g=;
        b=kPhK5oUNRwj3aMsCZDk/U1zjC6s1r7p/X9d9egdZO3Hx8Gh7aYlzjK1Q9f6GNtnsTX
         VadZiBe9iWKiPJS5Pm1p81TxSowJBMARpS/jKpjHsxGHGZ7OTYS+4+/Y1+x9iJ1cQEl3
         xzfZ8+o5D5jqhTUynx4augL4G5vh7nfT+glaleI2P8h926Kj6b6ylANDPxshES3pAMUn
         1XEeRotkA1bcx7WHRz7JOZTd7CmD/IlrZiUrOmFGvNYlz+lJnydoTF8jhmDyG5EnHkA+
         elS2oXfwQuL8FHfJs5dMmap12RkO1ygzFIqJjqLN1YumDjY8YI/ZXVpVQwCxtiqLYmtz
         DAQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982659; x=1797587459;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OQFJwVnN0q1JhD3nSXM6HhErgTu/YRs9AQ2bZk0T0g=;
        b=M7Xc3fakFKZMRmVs60L+f9vyeBWaIb5qKuJ+/rBMqe020Y2xx39Zbo4yarBScUN7+I
         h2arFaU38+R2jt0fvMhFcR2P14ISGdCR+OGt5xknShJRxKfgdVDoEpe5rdt847v8w4yM
         S37R+JlNrPMxH3QfmWQn2b/gnjzucgVLD7dz4vpxPwUMfRNm+Es9vFdhwY4wgP0vM6CN
         hPmlLSkru3AOg6ttm6PCnkMFtMFyazH3vWN4eBs55CtdryS0OWnw25+roRpVZqKijmgp
         ksd46C5nOrGXrykF12H7lnoPLlk+8mFoiVcZ3l+BGwiBAeWCahtAOOqfOYazjvnhQyJk
         QEeA==
X-Forwarded-Encrypted: i=1; AL+hErHbFYrQ+m6AGIgKX7j4cSE9A0X2eNu3zkzadUUb4IOReF+oorOm+CnUCN/O0n5dR8EazciUfHjJwQ==@kvack.org
X-Gm-Message-State: APuU4Z+Ag19XwOXpLhawxk6lkJIlY7/Kw0eSVY5iJh1phdhmVCGPduE8
	DviTJv2W2QVTTRrvnCwQ8e9h14h4+GMUVy4Dw+GMMcRMW10AgQfSM7nA
X-Gm-Gg: AZFdTZd/ZU7YDRUfZRYuqN2gTGgztOaE3QZDmAaaWi/ctJfFVL9rF4u839kUU/QMRGL
	lep7LYXq4T0VCk152lSJ2b1j7T4LFbyVVdkOugQEneDdIIKE76rOnGwJu4QGkeWo6o3wHCaJuzF
	/j8RVIs/UAiI4AGy43GQaEoCsmLfi2DV+Max7VaP88mQE/gBCf1B9EMgCxKaI7fDuCzsepJ9ZpD
	N3B8X8Qb7rAoipWGxY/v9L+T3QX/P3XKgqYXxhhlNTZHwpyQkTZomC2g/pnKdKKSRPd4J6Ubvkl
	PgLvsrqn+/fXT6ib/W++tlKxFa6yNcMLgoVFyMa+oQJpk9xCXT3vewS5kb21iu741fUPbO5Q/0Q
	c4xnfU+lMQGcTEWinMYEYoko2boSJWqBkS98+dhWbPLaNf929pnmAiw0sxbowy84sp8KtVsojkg
	7xgnwRZdmRMWxTbu/VnoLjDOENycpr47XcYHbiBdym0nLmn/jUvclSIcfzdYA9c2MDxEQA6UWOI
	MHVQqJ5bAbYlrhHL6RF7pheNPh1es8rotYdj3Yq3oqgvtRw/LfzofuNRuCd8Uj6rLEDz8wkfC8g
	fgJFcUg9f/De1bboLw2iPorqk0X6dVAFZ/H1g8SNyLH7h2OoYOEeXJofEU2vP17+kzTJl0cBBZ7
	1MQ==
X-Received: by 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr36683635e9.29.1796982658642;
        Fri, 11 Dec 2026 01:50:58 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm30596425e9.3.2026.12.11.01.50.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:50:58 -0800 (PST)
Message-ID: <0aeba89a-811a-4eff-8ede-1589af6adabe@gmail.com>
Date: Fri, 11 Dec 2026 10:50:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] selftests/mm: add a test for populating a page
 that cannot be read
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-4-e895230d07d5@arm.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-4-e895230d07d5@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1A7D8A000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 5kmi65dmzhkgixw5rnqscts9q3khgtam
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796982659-5357
X-HE-Meta: U2FsdGVkX1+gNzKNfB19eOw8QpS2r+QpQfNn/0mdONSl29xlK9s7oE4n/obcX80nh9d522vUwO88q3xQKziWD0qn4Dt6+ijjttd0zj+ec7maw2xlXzrorZJEvqnF3EnFmIcnLoznuRAi64QlcjV4O8gczyDgkxx2eoDKpnzunG4R2b29BfAe6QGhdTmQSIfM9scGthum6stQTkisJA6muNT++aLlWi+Y1hrFuKhZuYid/9L+pCHr7R5SIEm59xLAHwRvBCF82025Q7rkg39uJPmZ4zdTbNgrq/izgLMA3a2Rn4MNsH1Orcege32XQYSPyrsJFZ2gwgHuOkOf/Z6SAf60EDkoSyMsLZ2SeVlK8oLg8oNURHbxKmJkoY28G7AeSAsfRlqf697QLjlCgCQGpxSA5Tb1uldVb93IyA24deMOWFEYe4wmcPsR0ejtD4tyEWCYWR+CZ8dYBGSGJzCH2Srgz3BkDs/t/0B6SX/CWAmylcqmyvkL1g1duoFcDCDpJVXpmYsnsW1ncF/IQ1s2+e2rovPdxEFoD7qC3n1G1tWR8aiVrFlTjbmYYO03pEsA7l9uQWWsPcFrKps52nN86hTWqyB+gxFzxWtAi1sHrN3LcgJ9YmAnWNThkwVWsK5azS+UyxQM3HnUWLAgC+f9CogwJbjL07KMvSfVVUsUYv/fDcPjmTThBDBxzoGbsDWGfihLUnT6cAYwUOz5Z9G5RFj0s6cVA7AXDAej2nyFY9vge60afBvQ0LU+K/jQ3hcdLXaZByMF4LyrVdVMLfD3wjbzIUgjJRjv1RwvJpj4mQtpMMI2aVc/VbDPpRUldUWhet+YMmwfK6r9Q90j+bAiihYJdvMCHPHaB/6rAOK7DAMRAA+5HYwSRQqclmBw2pshQ3R79QgrKozHnbbqyHmrR/aV3ouU7iOmRKrCYjmF+BwPmFDu/LZpYCaQlf/4nhLfaJfdGHCmNmdxo2EdO4A
 48tomjSF
 1HwTmt+KdBSpYTw62UUx3RSBQaA42ptjT1StXz82aMuoMA0wpjw7PWUTZRB/xiRpKzEWoouiPrX+ExTdyqWH6Sg54wpCVwhOp5Wj4u9dwElDC/8NYIyYSzYSYlNkegn+7UP4Lu26KyATJeKjXCZ5LyAFooWkWa4PFO7CFIBT2/s/QGLhVl7/byUmx+WCdR7rFj+plbE4rkOMnUPA/YEsbS3+0Tc8lG8ySIGae7eFz1lD6U4Os/ij167mVmT92NOS3T+FlYKOqB/pIQWvglpjW0bpK7NYLIWkGI40U79QPHfLw1Z/E0bn0dPygcGNHY1sVk0CZ/t9CvloBhhaCX8ig0fJSpx4o04DCJpSMAozEF1wr0DvPf3r7qPOCF1H60L9f/UT8A5JM89lz4n11U2dg3KmaR8L6EhCRXrkzkLduayTBxDKmi4EhiksfY2BiBo3auTffG+qlisGak1PixVRBSpF3vVayMwELaFeDpudk6UV53Iccp532aLeRgMooWcl8JHKp81ZCaXeg5nvfJoYZTKyTg/0IdzYL2zhxmHOiaoJOOBnEj4BwlFnRqp69WZWbEomkpv/RpM8GkPzKHYnXkQI2j98+nTexoLeiMLk5Qokw8vGUB2lEd1yxDkyQui8QdOVMyxCpWUJO+MyVIolnx4yqD2Iab4VqJ4EvjE15/nTZ7IigljLIwIY2GPuvkk9o8xEBRWo23K86nXsjiFLuap7rQg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> From: Harrison Crosse <harrison@crosse.dev>
> 
> Add populate_eio, which serves a FUSE file system from the test itself
> on /dev/fuse, without libfuse. Its one file has a page whose reads
> always fail with -EIO. FUSE handles faults on mapped files with
> filemap_fault(), so a fault on that page releases the mmap_lock for the
> read and, on a first attempt, returns VM_FAULT_RETRY whatever the
> result.
> 
> The test checks that MADV_POPULATE_READ fails with EFAULT, that
> mmap(MAP_POPULATE) returns the mapping and that mlock() fails with
> ENOMEM. Each call runs in a child with a timeout, so a kernel that
> retries the read endlessly fails the test instead of hanging it.
> Without the previous patch, the mmap(MAP_POPULATE) and mlock() checks
> fail this way.
> 
> The mlock() check is skipped if the test cannot lock an anonymous
> mapping of the same size, and the whole test is skipped if /dev/fuse
> cannot be opened or the file system cannot be created, for example
> without CAP_SYS_ADMIN. The file system is created with fsmount() and
> never attached to a mount point, so it goes away with the test's
> processes. If a child does not exit after SIGKILL because the server
> read its request and stopped, the test kills the server, which aborts
> the connection. CONFIG_FUSE_FS is added to the mm selftest config.
> 
> This test and its changelog were prepared with the help of an AI coding
> assistant (Claude).
> 
> Signed-off-by: Harrison Crosse <harrison@crosse.dev>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

