Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4926606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIhDP/80
Received: by kanga.kvack.org (Postfix)
	id 7D4FE6B05B2; Wed, 16 Dec 2026 04:06:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75E896B05B3; Wed, 16 Dec 2026 04:06:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FF476B05B4; Wed, 16 Dec 2026 04:06:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E7A0D6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:06:54 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 617C540F62
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:06:54 +0000 (UTC)
X-FDA: 85549266348.11.43AB5E4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9CEFEC0004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:06:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BIhDP/80";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797412012;
	b=ptUQjEqL52D2J8oTf4RrlilhxejGeVxTNy5dzipOQ5AIxNWEJMqYO8WQ0oI71ihQFusvIl
	X3UZChCGfrXa9VZ/tD8YFJ9C494CYRrImji/Wlkdep7pRYH26ywDu6quHD8TNB8mbtxhq3
	oKxtDAMsY14JRs9ZJqJj0H8TJAE7Ers=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797412012;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JJbw2S0E+yQU/bFu1npNgMhswR5eVKYCRhrtRUjvRjA=;
	b=qnAUCwatfnqLptpSRgFfmRNg4tKFBHnn2WXqghMtp6lWYfTb7+fmEo5rVVDttC8o64OD3h
	YZXfm8ackRG7ZCzfcoiy0L3j7KdzRVMiBf4qF8auSJe7L0eMPpTgX7vQiH+Cm0BoC5Jvli
	cGa3u1B759Vr7FHFmEPnKWbFnSw/jWA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BIhDP/80";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DE5A605E2;
	Wed, 16 Dec 2026 09:06:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 388DE1F00936;
	Wed, 16 Dec 2026 09:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412011;
	bh=JJbw2S0E+yQU/bFu1npNgMhswR5eVKYCRhrtRUjvRjA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BIhDP/80sn+lUr613+v3CLFGf4zEfzfD/XtBufk2Hzd3+uZsojAxqY8Fs0NFEtYAl
	 vLLzETqMIZ6GVhuGZxnm5GVnQsZN8H+P3coP+ha5meRUBCa8OOk240913R47zHk5OG
	 g5PKpmH3XnWa0wl32h5ZYnNuuc5uig6Z4y+QKCHKkOB6Umeo4tzeIswgy/oMvIiO6H
	 2SX/BHwMfO9cD6Hr15hvqn8nZklSL5kWDWmhjnU8KlvgOzlBSWdqzbZFZC4Ufji7jY
	 kx/VMUY/vzGWDnRrz2AuyFATeHsEpMgF1rsBDlzkgVJhhJ6QwsUY2MjYDSmXAGWN9V
	 zgv7QesztoIUQ==
Message-ID: <cd0cb914-16dc-4cae-8bf5-4769b447e850@kernel.org>
Date: Wed, 16 Dec 2026 10:06:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mlock: fix mlock tracking for large folios with mixed
 PTE attributes
To: Wandun Chen <chenwandun1@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, linux-mm@kvack.org,
 Wandun Chen <chenwandun@lixiang.com>
