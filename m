Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE0F1606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 14:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z6ADb/Ba
Received: by kanga.kvack.org (Postfix)
	id CE6B46B05B0; Sat, 28 Nov 2026 09:41:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C49FB6B05B1; Sat, 28 Nov 2026 09:41:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5F276B05B2; Sat, 28 Nov 2026 09:41:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9AC8A6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 09:41:14 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5D06F1606A5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:41:13 +0000 (UTC)
X-FDA: 85484790426.18.9697DD5
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
	by imf08.hostedemail.com (Postfix) with ESMTP id D7D9F160008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:41:09 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Z6ADb/Ba";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.190 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795876871;
	b=FZx5DkWPerk03hlMVq2PeVvSgx5sOnZLYQfCy/jB5yzbTJEDtORVgPwEofGG2xD2WIyPag
	EhSJdMV5rgn16eO1YSQ9Pvq78B/Zpo/NGqt3tN9tJQeo4RFryBy6Rz1oy0CyhbOdzIl7l5
	816Ht1I+08u771i6ydqXjLTjwZ6QpWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795876871;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fM+ahEeqKs8FLRHjmBhR+K9wt/5y9sA9jAlfvq0QIDU=;
	b=w1CZ+fhpViCC+MwBXp5qaYUR7H3mf50m96Wfoen9JRwFKKgMgG6b2PAfe1KAOpT1Qr7nGv
	syBRijebet4vV6bwdeBzpUQ2J7wiG+IZYmXT14ScAtdJFT8j7HBdZhlCkVHFJy4rlgi2j0
	nJp/nC61V1p7Z+KMkMbgA9UGydI0MW8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Z6ADb/Ba";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.190 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KIOYNIemMNQZRAQWh54GvWsLqrBhOpqFgcy6WYprPTQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795876868; v=1; x=1796481668;
 b=Z6ADb/BaxO4ftZSvXfy0vJ3bquX7q+FSbGQiaztwUn9WJ/51kdAXP3kXT1CSSsjRdD2Mem9S
 2AaNfTmhVK7wZ/gMVTDxEdq0Upqi/pXHA9nDq0wY4pwVabOtkYUf28rnsxolTCad6m7mPT3ThJJ
 HaBtglpEMFMCnezyfyqMEppk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id eff9e04e158dbf52;
	Sat, 28 Nov 2026 14:41:08 +0000
X-Mizu-Trace-ID: eff9e04e158dbf52
X-Migadu-Flow: FLOW_OUT
Message-ID: <072b879e-0d39-4ec2-84bc-a2f2bcbc63c9@linux.dev>
Date: Sat, 28 Nov 2026 22:41:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 19/27] Docs/ABI/damon: update for REPORT_MADE probe
 filter
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-20-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-20-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D7D9F160008
X-Stat-Signature: c7wsf15ghnj6inexcsekx3yec1ieacx7
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795876869-900669
X-HE-Meta: U2FsdGVkX19YhpCD2C6WV3hSH78u3v+08gO86sTLT42tCkhBfxS9+ZKfnqXq1tqqN8q/wnNUBALmF7j11dyp8kZHxqMqmdXuFSbOKgtfKshYTsTbPIKFjNExiJKdKvzEVHVFqADE5e6q0P8wNyX9LuceIizTWac87GgZympFqvmgnpaONuQqyD0P9fngHyBnSqPf5/M93zFKPmQxj2qHVopLr+XcE6bhStfDnWWwiK9jXmp+fDTjD+5Spz5xxpAf7ROdsX/wigJZEQja8R4ZUqzGU93AtdKu4ZJ1eecpCmhTuVvA85Jx93Qh9/KxC+AniVE1E6h/MlfTvKJGO28T/ZC0EmxrMDieag+cDUpso6zWSCSfHk/xbRxdtGaHoRipx+mE8gYxoRhHFh8JsOAgjSDk5YiyK2XkwGikidY9YOCql+6DRy9svAS8vRYd8uVWOpufEU5u+X7G0+p3Dl9sE6VB1JrcIqm1ELE3L1KmLHLiraLKAi74XbLYEmvG0nEwigH38biry70/LD1z1IfJjwFWzaTDfoBkK0pKsCamuusZa0odhQvmsbVNeuGuKNxSbSSq2Rjw/P0VP4ea9b63HqOMm5Q4cxuEgngh3shoFFxB1AbS5WAqdSzFd4EfdqMVpK89PYGRABPPn4DwL2EFCahmyjo4tUy/sCSw81l8ikjTaCbvBNTkUq9sy3z9riRCJzW3KJsMRiiuwU2js6UI9t4EsE30Gu0y6f4lDecl2vd6khQJmxRCPpVKJSnDamEHBwaZ8dFFopikKhpHgMY05gQdGNQ4QpwTdXXpwMR8zqYXF/NBi/Sa1QD2KJq6V4uE+so3wlcLVDhWunChKXHQ07ffw8VAJn/fjM0DO8huXdKz05kZx9qivvpjG4iKW7dOP3ySyMEpyn4+dWOnQh7qI2wCwJ6oj+fDxkfT8uaKjTT5FxddBR6yL9MumDXQpGd7C8ZidGKTBnro9DTCecS
 AbnjrVfY
 MsjSmm0gnl/zmL8othOob2uKxEK5H+OX4Dat+DEaT3U0FjovJomd31l0//E+u3hO5YTfuX4X1RBSUwYqS1lk7gUzo8uM0Rhxi241obCGeZ8TrYpYm6j1oXF94sWiImykq6/OqVyyaI2t+jFfCmUbH9Mp28VQ35gkjL39a5AGei2nXsRw+prMgPV0sQ8Vq417kMshaBOZ31x28Cq1qMhJ5QmRgRZcGAzNZ1bUU5TG1SMmAqdi/wMMNZv2Wd5F7WGPgCn9SVjNzG2ZeBh1vbktcQOyYWPRoeERcakSGg/2HliSOGnW7rgkKnxWVllxnSxX5iWn64VNRhclquzygEqJLaojKCGqmpjE3knotdTfuXbWmBaUu671L08FxWNFZUUpqGwv0ByY2SnyKyuD55iJh1rQirDRpJ5wQNFWLxLx3C4dsGDfKxTXnYJkMb/yRvCfx5VdX0alzlF2uHaMKPjpLcxlly99hVOWmWDTYF693hSjI4IgfBgy2YpkigiBCBSSX5pSzmEsapK4rhMhMMzSiaYJRUjooK4BevlDrvr1nk8TtVW27V5IJr+IQkOxXo2Gm22k2qmkA68XP4sRvMCZFAK+RSbfxx9csN342wu/pIgFKUnWf1z6OtzIS2Z/60r7bBVZx0gE0Cvqmu9w/nIoJ2Xrkl8vs09fTDw69KAdmlYXunCw/EF3z1849AwMMM/p4uLRfIWb+sgVQIIk7JALxZBl27oGIavb3/sKm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON ABI document for the newly added REPORT_MADE type probe
> filter support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze


