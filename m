Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02162606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l7ezF3OW
Received: by kanga.kvack.org (Postfix)
	id 39D016B05B9; Thu, 10 Dec 2026 21:32:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34D546B05BA; Thu, 10 Dec 2026 21:32:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 263096B05BB; Thu, 10 Dec 2026 21:32:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 036596B05B9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:32:02 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6754B80724
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:32:02 +0000 (UTC)
X-FDA: 85530127284.01.0F98FE5
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1934B2000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:31:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=l7ezF3OW;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.77 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956320;
	b=QFBx5NlaCkL/ci11sZssvhBBas1Mkarrp/td4AycccodW21GhTI1FXPLUquMD8lxEn5y4I
	YbhKTGePRQu0TbJJVkp4pf2K5vA5sA6Zmwqqg+B99yInic8QZm6Lel4fNE2NjuH4h4cD1Y
	DKScjDGGv666F17+2eJBDH5FIfA9NnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956320;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y3fOvnRcLg6VfWNGmxdtQ0KwAKLo6AssKb36YfzPhjc=;
	b=0p+ABAqlZEsz71pc4nXbEv0PRWBhr6fIbDR7y5rBcNXYbRGfS4YCS0AcIHVU2NC0/t8/Ku
	kguy71kcBmJMxWznFzo7SKsrDAHcYJJGI2v/92Kq/cjqDO5qsMbvySe7AqnhMSTEhC176n
	HPsqeZyg0XvBlvkElkzTQ1wR3NncvSM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=l7ezF3OW;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.77 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=r+45GIBMm3o4fGwjfGu/Pt7SYU6zSTUQfvoKPoPn2z4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956318; v=1; x=1797561118;
 b=l7ezF3OWcNzkH3giiGWl/PH01RUTJ83+6g21CvfOjVcofO0/7oHZxy842k6eY96MeGlVmrED
 mwP3YjzTxlrabpjqdbT+BVaUA9wdMDeFf5enbOi70xX/LESCfm9hn4iZW7mwqwYOUpEqwdfN9Xg
 8Ndmz7EbgpD8i/C4pphpkUYQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 21140e69e76ce613;
	Fri, 11 Dec 2026 02:31:58 +0000
X-Mizu-Trace-ID: 21140e69e76ce613
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
Date: Fri, 11 Dec 2026 10:31:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Hui Zhu <hui.zhu@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: nckmkci8st8mdufbd6ykryi7ci6tco7q
X-Rspam-User:
X-Rspamd-Queue-Id: 1934B2000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796956319-248607
X-HE-Meta: U2FsdGVkX19pjGLZn9wS252yfrvxJzvZ/LW8Xq6eecoTleiSVsJteL3Dp1bjMbeKcSNlxWFEe7dX6mTbW1HrefsU258BV8zPArH/wWBOt4I5hXj88k4/729UDiP6paimD8E4tyYBT0/Pogco5Vs14Qw+NK2dEd805Irk9w3l/OsYf78epMN2TtgiBClgeS6tbx0CgubpGhQoaTgLwG/gLAvFVKfFUvufv+NngO12t/Lzh7vL1cB64OeL8gYu/6ri9TkZ08YGzv4fEe6UVq52B0hOv2332tE5/C5/zhAYR8LsDXTUGyG0kiLLvaTZOdKq8wcQ8/RHRvRaDEIde7LQtppIqC/D1ESy4QDZ6xGhkUygNvHFBfWJI8kf3q0mqddZKHTqX6KEYb/smvGXAIHFPZk9ityaFe+pRVswK5PrK7jyRf+yBBno0S+Y/iEQg37fMThhkkOWJWnQYfVXc9WHd4574v+MgYdKWV5luW8o3K3U2rL15tnLfOOJ2F4VvjYDQQ1SrlKGjoT6+crap7GMMt19An/nR0hjvZc1IysQrFZsiYE4Dl8YVO32xghwR9UGJ+Os2iMgHB+4xYOs/8dLb87tTOvV46zze5+agvCXg5uX3trDp5V3HQnsDdoGPGsvV+Gpn0rAm7DhdcdWLdUUvMne28qXvwwOBeeMLffCRwQHOyILY/vUJGM99B/6Sdj9GVjRe3TWmtHDpf9cF3BXAtCY+/iVMlNlTeqrTqKy06tSQYxNNJpgMcht86vMQzDWCdW0A1sAd6U9Sm1sux1KX5L+VSSeniYlBICSZJ2nSuWuxFA0o9AupBjaJqYVdJunD9PZBFidugKFlPNQdr4xuj229/0Ao5J6SgwnYJZ9e6gP4h9hxmNaw3mRgPY9mHFJmZpMrbLuuU7hOA68xv2It5+57Pnxe9OqiVL2fHY35LOqfoxp2gpMiyoNO5ry9RmJcWbM5HNuXKiO70bK/k0
 C8KDGTKY
 N51gzeoeldAFwK3WWUbMUVCMHNNh0NesQ5aGweVNcO3joTMzgC9YrbyTIlVOS2zTqBA5HtdLne0hpeYjkpKMjYwC2eTqDrpvcmpk6vVSW1WomOLJD6gdyOqF+gbMRwGq5ub/zN9t7j5j95TgjneDXaXLEJcMRZO47y4c9RKiUtOyJLqb8tZsh4fXWQLhiHbmhRah2DeFT4YtAiWKJa72yHCWLVLcTp1c8HAR+nSxoEnM+SM/co2bxG2HIGLXo43LlXv8pP31SKHS2G1Mj2yAURQQTpU3Hm/DJIubMMdvq4FIucnodNCqRnXDPNgBTlIBW3O0a3gBstw/WzFKhebVg/P1lJ+N5u8jBXyUaTIt7B6eY4JHUnjsGY2tlUAXvrszgYuzeNmJJ1Q1XhOGAYoKKt2HTqtuw5gQT1r8Y0DQH85t2WvXXFbumy69LLgbpodyf/zKhnCfg0c+TU/LqV5VuqjRaTPj7EeMn+OBdaGtIAWunf3gq2OvIJdTV7dvPwC0GwcwvgT7LKVE8dFICY8HsVSADm4V3oNb6YWAWWm1DGZ5OX+SIKkVbtb649g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 03:39, Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
> 
>> From: Hui Zhu <zhuhui@kylinos.cn>
>> 
>> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>> 
>> [LLM-generated eye-glazing wall-of-words]
>> 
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

Great. Ever since AI came along, people's commit messages seem to carry way
more information, making them really hard to read.

> 
> All the words you sent are potentially useful to reviewers so please put
> such material below the "---".  It is still accessible to interested
> people who follow the patch's Link:
> 
> 


