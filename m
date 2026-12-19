Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E47B6606A334
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 17:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECyv2Jrz
Received: by kanga.kvack.org (Postfix)
	id 742E26B05BC; Sat, 19 Dec 2026 12:03:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F38B6B05BD; Sat, 19 Dec 2026 12:03:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60A786B05BE; Sat, 19 Dec 2026 12:03:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E51726B05BC
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:03:17 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 43100C0DD6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 17:03:17 +0000 (UTC)
X-FDA: 85561353234.29.B5A55E2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9A2CE100004
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 17:03:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ECyv2Jrz;
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797699795;
	b=XmnpN/F/fz89htlMXbPPYhWHF45DxKA9psrZftqwjdJbxgQeZH6ctkC6aewjk4CA9c011k
	jYGxQLFW3k6LK3uG/K3uICTa7AFTExgErCJpVEXhhHfGP1vqQCjNnH5mkFilZ1lwYCqhVV
	QAody3LM5b1ue86uPjDbJzJ10QCCw8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797699795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4gvD7GuRBV/YV19bj+OL87rCAAyQ8TWSD8ymvbVHnKI=;
	b=M/kW154OjxJnPz2BC2U9ACMH8+MiRjsxeiiUMfAGDjDxWZyTSv3XWzXSeNMSLHS+MGPsSK
	OIESWIVI6Unou0tCx60V3Y9+8C/5j4jnBqqfbmTcoKE2XNIKnl/pKrtvnYkdI7ptzc4trg
	CxRuA8fFItGwWQlvCmGTs5KfLL2zhOQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ECyv2Jrz;
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 073EE60416;
	Sat, 19 Dec 2026 17:03:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 853261F000D9;
	Sat, 19 Dec 2026 17:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699794;
	bh=4gvD7GuRBV/YV19bj+OL87rCAAyQ8TWSD8ymvbVHnKI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ECyv2JrzUiF0u3ak1TJILOpyCBvsEF6o8OwNWCMW8V6qLhOBcWaxuuLk/pMfAqvUp
	 qEh5zFVV+mpJCQwTVe5Uv2Hnce4H+Mrbzh4po5VjNUm1syjVhWAMu3VPKjZxL539vM
	 IXi+Fmy8vjDKutgwVKL+yU66wnjdES8aAvgybSjB6T0JY9HZ1JKvLx4BYMiO7ytfjZ
	 TYx0ksdvC/W1mWTARJL/MjDHNqoOcoVB/OdB54tMLVO37Mm+nRvVTRiKxqJnvVLSg0
	 0Vbf46TPFBA7cttFCR6E34NqCPWMVOeFYYMlBqS6oqYu99tgpu+lfw/7fVrU+NtPLw
	 mpaukJbVnqxUA==
