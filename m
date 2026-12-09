Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96E56606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhqFxqW4
Received: by kanga.kvack.org (Postfix)
	id B31896B00EF; Tue,  8 Dec 2026 20:13:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE1B26B05B0; Tue,  8 Dec 2026 20:13:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D11F6B05C5; Tue,  8 Dec 2026 20:13:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A5F36B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:13:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 081731402A0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:13:22 +0000 (UTC)
X-FDA: 85522671444.09.E39E7DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5A5EA40005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:13:20 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NhqFxqW4;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778800;
	b=PMX0KexZriQE3c8wa3US60WY9eAPJtoR4j8b+g8cqYYwA8LyN4pvPrfT/LAaSjbWVpcZN6
	SZ9imIfo4Q4T8GzOMsvCmD0HwHXIDb02ntj94e6yqtqTf75SNAD/2sMyPYJ00xLuMSKTV7
	WZPr6t2bzPVNbODhsbIGP/BpO+EdXds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3aCA/tlHXrFhNhXc9hGbMcRXNsP1NJOzK1Mgugbb6O0=;
	b=TC/F3QbtIAxJg0ibEXdzKljEqTHGhWBRtneC8Cv5VPJSBk4mGaBnMA+4Ql3H/IX0/oQvAX
	m2SZAHms9oSIHRi+Zz6YPfeQtYLszlIQf4JFaUtz4A4qqwPWt6RbF6BbMugZScpoIVCdIf
	+Xu5vqrrbIZV1ggz2cvttcpUR5Y19AE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NhqFxqW4;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 94D5A411DC;
	Wed,  9 Dec 2026 01:13:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD8C1F00936;
	Wed,  9 Dec 2026 01:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778799;
	bh=3aCA/tlHXrFhNhXc9hGbMcRXNsP1NJOzK1Mgugbb6O0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NhqFxqW456uZIwwCPdcGOzY81D+4XVUgDXfr57kZEeqB7dC2k3leY7f5iPtJOTOc2
	 GbFqLMAd/TE1Ca/S4dpBifj6vKFspZSOuEIvjyQ9UuS/6GH8sqZvBDYQnUJPQZZaql
	 6YUZTIYe0qNv4McKnuC1eS+IyOhUemVLYZ3IJcb7Dp8XsipwMspFB7pzoL//dcphxr
	 Iyu5XgF2vGQ0AJAUOFdAH4zWZBlvD+IIusWfLP6xB2h6XFZZE5lyiN5fpH/LS1eeoq
	 cd6ncoyB+Ba4xv1SudqnHxrHoa7iv04tbAmPYpSoexw1WXLr8aYPgehzeRkVlT7Evl
	 09A/iUXQ5hbHg==
From: SJ Park <sj@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 17:13:11 -0800
Message-ID: <20261209011312.101191-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i1cm7kr938n7m399ye569tggb36prbg5
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5A5EA40005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796778800-991186
X-HE-Meta: U2FsdGVkX19BYgsowbk4OV1cUiWV5X/9Nlu7+m49HS90nQrRvV7VUyHJ8W1WPdcw1gKERx5xyTGtUoqcTGXG4yFM0+Gdz+MHxZ1i83ln1ugezskextMM8Xbnnlx2SZNsMp24r9mTatysV0Sd8pSuUuPyJ9injF0603KuwtlJJQpsYA2/1ttJ61NYT4AHBXSD5eeuvOUKT3wR+34y/ZudVMeCCy08w/+iGahOpweS8EF6+bdaovUwEX38yj0WTkt33TQvE1aHrDaRf9nazHGhll3I5MY50JKjFhc5VJqWykdAC6eYRANh5q/ZTaWmg2ho2l/U2y4IEo+IHQYm7ILYj9okL5HxaLbSF0/h2QyGzoaKaNpddDn7xhk4p0m2jrjJxTynUwTiQcTK3kmJVsNpESoqduWPdrggKAMDdi14VWAAw6MQ+K9J4lXIo2WLi3VGcbTDUps4qIGzEwoUwlvwWSSnHKujR+jbmpTHrQZIiqfr/5Xu/4fr1rM6x+lB+F9HnHsBqcMEhUjPDWKDvf4hU1C4TUtOev6x/otg74p6bhi7JYZ59FB3YgLipAiZyFfBlyePfrdNTUvMMkQoTaK1abiFIEm4XPy18YAQjpzkwWReXp15ajGbJqYPlylDmUOWvwXpc2Hd8K5bJin7Rwtzr3wMQS+ra2rItz3Mxt3xUsyIJZIRmtKcRMkvG2OSGugk2NcFDhy9xQYOjIVMZqSKxzk14NtWtkgvDnoz2ZRwRveMJ0I9oGbO0UzRZh9tVkvFJYgBujPN24DjhggdRnSLOet/2bH9bbM0RJM4pqN/wXT0zM9YTxEZ9e+JqomW6hkw4hsS/BffquycByeNqVdqo90gtal5T1m+UrvaOVg7TtVnlJEVob8K5IOYyMpNNO/F3qXvgzV1a8Ga5LP1GMQnFi2+eKkVoiPA5TPYPaME7X+nK8OtENqn+OMzr7QHpTASzzasZ8/tG11pHE5/rOJ
 QCNSeyMJ
 sRMCwAzZILALnNPvxfL0cG/IyHeUy+/X4kSnqHwuBj8sqbcga9F5uv6ULChuw5cPLlB9DCqU4ElHHSbazHooYMI98YyUkOhrX1RQvb/7IurC4EEHVcpbfb3FXeWQrS8Kuwkq9/3bZpOEqjsVmCZmCAedqbcgdKs1RNkDIHsBN2wfx2NSYkGDQSUFxRdPzKM/IpCWPaAHbZ++7mqTTjECcsQ2/CV3guK1VpVc0nOq6X5xOyiMdKYVweEx/Z+tkKOINJTJtuoxcb3d+eEu65OyIBLcgz9gvGHLwY7NLDTT2x1EC0v/Zq+kSkNYx3e3N5cv8cBDeMtuKaF+jx/+/luwrcRJ9KXE7FHlSbMfPObPqqB1Z/OJoEzp739FTrnAJNsRhFBMoiScRklKZj9qLXQ/rXIMrKBzXqoeQD0vgNjGjxfFlrXHjjHjDS8y4lK/v6HnYOvQph620Dqi9UNL5PGslqsLTawHA/ymNKHKxuO665So2jbg8IT7tZ/bpbam09/9zLXGzgCNGHSYKBKMaHdQ1m/S6UQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 22:25:54 +0000 Yosry Ahmed <yosry@kernel.org> wrote:

> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.

I'm not yet a big fan of guard(), but this change looks safe.  And I agree
having a helper here is a nice idea.

> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

