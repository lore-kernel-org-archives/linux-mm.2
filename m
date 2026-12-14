Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A0A6606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5yduMqd
Received: by kanga.kvack.org (Postfix)
	id 098326B05BA; Mon, 14 Dec 2026 05:08:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04D626B05BB; Mon, 14 Dec 2026 05:08:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA2116B05BC; Mon, 14 Dec 2026 05:08:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C85046B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:08:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 689421C289D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:08:00 +0000 (UTC)
X-FDA: 85542162720.09.6778C2F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id D31C41C000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:07:58 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J5yduMqd;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242878;
	b=yh3rYJhO1NbuGor4cRSa1Qjl3oZZI3rkS8EW3Hw/2SNcYJAuxRoWQNE2MpjdQeqec9ekQC
	92VZbKGmmPZMLjPeKYVJvPZuBO7mSU1hK3y8Y7wrjLmlvnq4x/NMxjAwJ4hKSg0o4qM2Jf
	TNvkrJXd5CVP1GLxJ/i3ertwDQGyz6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242878;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DwyCknZDYRWcB3ErCufWrW+5a4yXJilUBvGXJT6ewFQ=;
	b=zohdxwMNu9JprUtu+LAesifv7hL7jgNUJJddL0Pe/pD4sFJxQe+XO2B+ITL+7BaCrZGKWq
	ohPxe1nrkTk8OlHJsy+OnQ1RR4uWdOPpgJUHftKmupKZgcHqraoIWgp3QCoNC/JTkySgJM
	/46T1gTPrXMwKzvHlyYEtsLP1hpMOQo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J5yduMqd;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BB3D6121A;
	Mon, 14 Dec 2026 10:07:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96C11F01564;
	Mon, 14 Dec 2026 10:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242877;
	bh=DwyCknZDYRWcB3ErCufWrW+5a4yXJilUBvGXJT6ewFQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J5yduMqdZVYxjx1uU47gsF4y0n1Qjr8UrUTdw2VJOKVS/C+MbNA3SzykTuEz5x2p5
	 oebbgHHhTKxoXQQmtjmKKnrS73LS0ACDK1fbwH/EFMOigk7+Tora4YKr6aDb3Z+ymV
	 /7AYjtmKH7dSP5z5fINinmElU6Zxn3vfrRoSleFPolT2fklCNw2/+6/gKAIlhPewoL
	 hnYcK4G1Jl1ovQO0WyE+A/nbHk1/Xq/ACxPWXttF1J7kNn1616wXk7qxG7gBzYFxEh
	 2nsV7Bz4cyavvibPYHU5W583Lu7D+XLdVSBT31HXz8WuwaGHbBKimtZDjY9y96g4+F
	 x8VNMELrkhxMw==
Date: Mon, 14 Dec 2026 10:07:52 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-mm@kvack.org, Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
	Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed
 retry merge in __mmap_region()
Message-ID: <ax-_7zmBJ_1A0u_p@gremlin>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
 <2026-12-13-1-daily-reply-0015@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026-12-13-1-daily-reply-0015@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D31C41C000F
X-Rspam-User:
X-Stat-Signature: ogzmgpf1xg53hznhtcekdri7zjgzhpy6
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797242878-78397
X-HE-Meta: U2FsdGVkX195Ga2axQEH39XNKgxo662Ms/lvMtQBpch7vvIOkyBn1l+hVP0+FxDwjBzWjbcVVSOYNUAemSk26LIcV7A0bvzoDRZGqS8H8MfPxHQpyEbSqbs8xjjlRK66BEZ0BJ/3Nmk9nBnyI0YdKwyXcb/kqcz75N/ezJU6757mcL3UEQeA2ggumiIi8pzTazlR7lo7J0V3MB9jwpfLsElTTe5GTMlEjJP3968aTXk5wagQF9eEYj+l3Rq26i3RrZgf2GwhYLWprRZNfbMLNPKzu8vhEzZZfzF+vL57IlDamhqzRxOIVyPHWhD+PMV0KWgrdVS5jSy0hLcLyxQ/kVRNziFEGo1CMslAyYkFc5mea7IRfRFdghqcPBCE0FG2n0+VDu0JQGvW54lFmWqtFQKcSqXj5QZ+d4aP6wgD4Fa2pwPYfZRmvHdwEnX/Fa0/3zln090ghD8s0ty73tN1wNd3Fz0qsOGzXfHKFYsLe6Sd+c3Wvp1opxiAhAg/BcTuhM9hzbAzqjMaPouVhFHRJbl5tf1/nwBCZ7/tODlgkChslts/Hgc2iLAehdBZmk/jBsmtH7ZFu5hcaFMwvFTX0Ra5HLjj/gzAoBCQHxIkbUamtREF81WNIDHjC0fUEI1eTPW4QJKs7KYWU0taTYnzOSVybhYg0t7wFiyZteOQ39kacrn2xDh9Ke2LAGw8riiuspKdZXmDx7b38PKtOu+/9EnOnvc65i1vwUW8C9U451lrNBZF5OWTd96PL3GkA/ePn8blAe3Ck1jIc0IY6lUOsn9SpynmC+CK5tiffz+Tk1ks9HTJ6I/70RSqM9HrVvfrYb6tNxp4daOIqqcZg6JYK4PuyecZKjXErYrU5EwBN3I6E/EjVwWZqGxuEaWLwWNxr4nlIAJoveyTC0xwJVHw6KvjyVmz9+nuqx+KN88el+O6YXMpDi3x/B9Q0w9xbmY2waZsK9WAJu9mnTvmggr
 p7BynU4N
 4VmodHEA5GzOolwcy9D99r0VDOuBCkiesiJsM+tO/lxVcNvUQBUrvhvO7BE4oXNFl5Rhkjm3Bj1/gxWlFGL359984f94AeGQRHzxXh9DQTw7hjKqMZey0O2iQJG8G7v/Qc7Z0HP1VfyzjuQJhYWctSSf7Q0gFMteN4QFoHmBy/vz/rfhmksZue4xqhNuk9WwVJdELU5omYHGxklacqMdZ4PssReqPmGvZlHx+gV10+pLpC3A/f8LWDAjar0b10eXnFUf5sawY3EaN4flv1SWlNVn62lwovkJiiRv7hKlqKit0MjcqxYFyFxjpMuKX9+F0Qo/LPRdZqNfLWgv8E8zEHWwBxHhyxQf23y4FotF56JnLIuhNzkbwYavQf9FWfkss5zgZY4wLxXVtH4uStLHKPKxLE4ksiMrDIIBCc6A/Hty5nHlonfNA7EeXnUT4wFyXjFlXHK7N2F2MMI/GYRQVX4dwT1WYkCV/nlgmW3V5rDpiWb1vtDMCU4EfToSXP961TCRJ6nmJEZNzsU5NchEVIps9Mb411Pvx85nlzblEUur0BJaZaXj5YFfmPro8CAWheq+9AEBx8o9wUE1BvofYRcjZP4j6K5TD8DfBvMD4jFFKR9VXpy8NxULL5f0a6tlwlPU1O0S3+kZd7Pc5WkwvK/4MbqZ2vjqQjIsM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:25:57PM -0500, Sasha Levin wrote:
> > This is a stable-only fix. The retry merge in __mmap_region() was
> > reworked upstream after v6.12 and mainline no longer has it there;
>
> Lorenzo, Liam, could one of you take a look at this one? It's a
> stable-only change to core mm, so I'd like a review or an ack from one
> of you before I queue it for 6.12.

Sure, I'll take a look!

>
> --
> Thanks,
> Sasha

--
Cheers, Lorenzo

