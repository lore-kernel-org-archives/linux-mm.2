Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1039D606A680
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRbJm1im
Received: by kanga.kvack.org (Postfix)
	id 1632E6B05B0; Tue, 22 Dec 2026 16:00:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1399A6B05B2; Tue, 22 Dec 2026 16:00:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04FCA6B05B3; Tue, 22 Dec 2026 16:00:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D86826B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:00:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 61A6B1A0316
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:13 +0000 (UTC)
X-FDA: 85572836706.13.628A7D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id E2E07100024
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRbJm1im;
	spf=pass (imf14.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973211;
	b=PN4S6nYPkGASEW+Ljxh1glk3ZtN+1NSDZtyL8LpMkVlhav6Z75ZOKEmutUaFwtEDmGBsfZ
	GXbZnGR+t7Fh6IJpIiU11UXI+O4vqhNlIVcWlNAvAuVIMSvRicMerUvRVnaeWOgUW0yQCe
	nipKvq5JgmqSj/cTerN+KyZjQfFpgqg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=WRNPDpuz1QAP14mWI9bKC+etRABltEmSXJoLWFgjADI=;
	b=fv2khp/Y0j4WbeKJKOYCNukDuBNJ5kkflhefZMSaxcjw85t8Bmm4KPRUvOket8C/10w7va
	hh/U12luUn7d/zdtmXyhJrEaSAG9/137FJxDHLN6cLuUkJPgAoIxWjAs1xIDZ8p9pa2FnT
	nGNJHVeBkO4okl3AdTi3eSquzcwZjgQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRbJm1im;
	spf=pass (imf14.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DD7C4354E;
	Tue, 22 Dec 2026 21:00:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13891F000DC;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973209;
	bh=WRNPDpuz1QAP14mWI9bKC+etRABltEmSXJoLWFgjADI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=IRbJm1imjm03qwikAEiEShWYsCFxeRS2+zZV2HCnJgBVRlFPxIz8XWr230ZXEEpgj
	 c6dB+ParQI4Z/lxTmETs9P6FQLu0Omii2h7QBxDxhSqTEy7Q5Zo1kEfOeCqAV3wW9+
	 4Iei63nieJGzp/0fJZVOsb25an7Zy+kfLf+/Lbq6amPgxjE9jnuZaUWOBFjsEO7n3p
	 I4NyMeH8FpDnvZhIK/+ZO+jKH/8JM3Re7SZ7UaxX3g/cQ8/LPlcyE3TMPiM3vBnMnL
	 1ze68zy+mz04Pw/EM9r67UxWbnG9DQI03fZJq0EBvOyER6iuhuKrDBVulWzN3LFF+n
	 rSXvSEz5F1bDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E1A96380823D;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
Subject: Re: [GIT PULL] kexec: updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
References: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1
X-PR-Tracked-Commit-Id: f37797b0fc77d9813bf935495bd5d9c025f54b9f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6bec19c7f0da5a9f432e8730ce9f41c64e9b4feb
Message-Id: <179797320755.1264424.16692675329544117831.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:07 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E2E07100024
X-Rspam-User:
X-Stat-Signature: 4oge5of4mfu8bkhgii3rrjcus45azrzt
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797973209-174046
X-HE-Meta: U2FsdGVkX18nU5mhOp6MRm6f46Lwj6YIWCC3qxdBV4pGgkZP7W0feSsf6Bl/xm01pWVseTmWED9X+Lsq0EfhI8ZaVEV0IGo9i6QVx3REGYDnLYho8xNPeljAdopYvt/oXBio0H8q8Fj1omcAmqNGTnDNo/3IEAAZCb1GARK2KcNgMdZh2gzT3bombRueydrtOcPZXs5pEa+HJr7wWeZjr+Rbtdr1N8YyHo4uHqhttSubaqlO7dTqoJMAeEU4G1szYaAJFTZQd1kIyHHgMaHq90/VWIFAb/OvGFH7WFSfwKSaZ3yBs2UKJhIGcViYrseu+zP1zcaH/6vT71LejIqcEJu+wbJ1uUT5YXc3otFY3019NuDI9rOwlNq63FUurf0L3hR5Tr3Nf1kyOwjC1LVQ4EJEt6qlh52BYcMw5xXaaCrSsoFfDFv4JPE3R6CYLKyUh5OHXWuvPk+f4cDVYJg29KGwQvtCIi0kUX7Uu3WrAyeHdHaNoAEsjgb0aPa6CRsCvZGyi85LAFjwH4ra7AFa2s8GbBV5mbxJX9Xx9hiB7Id8NyLetxCOMPP38N8bKbRJU1uYbIBYzeQjFGRGkQaLoOd+LsDrzSpHBJl49fpVl/a7HHlxZRNi/7kDp74RIPrH8gj6w1TMU/83LjTfQSxdH64eNvCvUrj1tjQp6y6lFTL3hQNwsmKLUgv1TVq+Ge7qsXWQKMFH6POMzrPOJs0vluOAHzfTCEP/M9JVaqtM0PXQGIt3EdgvxHyfbaXKVN7ov4Jdvgtzz7rB2+LHz7bW5q3QC1Jx8OO+33xQO6O/VSQbx2GhIHnEvo9peHNZKEqHF9mvjz/yiVG4CmgGyCF9zQg6MP08YjCv3qMK4K7FA/1WuQdCJsHaRHoOK6aDhx7r/wHSI6XqfqozwKElLB9WsMp7kXzRsPFLw6/IhwCFz8ow8O+qtiQI6hsGMmo1PeNlqedvg44Y3DobV5WXbel
 qrjG20wF
 ubm8KtTf5TI4BYMT3G8qwxqRcCpzPFPcGVhPOR/kHp3ogUZNWKfR5wsx5Ib9pI5IaLKNOY/ixujS2fLnxiOp+13Ln5mKDbaDP5/F7yKlRJi7RGNoi5bUOvfSniRDSUqjogR0a6AWHhnuUX+B54oWPXcbTWNiVac29l0pASxLjjXQrIhP8lG51L2rASJEyBE+vdYnH0ifTcOnGubVPms9PgL/ysqGCt7ShAK8Ftw4uaUblaVv6BPVMYAHU1AdJP0t5iC2DvI2wG79kYZwfEyTxUpwdTdsj/OJoz5u9w1O/FB19EElneVoLF3Dkz1Yg9jppog3MQFd+XxlRHDzayW8ph4Uu3O5xzI6ClM/7425Ml+myE3q4lrrRkv89OJlNfBOrdfwHxqy171oTu3zBwVf47mbRGvhSoBANJTYwh69z7ee67GuPwFDsdORE4R052sJC9ZP2xu5dYmwtoMRepSBVUlfF/EUcB3DNa8To4uXytb9j3Jp8u+0wiHnG8k7fvLI5wk6ij181u4Yx3+3d41uwPVfzZAjYzA7juUTWPS/Icaab9HkwgI1TDKuoWVxiy+i1Ww2gFbtZi1uYoLdYAZRuxAoTw5+5ZmVYvrjFbPZt3bdeSiiSZO8H0OSREUWaDZSe8oBU5z4NKEMNk7uwnLKf8TyCGf98EXb6+zO7Brk9gtLZ06qKd1+Ks7IVAuU8IVbdUoSEVhRiS28z9Yk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sun, 20 Dec 2026 11:59:30 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6bec19c7f0da5a9f432e8730ce9f41c64e9b4feb

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