References: <20261216-mlock-conpte-issue-v1-1-88ef438f6e0b@lixiang.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216-mlock-conpte-issue-v1-1-88ef438f6e0b@lixiang.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pkh5wkx48tewgpuabefj5syrrbewkkoc
X-Rspamd-Queue-Id: 9CEFEC0004
X-HE-Tag: 1797412012-986091
X-HE-Meta: U2FsdGVkX19kFeeh1pg3tpyuNhHalyWtPeHW+b9zPtsZj6EXuj4d+1J7w1z0x1fpNVy2zERuEBVw4nSdJOIkMi5YYqC3VIDBSvCDYpp96Vxva5+Le0jswQFQ43/E7JQ99q1NiHSLcR2sr70MnKfPX4jEmIqlt2BrAecJgHQxJA8ZezL5v0v6ieD7fuNgp/5/o2vVi5EmpY4O/P9/o1CmWVW5rufxwCe2K/me+juuturyxEr8vIB280pr1azMjaH97BFgjJ2YFssEMAWoxNRIxTH0rMhIBQVfBzEmarthtxJYKsEuY7yU2l0m4Ra0MSfwvzZ4qnp6cphINa8iqEAQzWkkYsm7elFzoqJa4YJAmYAkZj4WGPgoHM17oEZYzOBjzzQBvUcSTfFJlbuHvKdHoe5u8p+ITN1hnjgOdhbQBZgGQxJRirLavVcivAwVbcEdcv1ZBdfpCapHykytkQCunORLpzUbNnEmT6lLFdu6dW/dO+N5UZu6vhHAYRVfQFkmB1jXjDOQh9nqO+qlvbGVlbJM2Cm7yul82OXYg4PXYBmY/rwNV7Z12SANVlK4a9LX4NmWKwxiy/FxXVoBDIWzTqJ+iOePME/gHfAqYq0sciTuz+MHUGpW8s2n6sNXQ5ZNsESdNvAtwXum2iDNviIDWYVEoyeKoWDJnrt43MRkt0vRTX2fOaYzYmErZlY/166tF43kanXM/PXemukxb1iNjnsbU2pGzblKC0o1BVtmxkQfLGpet+C9JRAyjNpXTbnXNPXvw3VKM2nngcxmay0jtu1213VoMcbykYiyfQMHjPvKvSM7Vo1qVwMt2EjC+aGI/JVQzF1rm6l+aFix+X7P13arAqOk84SaP69LR8FDT9xmC9g0f/aqoY/RSJskDH2ver9OWZkXxduvmv9MNehKU7Fosuyzl2xEzu1adlbU0M69DZ5x83VwwAudCvsy1kfDPNC0h9WkDsakt7gUlP3
 GNWhFQkv
 8EAO6S6TaanfaeU6j9lj/sB4TrSvgEPyt+SpypY00pp0dJzcczhUed/1NclUrFImPBL5K6OwWjKX3SeUuwZrXqBuZKV23n8Zshk4oQySw8GcpeB3DyUgztf/ziw8ynsxFoyLTPEtppelTkfEl68if2SU9teAmG8fM3qLUwDLnKM2XNhvqoB5Knq9MjHSTiCZLsjXNuNYzY9Qbfsb8szoqGgIVD2DOp6lOLw+TG4Okqw3j9n+TCMGp5LlnlW9m9fkVYZBSdtQ+plHbpgqDU/qGGAKyXjqtLr5P79jSr+573aU6sxuj4xoWFpGb6RzD+cK9z8Eh4ZzvDq08e415CEUnRmCv/2v18NHwEfGxEG9j4iL7Ks02Q4sjbcH+8l2MDJxJjg4G//QNlT/IfUqT3K2tlPplkpSmlkjWYU3EgX6d9bRLSimsw9UoVy2hetQuKqgMht0MDCQtpOgEkXB4hELBqngZiv5k2TEKgfEoirixZKXc5bf4oFj0rmuqE+GgdxAKS8Gbw/rkddoGqdrh4wWuJVqTmqv5BjEcEx+U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 09:56, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Commit f742829d32e2 ("mm/mlock: implement folio_mlock_step() using
> folio_pte_batch()") reduced the number of ptep_get() calls in the mlock
> walk by batching arm64 contiguous PTEs.
> 
> folio_pte_batch() stops at PTE attribute differences. A partial
> mprotect() on arm64 can leave an PTE-mapped large folio with mixed
> PTE_CONT bits. Since no batch spans the entire folio, the mlock walk
> skips mlock_folio(). As a result, mlock() never sets PG_mlocked for
> the folio or adds its pages to NR_MLOCK, so Mlocked in /proc/meminfo
> can undercount.

Why do we care about these corner cases?

-- 
Cheers,

David

