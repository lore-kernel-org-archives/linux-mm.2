Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07EAC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LQe+CSyR
Received: by kanga.kvack.org (Postfix)
	id 133626B09A7; Thu, 10 Dec 2026 17:26:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10C046B09A9; Thu, 10 Dec 2026 17:26:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0224C6B09AA; Thu, 10 Dec 2026 17:26:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D0C376B09A7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:26:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AC883160845
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:23 +0000 (UTC)
X-FDA: 85529508246.17.BDBB260
Received: from mta0.migadu.com (out-157.mta0.migadu.com [91.218.175.157])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8B7CC1A000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:21 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LQe+CSyR;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.157 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796941582;
	b=hw6bawcgKVmacflhwaLlecH4yEB2CIVBFKTO8PSLZBFqjZfbPeEjNxIiKwfeMfDBXHzmOB
	8+2nd6fZ+QUknbzEYXPzq/EawqDm1BkA3yePRnXDUJ2pDxIJx0FVAa/RIjX3mFXe/j+pXo
	K7I+HgLi4V3QbyqftYgOXlqqzoibZs8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796941582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7199eotTsSLmQfmsJfqmmOTGUyztWiRDYweulQee5gc=;
	b=DHkVmp8MfarnYh/6+mLQrCLWLl5r+x+Y96TQyo6wrWCK0r51wR2/RCd7NDoFEP7KS1cNsN
	ixEBzbLX/Kn/12MTOJaZG8NcvUA5/vUEjiozknzHnZCRCChJwh9/c3R+VQ8qjXLGBTL2+s
	vKD/GfvVeYFU+t/PQ6VHysasSu6t1WI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LQe+CSyR;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.157 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Z9+tbwH6rER2i6CI3vc9F30jroiSerA3eubBwbNGwYU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796941579; v=1; x=1797546379;
 b=LQe+CSyRtCTbkirFK5nsc6g2hxwy/sBVQjR4cvlcSGpN3Xw/9oXTtU7Dh3Pk76ADM7xWwsje
 mGXdcw6xWApULprEq6kLAVUGPEXLEDsbQo8Ev9CEH1tOpHzbJ0yxzdUIOMoGl1t7aGdCoqN+wGR
 GRwuv0c5WBwjpzr1Af+8UhcU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7f960c889fb661be;
	Thu, 10 Dec 2026 22:26:19 +0000
X-Mizu-Trace-ID: 7f960c889fb661be
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 14:26:16 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsm2AJF5bQbWe-P@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
X-Stat-Signature: urpx116scmhwb8tsxq6kabjtehs7ciid
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8B7CC1A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796941581-738341
X-HE-Meta: U2FsdGVkX1+hPLwf+mHl2OQI7BRcCoZ1F7XRBpURJp29rtb9Z6A5XhN/b+kDN3quXK8sRYaxkVDhBAg5UK3Ynz3iHiZwV/w/2pDgUpYkGcURHzUbBXDb6olU3G9MTP7OYonMbhBQmpQ9DjQDx60cr/Sk4KknZCJtj/hlncdkjc2su9mgZOuvBRDXBExfYafQhPZAvcea4tJpzqGDvdmAgTcH6w1aec4nKolO0DtyLpggj3nhynyMyq8uku+neKZBMKh6wPJZpUQNC5ZgVQPemBW03TdfnrYmpGqgGB20pYeOti/3Ae2wEidQsntZTLSefCo+ExWyM0O64B80RDzhaDvuPKPJmNh25vwhJYyikeUAS5RzvG/+tAqEX70MUFqYRteTjSkCHuI4AgJrvIfgPLvrqHS6RVUJg/Rl38biGH4MyhuR5ryGqNKX21gqwvKKCi4LlOX2VkCmJwPf2zRQcqDc13otsgVNRiRS5jBGS5SRN0V25p8p2w6FYrjRtbvprb/kCFB2kXIgetEW1C0C5GOHVpxJZAnndTEISVkuumEybvynuV0D7InBVAwkqQ4op5d2M+chNYIM1J9sgEx/hbVEW89tSj2phMZHcdL0cWZSgDKMVw2xsuS1L15YPCODJ0QAC1SG5U+ygjmGCay+iWYhnQh9LwNHtG4LjEjM70qmY05M3BX0CXRLafXkP+xlW7XiTfV60LcJzUMWg9bP7hfxDRqRxj1siDcN0TmJ3+8Y6tvlL7YZuBEbMSGnls+/zMGCg3LNIUT42RIb6jkt1Oj5Nw9rt8W8wze6nSf2JvhcYEYEQEFrXAklqLS3p/K/feo/AIhOw1Z9OxHcaPaLRWqoKJv+jPIMFY9A3YAGYwSWLpYGTX+7EpD9W9gN0IWzE6m0jPgw56dRDVaRAG4PignaxA0ePSTh0BnCZeu8PZABUZIo1FGxOwHm4Byhl8CO839d1UUKmn57Wr6alx/
 nSfX4lel
 qEF4Kh7pMXsEkRgO6J+vIkt9DB/UrvWGh3uXI9rZ3P+bUO7v3tKPGwyOUAnTtzrlh+7BAlj8sKi34HXXPLETvY1+dwHTqsIR5MXGtJ74Foc/uUHsc5G7PiYScBnJWoYHHfoqXQ6ezePT8bKiCPrqZv2epd3tuNlUuWIb8h7Ji5p+2TB2sP+3xWs3QmAlXErclZkTL4rbT51YJa7tsZlgkBb/dZz5LeOiU1P3Gup4KN9Pl5KFuvxOUu/gYnHjZ1pQDgVeO/dckZeTzSgdC7Yw+4j0tU72WIHGNiere+X8uODUXwgR3y8mU7DQZQmjVj1QXjOJnq27ekcYfrOYjX4mPBCJlUozmjvVofHu+/DmEz336qR4YO6Oqgl4iw+ojD7e5zg9gn9R4b1OvI+sOotB4DSV03GZHjA+KOmuXK0kfi6UKuAnXTCVCtOpqH+8WPc/qQdWipbx0WOiJrXLBVlT6xdr8aUuNtuhqLXpJd+kh+nEbyeCMrXlm+7Bvb0FfVocuKTcr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:39:41AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
> 
> > From: Hui Zhu <zhuhui@kylinos.cn>
> > 
> > This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> > 
> > [LLM-generated eye-glazing wall-of-words]
> >
> 
> argh.
> 
> Please have that empathy thing.  Understand that your recipients are
> humans who are buried in this llm-generated-etc.
> 
> The first thing we humans ask is "why should I care".  So tell us! 
> Right there in the first paragraph in three lines or less!
> 
> Fortunately we recipients have LLMs too.  With some prodding, mine
> produced this changelog:
> 
> : A memcg stat update which races with removal of that memcg can be lost
> : on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
> : workingset shadow-node counts slightly off for good.  Found by Sashiko.
> : 
> : This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> : 
> : That commit stopped taking rcu_read_lock() when the memcg is not dying.
> : With CONFIG_PREEMPT_RCU the task can then be preempted between that
> : check and the stat update.  The grace period which the css kill path
> : waits for ends, reparent_state_local() moves the memcg's local stats to
> : the parent and the update lands in the dead memcg.
> : 
> : Disabling preemption across the check and the update also fixes this,
> : but it measured 0.5% slower than the revert.
> 
> What do we think of that replacement?

Yes this seems much better and concise.

> 
> All the words you sent are potentially useful to reviewers so please put
> such material below the "---".  It is still accessible to interested
> people who follow the patch's Link:
> 
> 

