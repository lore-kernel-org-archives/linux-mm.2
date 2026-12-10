Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 355A9606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JK9YxIHv
Received: by kanga.kvack.org (Postfix)
	id 0095F6B093B; Thu, 10 Dec 2026 14:39:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFBFB6B093D; Thu, 10 Dec 2026 14:39:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E12196B093E; Thu, 10 Dec 2026 14:39:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B9FE46B093B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:39:45 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4428D407FC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:39:45 +0000 (UTC)
X-FDA: 85529088330.24.36947E6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4ADF74000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:39:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JK9YxIHv;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796931583;
	b=diDUUanvLdjKMwG5eReA1RfKfGQx7Ng97+h6IJih2pJOlhryGICXE6cvraE3XeCaHXcs7P
	H7sz3OXtzm0Sjfxg849o+Rw+kWGkRXETTsZJ+zIjNllLn8ywhvOWN9qvbEKOANhCOCX2wf
	ZSKRkJvPS8gIel1SuXmGhntD53ue3j8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796931583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A2mCr4RE7MJQ0PY1F1Lhk3zHsonA6oI44TllQgES0c8=;
	b=ndbxHmNIqbHCl/C/U7OXCz1x8zfSHQvyFA2bXxuIqVk9uL9Jh6Glq0TRY0jK469gBF7aer
	9G+Fe3rw9g+0W9gs6WaUhPmTRI/EEh5mD3a8GsQVORt8QO8TxIzBwlDVLkt2FW1A+fz2JS
	ZpRehy1ZDNmdv9/GMgq5I5ywT0WkZhQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JK9YxIHv;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA364605CB;
	Thu, 10 Dec 2026 19:39:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228E81F00A04;
	Thu, 10 Dec 2026 19:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796931582;
	bh=A2mCr4RE7MJQ0PY1F1Lhk3zHsonA6oI44TllQgES0c8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JK9YxIHvAibANkPcqA3x8/OiGheboPzy96d0Q5HBFKzcfMercr6OU6XqrqKIOfT3Y
	 BEIyC883Jwzvuq/JpRVDTNtPEyj5o4P+HeF+szv0mt07ePt+VcrdMZqy1/CdWpmvZw
	 lXDECKjopAb+ZbkYEG1UFAMQ7LlRKQP0GtEZZ254=
Date: Thu, 10 Dec 2026 11:39:41 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] Revert
 "mm: memcg: skip the RCU lock when the memcg is not dying"
Message-Id: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fzm8ij755k3wb1m8s96s7qzp37jubf6q
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4ADF74000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796931583-387328
X-HE-Meta: U2FsdGVkX19gqqoC6MKgdX/DJp2Zliu5hySVy4c0v+rtWvgKptrawJ6rJJcj6iGXaNd+R4fNU3cT37EUOHOQOoX8ypA2V0y3H/8cMG3EbLARgXwqwMzYix8Pc0y4it/ynhTdMPLj1/kzeKQ/+EtpxJMsLWcwx5zrjK4MD4L29WOBYhE04Or34oWa3SjZCv8nvzTLXMpuW3FCC/KiZjRQFe9W8VzCAdEuhUfeZ2czHh5d2gQ5lr3WhiWex1yOht7bjZaS38GaO2cLp+thaj/UgXghzo6GXFZGhSurA5F4Czgg8PYkZ81vywXM5ROr1QMsuud/luH667X4kzf+F3ZbWvCTd3vPDXab2wzqn31nsRAocvJYUtW5ComO4IWVy23gvhTMqa/jWm2u4bKGA15omSRW938Xtb3k5DcrAQMOXIplM7mTHVw01UNQ5N3882Xlq5iMpw3UcPYkl7+7XiFZTaCQZsrPpsE8q4klWXb7+qRHo4SV+4d7kznHAMmAutvXfTwxalF5zQAptYZ4niBj4ciergfGbxHvExj/8DxJ1olwWRUIa97/5JkhNKIOmEr1FYKxj/UWPmXH4Kyr15TKcxYd58Oug6Prxl4crmBbzYwM1K1r2BFKWpCHs4V3hZO3PARxZQF8Qgr9VT+04C2wsP5m9UsRIHOBJUP8jvD1mG+hiUKgQ2WK7xEw6JcYKw7JvD6gl1pTqB28CRtDPs7U0EOKIuNF5bu+kAVqJLY41IEdyenenCeB8r1KAbO7Mk9BbO8L960A2eMw5UABFUQihYpPUqnH8c+52aC5C/dJwI2SSQtFJB0TUityxI7xwE1aXjtJYVKMBgIt1oxhS+7IphfiZHo6CzbLO7FFq9L9/nnSUcj7TcI5Zh8K4G88c1br0HTQ/ZCKBiOexj0apkCkF/32eyen9rcJwf9mmDe1n2zAFBmz9n+HDY49Zz18/R7ofcjYgVeBttWFzDvj9oF
 qEQHXJE7
 HrCcDH/CLfDXA5N5qOK3W3R069GyC3p666JIw45IeJBdJQRPmGHLqXVZUOprpMsScLX6AZjjxQD9sWD3HRGrfBUPeNaP9yN09YWy5vwPrTfaMwwiFsxSV/GbAzqWwY0O8l9UlKmSsYkVupOD3HZWOR16ITW+3zxRzbpnVHbARU7x0j28ySDEVoIJKMwfPqvXxGH+4TtCURy2gvLTPancfwRh1r5vvxQwhdSXcIfy/A5/aKIm5xt6lYL0BKpdYJQzIQo1STfqWxSdNIQ0SihxOzUj8vFwdPLfd5a6P8eA5Gw7Trdlf/iLNDl24/0qHkpkyltkR+UMRW9jyOLE05QFMbCrg1eWfYxJj0gbxruPllbp3fDtc0AEGhvL9PsXo5UyKrJ7cxceXczugyFcOCNv5AbOrhGBkM6wUGR3iPDD++k+u3SslFLErXcyNCCFHsmBqjbmBfU0TZ0QI6uo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:

> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> 
> [LLM-generated eye-glazing wall-of-words]
>

argh.

Please have that empathy thing.  Understand that your recipients are
humans who are buried in this llm-generated-etc.

The first thing we humans ask is "why should I care".  So tell us! 
Right there in the first paragraph in three lines or less!

Fortunately we recipients have LLMs too.  With some prodding, mine
produced this changelog:

: A memcg stat update which races with removal of that memcg can be lost
: on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
: workingset shadow-node counts slightly off for good.  Found by Sashiko.
: 
: This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
: 
: That commit stopped taking rcu_read_lock() when the memcg is not dying.
: With CONFIG_PREEMPT_RCU the task can then be preempted between that
: check and the stat update.  The grace period which the css kill path
: waits for ends, reparent_state_local() moves the memcg's local stats to
: the parent and the update lands in the dead memcg.
: 
: Disabling preemption across the check and the update also fixes this,
: but it measured 0.5% slower than the revert.

What do we think of that replacement?

All the words you sent are potentially useful to reviewers so please put
such material below the "---".  It is still accessible to interested
people who follow the patch's Link:



