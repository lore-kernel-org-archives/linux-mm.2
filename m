Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94D03606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 02:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfPxaaKG
Received: by kanga.kvack.org (Postfix)
	id 4F2116B05B3; Fri, 18 Dec 2026 21:12:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A1746B05B4; Fri, 18 Dec 2026 21:12:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B7BC6B05B5; Fri, 18 Dec 2026 21:12:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1C5C36B05B3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:12:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E9328160208
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:12:42 +0000 (UTC)
X-FDA: 85559108964.22.69739B1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 14F2E20015
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:12:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GfPxaaKG;
	spf=pass (imf03.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797646361;
	b=OlWaIngr7v4wc9ZYTQ8Y7mG5L97vjAOGP+joYz6KoTpcVm7LqNoiDEfDWIyQxz/40JjTjc
	SW6I4ndP6Xz1x5vsx6wDLu7WjKGMyRdijrP0XKoUDpGPMiiDtC06br2OZ86T372gk2DdSa
	Cp1ZbjL8i9I/IKtNu1N/a9XesckVc/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797646361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=QKzv2Mer3zHnUb7ikGQ/+qfzMTriWR8J1dG6EcMAVLc=;
	b=AvQe7L+ChjpxkdpKMAMdvG4wAPxHiPUIGQQtTizI9XfeIaYIZGkQG55cMfnvhRey2PvzNC
	LzMs2hEC4Tm+Uj98MytIkMX7GoJMOVQNE0JmigAlG/uOyTfm4IwERuIfL7nUR7ljjtaxUS
	FQE2R/Uo5q3Die83uBN/yKJATnUx0IA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GfPxaaKG;
	spf=pass (imf03.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66CDC440C0;
	Sat, 19 Dec 2026 02:12:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477C21F000D9;
	Sat, 19 Dec 2026 02:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797646359;
	bh=QKzv2Mer3zHnUb7ikGQ/+qfzMTriWR8J1dG6EcMAVLc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GfPxaaKGi8259J3hjd8g2jqHKDXu/Mmy8PZCQevunGm0E3G9G9PG69btIzcgzgmYy
	 o0hDpuyzhJw9/bi8H9fBXg5/1Sx2aSnNveWgeJxtxiPD1PTA72hyP9iWRaYYLxbSjP
	 gL8kNul2zNkLcIxsVKKsQ641C7nNZb8E7fhVJkLD+oBLyifjRjwGvIdZEsiFGnghmr
	 i5TvGnko35QZ9YroyR1rLlteUFKxJpjklq5GLydH0ffwaa0MWOUbnNRD7b3hy30n+9
	 2iS00cr3vc6xHn+GXl8wpQoCoUCfWrSdmvECp/XApvkgSHDWZra0dDI+kQWvoT1tl+
	 Utz6q48Qzkcpw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32E403930210;
	Sat, 19 Dec 2026 02:12:39 +0000 (UTC)
Subject: Re: [GIT PULL] Core MM fix for 7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218221100.11943-1-david@kernel.org>
References: <20261218221100.11943-1-david@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261218221100.11943-1-david@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-core-7.4-rc8
X-PR-Tracked-Commit-Id: 09462829c7cb71d458fe3214fbf169e15c031adf
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: bd9c4c05c9d179dd6cb75f90dcf74ff6c8e3986d
Message-Id: <179764635770.2089077.5818296626776438725.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 02:12:37 +0000
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Chris Mason <mason@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 14F2E20015
X-Rspam-User:
X-Stat-Signature: foqympuyiqb46p1hwy7ubr5crci4mnr6
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797646360-338314
X-HE-Meta: U2FsdGVkX1/JRN5FSkqvFCraS4RePRrO9NHyCsixUO1TX5Datmj+ye+bqErd5YpuooWFgCPpsMr8+hBGN86jBuH6Lg+zcbzuKFKp0q/cKyFHLDAPNRqC8oSiYtU9Q5IZLDs7ZFdSYcGAlva/ywaNXUzR2OPBYwcxtS+0LFts06Dq7aGMdQC31WhxUKG4cxCL+aibR1xbY/aZzyVgTXzp1fOaioIqvhtyi5yEOb/B/T5dBXEKOMxPvl2do9HCibW3qaC0RoAmX2PV8AuL+/+oRAWqmUTvl1syxCh5gi5+xx4J2mcn9LK2ifhc5F5Zx4RytlgryuIKWs0ocjd1giEDYc2C/+Xn7DIj1P8b3aeKKQKjaoEt+iiMXfFUbyJ7ffSg/DVmQUfziPsv53bTx8jQ81VjHAz1Lo+0i2Jaf/24jtZKG7QfsQmJ2xNCNE3AGZseUCjiHjm23w+xkVxkYyJXSCiVxF57lsIZcJgHQF8RSo8nWWmPVohX18w2Rnc5QJS3L1Tq7RXxt9M43dK1mkgzl6i/3e8BW3RNHDH+RoWEMZNMZXe1nYHgpvNikIOb5im1aMaBivy30nd0XAbZ+9Bm/6sBwZREPtd4IKg3+D7ZCRoqc1ygCLiN1IAK0fFI8UHug5Kxa5SpxTacF/Kb/iVb2OIGoLolSYQWT/iX/IWI86tvoE2M6k3itv4NRIBSgmz/SZtzZCSJ8JIkLKEYlu10RRnSNcZ76SPT9VkYKg22AaPwuaDDK/n+HLMF9ue2Fs4hXpc04Yb7iHod3h6G2J0R3+yqR60JRnQUrsRT1y9dCdKGQSNs5rJ9yEx37EFX/z/wruqCSRC+ABewymt2iccnptxFQ1KC9pmWIfRW5MIpJhCFe2k5ScRoitwzGTJ/RcgkF5/JxZ0wYFD1oVwsrq5Bvt2V0lG6C7GCtJhUijLFQmAFm4mC5rNcnH+tkqFs09va2DTbhS8jEz3jocuPwr5
 AthUaUzh
 hVd2iTR+pM/1+Wq+D+NSAzEt/ZVejONMomPa5DoT3xx0L2bXbXd4eI0Yxeg7m7JPrFE4Dz8ufmvXKdL+AtSDqQ27evLycGlDNs9pR/6ftFVCdclpmZ0GRi0tsYkOqtqvI7iauSfej2w9aWnQxIPMVjXmMEdn8cQcLqYCbprARxY+loF/59RugLTvkJrdpUOB9tpxeGubGBbsUizTC7Jn3h6XsR1oWNXFURqHAqFcsUNJZsr56POoc0Jnhbf//b8WSc9afPqAlmz3JtmFx/30aOzGTI+KLByM1z0lFq5nyHOfJ28mxoYxu2EclSa4xs5wHwxGtrOFYtQ2zk/kk7upDcb+PsSDQ4nWJfY277vLIfbJQOCLPoObk4HbNC5t1vj6CKmfS2IWboQse3EvyeL34OGMUO6BqpPq3BMQvRh8h3BCdyCZtXGXaMet0y9c+N27lYs34tQ35DjcxNfd12rj9JU6+Boa0LFZRDdC+Kr5XGewY3gjghXj5GH0+8H6veP8yw6IkivqLGy94fy9xdH2RTgG9af4HjtUT8IxKdgQ0srtih7IaLCIP0jRs3z/6wiV3WpDjCiT6ifzatUxj6KkC4DbtZl3eUx//2RsDBt1VL747H9fq3sExP3h0/OX8J1jolXBbpHFhYf0QLrFfjpCZTJspD1LsVMpk0YHC/sRT7KyF/YHs7wXegkR7zrt9xSQMpphDXWSoAApQLsg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Fri, 18 Dec 2026 23:10:58 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-core-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/bd9c4c05c9d179dd6cb75f90dcf74ff6c8e3986d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

