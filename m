Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97BC7606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 00:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLE9kGE1
Received: by kanga.kvack.org (Postfix)
	id B81FD6B05B2; Sun, 29 Nov 2026 19:27:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B32C66B05B3; Sun, 29 Nov 2026 19:27:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A21116B05B5; Sun, 29 Nov 2026 19:27:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 788B26B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:27:35 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0EE6FA08F6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:27:35 +0000 (UTC)
X-FDA: 85489896870.28.4B1B77F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6CF5EC0005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:27:33 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLE9kGE1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795998453;
	b=rw3GCtKa+prxc/wme7imNIgvTe68KFA+BToGKf3hBSpIsyxg5PYARh8bzBIUHkfjB7MMnw
	9OT2ZDL68VmbHmWMCtHpkqSd/JsxHx8jbrUA1to9IuYlvsL9dsOyQKHIUBvjepl7ibzsPc
	661hFoBORbKXONHFN6SWPCn++8BDeWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795998453;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XE3tWb/7v5GE0bef0JLVKjRBjEzTEfyf2u7HkcM37sg=;
	b=HiVujf7vsCu13v+uyBsoY24vOukkjIz6lfj5IkUg756KdNZ28XkT0OirC05+TCrPJ+XjIo
	Q9PWwY1yCDsKIrpDzpEd8IPmFp0nTsqdEahNtxS5krtNXadnPGP7qw6YKo2s5bBZRngxmh
	QPy6RzIDhU7CN7Wsh9uOqrQrpksosdo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLE9kGE1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6DEC609CE;
	Mon, 30 Nov 2026 00:27:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633BC1F000C1;
	Mon, 30 Nov 2026 00:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998452;
	bh=XE3tWb/7v5GE0bef0JLVKjRBjEzTEfyf2u7HkcM37sg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLE9kGE1RM0HmXPGFBPUC74qio5Fpt+oPy4zSkB62e/p1wpxFfLNvP+fRWve3vXtt
	 poU5rZfOCQCN1jAYKd6idYOijsakusD1Xvt5fT8ijnVIkj6D7Tjljzwlt8TjSQYtZz
	 uKwAGR62A2ani2BC3vjOudJuyP7e+hYaeM2W5F6VX9/nFhTGMyJ6C2EAirrxjgDp4K
	 qI6zQ/Jf5FgRe6xX9ktnl9FtWrCJyWxMFqSQ+VkcUzbIurcNHMCVTU0O3ZohmSDDnL
	 GYkq+MZHRJDepGC2icbZ7KYq8c6SOcDYpEiWU5GQIxJjHhkQGbcPzQoBLqeWXeOo8S
	 WVpFkjzaWB3NQ==
Message-ID: <sashiko-outbox-240158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] mm/damon/ops-common: use probe hits weighted
 sum for hotness
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261130001530.173703-3-sj@kernel.org>
References: <20261130001530.173703-1-sj@kernel.org>
 <20261130001530.173703-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 00:27:31 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6CF5EC0005
