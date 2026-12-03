Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 876BC606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUAkufqR
Received: by kanga.kvack.org (Postfix)
	id 3FF846B05B5; Thu,  3 Dec 2026 10:26:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AFBA6B05B6; Thu,  3 Dec 2026 10:26:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EE306B05B7; Thu,  3 Dec 2026 10:26:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0DB1A6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:26:52 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A3F2AA07AF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:26:51 +0000 (UTC)
X-FDA: 85503049422.20.5E4BF7A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 03E35180004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:26:49 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GUAkufqR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311610;
	b=3tQp7zVg4PpofQw7KZlzmFQSHuTsN3T360bQAwNxa9/YsJN6ZPbkilx8BWX3CwttwWJlxO
	9XTvAocFpRuvarFHihgdfZU94xJxytIF4fpAsHLp61VhAzs7593KqBxmbSKzUgnLGyTALr
	ktBP8HNoyizbt1a0NWogMAYL+cxe0xI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311610;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3/bRbPMQrz2udl/nByhAmZ+jy0gSXLikeSMofbgFZ8w=;
	b=Xnu/0kRYwMFPyv7dr2EF/GBQJjlEQa6Ge/rC51T7SXCBJAJ5L730ELgzs+cwY10Ezbb4eP
	Bvbb5S7Jn88KlVehO7j6ZIWe+2FCHmE49XFwNhN+xBwgneV9FvaXGIchOiIv/kdOBszsln
	pQny6EXlHrZYDhpovTe1KYkzU9TgHk0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GUAkufqR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A10662A23;
	Thu,  3 Dec 2026 15:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08F11F0089C;
	Thu,  3 Dec 2026 15:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311608;
	bh=3/bRbPMQrz2udl/nByhAmZ+jy0gSXLikeSMofbgFZ8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUAkufqR2kcBihYRmluSELlNk9oWWkbRKKjSqtHrXeKwI0jDQSbTKOYYkQhhdpIAN
	 HkKRdk+F2kEob0oRHgp1vsMsJRry/KzRL35KRXL7v0OTKkipVb42LRNCxvv+hG2f3B
	 hmQ/lnvag1RYQ+eU+Jnhd8X57EwLpsoKG9LldI4bkNZezrETO9Ql5kCZjfw4cpt+ns
	 w7q/gXrmotgID6EBoCFKqsQrMs9Bljdn8PeRMZA7b+dVFZMgYjenePHTbCg2+hKZRx
	 BUnrF++BJlgk40fq0RIyfTLT+mI8O0NlIPS0k20LIBlZfHA+W9Qjgc1S0aOBsB2ouS
	 Nh+/p2Dh0Moqw==
Message-ID: <sashiko-outbox-248105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261203150821.730276-3-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
 <20261203150821.730276-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:26:47 +0000
X-Stat-Signature: 74oyz3ub4dyf78phyt67tzs4qzfqswd3
X-Rspamd-Queue-Id: 03E35180004
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796311609-621089
X-HE-Meta: U2FsdGVkX18i2iavwnIVJq9l+hCoXgQT5UNFPWndd+wn5zcR+C7x0lzuev6u1+7UnqtDN8KewwRiF3We0hdSL6haVi2+O8zSdzS2+L9IAmuMV1gO5puMC3pFV6NKQTTAvQIxDhjIPAoSGqw8VCkjHPv+QW5+s6YQ7e53zIXHcNqbO4g5tsZTfA7SMoAccG2X8YArMz0cokuvbd063+HG46aVeyDHXQFR7b2AWAlDoBGPdhUN4lenxy2RDQ2TrQDIO4iwLDbzRLyg3MGlz6oK49yvJ7Kdvdkwh7Y9VrHEjkUpj9CMJeM3tnkSzjFwn80nl1sEbTbH7zsoTZrklCSY+h+f4vRKcZb9XNO+QdnI/Mse1JePjLeVhZZFtBopYvP6Fo8fTxCEz0SAoxJGJeT2qzcNfICTixuNX4dOCtXwrxjK2903L8e7UnTjuqKXJ703GAiNwXrkIdUK3lqjG1u6bbBBDsKp68fx6diArXl2PL72Qi5eKChssqLh7TqKGkwv9sX62YHMc0QUO64va9l18od8fh+5AF0qITx9OvRuOvREp6WE7iJZ46QhLQcWw/3+cxLqdHScFwmlK15q7xzPiLIoC7WpQ+RCU/0vFL2j0F34vtJQiViNXUwJTAgAQ40Z8lhywWEJuFzlhm3Wf/DmAb1lz+KAqX/GfJCZnEfjAqide8ZGjAce0LowvydnJtOB9jSX2jPvAGvZOasTMtyhNvXdxpYualtn4VWpp9HgBuu0hsVcOdP/9fuVcp0rrUGMTqPxZrafG33/Rv4TlDKj/tbLunuoZCX1R2D5ngy1dfZDbNgUKyJYmeaFsdEaSvBlcQKub24ITP6eg5sa30vF7g0PIYZiJFio7HRI0kREe/uvANuKb7IJqnbn5nRj0zRW0ZKrenBcxshRFQNu0PawEzDJhRWZGZIlTQ+Pz1K+OeIQqyaPzAhazLY7FPP7VwyGacLuyMFag8K60i4j9Gg
 PiuqXmjJ
 4w/WTiQ0I17lwcfm63WD7IWudYvjmKoe/gQV9QzVlNx2eZBmIunZDPz0CbDfCGXguVKOvhV/GMsGjM+uERtHLGngSyQIZ/I7Q+le8OWwvLWioIcG8hvbFiuAEdKZj5yzyeU1FqdL/EMF71oXaabWvhURQDnmXvk3dfskCsz9yepqQogKBvVXgICn0SobLfGMWG/ppIA0lzVaDiK5Ih1GBwlC427Rbgs+sKOVjYLOAOknTB+dfFpGvAgtX35chnQ9MKSt0kW9uGCbrCkyqgX0BBMSY4iRPQGjarQgwyrGMmbuui/2PA0x8HUN+BsH8cif8OGWsygWzZFcdPrRrYmdSt0G6AgLIuJeGoO0cUThJvx8LDZO5pHKJoXnhJN6nnbcpTDeQGvyTlK+Tw37arza/jrAs7VIYdF4sqNZn+rfk1+hDI3Yfn8+9k5CxJqyTAIgLDGWS4VksCfNab9eqtLA6KQHxNlrz5wH6k6Cz8rPqdYopcZU2XRACdzZuX1Iz2PesfWcs6Jv0EvKnzbtWZrrQumYhcKtF8H8GMdmBet1z2nQ8EjqXDAm4sjCpS9dJLHoeHA1lePMnLcwGRrGTUUoDphRn40d0TRmVyuk+N/hFQnSbyVkWVEueeRuWEDeWkdZ8Dqs3lqUNnxbfHkYpLj8akU5dzCyswcSXi5Qx/B05/s1oLljleM55qhRkaxl8FnDge5WuwFRhqVunXcJ97XYIksnEPeg3CYc6zoHeo6s5B/yJGisLOB/qdTTqN1qO0qO59bdjIbMEg1nzRyzEZ1sNxoMiWHtBVGvSo9xQGkp4bb/ow2IVQz8FuT14UDVNqcpLPP//5Mlbl2Pwu8DdsKMDyRNU9sXaOdBpykuwY7lK0RUYC5I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/damon: core filter runs before access pattern in
  __damos_valid_target()
