Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02C06606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUlJ/GBF
Received: by kanga.kvack.org (Postfix)
	id 02A356B05B6; Sun, 29 Nov 2026 15:52:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C806B05B7; Sun, 29 Nov 2026 15:51:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5B496B05B8; Sun, 29 Nov 2026 15:51:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B90D66B05B6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:51:59 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3353C1408FF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:51:59 +0000 (UTC)
X-FDA: 85489353558.24.3F6C1EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5775B40006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:51:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aUlJ/GBF";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795985517;
	b=2hD0C3zMOP2PQKZgBwGekjIR1sgrETs38hZu/mJw/oDR4tatK/R5UYdFWG0hVHWK9OIcLn
	W19jMwp84OO19r51Op2HXZAb2PL2OoS7uWS4QJCWYx5hNnmb8xWPycUp2PUs4gQA4EOiSu
	wPUVZFztlQQP6KZm/zsrZPTlvQ0wPvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795985517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=RQUrWS4WaEF1ax4muW6IrRZ8JVYJD25fGYW1LfvrTkU=;
	b=0kNXSxem1XWrUqYa4Dxlj+cxg4WvvaSCcfWP/+VslUsKnEvjpIQiOO7Xrk31MmI4aGQHhr
	jatxjbD1mB3SaR6YDsUaojx7Zm4FtwZ8ZLjNQxA2Hk/Brb5Y7X24JsRgNclqB09Mqfw+6q
	BPsIMquQdzZR7NavPvEiP9IUVZhL8Kg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aUlJ/GBF";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4F9160BFB;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AAE31F000C1;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985516;
	bh=RQUrWS4WaEF1ax4muW6IrRZ8JVYJD25fGYW1LfvrTkU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aUlJ/GBFUvAEfw4jb2ahjeFmICmT1TiRO1QDQmBGX+RF0Ub63nlONDEATyQ2rzbWY
	 HdoG/+GW/Ea2T3PxYly+GH29JrsbyBuByq3b/M8gGBBY6AOwrMpitWAg5d5/bfT5h5
	 EpwCIysyGJob8E499zILsTP9h5dIcvXoFrY96tmLGrN8O2xc4eLULXBKVKyGDuw2wn
	 Ee6taSBF7eM0Soa38Yh2Xj/ddCztXsibtIgbB03+Cb2ht6fbukd75g2UB7TNSqoac/
	 3OT66fBfS788kLZ2NpxSxnlvttVBG4Q+Q67hbGtq0V6JsXrXxae0UG8ZeVUBRTwFk/
	 SF3CWtapLBhJA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7183E392E9E6;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: a fix for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261129084308.610545-1-rppt@kernel.org>
References: <20261129084308.610545-1-rppt@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261129084308.610545-1-rppt@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29
X-PR-Tracked-Commit-Id: fa1c0f103fd68558613d3df76e222463c6e4fc37
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d89b56aeb013309b75f18c505f989fd966eda80f
Message-Id: <179598551496.2429923.18228626262138658713.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 20:51:54 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 5775B40006
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: 9nimt7fgaanmkw78yhz7jn8r5rszkios
X-HE-Tag: 1795985517-495880
X-HE-Meta: U2FsdGVkX1+FbDiOSUpQ8b3aY5jDSL4+DBTTRcXwbIjymXyrrcqrT2Kd3EoB88rk09Hd0vkTn9rfAA5MoDPIGbPIdiV6L9xLm0omTeMPGCY7YKh01prJKvY7fKGiZgSI3TRM3R87kuxMobo57hU8eW3c3OiqXGRvwNxxDbgEcbYwqeYFcp+lLNz303vU7vO+Zfh+oZNX5Mk/xZQkcpua3ItQ+Ubr9iQUj/UnM5pGcEfohR8FBqke+aCjCUX3nxVDORYXmbbAUUVBAJkNCNPtYVcuGPeTOrZUCQAjrjHBRBp/kqz3YFgPWpgKoNnU5jKkqRECm2Upexhw/LvxaEXxZSiMMRJduHof4jEtMb1UPV/EL8EgcfxbB58T3vFSuIS0OWiSgOrloslDPWWw7T/VvX1o3o8YgL1qg+5J9BUNtjBzlj/z9XsuNob1UzVkIl+w9f9jAGX2kKncLzSSvjrf8xq7s8cCkoeCjWPwXwAFzihzcayrx/ZPybhlAVenoDtvRvSzBHNJw8srK/lDxfq7jSpc5D4ivWU0j9sXicW8URD7/MND2kjxLSa0DVm72IrnZkhSiIhiPSnxYB4D/rB2yBaSubW3otzMr3KaYTl8cNaJcWmoLlJZtekD/ogmEErBRA7oGmRa6O/b4tjqHlatEvcBFDWOlX6tT1cocQ6huzGnW8v/GTukrVsU3ZtaVDwxev55/z+ReKUiCi5gHiFNoCS0FEMGcXtFlQsWHqpy7IkxiIRvAO8VcoNd433gRf+vIbuc5kJiZCzmDMocqQRvsIMkXX4CIR4KXPTwJfkqKMP+DwZhuBwvaX5mG8FcLTNOxHRwYf82KB6OUtqn6hosC2Ry9z2fkj5oHNIvocTetaBX/llVXEZXIJWhzbkhkmLOqUB0n7Emi26BOnJNhoVBC3X3QG6thKXWqqmNpZayvDQ7jmNA1GqnD2z5tR/lvY72CxCu/bO/XiX0ZxKZiPd
 stNskEAi
 Ija/3Xn2GX/M69bqdXwMqpkasMQqxF2cuMVz9FzbGb1p072MFZrr6JuiHldQkCdPCO39vw6re922pqCr59hlPXmwDW2XvdmjwCLs88lVN26i2NglacmO4bBiteCYLCWstCj9gAkiMD3Pqd/j+t3OiT96tnjhu5VuL65P1eP888FjPRDoQ1Yd77Y2SqoMpsbquygsIRZ0iwfNgJJdoxSeN/UFj5eywjGcXP/Qj1y/r7Gb5ZwqIz2ENavoIjXZhSVQtQcrXZQGM9sWbTE1D8bMAapaXe4uyoraWjpGgMvVSOpqRHbRzBO4bLtlXC4uVNEaMrwGpLqOd+7adQYKad4CqTW8WWH0THMtQRNMUPsbZuVo/sJ+gfgmpsGISGeK4gK3AbMo9kqNUwZVjBdjHi0QXkLY27kS9g2PdiETLLQwZCJ0flzsCxYOJ0ITQ69E6CSfaj0X/NE8Z/xaaxt3+jme68TSe+04RiRzPbjNb6L7NUcIOrb3Xw/5+J+iXJhGiiaXJCfMGCDbo9KsDUIEpKpxroKNKOf+6O7HkypmMfwOA+DUZz2cqR46aW71exkq9IknvU5wHwGMDLqOIfab1mGC4AxXwyhTgEVncncN1f76LzT2mfc0zZLZKKDhF1WKggEDHHi+TEH1ByYHS3miny07mruy9ZVaaGVWFs3pnOo9nysRwbc6dlyhoxa8CKwoTe2VZAg2NBV6UqtgAYkg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sun, 29 Nov 2026 10:43:08 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d89b56aeb013309b75f18c505f989fd966eda80f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

