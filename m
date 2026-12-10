Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9840606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQc8xBVC
Received: by kanga.kvack.org (Postfix)
	id 012036B079B; Thu, 10 Dec 2026 06:41:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2BB66B079D; Thu, 10 Dec 2026 06:41:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E68F76B079E; Thu, 10 Dec 2026 06:41:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C51106B079B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:41:12 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6671C406B9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:41:12 +0000 (UTC)
X-FDA: 85527882384.12.ABB2C92
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id B7D0D4000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:41:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lQc8xBVC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902870;
	b=s9vx5YWcBJkHai0vfgrW17nZU06SjwT5fTrlVmXZlz9lskKYIaKn8Q3dp688Tm7e4cbHjW
	Pz1LmWmbItkNXw4UQnNZYKAkk2+iNcT7vNqcswJ9RNpUDO8Lc3hh33ShnID+kmsMf1qs17
	zYY8yjudj+xlu4elRgo6n91YL8+l5VA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902870;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/BwP4XuxhyTPf5m0wAzkdZAFWEdpqyWxyulxwqTePMs=;
	b=0lZgGhDqddLn9nAZHLcQZjbih79tPdxN6dLlvJewiYGosegbJD8eBg7cPypZcyvvOXD/0t
	q2VzHrhcJ1nY1gLQm4w75t353/gLIi4lXI5mwt2ZPaHtrrH7GGD+79fOCbmB0apkVtyMB1
	XlK+O+nCr8KLYobaPSQReHqeHudQ+Vw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lQc8xBVC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D5AB61472;
	Thu, 10 Dec 2026 11:41:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CCC1F00A06;
	Thu, 10 Dec 2026 11:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902869;
	bh=/BwP4XuxhyTPf5m0wAzkdZAFWEdpqyWxyulxwqTePMs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lQc8xBVCGzmrv90eF/EmV5T6/55cq8VsyjGtH+f1ry3ip5uCDKm8qZzCKM/4yn7D9
	 atAeAViehcFMd6vfYGHKzt0c3JTMVG+rK47TV8faiU62NfDujRmAu0+M6n4XRnb6ql
	 qq4HLE9mNwHH8+0etbdSYFaCfbcVAL62988DTLW6ENN4uwic1jfkwoGwurQfJBMUKe
	 ag+L4t2yXE8D9X0zDH+kjuU4eiHDuKadHDWz7Qc2//ZrXhvcEOdBuNkdv3TaDGOqts
	 G6j9SCUJvNe81FZVqNYG5S8abuBcAOHSsAlq0qtj8CraETmbMASU4m12D2iinQF10R
	 XH96NcrpYTvBQ==
From: David Hildenbrand <david@kernel.org>
To: akpm@linux-foundation.org, david@kernel.org, hughd@google.com, 
 Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com, 
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, 
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
Subject: Re: [PATCH v3 0/4] various fixes for shmem
Message-Id: <179690286546.3251.8054669947982483342.b4-ty@b4>
Date: Thu, 10 Dec 2026 12:41:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: B7D0D4000A
X-Stat-Signature: 35k4o8gbmq4xb13iupx41fxqyotkw3do
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796902870-731584
X-HE-Meta: U2FsdGVkX19fl2qUHX6uL3OmN6DLdQ70ScIkQjgMdkCGMHlVqiDYdEXWpv7A/qdMifHwQks1wk2/1tIdWswFE5NVfelZz0ZtVpW6MxhZaDhQshoKoqzYDOQCxp2HPjwfqIKMLckJMAA9O/gUZ+85hdIAaNq1JzbOHExMW2MkmKCDJxqHM5PXTrU5o1PoxGFC+mrz6gNj1GKRSrLpW3jYYxF5X6TqR0hM2BzDTE0hOWa2dmqet2R3utprKoHvo5xpuptR0QmATfnMIRwDOf5uqDWOLjE/DHSaz+Fg6cu9FhzoWjB7iOazt2WDAuHWLacwvtw9Z6WVOkeTrwk56hiXRgE97jIzEN/8Wvcx//mUOZ1uWFD1H807dVlY1vtWDa5N2uQSfYgf4DaqdVL6/IF//dXEy80aZBb/x7m5Rt1VpUYVTa8IT/xhpJNsYaPTaZue7Vs6zHF6N+yDkexl1o6YvRVqSOqJRtsvZ978PHuHNyBn/MyaQZ92iPQrGqAzbyD/k1KnA1u7zB/iTIp/ai7rb4yJ20EO8JCGst8a+WAz1qbnBql4FaykJV7oPR4fFqJi20SxaB5EaM1yCb/m5sL2MDrRHdGU/gfjr7lYtbf3aWgs7U8l7BE55ZLe0W0i9NI5f8ILw/d81UjZO135ZorERp1IRCUJLWGBwQdhmasDbKkg1WOMaAWAzwWoEtnmp6EfDEiM1v0cApsEALoHo78gyY9tveG9WagOEB0rwNdd03R1v8kdHJ+sIKoT+ZDPn9KMCHBoPpDv3vRxefQiK+sAmI1KFoFrJ01Pyt125E1JyaAk2S7yLcu5zttVErlJ30Wezx/yAMW+KpQpVStLK79oXqIAoRRihm+5XiqhWR73CA9yp+SR3thWlz1hN5BjaqkL/i4ctAMGbICVMQS1132DbjkT4SlDmknpmNQQQFK4B7LDmX5IVqJz2dxpJCOWPQKqOMv835PQq+pzvhFEMcP
 AYZ2peJx
 XSZpHpKV0G8OC7AOBQ9nnIXORTTB9RGfotc9Rs9DCjqFD5zBqxEYoQSghcDvprkOYa/lIhfqz/FuDww+sVSNwckLwQA0OVAgS6G80bD2eFc7envgvYrTLrmBORm0vhuDHU7hvQA+1X4+haIpJV0hGL8EWm7xR+XPeFnP2LdsRvLx7kqwjY5y4OtM5hopgXNHGnp6XN9fKZ06YdQ1A/6+WUO+8Yin8Q+41o1tbFUXJ3ASYSjhtZQVspNuEDV9B6CIN6KRp6RfAhY4+NlAX8sLE/rwN8Tgy/3Pa44Vev6otL3Lc5v2XL955/LxTQV+DYns7cVtQoXONL7CDRhlZ3g+BXVJUzmCkgITbw2+FkJqWPgbcE1bmICm+/iX9eAFwqNRsjVJAA7ReA+vxt5onI9li0JkE+7UiGqbJbgDJWl7GHAdXxgRbigrUZ5TpkgxwjgHlLEZT8xgaz130OGs6vpRWK/SFcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 09:36:33 +0800, Baolin Wang wrote:
> These are various fixes for shmem reported by sashiko, and most are hard
> to hit in practice, so there is no urgency. Please see the details in
> each patch. Thanks.
> 
> Did various shmem testing: swapin, swapout, swapin-error injection, and
> the mm selftests. No issues found.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/4] mm: shmem: exclude swapin-error markers from swap usage
      https://git.kernel.org/mm/core/c/97afa077
[2/4] mm: shmem: poison the full folio range on swapin error
      https://git.kernel.org/mm/core/c/1a933536
[3/4] mm: shmem: retry swapin when the swap slot disappears
      https://git.kernel.org/mm/core/c/4f219eae
[4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
      https://git.kernel.org/mm/core/c/affd6d6d

-- 
Cheers,

David