- [Low] mm/damon: commit message misstates parameter added to
  __damos_valid_target()
- [Low] mm/damon: redundant damon_sz_region() assignment in
  damos_apply_scheme()
--

commit 65ff401f1d42c531dc70b0b39a702a59a8905c6f
Author: SJ Park <sj@kernel.org>

mm/damon/core: apply damos core filter in __damos_valid_target()

This commit moves DAMOS core filter evaluation into __damos_valid_target()
and splits out damos_access_pattern_eligible() for callers that only check
the access pattern.

> Treat DAMOS core filter as the primary method.  Handle core filters and
> damos_access_pattern together in the central region selection function,
> __damos_valid_target().  Update __damos_valid_target() to receive
> damon_ctx, to allow it access to core filters.

[Severity: Low]
__damos_valid_target() already received struct damon_ctx *c; this commit
adds struct damon_target *t so it can be passed to damos_core_filter_out().

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 2766ebec01501..b0e9325e032b6 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2550,6 +2554,15 @@ static bool __damos_valid_target(struct damon_regi=
on *r, struct damos *s,
>  		r->age <=3D s->pattern.max_age_region;
>  }
> =20
> +static bool __damos_valid_target(struct damon_region *r, struct damos *s,
> +		struct damon_ctx *c, struct damon_target *t)
> +{
> +	if (damos_core_filter_out(c, t, r, s))
> +		return false;
> +
> +	return damos_access_pattern_eligible(r, s, c);
> +}

[Severity: Medium]
Can running damos_core_filter_out() before damos_access_pattern_eligible()
cause DAMOS_FILTER_TYPE_ADDR splits to break region size checks?

For a partially overlapping DAMOS_FILTER_TYPE_ADDR filter,
damos_filter_match() calls damon_split_region_at() and shrinks r in place.
damos_access_pattern_eligible() then checks min_sz_region and max_sz_region
against the post-split slice instead of the original region.

A region larger than max_sz_region can then be split into a smaller slice
and erroneously receive the scheme action, while an eligible region with a
narrower filter overlap is falsely rejected under min_sz_region.  Regions
failing nr_accesses or age are also split before later schemes evaluate the=
m.

Checking damos_access_pattern_eligible() before damos_core_filter_out()
would preserve the previous semantics.

[ ... ]

> @@ -2896,8 +2909,6 @@ static void damos_apply_scheme(struct damon_ctx *c,=
 struct damon_target *t,
>  	}
> =20
>  	if (c->ops.apply_scheme) {
> -		if (damos_core_filter_out(c, t, r, s))
> -			return;
>  		sz =3D damon_sz_region(r);
>  		if (damos_quota_is_set(quota) &&
>  				quota->charged_sz + sz > quota->esz) {

[Severity: Low]
Is this sz =3D damon_sz_region(r) assignment now redundant?  sz is already
initialized to damon_sz_region(r) at the start of damos_apply_scheme(), and
nothing modifies r in between now that damos_core_filter_out() has been
removed here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203150821.7302=
76-1-sj@kernel.org?part=3D2

