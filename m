Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E345E606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 01:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVCpOrpU
Received: by kanga.kvack.org (Postfix)
	id 3880F6B063A; Thu, 17 Dec 2026 20:48:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35E7C6B063F; Thu, 17 Dec 2026 20:48:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27EBC6B0647; Thu, 17 Dec 2026 20:48:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E72BB6B063A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:48:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 433FEC0580
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:48:36 +0000 (UTC)
X-FDA: 85555419432.18.456254E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id AA355180015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:48:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hVCpOrpU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797558514;
	b=PbzdY0z9ErppD+HcpKl+euDDRbjuDRQHJ4ESKmNYs7SuVkEzRV5R3jUUkE4+xhU5m4DqOG
	9qctoOctVx3x4QDTnzm3C2w3p7YypuYuDW5iD2+RqvJOMzcOONe3kebFOnbjf59mAmKolJ
	H1r3kkXmCmzrlNtYypDfOJa06rfVxBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797558514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1W0I78XQ0foxbCaCOCBUbQaklIOa3NrwggaK8aF3qPw=;
	b=y6A6UM38T0o3bFlO5Pbj8vWMDA5xnsjXm5+KYkoKNLNabfST5zSO+hCX3Q6zzBZBiq4ukG
	dEcMtS+kd8rMrFHu9I2jNNOcZZ9PagR5rmy5f4ERoKfxxYMqtQASkhqFBgyW8BEUrdK2lD
	vMDN1Y2oKQnRqvd24EJyIoAo7QLvvXg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hVCpOrpU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DABF44465A;
	Fri, 18 Dec 2026 01:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A6C1F000D9;
	Fri, 18 Dec 2026 01:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558513;
	bh=1W0I78XQ0foxbCaCOCBUbQaklIOa3NrwggaK8aF3qPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hVCpOrpUlXLsTU9hhcbFVdXGRpss6Pb+164j5hZhy6PWE3ssbbpXE5yUsCClu6lfx
	 B+P0dB5Aje2wVLMuJePyhR/aV115eSR0Ih9H7LynM7bW7KmmXcPGGn9D866HKpXICO
	 AWwODMhZLHSu8bX9rO59W0FPT0QBrGO9H88BqsOeBjZWAa194IQyIIJ7jyBjGNIxjn
	 nCBCVktR7/8hoMQOS9hi1AziBjkI4PiFs/oQlZtMFGcmLXRtANubTUYLeujvzhbtPv
	 /WaC2wIoRxQUPQYeyOO+ajpoxxkzsdJhcxkzoikZz4kK0svj/sdqwEevhdQiu+qQEA
	 uu3ug5px8mFcw==
From: SJ Park <sj@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	Hui Zhu <zhuhui@kylinos.cn>,
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
Date: Thu, 17 Dec 2026 17:48:26 -0800
Message-ID: <20261218014826.182210-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AA355180015
X-Stat-Signature: ysycq65k9h4xsqz9cegb1jux3yjab644
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797558514-189435
X-HE-Meta: U2FsdGVkX1+okEK3bNHocbPdiUzfMhJshhJpn2+YfNMS254DEMr7jKAXTdmj+1POW3vkS9gZja2Qkd6Yck1Sq5L7SFlEl7WvRHs5Qvrt/b+xQLuEHjoj3VYgxKVgJek/Y7hIsxrroRFYOigILR7n21aladPOv9XCV/he0xHKcSoYvMC992cl9JzElyKyxfnjiqDgP3Y4lTwMgNbXy1xJa6yCnkYVboYxm93S1Bci1KS14LP9Pc6tGd6ut6NmlM0tTUHKDpt65z9t1zkipp5njmLy02dviEGvJK47g5WAR2JrNcIFzM3NwMolyLLXs16CCJvex+122OipOxeFKIyaogoQElAJJwzdieFHspsCQtO+VFhQfoi5qf9dsXgu768vZklGVasx7f2QAhkcrQDx7Na+/jYSR0TWGl9INu1NYONoUH8TY6XX5SXxVxODMYCwwvVZ41pVmCSo/FjpNVBxs/xM46LbivhHHTsLLyDanUevLwheMqB3pCgC4LRftKaDXzM44SAD2nQ6w6JYMKALfgyI/P1hvK6WyMwHBfHPUIOmRRaZOWD1DbR0Atdnh09tEyokkiaIcIB76zLkgHWlxC11ep6k6LMBawpd7CNF9iFKxvdnoRmC4FHItddqgWjs1vjAccEgr4qVV+PuA+UJLzXqovP4XFndEzfABeHP9ReRrvZQ7jg0WGIs9Hw69eP/mlmWm7yPgyQCzGIGS2FrC7WaqLxY7ZNXoLv746NJCwZswbNNZHGWHjW3KfN7VAyHtu/4MfxN33Ha2ZoCU83poSKARekhtPV47ocdqb5nR9nV96C4AvtAx1H0bGozgq55sJUijyEB4yTESGpZsKF3EtYq13fDO2/X3jgEk1KiMR6Ttya1T1pFuTdH7PlB43hMz4W5zZf919VuVR85E2jEl3Kp4qVttQWE1OT0peuXZ4W7aArjBJOxZbT8NyXBWEDxqwWRX1sG9EyCFLVfvUB
 VlPJLzKl
 LbjUfqxtEft/vn5nI+6E5LtvfsAlR6SV5ME+voS6DxIuns6nkP6WxzSzQgaZgAFlltT1f+JPk7jKSliyQvPfXmGeOoka48x8veLU1YzbNiKapDm31fFkk+q9wgVig3qeraKGXnweAw9CKW8Kbz3mAtIKZsaLcRmPQSG2f9GybEVROu6l5KXUcQ7AEFW5I6SsNjFdRpXGK0EZjC8qS9oCg9Z1I+zAvcKtPTsRUgWKmuE/XaqSElCrIak9Ndkt/+AjscgKDI5+RUXrd5o22D60WlquVgWaUkUxk9ALexmQ+JnEN44AdAOwSiwzgX0FT3k/EzWzZBiNDajM6ixw7/sgX8uuDlrdJpYJofGBwjElWwMiFTG/VPDe64ts62vMZM+3Q7xcFIdtpinDAsjO6SDDJ/QYXEo62A7bm5rDCUaJlpJRB/t+dkiULDlmvXHHMN2M7H4c2SqUgJCNV7uZ7btDhbqwiaOxEapo6QOd6kxZfAWSyp8qEWcE6JVKWJ0ufTBVvCsCbVfxY/yb42R1gSQX7dvRcyw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:15:15 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:

> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
> the flag from both helpers and their callers.
> 
> No functional change.

Looks correct and clean to me.

> 
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

