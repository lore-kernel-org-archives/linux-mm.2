Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6B33606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyEq5SWk
Received: by kanga.kvack.org (Postfix)
	id 9B4106B05BA; Thu,  3 Dec 2026 09:43:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93DDA6B05D1; Thu,  3 Dec 2026 09:43:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DED96B05D2; Thu,  3 Dec 2026 09:43:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0AAC86B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:43:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8F7B916069E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:43:01 +0000 (UTC)
X-FDA: 85502938962.17.1FC6D4F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id E898D1C000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:42:59 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oyEq5SWk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308980;
	b=CPLGH18bcD9NFrhXSQGCwAVTk7pH9XLnxS53BLtc85hptTj/duK52DhAhnI7XPstla6OEq
	YvPWmlQZ6m8e/xV5n8xR/VR0OMN3mySGSWrjl4MGQMP9qPaKZdTc4Pni3VGop/fsmQqhKo
	WQF7KHD1CMF9xp96rs5rSqywNvrZwI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YOqs8dMvS9UeOYrTtBHuv39+cQ47CMOmnvEtm+Ub8Hs=;
	b=agh7K9v+28zYSiY0qrp2k7sU7l6Gi7I4Ymgxl5hlyggGWu8RW4pcBEaHA4ao4pE5rxFyP1
	iQWvAraInB6FBrXKylItZER+oyaMrDc3b+Clnlbj1WTEhN6IaLGvbzwkfq07+VqbRLEK7f
	5uhdvleOqJ2JpXjBvkDN2mdAXaP2Djk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oyEq5SWk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E42E41415;
	Thu,  3 Dec 2026 14:42:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4581F000C1;
	Thu,  3 Dec 2026 14:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308979;
	bh=YOqs8dMvS9UeOYrTtBHuv39+cQ47CMOmnvEtm+Ub8Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyEq5SWkSI9lwtFmW3DbEZlSKDIN0jiXeI08/86i9+zoMIzQQa2EbpNSaLll9e2i2
	 jTuTFdDPfMl+dtriaVL3Sr3janLdIDPVHlT3MzcXYy/qQNqpBmdcF9+fx86r17AxwI
	 YBsW26Y4KsxGwz2LvK29nzNwGqcsByTe/mvaXAUvSSPmLkN0SoizJMclS2RoIMocYb
	 dDoS8ZZPALIPB3lHUzKBHThC1XRTLLaWs6JjdZec009y/Hdbu/2eAsjL1E0fiuNiyQ
	 nOfWRU3q38W17vfHY00Y/wxURL6JdbsDpyWnABOhi2+qQCctyMQIbneD7916JqFsmY
	 3Vg0kNvndguWQ==
Message-ID: <sashiko-outbox-247998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS
 macros
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>
Cc: "Chris Down" <chris@chrisdown.name>, "Kees Cook" <kees@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261203-kmalloc-entry-rework-v2-3-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
 <20261203-kmalloc-entry-rework-v2-3-d718dc4fd906@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:42:58 +0000
