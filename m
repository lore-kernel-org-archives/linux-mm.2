Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0732606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvJSqLnG
Received: by kanga.kvack.org (Postfix)
	id B931F6B05B5; Thu, 17 Dec 2026 00:10:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B69E56B05B6; Thu, 17 Dec 2026 00:10:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A80646B05B7; Thu, 17 Dec 2026 00:10:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 803106B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:10:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0C450801F4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:10:08 +0000 (UTC)
X-FDA: 85552298496.28.EBEF271
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7CC05C0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:10:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mvJSqLnG;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797484206;
	b=mTGvu9RRr3IxTE6hHOon0E9iMpoI6GeTUWw0E1MTmlzH2It4hCHtAa1goP0bFN1ZA/+r3o
	H5cov4QMcTu4r+lE64AMIVSVpSYLJ7ktOfVRa4lp0whZ8YtYIXCh30LgSeUkBWF9Bj21pm
	TSmAwwpnKKJB7i+IHxBNFfs0Ilr/ufs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797484206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kNLTQV1+BrAn6KBzoSH35G87/M/WtMYOhhnC/aRFEpA=;
	b=KxDskFXfvjZa8pKFxYDbYdsddYFrjhfM3bjq85ndtEuw0+KldqQ1FioFN9AEFoID/Fj8J3
	XAuJnIy4Mg3Lwe3/cxc5Q2VjAsGW2uRHQh8OdoQ3EdeqTJzgoLv6bwy5/UqPTJZ08pbIqE
	x+lNiB9P7lRns6QLeXhkuTZl1jMjElk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mvJSqLnG;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0141461B2A;
	Thu, 17 Dec 2026 05:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680431F00936;
	Thu, 17 Dec 2026 05:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484205;
	bh=kNLTQV1+BrAn6KBzoSH35G87/M/WtMYOhhnC/aRFEpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mvJSqLnGuduMqYhPelCdMETaNbjofEQsMXSDDwb1kIY8YEU5qjpDo2ByeYcjWUime
	 mDCrUdj9eUDsNF/ZWayBbRUG+aTc2GcMhJMIDph6HLXtMGT5KlequNonBkEefXt+3d
	 frmE26/ccaA/iUHKP7j0trn0Qw2+9HhL2lehE/4vc/0NU1X7MIV5SUanf+bX0Q+oxB
	 QPvmYYWJf3dGksx7v0oagBD3cAFUGmBYNQEyDVgQ+qfDvw+kTkYz8pZPKwuFay+54p
	 S1cftgU0PbRbD5vvoRpq9gph+ylj3wxZm81FSgW0LYmPC+1BIQVsoaDjWI4Y3CO9u6
	 Ms98lUSeKDCWQ==
From: SJ Park <sj@kernel.org>
To: samera liu <liusamera@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	david@kernel.org,
	peterz@infradead.org,
	mgorman@suse.de,
	ying.huang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
