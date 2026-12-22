Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85240606A6A4
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfsXP56m
Received: by kanga.kvack.org (Postfix)
	id 35CE76B05B2; Tue, 22 Dec 2026 16:00:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E6BA6B05B3; Tue, 22 Dec 2026 16:00:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 223926B05B6; Tue, 22 Dec 2026 16:00:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EEEC26B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:00:14 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5EE7B1614B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
X-FDA: 85572836748.09.48CE72C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6F76340011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:12 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jfsXP56m;
	spf=pass (imf17.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973212;
	b=xlEi3rR64zulffMSB2q05Oer10ifzP6JIvCFx4mWrjnVCTuGQi3aEhEii9j+7VfaAZ03oR
	YMu/OoLTXmWFPyFAFKloPjpa401UjjXd9g02IoeP7x2mgc6eXaUCNjgOt62B8p8jD/+aMF
	r+fzL/kdJPmncT9Za44lBh22BZYCBzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=GcCHXKUcZIUeNGGkKJGxgLjLQZudQvtHJXbaIeWp+5g=;
	b=W8WgedYBEIYJ72ulzNIlLc9SC5f2s2l3y7d3d06o46qNuAyYU/lLFKzWwo0zTPKApgd4sC
	jFj1xoUPhU3OBnMZFD5UL2S0AzMEQWH9cAqgvPXfyrG5iZqeUsZfEzISIp07DJrGH9mi9/
	XvcUjWcAagKpnpwb+69xhi7u/l52RF4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jfsXP56m;
	spf=pass (imf17.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B52B044D76;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98D681F000DD;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973211;
	bh=GcCHXKUcZIUeNGGkKJGxgLjLQZudQvtHJXbaIeWp+5g=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jfsXP56mbi2sklAoEKofZ/AiEe5XaHXxJ43VlHknuUSxWrZuHOiGdN1JJ4PYNmSCT
	 VicWRGYg8SoeotGW3OsKhorXUWnqNkJL4KFwpDuoHXVTue8Tc7lQY3/Kiz1XodkOn9
	 WwGWh+AOsFpKY1mb4rNglwgK25BzPmYFgiAyaAcQ4I4TeZt5DbvGoLQ+UlT5OJHbgn
	 9ZU/l0hKti8BayoNouGVXrm1v2xonGrK6kAmYAoAlzNMe9g1k/MXgEofSEy6qQwdOd
	 uM81gUUzmV/+CGp2z/mZZW+OVRZjSqXrPlbmyvS5CZy4BQZlrVA4npbMljnT1iidz9
	 g9NqFmUW4DDMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 8DA7F380823D;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
References: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1
X-PR-Tracked-Commit-Id: d9ff51319ccb94098dc7a48ba04c1e4213e3922c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 204d9a62039b78714199e4e77b03d07618af1f3e
Message-Id: <179797321034.1264424.16491855944259996244.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:10 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Stat-Signature: d83zmijekmpcs7g9midiopwwkfgncw6x
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6F76340011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797973212-161099
X-HE-Meta: U2FsdGVkX1+7PAaNe9z3AFXeqe3n9Jgxr1INHWnbvKG3wsGME/O9gQwpq+dLDl99ugbYzANBnlQm5OlqpTa9p1AFHqwwbZU2yDiOnnNi8i3imWRCzO6LAV8sT3dGqlefVYSbhyhZRNCZ87CNJ4dSV118aSpf+iLZjPmET1zApxCHkRZewR60NffK4DLDwtMt2AJ5TK/7GpDFVfQ3MKy/gScElS/F8hlQA1Sj2KI/3QJrehjXNCdu5Zv8O6P826QASjdgY+KPI85okFYYnthsdkQHXM06ybLr8QShq6M6isP2uKIBGBrn411XI/7zKN0DAIjJmqiqcro3upsLBuanTUAeAz36F1i18yetYAOfoIKjWxz9ioooPfacvAaMr/Wg3jyf7Ig/Pz3bgXYvz+EeC0jE0m0FkwsLObZHoh+03g6P/UiKzuOzejjRX9ENjrP7cU5tBV6Ejsxb1JZack6yhDu4LVqbovXzPYcrEVYsR7qMWAVQaY1exfgLhSTaJ9V5wwzkm6ivfW0Lysi8p4qZDq3RxXVtH3PbYyeX8gP+F5JHiWxS1xtVk4ZFAMh7PDTEAjnYM08tg+4lSHAycCemQxEDzjLi8ncb0DIWhmc6qMC5qAdosPPEQ8w2vn2kqTyuoEzrddEv7vO/5uSzMcfFxd0V/h4kO15E0TWXLrqx8eYE72vlENt5pZMud879tNyi6nt+u4JQ/UZmM3VqKkMw+Y6t8xZ/lD7GDKP+stioHQEC4/dS4fXP587+HxVCUx0RZQfx4yb6zsMSYpdf9TP2eC6b9hVJcH9/BlkVbuWRphrQcMmpGfb9rw5QH2tSdABPWZrJFZk9cEJ0RqdbrXPuJ/eofjMwAF4C6A4H9GX8ggO06n++SDQRcnV9cPD92x+JdiEJYLzM6vIyjjCo4YAYW8HPcDjOohwdfSdzjUiwJxXV9L4LnsRXD1icbuS0ZFp8r0i71V1VC+0EcOKqiU4
 AS6Ropsc
 o4wsWAl29sik84LhHo/OiA47HHgJfMfCxLND0bcb1D0dyoLlp9A+O/Y7F5Uo5Jgp34RhXoJJCiZILKbOmGZhW6VnO32nr8AbiE51OCUpQMyLD0IiNWa70Sn7+3mFd7IhSOZtpU/jXBZx4eiHycrRxjNs4k0OlGFNNTBoGnNs0F9ikDh+0WLbB30bt0y4UQkNuN54pyUvaJ/J4Gy0VU14SsbuAMGC2PfG0CCocMYaZ4/j5FXyEZvZ3swBp+J9Jl6M//RVDMixunNFOLz9woE3buSyXakznthSJILU/ZrWX62lYgHVnGpp6DGgExBR0KlDpargkDBjRL5i5+NxunqxZMCA7uKOSc4dpF3PIcdggyfLqdqGg9GuUzx84rNB8OxDCb3VTkkgiqyVr/hU+L3E5TPdUz6udRPrAsLdeG+iZzCBf96y/U5j4+x/aJ99kg82g1YEkSXkrb+S+E6fZ/C1kbiGA/Er/WbH2EjF7CDeVqt390EJNleTFIXsrtIYNBnQhe075kRvmeH6xa3zllXNoe+IbSCq1NV0UyXFW37f+jtI5cKdMwMTHvGh8t23MVFikjIrlI5NeTn4y7dcfuV4AfBcrAbvF2ZeUsUiIfTGcF0ZeXMpz/aiXDrSnkiFEGLc30TybF/EchGYQNmYCAncxVOaVaWMJ/0u2LXAjJZF2fuNpcpJSblCzpCJQ04qTUN3/4UP/HHI3tq8epA0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sun, 20 Dec 2026 11:59:52 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/204d9a62039b78714199e4e77b03d07618af1f3e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