X-Stat-Signature: 8mx191atgcawbph3gcbn8tozkbdspeqx
X-Rspamd-Queue-Id: E898D1C000D
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796308979-268442
X-HE-Meta: U2FsdGVkX18jyoTG0k0hbbUtwaFI6z6RMNe3zniHNeLmVIyOK9a+9wNsv7zA0h86977OXHpYlfQ6pVck9TZYVBZdbZFl+xL1cuhR9F/f4cqUs8sGFF0y/EGdKjuUFGhueVd0G65d0NdFZGy+ShxG96Qg1uee8oBlinE4VOxBEbCsXXdj/AW9xFIaPm0pW0/h+nHkxlFCr4CJhPmRhGmS0Br8JTABhkwaOmLJceYVKrXkhNGhmQnGOrqFdzCQzkTYWD+LIb0mOOa8qjEYCW0vOkP1LTiEhsGAWpFBSvVjLw/1h2MQO2876mEdLDBcpzM4iUZgQS/LMMMTrd5Inp38COh7mzgOHeIqAe00it4xHSKgYz4r0h+rpx/cFMWlkUCniSVtXoDKWPf8r7Ylxr3wqWB+XA0jGMhL93AHQp97UHViU1cEC7kg5eRX6LFsADhf5szO12bNbWZ0DV9xhjCKmShHhrUnlk47plUPB0tiuQmDKVT2d6xBsJ3O6v5mxGuVxeEQuCEBMyzJXlvogSy6xZ+7RAvvkGST/Bg4yA1TW2+EiAjCERztm48reULRL5OdPRibo8JoR5hHA7cHzEzlMOl7TUkT8afaTAA/cf2NF1q3+LkeeLVYdg3Hyvt9jNz27cleqqGvMIVO4HH3nw2u3R8C1kq8GxJRoJdd+hRvrbTo+w5aHHbBtCyEtvr7Ox5pdoxR0ESHGxhGJ6pcZL3GhcWpr8YruzRFFOA90kjWq+7vrJSZCAcWsAXKnNKfFc0bTrsT8ru9xwy9GmQG/dZSP7SKjaRmP9uEWiWpj1OQ9AYUXQiQhtpW+Tj35w1mudVsA6EU+ZMAo4kPDhKDEi1QsTP9hmGXoZaef0S8welo1YzjA4zw2atSkVoizJWO+qj7CeIOdX8aofi7fzJu6k/SwVakN1BVlv6JjWqwuYiq/Koj1ZBz+t4f4Gsi9QdjFwZqHZRdCGHw7paD5ND2M3N
 X6mwix2H
 yOfzr10rnnSF7vKMkI7Ii/y669H209QABP1IctLC6tK5wwbF0cES9P7W9YpsPpj5ZVQoCDawoH4whJsLXQa9InZfd/Jv6IhZ64lYgdKXj8ouWnAk8ZYOItSm+f0531elggTm6Jq+uBXLtfi7UrwkdB/XgDwvdATaM3vXJEm6Vp6i3FI5w1Dmt5weY5qXV8gqoWxMUAKyPgn0wRrnjn7ssv4a21DmcUDn65nS2PRxXyGIZpTrQjrz0AkgUuwLtA/xWOcDVHviV3NYL5J9QE+6YROge875MRl7L3Gdx2VrLV8Ci81YnSDdUcW4qy5vsmhDut5BwEGUTp/TS6o0Ao/HgJX8Y2uSttXFlU57Pji4zbv6svpqNFAup+97CuiiQHYChxU63f7mVI43dLRNZKeEdH3GLAguvDi8wGCQP1R9g1G/pXTfZY7CS1fq2s9rUDoUkG8CYiEcd0lSJ+qEyp7Y8E9GvthOmzw67+3IQx85DjQQ1QuKSIUFeOTPOQZBUydSFwrIV+UzN3gFwB2dYESpdkIYfQ8d2x4jgmBurW/Tdq8TuDJjk236enk/QBn0E/13bZ5nCSI8HU/7v3xumyGy+LD4c1JRQ4g6GF5uQvo4KWyRpcR5kyV93qMLKzzoxSe1wlW06gNW0cMz3S5Wt+f/dA5GIUzsjq3hUB+nPo4v0RPQa/BfFGdPZfApipWcd7UQutV0b7MIWkhKfLOH0bPaMEYJgQApmUHn8DRYLPccvFjy5VnPQqhonrp1nTN/3tEvVmIfPLfkfTnc3Z2mYO2kjblYf4R0qkpj3/f+8mKhE13pBFsN4b+I74CPoHIOTA/LP47cyaf7GQrJLs1A6ooWj8p2iV9+uqImdE4C3GTL3Ge9Qhv4Gqw2Wb6lUqGfz31ZzsRjHO1upibVRt4WymEaHG5sbMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/slab: leave unused DECL_TOKEN_PARAM and _PASS_TOKEN_PARAM
  macros
- [Low] mm/slab: leave stale DECL_BUCKET_PARAMS entries in kdoc and
  tests
--

commit 9da411099f8a63bf0f793cbe5e608f3a522dd3a7
Author: Vlastimil Babka (SUSE) <vbabka@kernel.org>

mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS macros

This commit removes the BUCKET_PARAMS and KMALLOC_PARAMS macros and
switches the remaining kmalloc_node() and kvmalloc_node() entry points to
use TOKEN_PARAMS with a hardcoded NULL kmem_buckets pointer.

> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index d9592e700d03f..8655778830adb 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -933,27 +933,6 @@ void *kmem_cache_alloc_from_sheaf_noprof(struct kmem=
_cache *cachep, gfp_t gfp,
> =20
>  unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
> =20
> -/*
> - * These macros allow declaring a kmem_buckets * parameter alongside siz=
e, which
> - * can be compiled out with CONFIG_SLAB_BUCKETS=3Dn so that a large numb=
er of call
> - * sites don't have to pass NULL.
> - */
> -#ifdef CONFIG_SLAB_BUCKETS
> -#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size), kmem_buckets *(_b)
> -#define PASS_BUCKET_PARAMS(_size, _b)	(_size), (_b)
> -#define PASS_BUCKET_PARAM(_b)		(_b)
> -#else
> -#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size)
> -#define PASS_BUCKET_PARAMS(_size, _b)	(_size)
> -#define PASS_BUCKET_PARAM(_b)		NULL
> -#endif

[Severity: Low]
As reported by Hao Li on v1 [1], should the leftover DECL_BUCKET_PARAMS
entries also be removed from CTransforms.function_xforms in
tools/lib/python/kdoc/xforms_lists.py and
TestSubWithLocalXforms.function_xforms in
tools/unittests/test_cmatch.py?  Neither file has any remaining users of
the deleted macro.

> -
> -#define DECL_KMALLOC_PARAMS(_size, _b, _token) DECL_BUCKET_PARAMS(_size,=
 _b) \
> -					       DECL_TOKEN_PARAM(_token)
> -
> -#define PASS_KMALLOC_PARAMS(_size, _b, _token) PASS_BUCKET_PARAMS(_size,=
 _b) \
> -					       _PASS_TOKEN_PARAM(_token)

[Severity: Low]
Can DECL_TOKEN_PARAM and _PASS_TOKEN_PARAM also be removed from both
CONFIG_KMALLOC_PARTITION_CACHES branches in include/linux/slab.h?  With
DECL_KMALLOC_PARAMS and PASS_KMALLOC_PARAMS gone, they have no remaining
users in the tree.

[1] https://lore.kernel.org/r/awzv3V3ioGi1SQN6@fedora

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-kmalloc-en=
try-rework-v2-0-d718dc4fd906@kernel.org?part=3D3