Date: Sat, 19 Dec 2026 07:03:13 -1000
Message-ID: <81ed67f14fffab8813e2755019232079@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: y5uca75tkjogpejpiwaj95whmb37fjpd
X-Rspam-User:
X-Rspamd-Queue-Id: 9A2CE100004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797699795-585715
X-HE-Meta: U2FsdGVkX19suvILS/4srVRwqNecVc/aIq0T5UKCXLs8MoeL/MfN4mHaV7j7naGHSdFNSFBVwTxiPSQUha5DsTYEZcEEwwZ6J3IyR3I2qxkmhdgqgsnwu1VVIF8iO4C/tcn+LDPPwvD5eHybGRcykDHyvAul/GU/tKCu6otgNEAfk8Yn24v4uBWBLwVaLnKnaX9jHNxntcjaBPtQBezASw187CIMCql7vzRFQ7AjtP017jYt/ZdP9FeBTVlSE4cRhM8S8FQZyxJAuA3FsdmKJvGyEbovXiedPCLFdSi+LpUwdcipIFSm8X/L+RjuCeFj+2Vpc70oVmm0zQqNFNxFPLPkGPTdDfyr9iYnHKsLUlFlbvenM24wZt2xahGZAQHfnNUEAu+/2ZnRAj3qJ5sMRPyWdRc+5Gn0h3tz5O2RoTqEqdP24kv6mpXATQA7qc8pdL9XOrKAQkencRMi9HhR7vINP4DRDDfCAaO5gtktGQ5alSx1vPcAM0E32N1AflLP6aBcdme23/oUQyf+OQAD1IbKMEFLuAiP39rNWinVZ9dhfYGPgQJMEAD6p41+1KEAbSU8zEi84CtJrD6w/sGcDyxDYK4rBcr225OqNxqmk5nx1Ji6JsqlYCFQ/YZnnvOBi5ZoNAeauhI5LNCdETge8k0zC2U+qUMTz0oz+R5BbfxZVlRqlsIN5BAufZLK9C1bxgvpVG3mEL58Z/dMPhmMrSh76rPuzFkFQ4e1nObKT06ZpIKsCa0udqqIa4MirXn2N5iWVNrNzmkGwlIVtAx53kp0MM7iRegPr1KcwOFjDFMg9kuRyfcylwMmJR/TIBd0GrUIRC2fYQ8C9Xd4x4FJN+JLvQRFrsVyt3m+p1+CONXOPIN3t6R6O+dtwKWxw0XHFYDzP6r2hPlCS8bDBHggYNCSwloOMPsCzB8wj149lmoCs0kx3PzNoFQRTqY49OEFUfGb/2dWGu4yy430/AY
 1Nu26wcC
 6E6Xa6A4ub/yZUwmf/JF+jxD3tpPg63FwQsdsnTtLJUf4PxQiinqwnKwS8dnqEasipsfFJW3nkKBxFCUjbQmbA8XZykVKgVNwJPNYld5JooEI3EKtdyLiFbQiLMwX1UgwfjL/pmtnlkekVSMFmnsb7pJ2lrfqX/61AprvcEB0MARbb+ztF/lfrhsxhkO8c1n8FbU3aeHC7LSXLZtW15fBPYOO/OwAYdueFm2GqCFEPLnvpxSYexvm6vZbA4M6+jymF1h9Wy8aP6fDxnkZkSueXBFGxdIil7ycjaIYSEE7F6DK2tzrK6KnouOOFKS/2UuCLjvMa/SOnagkX8Ws9XOiHjbLpQnZ6u/gdgyUYtBspiAbOy1YvZe9LFQ5XkY57uDHMIchfEfj8T2bHE6J2zbG9Dp4jkiAXImj3fvvsSr39syNXnLDLKCx+SAhDIxPjNtltidvwmG8n9V2j0/bG4m3Hnc9eB9AQcPyxlV4at8QBWBsc4nL+89SaON/DGOGjjRFjbyimw6jrHpd+NMCGcS9OYGanQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Shakeel.

On Wed, Dec 09, 2026 at 08:55:17AM -0800, Shakeel Butt wrote:
> Patch 4 tests cgroup.kill in threaded cgroups, which must keep working,
> and in invalid domains (bug 2). Patch 5 splits the kernfs active
> reference handling out of cgroup_kn_lock_live(). Patch 6 moves
> cgroup.kill off cgroup_mutex, patch 7 does the same for cgroup.freeze,
> and patch 8 keeps the freezer state in one field under css_set_lock.

The kill part generally looks good to me. Some comments:

- 1/8: kill_seq_changed is a bit of a misnomer as it's also set when a
  walk was already in progress at the time of the sample. Maybe
  kill_raced?

- 6/8: Can you use guard(mutex) for kill_mutex in __cgroup_kill() and
  scoped_guard(spinlock_irq) for the two short css_set_lock sections in
  cgroup_kill()?

- 6/8: cgroup_subtree_migrated() sits between cgroup_migrate_execute()
  and its kernel-doc comment. Can you move it above the comment?

- 6/8: Can you add a fatal_signal_pending() test to the re-walk loop?
  Keeping the loop going by moving new tasks in is user error, so I don't
  think it needs more than that.

- 6/8: The walk doesn't reschedule while it goes over unpopulated
  cgroups. Maybe do what the freeze walk in 7/8 does?

- Let's use a single space between sentences in the comments.

I haven't read the freeze part closely yet. The following on 7/8 is from
a Claude-generated review. It's fully AI-generated and I haven't vetted
the points.

- cgroup_freeze() decides whether to walk a cgroup's tasks with
  cgroup_is_populated(), which is also true when only descendants have
  tasks. cgroup_has_tasks() would skip the cgroups which have no tasks
  of their own.

- cgroup_freeze_mutex may not be needed for the freeze state. Every step
  of the walk sets a cgroup or a task from the current state under
  css_set_lock, so two interleaved walks end in the same state. A model
  check of two concurrent writers without the mutex found no violation.
  It didn't cover freeze_seq, the cgroup.events notifications or the
  order of the writes as seen from userspace. Is the mutex there for one
  of those?

Thanks.

--
tejun

