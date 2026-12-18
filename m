Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E939606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtmLli9Y
Received: by kanga.kvack.org (Postfix)
	id 1C47D6B05B5; Fri, 18 Dec 2026 00:06:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1748C6B05BD; Fri, 18 Dec 2026 00:06:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B1856B05C6; Fri, 18 Dec 2026 00:06:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 829CB6B05B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:06:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A5350A05E3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:06:31 +0000 (UTC)
X-FDA: 85555918182.07.0AB34BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 092BBC0015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:06:29 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XtmLli9Y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797570390;
	b=VPpjTOOxLiMS6qJm7vUyu0tVxh6TEcJJCfq6TOXyFHMV0v/pZtBi23sbwyZRj/hGY8ftrK
	eSTzH1rjzT0KjJ45zD66VDQEQ20wJN8HWkmxNHxsVJkfbHWQ6Mo3zPH0wMra9/Uh0cocFU
	1eooMWb3BtqflKI22UKioWftEvMeqVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797570390;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o/EmH6hs0Qay0tIt8Eh98uZlHueY53bux5bG36vPlkA=;
	b=uuInPvQGUI25rpowMGQRIxY65ayaHotUiBkg9XVd8bYo18//sXCzvn2XjCNDtHHkZvwMwT
	FkpatGaZ5SbJOb5y1OqyC6+F24sLBlUkcRHZVlECCrx/8TdBbueUbfQVT5i0iK5S+lZUxJ
	BAbXXRNgVCzXaoRpBCV+NlEFcP4X2nI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XtmLli9Y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80548601E3;
	Fri, 18 Dec 2026 05:06:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123EB1F000D9;
	Fri, 18 Dec 2026 05:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570389;
	bh=o/EmH6hs0Qay0tIt8Eh98uZlHueY53bux5bG36vPlkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XtmLli9YV+2kaPKHmck1wE/9MxalGL4SpVzcJo3IVApuDF/A6ecWAN9bT80LEug4U
	 +1KnoadMBwGk/1bbMl2YAArulRdlNIg60iUZK9G0hr7MIZkQNieeNmOq9rPh5s55Uk
	 fcGwF4SNO2+vGwVZXVCbrdo3yqtJpr1MT6r4KIum4g1Qhyiaa5bcTIy7lNd4fabJ1k
	 +Zo7eIcpHA2IjS25H/s2qPdvSPMkObZ6idXeZwffr6eGMex29iBJbQezimrZn8jSTY
	 xKTE0udkc+LDmaLUiaE3Ps0BfYfqLhyDvXZ8KGU+/3H61Z9fgJ2e4zRmM1B1Lt11Df
	 2HJZb27cgOKxA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: apply probe_hits_wsum filters to node_eligible_mem_bp
