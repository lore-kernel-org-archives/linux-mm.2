Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D950606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkepxdmb
Received: by kanga.kvack.org (Postfix)
	id E32A56B05B3; Tue, 22 Dec 2026 16:00:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0AC46B05B6; Tue, 22 Dec 2026 16:00:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D20296B05B7; Tue, 22 Dec 2026 16:00:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B27D36B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:00:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 32DD1A041D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:17 +0000 (UTC)
X-FDA: 85572836874.07.F0E9974
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2CEB64000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nkepxdmb;
	spf=pass (imf12.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973215;
	b=rkYnSaCXyuyqbeDr1lnFo9jIm/rKf0K4FM6lYwutrJYw5B9wH4Z9yrC345cKe6MJZlzF3f
	edpToO1NlLdV8BTvuaC5ghrytk4qCPsR7b5dZnoN8o19gvUsCB2sIFBykUO9MO2/8yWGTI
	hSq6VsV7mYnORt9FCmh4cWXpjaikEiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=Q7Bgx6KcwP7dSM/oUsUATowSM3o4ZD0Zk/gDoZtM8xo=;
	b=wVT+R+f69+Y9vwvpR6oYEsnRXWGLFrQgQ4pTOxKVT+XZAuPKeFr0+uXKTp2cMz0bPIA+To
	N8K4ilVOJVUn11xBsEbbGsMOqo/ORHdXQUbe2VBWJQeeN+EtzmmAja9BNeGkHTUvRRJm8r
	age7WoPighX+N/cDjEZMJHpphiszPIw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nkepxdmb;
	spf=pass (imf12.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B8CE62272;
	Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8CA1F000D9;
	Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973214;
	bh=Q7Bgx6KcwP7dSM/oUsUATowSM3o4ZD0Zk/gDoZtM8xo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nkepxdmbqYm85T/ejXUzSs9+cRg5NnYNpE/bCb7gHzVLfmDQ2gNu1F0tBsrnx0E5y
	 0QL0Qugx9GgD0Qkxu0t2KN2KmHwp0LoPhXg4LT+gF+sF9/Xqgd5CMm6tntYgURIRai
	 Kz5XRU5VCsKIRaw5Bb2gZZ4pUiwB064/zwgn081MqEVo4D7K5PZZycHjRHPnnxTFje
	 t10jfaSF9tKeJTbAuHFXEGl+BoVK5oA2s6HIEdg4jwL2ppP/5rTUVAjcgy2CeV+Ipb
	 FMsWRlmAatbTC6FVyeHF6LBbxi5DKUr/OtZcWS/r0s4f9VuTXqMT4H0YIO2s2BVeRz
	 s41lCKlI9mnSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 4465C3808236;
	Tue, 22 Dec 2026 21:00:14 +0000 (UTC)
Subject: Re: [GIT PULL] Memory Management changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220110132.7237-1-david@kernel.org>
References: <20261220110132.7237-1-david@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220110132.7237-1-david@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-7.5-rc1
X-PR-Tracked-Commit-Id: b19b4bb118f0b195b778c50f508fc51bdf139056
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d544377548e72e2c9e3e1f30121799f77030d16b
Message-Id: <179797321297.1264424.17474423994270463204.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:12 +0000
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Stat-Signature: zcqitupmokweetnmk33zmousdt314b6z
X-Rspam-User:
X-Rspamd-Queue-Id: 2CEB64000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797973214-301898
X-HE-Meta: U2FsdGVkX1+yTGHVf6gRLXcG+jz8maTann7U7VRATvUxy4zK77kSZUXu0zs3UNBOUZRCN5EGLZmnwCd413O6oA+U73DGf4Ed/zV6sFoRwvVll+BzESEmgHWlZKBiqzR1e9UvAj4YalBs4kmtFoQo7OuStRVBwU5M9AtetK0zBJH/sQyMbjB4Atjm/0a4Jpco/2w7qreFiM0Zr4NF6gt6j+QaE7GCLwSOwXd6L29da19c/FhTWbgN8oNzRTbq5jGmWhgnhzbuZoQz9lqbO4MFXizx8MNjGXJvBz9eQ8NWRLTNZy3CLT1deOi3AenOUl9VmK35qXvvMe2NrLsYphwRflVoOpo60+/A5FduR5vIxweNld5l/+4ME/Vfh5lo2cTkydC0/LsceSKjuZK3JfvMcjuI2pMoHxZdt0v9ZxvKibWt0N1c0XxAxyuTT99YdNSBLU1VSWVgR8YUn6lfRCUa9F6XJIV1wMtT7EDcvRFqPkVKcPEiWiv/Z5GfEQNTm9X1bu/awoO/JM3N/58A44eGlJPvpl2bZsuETX8EhRdbR5bMUhWjcciJxau1Albl+aeMOjL8LsUi9Bm2/NjsROjMWK+IKO0dq0FIbmFZFd3wFDPvwxXs8ox5w3F9+U0mAS8Ocz0UwTgRs7NIqVCkZSXMtzoKf22xG4/6lqRQXbTTcfkQ67+zKT48fLvIPxfZ5yHs9TkTeChrMPzra6RvejqLv1VaVZrWuNKYzPFt6Ve5Bg9v9C5/NVR4F5A+Rhuc3m9D6YLL2LT6b/YS3gvAL4pRUEb8JtNzXfp9Y01EsWu1E15ZawCDV707mXcHa//ZiaBcyHHehEDXqZOoQzGSgA7/4zc6zTgXA03cnYvzWfdut9Sqe2ilBrM/dD/I1XfWlYJ+iNHK59Wu0Lbt9bl5jqmVb4+QA7/uMp7ipiCnQEyd7BN9Ik/L53HiCiyM3Hamdutk4JEtOugO0zwCxPR7wVN
 jE+kzRBX
 owHaYte0liJXdBNdsT5lRNwFBSEJUOmDFAx1mnopEhE8SOSmJN93XDkcljaBiimnI7Q7pstylv8cxjBSRKhzwFbSIQry2HQuIsQjRzakg5eZ9qNQnwweCZnJEKk5OwZ4bDY+GjEX+HTJjaNdcvrdUBb3uSZw0D1TE7CA0DrY2WQLiUrWYoSmIGW/vY3QdFc3N7gfazjQE+uhAH1LW04JqeUiogbWKRiqSWREFhUUEaqQP8DFGFncn9v2sZDL1o3+JhF3j0AHtOmv/cBovW3AI4+XlcbToeWpJq7MZf6U1mllTzdOe6h6RPgdibk2LYgRafuxFvQGi0tG87lVgjv0t2Rgw7FJRlIwHHqwuMnEj6zJV0UmWmhHqBn5+EVJSLgZuTcHtVnCFYoXfoJcVlGshjkiwTymw4qq0hMDXZXQN8Bzr+HLKQ5ROpjBnS6IQBtYbiUEY3+SkSEPKUsRh/eBzVmSVvFXY0THIKck+YIt0M+nav3ZBy9CN0dBJbY6rTsv21HMaEN+nkC1Hz3upOg8Jx66w1/8ubEOmGBoNHSuTsVh6FkrkkF/bwymuIKfCfUwCA0Ihm9BsUBph2gUf/K5JU/xblvCB6lWbc7oYKdNWCdi/8wcu0c31jZVp1W43ewhjakq5fSNAY7NeEGz0rR0lyJBnBV6vR3Pkykhsbk1rxyYCOl9UFKjoOBT2GB5FoxGQR5EPjpTTqyHenNs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sun, 20 Dec 2026 12:01:30 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d544377548e72e2c9e3e1f30121799f77030d16b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