X-Rspam-User:
X-Stat-Signature: 8w4ja9fygskyajnncte5t831kkkxw93n
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795998453-932423
X-HE-Meta: U2FsdGVkX18QUITA5+PqHdxlIAFpq6shGwDP9LjvfqQrH9Duf4kgD+KJrtWH+SZn/fQ98Yw8BwXDmO19ApDLHQN2zSHOolvz5CRi72gaQNuSKkVKPg0YrFaGhPgUbm22Go4dEUb/1QK80R3OFJ4I4QhsX51Kex+B8KZNFaxAzYULrP8c3cPjcI014WvhdFPED1lqPc2p6tXXrFmjsTu9ruqfRiyCg7zXZchvZK/fH3K6N/BC3B+KB0jcBXQBk9RRgtOgfj6JJIQ51ZF05+TqtkkOLjUREsOCQHZbPC8IL4OtvKhFNr+/I/Ej20GA83ggGcQBULfHIjDJ6I5U/OlepC01a+Srxmx9zB2AcGYkV+e8b/1drDwjpUms6zB1UQr+tdkxNq8glaCmq0OObPbIspRYP2AaPQYeApZs0sstbubxg6Zh1YhKMqT1ADOAd7M7bKZ9KHhgsapchymTH3BNoCRroUijtrjBOevw16vyZf0mA7LuIgHgf4qPdcXOp/dm7e3a3HQ0bSsmlMT4mtXTpGYFuomk9HiOFph0caj6W4aPYG6Cwv4+LngNpphxDb094kj/Ub8JZentFtvJU9RRxbYddByNeZBD/gwcGEsCOrdtc6kXCc857LVMdwU7Ed5dsi8k2h4AbHbncnBpETYel4TDFk76AdSayB/iN1AF/F/iThns0IO2NHgZQ8iXLXG6bg+63H3ybNAqqHKpoV/nJ8xfVAc2D7t/6lLe51Z+bJU4H+VrDS8Tk1oyRGPoP6KuZHjNJZgoxmDfT4KHgyzBibZqrKbw2MaSHoGsUf3JuWeafPrdTjwP0PjZg4LYdLziZVlP33UhAyrp6g45aqVOWg32/31tI8r77BE9aZxD74aAMslWNJNF3KTFF1Rt9AqR/RDz7anieOUwMru4D4KzKnuDk/75d8Les1axr+RwLVTEOtdjWTNhn5lUUHl/7I5srPLt92KBW3FbAqvQuDb
 K/jad4YO
 zfHlq9Nxhx9wIrE/RuiDAM7gX9a1iITj3GMw8145W7Jsrp0LwS49DGBFPZ3uV0nJYkZCWHucEcM7/eZbC7Zum7um1V1HBfhlbMd+5s6WH94HNMwsz5CfYG82ecyPRgT5qTFMxniaY2zxaOmVbjB9XXaFjzYLS3FOmVEZcJan85NjXwKjrpKuO8SCan6zt4gA4abnlx+eiChtBg7Sd9/+aEa7Mo6wC/zO62A11Fkik7rSvmVmGsV0a9/Qt1ZhZUibLpfR7tjf1XtqL1ozO3vtTXVh+tPcNiyWGFSEX32XabNWousqI5ZQRPykeD6f2yEU1A4m/3mOJrX/cfu2xFIpnYFn5qDmGrzLNh5sxhENht0aRN3GPB9b6B0AGKkvSzjaodNG8s/Ylyd72EO9SqpR1xTWSLxYCMOrafaLDjLjZWN0816i2QkbriLLXdWDrj72v7XiKgEcWuTwKgWtKcmm34XmtGMzR7K8AgGWgIgDEk/UEX3At7frl+VCMDlnOl3X6a8c/hubdonvdP2Gm8UDHXB5ACtx6Wl769o2vTezRgIVlj7LWxhpAWaI4HIQD65tS3vmDxuE2mX7NFQMuVOdymwIqLy6a+8k4PVV1jgDPLb+f3kz3CDOP+hCagPlCWHOgizGtCglQZTTEFun0cSFhfYu+/pptUHHYoZ6zRM/++rP7P0P4wrVEIw/Ef1tgBoB+vWnU0xnenA6/OLPc1IVbuDqGKOIlTiNrRMnxZJDXmii4XQlAL2sPQrbdWEZ6RmnQ6FWqJzh//PBOZcKpxe9MNl9Tevc46sxQUsacJ7jMNHH+K7w9I2hRpNj5Jw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: unnormalized probe weight sum in damon_hot_score()
--

commit a023b890f9f2134b02ad0d5476f73b5146e1e76b
Author: SJ Park <sj@kernel.org>

mm/damon/ops-common: use probe hits weighted sum for hotness

This commit uses the moving weighted sum of probe hits instead of the
access frequency counter in damon_hot_score() when DAMON runs with probe
weights configured.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index 2216a0023154f..9197ead1c96b0 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -168,6 +168,7 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct=
 *mm,
>  int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
>  			struct damos *s)
>  {
> +	unsigned int nr_events;
>  	int freq_subscore;
>  	u64 age_in_sec;
>  	int age_in_log, age_subscore;
> @@ -175,8 +176,12 @@ int damon_hot_score(struct damon_ctx *c, struct damo=
n_region *r,
>  	unsigned int age_weight =3D s->quota.weight_age;
>  	int hotness;
> =20
> -	freq_subscore =3D mult_frac(damon_nr_accesses_mvsum(r, c),
> -			DAMON_MAX_SUBSCORE,
> +	if (damon_has_probe_weights(c))
> +		nr_events =3D damon_probe_hits_wsum(r, false, true, c);
> +	else
> +		nr_events =3D damon_nr_accesses_mvsum(r, c);
> +
> +	freq_subscore =3D mult_frac(nr_events, DAMON_MAX_SUBSCORE,
>  			damon_nr_samples_per_aggr(&c->attrs));

[Severity: Medium]
Does freq_subscore also need to be divided by the sum of probe->weight
when damon_has_probe_weights(c) is true?

damon_probe_hits_wsum() multiplies each probe's hit count by
probe->weight, so its maximum value per aggregation interval is
damon_nr_samples_per_aggr(&c->attrs) * sum(probe->weight) rather than
damon_nr_samples_per_aggr(&c->attrs).  Dividing only by
damon_nr_samples_per_aggr(&c->attrs) scales freq_subscore up to
DAMON_MAX_SUBSCORE * sum(probe->weight), which overpowers age_subscore
(in [0, DAMON_MAX_SUBSCORE]) and saturates hotness at DAMOS_MAX_SCORE
even at low hit rates whenever the total probe weight exceeds 1.  For
large probe weights allowed by damon_valid_probe_params(), the subsequent
32-bit signed arithmetic on freq_subscore and hotness can also overflow
and clamp hotness to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130001530.1737=
03-1-sj@kernel.org?part=3D2

