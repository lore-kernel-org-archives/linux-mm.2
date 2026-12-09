Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC9E1606A33B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FZkmZgAe
Received: by kanga.kvack.org (Postfix)
	id 199886B05C4; Wed,  9 Dec 2026 14:46:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14B2E6B05C6; Wed,  9 Dec 2026 14:46:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 038DF6B05C7; Wed,  9 Dec 2026 14:46:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9539B6B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:46:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 35772A053B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:46:47 +0000 (UTC)
X-FDA: 85525477254.01.8AED6C4
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2C4F280015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:46:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FZkmZgAe;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.92 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845605;
	b=wEVp+0YH6FQshrcFA9k/HVcZDx3Dl8wWhI/tFp2yW9LjqbuVkr8TD0FUhnOYnxq68blMst
	ctfOWalSqrNMysC5qDWVZkHBuBjvgdeQy6yVSh+kzPJ7nbcF0u4ezI8QDVVjXG5pnN1jaE
	z3aiVT47UZt5c8dZbXhdr2Igplo2v2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cKR5imV69Cg1klhj91lWQgaUByV3nmYNS6/Qu7mMlNY=;
	b=jBRWb/oky/G910twAb/1omy97tK43QVjvN1TSckuvteS0EmyAhb2eouZBIA+cOhlmzaeaQ
	KTMaamLxwwQ0noochfOZ5JkVW1dls6DlkGdUhzXUFTjd8HiF7JGGX3MEIGVdKCknUWD60k
	5QOUJaO1Z7uSa1wieUuz2mmDqhHZNR8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FZkmZgAe;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.92 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=5VtXS6I5Pnd/eAxPXa3snsEX+EUcTzK7HZP9twJP36g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796845603; v=1; x=1797450403;
 b=FZkmZgAeW9AOvBFy0KZoxXzauyzduBiknsGNE0Zfv6ZvzGWzTgEU+kbxKrbPCcaRoSNH7yUb
 3GWdEjw1nV2AqBIZ6OcaMdf3mU6FarsgUNjgIWoYlVFWAJxJGzhODDtJUReyfXQMbog0o11swLS
 QyTi+GTUD2Rzua99BZ66SIPo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1de6d014ffe7a236;
	Wed, 09 Dec 2026 19:46:43 +0000
X-Mizu-Trace-ID: 1de6d014ffe7a236
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 11:46:42 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
Message-ID: <axmwDW83KU1bYhbz@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
X-Rspamd-Queue-Id: 2C4F280015
X-Stat-Signature: 6gm4aeq1ee6zf5wmray3bwb13hhk8g5w
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796845604-615974
X-HE-Meta: U2FsdGVkX1+zyF9ad3TwZBW90w7o8Kfjq4yQrHjiZs736OxkmSru5a9HzaWVQfIP0bx+xfn8lDJSUruVp34i0Qn593ak+haDfb6jNGRU84ITAX6UFOdUFexg9CS6bhqpYA4mwXY72oT7Wsm7UmMWKMGbH1kVvTA/9XNYuQmqqxH8CUUsCazW5y1ABoVop+W9kRY6qO6mObdOgFNtKNCmE4Qjr0jus57+HBpsx3kCDFWGE+vXl+F4xkPQvU0DIZiNi3grlEb/cR2jscCH+qG6QXJpzntzkCF1dXzCXcCfHcYs0fffAd56nLzHuWLAO4/Fywws9EjRS58rGioYs6stvn3KI6LU3wdVwNFBVEYVvMPR8J8k9QH12cCyA0Xf1ZHXcNziW+wzSwC99hr9EWnjT9OGBPJrN/Pduy95yOKBerIeKQDDG4ExA6q6Q2waX16lzR7E0yruPMoE7QaC76nVpa/rtIwIt25S25gPPO4n4rP2DgoUwPTZiJrNjxV4Trcd16rHaRLbPhqKLpuPtutcS3xKy343qmd5rwgaHyyTnARQfZ5wycFDzrE4Gt0knbLQU52CRwN118rjRuulnwgSHx2JRibBN7qxKKrwyaqHoRHcLpds+GazVnA89nFpanWXplhrVtVlohxnTPrCdUIAckPfjG3FlqjkbI4VkN/HpIGPbxsDQ5j7N55A0W9lF4AllR0kbdwsuth6SclJkolwp2GOjuFKZiSgYrty0VihSqTXfsgrdR0a7ThbBENoEdZuX1fDSzs8LAdlsJ4DicqvU2UrgrUYx4kkUcKLj9yhDsA7LRez9U2icu7/cA3B5L+qrxDexuPKjW5sisZmvNWcWrgLmY8KyEYrsE7jJMCqjog38pOUAQcB2x7K1/AHnBTUbT7GULEKqad0MpXZwH3uflhNNMX6d4B0WB5zpOgTysTimKcClsCdeE9ho1MB3PADCK52ZvOx6lW+7IyuY0W
 JH3DrU/v
 idaUfUTvnoluwphp48nWNsHVKByy9KKksC1sbFPgqp6jXgQ8d/4KHebD4HY2orOOejS+JKNVpejmSLZuNizZazf4ReovNGF5t9vstlICfW1bE1zrOPodsind7DZqXVzk/WeruNMqzzNIItAjViGM6KGsVmS5MJfQcIUjfSjIVoZwI0SHMgagB9TcyItuPnNAfU/kyplM4YwQ8SA9Hb+7vS6OJlzRz8/ki2EvYGZwhx8kJ69u9/l/UxD4oZSR0VGxZ3GqkJbfuWwU4CGWYtnVhTUjXtTdITsHW/YrVuHKtumWJLMQc8LPVbRGwgf93XqJnjwI/ZMUoZ0mhrtNL6DAH+u2hRS8qEYlDqWlS3B56gDd/qtQs3H7LYlFcUysqXo56TMaTqjfUEW5LeLsIwP2NliM0A345VgH2eAuC7NrHceaq+IlBndchyE6KIoj6p3TEDd25G+yMh9iGRk0vWIx0xZPWuhq/mk8j3vU9ahXG6cOIRHEy8aEUgkHffvn8yCvbpXeLXPLdJJb6H8W03jEf3fIMivmwGU2GeR1yee2v1d6kZGzQVtW5swedm5NT7gHnXTA41gzxU2rFGtdRyEvKBVW1bYJ/HDtSdJOj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:10:04PM -0500, Chris Down wrote:
> test_kmem_memcg_deletion removes 100 child cgroups and then expects
> memory.current of their parent to be within 64 pages per CPU of what
> memory.stat adds up to. That allows for the charge that each CPU caches
> for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
> which is when the charge cached for it is given back, and the last
> children go offline after the test has looked. In a guest with 2 CPUs I
> saw this leave more than 128 pages in multiple runs:
> 
>     not ok 2 test_kmem_memcg_deletion
> 
> With the rest of this series kmem pages no longer use up the charge that
> the charge stock holds for a cgroup, so even more of it is still there
> when the cgroup is removed. Then it failed quite regularly.
> 
> To fix this let's look again for up to 3 seconds before failing.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

