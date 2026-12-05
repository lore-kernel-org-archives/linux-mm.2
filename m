Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22AE3606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMoveEdF
Received: by kanga.kvack.org (Postfix)
	id 06A266B05B8; Sat,  5 Dec 2026 12:41:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 042226B05BC; Sat,  5 Dec 2026 12:41:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9A6C6B05C4; Sat,  5 Dec 2026 12:41:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C19476B05B8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:41:06 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4AAA6140632
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:41:06 +0000 (UTC)
X-FDA: 85510645332.02.43EC47C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7CF7240003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:41:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMoveEdF;
	spf=pass (imf01.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492464;
	b=dFEALIi/3T+gV7wsDmjzVvDhtyCPF75eyxkXHadB/8jGOHTYaq9RHWcinwCtb792NEME7n
	dABrMI3gQ/mtpi/Ct68uvtKpJLg1Awz9PrreiDVQRyTzzjwGqkicqBjLr+PjFtoMbaCZFJ
	q+5FSVZVCcZXAQE8LDMLLr1m7YwDWw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=CWKrW519CC1E8WGyMLmYHxiDcW9DZcud5q63hn4pRF0=;
	b=ec6ULUV710Cs7Qd4NCa3yZjvcNaRllpAWmvk16kesnjDh3FJBWqeWfvwZSBk7RlWSCW6mv
	1eyW8887PrXga2tNPbFe1HiaFoYORiFI1FygeFWIdlQVLpUWda9GmN5O8mEwfb01Dvb4X6
	eUi8lJW4s1vQ6kCZGi09xWUMyj4Vl+U=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMoveEdF;
	spf=pass (imf01.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82DDA44FD4;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6615F1F00936;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492463;
	bh=CWKrW519CC1E8WGyMLmYHxiDcW9DZcud5q63hn4pRF0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JMoveEdF8zcRGa5qB/egYr4a2wp7VCJHAOrcdtDZTDINTQyktFb/UWBh2ngWEMfgs
	 VuWnW/bjFlaviOMleA5AGCj4uR4MUYb7gE20HAXQJmuv56oOL/P0T3NiYAQR5jEEwF
	 bahNiYphCjjr+5tvbYQI4dMp1Ej7b6Tl8062DPSU09jp4VO1ddXOtPP/s1n5NBqJ5R
	 DvfYKiuuxN4XDQgJyWbZ43vbuK/M07qKswp1l9io+Fu6VBaaFTDhnQ/et0hbiVwGGS
	 FGPiXi4GMtPwtxa+tbj8L/4NBFW2GWFndQdJWrblFaesT0NyChqgeg1sOf/RzMs2Mm
	 +gaE9Pfr8/JeQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C683808236;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
References: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05
X-PR-Tracked-Commit-Id: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8e5ca834ee396006ec90fb3b9e404bdb5e3357d7
Message-Id: <179649246187.2292506.15477838065584955466.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 17:41:01 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7CF7240003
X-Stat-Signature: 71rose315bfhaxoc1k45mrpa1shmuer6
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796492464-948854
X-HE-Meta: U2FsdGVkX18tDM8r9Tq5uK6Tuw6kaWzqPVY8VGXzvTELMuUdQMp2MuEsmLXQB/wZZqxadOBh7pnOLV+PKnbscbk/mkwQ8HTaHa4aWahijYisc8z8uwA9aL0GZkoIcSGITt8Ufal9udVsUXUw3kit+UC8giNHhtxLpD6y41j57SAQk2daqet1C+iH/QRBM/cUFKvzaqerYxkBy1ekv7T6UGIsEWwfuXlzYQMFWv2ee+rwWgYSsH/rG1ATET5+kUmFxkjDgW0nzPjDukFYhABtnie41AVcG5FpIs3kV31Fpd8g03f7MbXBUl+Kwpm1GQFbcBxplxltuoveBGs7uUXpt4G8Rnn0VtTfDJRMZlz7KnR1ZUzFlnkiqTrDqgs8k/nfPqcBrLPdfZxX+cjwuXVC5IjKhx1auXijhbRuabof1ohOmpIiy41TM+5Y8Gv8zRb/1g4B08QrZBWAV9zZTQyTkQh+L4z0BQ7LWaklvjP60D9yMKcYEiFWitimatVYjxmCDB8n1NSQ175JmTFxp696bnH6YzrK/ZYyltttiGxELq0QysMtmrNP74jhIQ8fMXdNFHoFtBEWP7YGfYvkdlow40kVxDo6ZKgMuh/1V4ngNiTkZFB387cJBjv0q6qVQV2kj8WtaebbDCamnh1FXW6nuRwXd2TpzY8D5Z2sVOOscT6hxsPXsNuW3GM3VicshFZOntdWsOyPj/iZDZp6Jq8VVcvt/eI/kIUhqQ/Eziw2SDwz26fpoi+HerZ00J+elT7Zr6y7iycwoWuBc0lq62fIgXWLB9XFjjXmljlon2yDoWUo2ejPDVSJ90HH95BbAuP4SQODOAwN+qm7lZzHH2lu39s96HUlUcBs08FW6XfBogjWLvM/h1mNiMbPUXg+RqBcwf09CxZ1wqYDCFAs+2lLMSFhQTgALbl5FThpYCRdUv6lYhSmK3iKtETgn9nCCMiyXjISDS9/a33ZaJHuExs
 ftBXXXbs
 iKxVyGkTQG9hb7cQ4usgi3yWNkraHHdCxyzZHh+ve9wSw79bn1+LFFkd0ne1wcLX4Pafgg8scEczMLCBEdSRZQF6B7bM8bWrR4dFccr4/pcEsskzWozAE/lUeavodZjGHVOcsaw5TcX4C1YzYlYGpQlqts+cw0rRuEeE8Vr0G5DgWASFeRZWVUzxFWVa0mDwt5OwJ3uNzLlrCCc3aHLloA+25bnbkkN9gSePMXAnmbp79biKX2So+/Ly/RfYjSjjWIpBGbPM2k49FoKBHRJssEKgK3VVQFgeC2g4O7rRewZG6rIiFS3dETDtxfMop434mIUfrENsu9zfCGuk+sqXB595c0Ulc0YVMmFVUlP7kjRdat4s4CsqvomVYxqr822rJKJjehsFOZm0IrM8QTdnaq6sDok5I1QNowdCtWGZuZUDaAPagKAG2JqAlUn7fnZSjTdP4ZP9WACQlVtcYi3Qr8Ox58O+RJ4fgyDu2frT+4UJ3VuWZxH5bzFjsoFk/JwNxMIX/Fejl6NqXxUBoBquOrTfqMwBG8D/e9aim+sXx/wYp23wlyasNokeWBZxainGzOuYcGATD8kUxRVdRzGbyDnYBFKfFJzw3IS4VxGyaQFt1M+x15g7gbATDVsJf7/qHfltjbMN+IIdAwwZG61TagistEcumcXe+Mbr6bIMfFl9S+dN6/dSWW2WUJivWDY1Nlw5UtfYSj/28UgU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sat,  5 Dec 2026 11:05:30 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8e5ca834ee396006ec90fb3b9e404bdb5e3357d7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

