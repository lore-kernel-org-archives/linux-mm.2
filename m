Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60EBC606A696
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XT8mOLP+
Received: by kanga.kvack.org (Postfix)
	id 56BF46B068E; Fri, 11 Dec 2026 04:03:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51C706B068F; Fri, 11 Dec 2026 04:03:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 432556B0690; Fri, 11 Dec 2026 04:03:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 228AE6B068E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:03:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AA561A86B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:03:18 +0000 (UTC)
X-FDA: 85531113276.28.AB97219
Received: from mta1.migadu.com (out-142.mta1.migadu.com [95.215.58.142])
	by imf19.hostedemail.com (Postfix) with ESMTP id 834AC1A0017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:03:16 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XT8mOLP+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.142 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796979797;
	b=Yyf3rxVhH4iuBF/CB6cpPN70UBy8aT5w74rJyDBZHqxoJxVIDF6U99DIFX+A1PQT+BX6fk
	h409jFmbs+bzCo2d39M2I3KFxOvSlh6ZUGC/xkQue0gz3awe4oFHJwxjhefeVpltPgEei2
	tOfek6NX/nqC1QUe0kicB2jkZBMRg5c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796979797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a0HHSpfrnwwHH7g+S8AxNrgUtNWf7Fcn6ynVoYQ9AW4=;
	b=oNxf4fuzE0/PQXrlYhgixGckKt0dBRL10C9sH2L10vXHYsOBeNhXa6N7RV7de0gwOpkASm
	cG3t6XOz/tJ/U2QOJXI/GloTKqY5JSkTEDsHm+tN/z5Z5XKfC1PzNDdrEN/Y6oB7jQcTko
	FbCVdC7CiZoLzterB77S+QhEtIGOp3s=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XT8mOLP+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.142 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pBBlLHbXid1RRC07rSvAVZ2UkVviK5se67OMZFUtv98=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796979794; v=1; x=1797584594;
 b=XT8mOLP+xYL9BUN6br2rhLjPl/zqc06rg4JO3ZXp0mUCrbeLw/H/iLPBTtZvT6MHGAkfErJa
 Eyf+sLxpFOhKQdXGA+fh7jjwVNfHC+EprBa/L0RUII9JaImEiYGqwfJHj+5CJmNmWbcXJaMbQs7
 h6x+Oo9+KHOpEqsreRFUY8s8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ccebcfd66a6fc730;
	Fri, 11 Dec 2026 09:03:14 +0000
X-Mizu-Trace-ID: ccebcfd66a6fc730
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Yu Zhao <yuzhao@google.com>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Brian Geffon <bgeffon@google.com>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg attach
Date: Fri, 11 Dec 2026 17:02:56 +0800
Message-Id: <20261211090256.3219912-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 834AC1A0017
X-Stat-Signature: ucid7dc3e74bux6xo1x98w983ja15w9q
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796979796-791947
X-HE-Meta: U2FsdGVkX18NBte+tpoYfcR3TcSb9Ug4eE3SWgWT5lHD44G350RorlveLoxZA/VAgTH0ZEx+eYK32wDFL3p/fabby8EDG+wMW+klTtggzAaQz2Dyuicn9BXkX9rFipdKjjbrCkBe+eMVEWTFq4uh6LXN46q98aG9ZkHQ3QV2kxOIJn3VAq2A1hu1GBJbLPla8WBEDd1TQdKzvSkZGYvu12olNZ8O7Zw58RGr8qSjWjJPy7PMGWeE2h2+n8cBtWjH0IMZTIwTk/4bLRFSdjaK7HXlKsZOgT0y16ngegmaMof6gZg8USF8a1dbmPyvXU4Sk6Pz//lGiCbxpAXtjImdrvZVqUxLWyR/GcKKdBiW3WdDJnkfTEiK2env7zguJVcyiLhLXtDDMCILfjLcaf6GqsUfAjT3IVqxwx2PcGp2TCtnv+w4uJWoCOTdrQGEDf2O3uzLNhM5z/SRH4XoAqAuqbfXiBMNnBmIbJ/Ws1zTbN6UWW8KrUlv75w2b3H67imaTHBr4RJfXRVOhwty0GFcKI7dJ8Y8JfuZJHnjPf09ZRVX7/H36OU8QaLJydnc+RZAIjJJ/UjUPg3RhGivbYblwPxUblJ6ad6FPv3s6HbnfYAno9SGDoHiwfhGb26nmSczlo7cSjNlLdtykXofLdGjd5NMvUZofRUteH8oalyF/tViwmtjptTPqfhNxeUDdiq6zUzIhA5TOjx3fHe9f5WIuoww208/GVkBtzF2c3nP6AvndhwNY46TrafsYSCNDaKs6lA/DM+fRGLygzcbetpkUWGgIY1I47ufgyIzGlIOE4c7G3lQLXkm+E8M/+X9OSuTTz4P025VZ4gjzErrOZWc2O0Z6U3/Cikf8VR6Dp/NAzh1NBJcN0JNYi7r6h4wpZ5Hc42R+IzPtUGtzhqehNqrsy/acp/Bd/lOnF6cu52XwIPJNf8xpNsJTXemPpqy5tUM3P/GGT05LKTlw6xrfGE
 nDBrKu1M
 d0KLCYNDnhqNE90eUeOb6N0eTSZHHuljek1KzxFNE5YMmp/IPOR59QEN6mDnObNND9dDLQ0rkoG27tn8ZWG3EAeUPbll+m8DoauZfOeQoslzBxVx9GK0ycN0zTZ67ddi3iGsvtCv9/0G2/1nIc6h/mhA2l6io3FTj9ZgfgTUXZRG7xpRwuxMJAgrFnLoH4oQ0wcLYhuZP4l7WDMNyjNoEt0q7Di9lylKp8fvtmnYD7ciT5+hgK6W/1/eh5+OQiZ/pftwl61uiIXrbqkSNo7AGd4F+50sZhJqXEokKP6GMj70qCBs0zxX10MzTwe06pECW2WnZRERKPqJPn3fFdoNaU0oY2yc2Lc2g189wBkO7OrIOyLGzUL2IrUSnYeO1rC6J3ZbanKv0ruCiIe87RM/YlSHxM+pi6vFUnW2Nn0dsiC8DchrevtolK8jYHqVfB9C2rbmDTIYGSygA4ozED0iHVmsnc8rPRmgQHcwC2CYlqK4VUVm85oM/kApvfjfKuXUOVUQR2laPYvNgbqWM4eOeWib1hjZhjSW5mCOB4exTNCq1zG+pXseYTixulH9X5LeQpkjb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/12 01:11, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
>
> Check every task in the taskset instead.  Skip this when MGLRU doesn't
> walk page tables, since lru_gen_migrate_mm() does nothing then.
>
> This takes task_lock() for every task being moved.  Moving a 256-thread
> process via cgroup.procs got about 2.8 us (26%) slower in a QEMU/KVM
> microbenchmark.
>
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Hi Aveline,

Sorry, I didn't notice you had already sent this, and I sent a patch
for the same issue:
https://lore.kernel.org/linux-mm/20261211071357.3145640-1-ridong.chen@linux.dev/

This patch looks good to me. The migration is not a hot path, so the
per-task task_lock() should be fine.

One more thing: this was the only user of
cgroup_taskset_for_each_leader(), so it can be removed from
include/linux/cgroup.h, along with its entry in .clang-format.

Feel free to add:

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

Thanks,
Ridong