Date: Thu, 17 Dec 2026 21:06:21 -0800
Message-ID: <20261218050622.184076-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205833.42732-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: auwq1jiuujxney7aaydxpf11xnrmjwct
X-Rspamd-Queue-Id: 092BBC0015
X-HE-Tag: 1797570389-281681
X-HE-Meta: U2FsdGVkX19bxTUR9B1PPJZSJwKc/pGy2NVhDfIY8s98Ehhv3QLOrLgTXtMuGa7HUY31PWbZ8jZhjIfl5vKlJX4NQJBeXy4FUXGkC9YFuICBlNfWKBhlHOl36UryZsmo7rcu7zNCeLzhPJzZhfQ2yVwUrnBrWOtG2eajIO1QUHiE5Q6/iV4HSmE5Knuj9Oxu3HBsmzUtwSjBEIiyv0tVK4du8U/qOUCWdY16/xaIR3diwLXRPYjUO6dkVXoWSpDEnK/XYILjy2xdKFYR59m+pgdQOXPeWYfDQsoiWVKjjL+GcJiqKK3eqcUNzpWFhbIs+gCw6r/lJIt/11n+QBUvVxlGklSOJp1qD7RCsi8BaNvjbaqbvpDgiCN+F2jePK7V0iNuvRC9+mLRfh4n33sLFDh/4OklT2A63cAraFHyEcU24JrDEqNZavkg2xf5CzlB3cCTeuEcWDEi14QqBrEV1yJL9Kw8LzyMOR45sc39Kkk2IapZZ1wbkJrTM4J1+oX4W86m16xWSxG/LR453St/99IxFYlWpntfPrNPikj84wGlflsMmDw1RdhV1+dC0Z9TJzEHgkpEh5GExqWi9TiG4iCr0SotqMMbyoJMYM/bWDk7ixP0TwDljIjUvJ8YikU4YejyAYwXfHlpa/Jh4tJl5vJpb/Uh5J7ZTSaeWeKLh2kM+nP3tWEIJ6MvK2ZH3ThFrUvhZVEqSu4LMeQTnV8v3hDNahpKxlAWoZ9PqE0AkfQbyqLPB2pE7jZk9F0g/XzY/M1FqyG0Ra5T18+VGQZ1hjIGGfiZzoxNIzSBbF8b31FQeogdOb1hrCr+Lt7NYSWDN1nc91xunuNuuaVXaTQQIZ9LlCglySHAWXZDOFIynoGDlOndR6xn5TvPkXfMSn05Iw/HjaqPRbCrbtvyO/WXxNlY0qDesS3OhZFO+/L6iP+5qihLveXA17C60PgvSZFf1zLYZpPkTOGWrvzjvo/
 fkns1DGD
 Pejy0OnryVxZD3xTbylVHlOov3Gcct3RlVh3zRwIGCWZFYZ9QInIi/oaFy8tOmc+cMFnmcAZ/TCmr7LlV6hI/wnkhktyhiJKYlZAP4mx6Q9e9zncrglP38zcsJNLM8etE/kHH24LicKpWkhcTfY8jop8gNHGmBN2dsj9f1i971Y8+Qy3tsSwiA/AloJUR0TVnyCCEFAPiNGV8QIbriWKYsBjMrosBr77/YfPXxHPANL9UW0BTv+AHQidxqNe2nq3ry7Cca0q36StutSyKGn7UsveCdglFkqZWPQrurKd5rRRHGqtNrUkvNLYMMabt1U/12JPoxLk0vZO/s4n1SBr3bfMLjQ6JlA7hRDSVtxaLmooFWEuNYUFcIjwRkf2j0tkIrLx3kdvSChVw6902PEgtLJKajbL0NkcCO4pJGLZ1CL59AcEZkuh7t6k0jGsZkCxEs6VbgFRNUK0YkYW0ZKeAjnV17UCEgm688l8+9h4e8lkcE6Qmdt92Zo8mGrq7VDX/IDFpaloeJRKws46Dr+R5JSjpFQskey3fVhlo0+F1zDf/u2fzx9L033ZlEcYNaYcxwVGxJ5dQZbRdBdc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 12:58:33 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> node_eligible_mem_bp currently tracks a scheme's access-pattern-eligible
> memory ratio on a node, excluding core and operations filters.  When
> probe weights are enabled, however, nr_accesses is not updated, so the
> scheme's access pattern alone cannot distinguish hot regions from cold
> ones; its probe_hits_wsum core filters take that role.  Without applying
> those filters, node_eligible_mem_bp counts cold regions alongside hot
> ones and cannot track hot-memory share per node.
> 
> Extend node_eligible_mem_bp to evaluate the scheme's probe_hits_wsum
> core filters alongside damos_access_pattern_eligible() in
> damos_calc_eligible_bytes().  Unrelated core filters (such as addr and
> target) and operations filters remain excluded; when no probe_hits_wsum
> filter matches, the result follows the last participating
> probe_hits_wsum filter's default (or passes if none are configured).

In long term, damos_access_pattern will be deprecated in favor of DAMOS core
filters.  age_ms filter will replace the {min,max}_age_region.  Would it make
sense to apply age_ms core filter, too?

Further, applying all core filters except address based ones might make even
more sense.  The node_eligible_mem_bp is defined as the ratio of the size of
the eligible memory in the given NUMA node to that in the entire monitoring
target memory.  So, applying addr based filters like addr and target core
filters definitenly makes no sense.  For other types of filters, I find no
reason to skip.  It could also make the code simpler and easy to be extended
for future.

What do you think, Ravi?


Thanks,
SJ

[...]

