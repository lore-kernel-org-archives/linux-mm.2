Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D759360A3820
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtJiAmEz
Received: by kanga.kvack.org (Postfix)
	id 0C9CB6B0880; Thu, 10 Dec 2026 10:00:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A0866B0881; Thu, 10 Dec 2026 10:00:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1F6C6B0882; Thu, 10 Dec 2026 10:00:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D6E406B0880
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:00:55 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5A28B8077D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:00:55 +0000 (UTC)
X-FDA: 85528385670.21.02F9E8F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id E6A5440016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:00:50 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NtJiAmEz;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796914851;
	b=sJ0k9NzxQn/F5qkncrtxzIzmcaI8y1YZsRTRXffb7IUs6H18dM85uDgkQtXV1NDq+5zsaX
	bVmfj8N/axDFkpxi141EU/Nmg5nbfNCjNwLr+1yyqvK0meZWbddAIQIiTuyrTADaJODhmu
	vX6UMx9476p0KBPN3CNu59yfm3m9ux0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796914851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4M57WpNRfJfDBErB5rIV/73ZUO59DbVdzKrwcxTTMHk=;
	b=p5iy/VDWC5WAZsCcWlStZx9A6ouzdLlancnuED2AoxovtLtlX83n4DpsRf45Vy2MReWRLP
	eKomItR0tFa4SIlfTGPgc/AkMr5YVEKGs0i4kdEkzZCe26NVhxWlCzuk8/rXszadvGSpwK
	p3+CfQDOCDiQyhm8CnPinbWOdyVzEq4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NtJiAmEz;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE84843FDD;
	Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF431F00A12;
	Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914849;
	bh=4M57WpNRfJfDBErB5rIV/73ZUO59DbVdzKrwcxTTMHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NtJiAmEzS81Nn2KdVmA1NiNHzPxwnTkZ+abznwG7RdQXCKYnDH9CV0BFfNackTANM
	 zaOvhQha53mB/UzGbw+1Pgks7NxkipQx0uHbnqvZ8uLiYtg/SlE268iT8+StM75gO8
	 FkSr2dHj5xuIG0hBE0pR721kvZAoj0jtdqvjeS7biO9+nGVfA7DDPylWVXAx6rfd3u
	 +uvE5AaoQ3RgPKrk4pGy+KM8paaH+Fq0sr4obkmb0yyGaK8OMznS9t3AGbpu2ZAiOw
	 FWuwNvNRzTZ/6b2IP1tJxAPMN6kwQB+pNUj8dGfzRKUpQVz3nP9tHGyXv7/EWTg7HN
	 l5Tz+uDWibTYQ==