Date: Wed, 16 Dec 2026 21:09:47 -0800
Message-ID: <20261217050948.160703-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7CC05C0017
X-Rspamd-Server: rspam03
X-Stat-Signature: 7uof9rkoan9dreseneggpeun8sd5ze6d
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797484206-331521
X-HE-Meta: U2FsdGVkX18gPdqFrNjyX81gfYYPQ0ImXGC0Cq3m4dUZggP1FYzcgLZHK9A7vAkxpWj83qpzlOeCtwYFSKCmudpA/z1KLOgW8K+F2w/9ru4cIGjrrx+zLETwop4oRggC6guJYr+yrNPFHZslXds7BzfEO4bgmOYBegtvYyfWgnBMVciY9zzDCr9d+Q3/GEay10bNdJo5AhqKvOXuWfIC0PwBja074/fVWJKeVruUyWUiQN0S/Efol/atBmyRRO15B8duz7HuF4VgfUT8kADI0HVV0G9JFdG9bH+N0W+RrBIZ7BwLg96P/6H2gGQIBkR7Sxqu20FvaYEnbFSi+yjt0xEpWGLd2Mw6iqkjRSil51EegHtpanfpVtnUc/22xWCaH2a02E8J6oERHsn4oLuVC2T7HDgdGvLPKjFfd8acIGa6c1gAMHkeWmaGwyiV892nIZbeI33+KmmmK56JCgJkZypDZ21brsDbLxykOVk05TIVRJizqVXap1JZUbrC33MCv26QLsycusC4kVBGbtBI43EqTjM860/AC3vHjMJTWYLIibk8NXmACluXOBOexc3bcfkO1qvgdB2lgtgt5aj5cNvE2F8WbIuCsCeCYaaxbdFah01VWgDQKFI2y68tpao6yITYoJGG1LIiOYM0nsEC0oDF6ZVDU1GzL3lav8h07SrDUFuuLHgJaQUJch7JuvqH2mlcquYwhkyvZCbh9J/P0UC6yhwe2T5yab5wPS6xBkyk9tmx4qydv4VMCZN7aR7YyQEzbtQPHvn/njqoAwBis7jzByZatdvaP2/z20VzpTMBHNRbJ+dcYOheHuc9xtZ6WtpHYXA01RwOVUIb8X1qGAO76lcc4/+3GSRGMtRRw1XJQDD/S6/wQ5Kytthk9B2sZ4lO1VTza6v1UjWZ1thDn4vAjOIyvjmoi3yTk5gxBTyiGJgM0Cjj11EAaCIZ/UKFc/Eb3g5sEWDxfhy6nJI
 APYhDWdC
 BeexmPlMPC9U+VX242koe5f96wXJALL3SZh/Tp776Aez77qYNqAS2lZegU8b9mSlIzp6/gtNxnGg+s5T1If2B9+rG33Jx6zlQ1LBxStp6pE8POjUUdbN5KKy3akY3vlfCmZrW23u1iiP54Fy6sg7v+BvHYVf2M8qy8436fSpKkU4MzXTIjDyNG5b1ql6emOIwbdSOl4TSWS1rD3DEqpH/NguAdyBW87fGZRde5zy92ZNum7zmyTY+qjThOvcp7/0iASqcRuQIwc30SepmdlZMMU0ieeV8RZimKBryQICDJWNcvuz/fn35qZIazMYqW4RwMium0WHFMWCdcXW3p3lTTzLf9oqcZVislGKxXSJA+0uLVqL9aHHt/Cu8fpJUVwHr3jeVpHMSB/84+8WrOeTooWF8mhUmj1YyL6LLWeRtLUOl+x1Yb5mtJRf3LBfXFcq+d70EyzHpJ5CI6k2qxBBRWNmSEL6kJhAHxgdkCBripKaXuruvEgHY/X5FRm0jZ0MjxT5M
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 11:15:52 +0800 samera liu <liusamera@gmail.com> wrote:

> Hi,
> 
> We hit a general protection fault in task_numa_group() on an x86-64 KVM
> host running a vendor kernel based on Linux 6.6. We had changed
> kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
> targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
> kernel includes a downstream implementation of DAMOS migration.
[...]
>   - DAMOS can call migrate_pages() independently of
>     should_numa_migrate_memory(). A slow-tier folio could therefore move
>     before normal NUMA balancing replaces its timestamp.

I'm not sure how the downstream implementation of DAMOS migration is made.
But, it sounds like according to the theory, the issue can happen with not only
DAMOS but also any should_numa_migrate_memory()-independent migrate_pages()
callers.  For example, move_pages() syscall.  Am I correctly understanding the
theory?

[...]
> We have no per-folio trace linking the faulting page to DAMOS and have
> not confirmed mem_node at the fault. The migration sequence above is a
> hypothesis. We have not reproduced the crash on an unmodified upstream
> kernel or tested an upstream fix.

If my above guess is not incorrect, I think trying to reproduce the issue with
otheer migrate_pages() callers such as move_pages() syscall could help proving
the theory.


Thanks,
SJ

[...]