From: SJ Park <sj@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: SJ Park <sj@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Thu, 10 Dec 2026 07:00:31 -0800
Message-ID: <20261210150032.98656-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axqmiapQMdRk-zYn@tiehlicka>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: t7w88jxrhgg1zznyy9urrkghypd1o81y
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E6A5440016
X-Rspamd-Server: rspam01
X-HE-Tag: 1796914850-899549
X-HE-Meta: U2FsdGVkX1+qK8e4/0VcBEGz6j1ytuQef0gijJzjna8bMIsnCbWX9Kri7+krmSQVrkfcTQ+/oisF3vfBoSuRpJI1lx+qV5Hz9HcfMCNJa4naraoYCApDze6jXiBwcgrZd7bC4P+pFqTcm55j43dPjgMO8kvcauw7p4HVuuvK28rLa2J3xl68EnGe6FPiZp4kqzKusj9q5iMKQJ/R9eQzr/4w1SIB8PBVKAP91ke8CZh2WarWmXTodrlY/67cst+Uaa7gyBV8A1S4/x4yjGdFh9tTEUHM01mGninmhnURuG2lbMRhN0DWegLY63nM03vfr+XR/vxuKplmdmmRkjN0VoxAp7cEV2npr/bTJ60qrXXHeu8RM5yC/Phd7f0cgwxMU4o3JONx+BxH2zovl7OOru2BIC+JwaPyadPoWe9BbWyiWe0kkz+0D3QfrwyniSROFM05fpn3PN6lUeEwmsJO9YxNBckmpb9WOkx7gdLLg6NtRgkKo23QTs7HQ/2U+nrUVCyxuqFBUT/+wOzbrqAv2bFyddr3dHwwIHhyzK7HO9tq2r9I5EbQ7va5BFKKoLch47+lcQ2MMrS/K8DEJGkgrqzrn5L5OCjZV4YqBxtZMLxIi7/kGMlXtOM8iNFCyNx2hm4HvmvkxDDMGmP1GsqH5xon9+0zhp9IbW8jXzMGNZ5RgL6e7nKxGvnknwkljPh5PAPmCkkfvTtJyT5yufnNaIbQMN84BfNQk1whZmk1CCGL1GRTI5bDJmSH1IkAq1ms8vOTVSmait3t/zn5VRrUr1/CKCaOHkVrXub4RkBP2fcwzqgz/xOGJzYqAupMWQ9kfFxU6H29dLsNLIc/QfTTE7eYxiJXwZVaiVBdCbn1lfVFgz2FmsNpOEX73awMeSYUIlxAlNT9rHEA3Vr91CZSEwueKHSRzrH84iJvgDcwnRbo1WOLjIWUFuCF16Jg7ExluNoumEEdrOBq3bLWzle
 qbmJnkP+
 4FsWiSjhBUo0PO4yvhXF2NfAWORWgIHyQdKOa6krIJh5D0okEVG69XIHOOb8tabrvirHXJhY1Wa+apyDNoHYMD3JO/8Kobqp/Psd8E7kn9/V1BAnAjsqAp4y3O7/znkeznzMAIa/ya1Mgpfq4NHHwpOLKybhVRANgC7lf4yF/hPfgdvffyovXTl10QE5BhcOL7vZY8pByNMfMTmPmhWyOMmeMq+3HUXY7geUsxEf2etTbRvwyBqerfXv9NN2jpev76CETPMdxsZsG6hX9uPlG4t+lLKCfvctEr4SqA0xUXKN5xfM653GmAtpF7UiMLxsD1vujYmpAghuFr9R/QP137QQU3pAu0K5x3ZrFaRQ/+rAJEhxAXltX5H0Zovk2l56OcF6RJU2xuey6u1/dMMJiGctEF+sguIqstdZD+Opcx0V34Xy4jEAuymgj0Q7yG9N/vcsUSPHNWZQrJuP78ZUNThdig5AaopznUb9SkjfL2f2/xGt9RYrsH1useJ7KFA/tnKX6fm2T33gr2cEbJFlmMWe2Z6vUbYqo0gKy6NKd/YlrRc5Mav6DR5y7J0GTb5I1dj3SknihhkjbjqU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:18:01 +0100 Michal Hocko <mhocko@suse.com> wrote:

> On Mon 07-12-26 17:39:52, SJ Park wrote:
> > On Mon,  7 Dec 2026 15:07:55 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> > 
> > > From: Michal Hocko <mhocko@suse.com>
> > > 
> > > memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> > > RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> > > a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> > > tree. PRs will then be routed through David's mm tree.
> > > 
> > > This is effective since 7.4 release cycle concludes.
> > > 
> > > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > > ---
> > >  MAINTAINERS | 1 +
> > >  1 file changed, 1 insertion(+)
> > > 
> > > diff --git a/MAINTAINERS b/MAINTAINERS
> > > index 9b112419e48b..87fd8c40cad4 100644
> > > --- a/MAINTAINERS
> > > +++ b/MAINTAINERS
> > > @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> > >  R:	Harry Yoo <harry@kernel.org>
> > >  L:	cgroups@vger.kernel.org
> > >  L:	linux-mm@kvack.org
> > > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> > 
> > FWIW, I found most other mm component sections have branch names, too.  Would
> > it makes sense to add the suggested patch baseline branch here?
> 
> Thos are mostly auto-generated branches for linux next. They can be
> rebased so I do not see a particular need to mention them. Most of the
> development should be either based on the last upstream release or
> on top of other changes if there are dependencies.

Ack, thank you for clarifying.


Thanks,
SJ

[...]

