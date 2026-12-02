Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45141606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8KCBsmq
Received: by kanga.kvack.org (Postfix)
	id 5AEF36B05CD; Wed,  2 Dec 2026 09:19:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 585DD6B05D1; Wed,  2 Dec 2026 09:19:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C15A6B061A; Wed,  2 Dec 2026 09:19:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CD9A16B05CD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:19:53 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DEEFAC031B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:52 +0000 (UTC)
X-FDA: 85499251824.15.66C9B69
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 093DA100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:50 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X8KCBsmq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221191;
	b=GLhEocKsKeFoUDwof+i40KkP1z/V/Z+WISEy7l/UPc6je2wz1lM7MzwrSqTX+bpOMCLlIP
	QegUgfmoB2yadl/NmfUKdAY4pdIu7cQs+2/M4xDo+0nYyFZDr+XBI68V8bftCBuRSzQeH7
	1vkx9Ek/owYTdhiOpYZdyUrk4du4gNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221191;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P7vHH5tPB6XBGrzx+OoAnbNCBNEzUcei4Jrfb+V3p6w=;
	b=cNzx9Vix03Tgu1cdAwuhOLt6oklCNXLmTMiYD1bnRsuhkG9C6rT3UinpdBNfXP6VH5Fj4e
	vPYBQBlsJXsQkDIGj2TgcBKqwty9KLAyYS726n628GdMaf78ej5mppvU67ECNDESrG4Sfg
	u68EGCX5t+e1jl2VSwwOY7aFII24N34=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X8KCBsmq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6FD643D6D;
	Wed,  2 Dec 2026 14:19:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7021F00896;
	Wed,  2 Dec 2026 14:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221189;
	bh=P7vHH5tPB6XBGrzx+OoAnbNCBNEzUcei4Jrfb+V3p6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X8KCBsmqCbx53lGLeT9Xqsgiu94C1G/rdjlTY1QExQu6wQcm3ozk2vhtkBK0Y2DUp
	 TWQ2lG13xNpMIHe2Tc4lxYAnMA9bvPdNIhnxQE119VOcFZqgPtYb8pW0owrFMW+WtH
	 KEHPvRr4fY6TJnqS/fEHlDtH08diqkoZJ8ZjEel4/lV6lGFJNl88lZ5WkjMcKStpdx
	 h0piWcVpzrZUa3XYrtyZ/rKgOkpp8KJb3GM1Au5wcxVVWDWiT9Sn3MP8si/rmdUACw
	 lSLG88i9uJry7i4qQzvHHGq/VfQVZL5OxfynVxOmWp/8u57zPmtDk8cMO/JWU49+wO
	 TvkwF2W8G8EGw==
Message-ID: <sashiko-outbox-245938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/10] mm/migrate: add copy offload registration
 infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, "Shivank Garg" <shivankg@amd.com>, "Ravi
 Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank
 van der Linden" <fvdl@google.com>, "Teja Vojjala" <tejavojjala@google.com>, "Pravin
 Tamkhane" <pravintamkhane@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei
 Xu" <weixugc@google.com>, "Matthew Wilcox" <willy@infradead.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Vinod Koul" <vkoul@kernel.org>, "Bharata B Rao" <bharata@amd.com>, "SeongJae
 Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Xuezheng
 Chu" <xuezhengchu@huawei.com>, "Yiannis Nikolakopoulos" <yiannis@zptcorp.com>, "Dave
 Hansen" <dave.hansen@intel.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Rik van
 Riel" <riel@surriel.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, "Fan Ni" <nifan.cxl@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Nathan Lynch" <nathan.lynch@amd.com>, "Frank
 Li" <Frank.li@nxp.com>, "Dan Williams" <djbw@kernel.org>, linux-mm@kvack.org, "Mike
 Day" <michael.day@amd.com>, dmaengine@vger.kernel.org, "Vinicius Costa
 Gomes" <vinicius.gomes@intel.com>, "Frank Li" <Frank.Li@kernel.org>, "Dave
 Jiang" <dave.jiang@intel.com>
In-Reply-To: <20261201141259.2124188-4-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-4-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:19:47 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 093DA100010
X-Stat-Signature: 8rw6d3ue3r5p17cf454p6i833ymddig1
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796221190-692187
X-HE-Meta: U2FsdGVkX1/FB4sSIk/YoEgtHl+UAT80MSCwuj5wpCKBjvHUqwwv7eG4YgMNqmtRFNCpLDqyr/eW7yJbBTadku9cw/AxsvL/ibXMgY4iYjKrwc2vgCnm6FJM7oYC8hKzNuWYoGSNd1vd6nccxsi/NQL4VMkCQRBO5agej2jgUu7Ej4u080wjvAQROTWfhYrsJlA5iKCFMhpk4aUYdgZTJCkkYnJ/wQEITdNXY1ieIBs0okaJq19t3pyoW9VW4Nwvj8tjnaVw1X/jlGvWTgZx1LXbL69i/4Lhkvlz+QVwgLYvxxG5cRUI6sfbkaMiBxb9wgyxM4Dosnn33SZ8miOMMseue7NkM+R85b6HGXrhlXObec1ZPbn8nflYTyk97Z5WyyMsPQJvhEzomwgVA1NLhPtBcUZ6HDAv8WALekpyUl6oRWt/+1aV6vO4n1sf8niopjJm+BKG3Nv6s1pmRgrhmbqorWJzsAd0nPhy8DB6ZBObukJkohFvfGZMzZS1md6rR6KPYxQo4FDFdcABrz3cRNinrBSFN5KjErO0YgQsL5fjDpz9mMk+u/dPQYKNHbAVkAYELg2zY5qrKqaItuWONzFYt6eOL5K2X/seKrcISD17PKLH2aGgpVw8rV8Ak3+HGYPi1+8dZc/hupkBFvyjAIIcdg9u9TupGasOWCnvaCKG7Qb46LVar9yOTlj+8b5nYyBPbBsBwgWcCcIxar7eR2MedOT2K/wOJslw3I/MycB4u1NnwoJktXxn9x51B/4af5tV8ux2SNGe/jkEf08+FhXf1EKi822R5r007PIJ31IvV+ixBZ8BC8yMfp3k2bbE2NwywXesknJAtgVdSDMGk/Au3z9MogaEJIcZe9sDgeXtO0gggtL/tALlvM7BOIHwoKFfR6PPoQFdYJ8X3Ptghe4MQ6KdDLFnFctYXyLcLaFkmkCUzQEC5np6IrhMJ8tnHrOW0AKya/6Asr6qF9p
 LC+eMmE/
 hz8SbTGINS47qJiuJBfnc+x2RVwYY7mfsfeU2PMciNWsY5OSJqxgiaBRsCbIYjU2fD74wYegBFRrxW1C/I8Rh0xt71ulezqQUT+BVGWE68keX/7tt7odLDe6u3UNYWie5O76EX5bDb98yTXJS28GALytjd4bUtAHmXK2p3P3D1E5/6u8KAgslgv2fOcjL9ASee8P7CEGJW9s2lOnfYcujx213v54eBZLUuVBEZkw7ZPVvj0OnUsQqp+ba9GVPm828DcEA0TO1Lu+26kTtV2VHr5SA121zy7x6W2mDXGnvvV4WQz3Q730hNMWEiO/IWmjs5jvnO0m9fcpplOLdoN2nMeHrcsPMtI+gUf8/Z5P3RJgndM1r47pXIiFMwLa8Qa1rPRuCktdYVLBaxohtSqN/v9Gq2KHNkzXWtbU6ePl1p3X38xuut+Ri198k7u+Kv1nrSRBf1/qSS686fUpVHNcMzjtwDbxHqnTqsRq7RmaEYy6r7eCxfJi0jMq0bVaCsKLUf2rz/OlbwiaBOrCVk8PB9vaYkcDHOHo5tyYYGtaFWEag0LGYoKD7GWj1GjjU09xpokFLtyejX2AnM3iNxHC7/wkM8+k1aoB0/lN3a2/5KuxKoacqhsmp97AOFjrC2LXF4GNHSFt3bM0e8e6n8BxrSX+xQ1GMcmgVNKiYiDb22Fjr7RyfIb86SU5VhaQILkC0UOPeRbiDYOkSNf2Gw5w2cD+LJme0+TTmrdMDYxqN587w5zWfYPQLX9kAa7upJgYUUtZvnvRT/fH8PXMBXdRcvkWoABCfjn07VLHHRq26jfjjS3Erm5pqfD8fjRVprjxSECS7ctxhoydBnaLHU+yfyutTiEvS61iOvEz6ThGbbO2ceVzF6aqOqZK++wUZBXFMeKVKfwdm7yUdvse/D+KSQmW3DuMZEaDtrVrk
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
- [Low] mm/migrate: MR_NEVER sentinel included in offload reason mask
  and parser
- [Low] mm/migrate: missing static linkage on file-local offload key and
  SRCU
--

commit f2a2c20880534acbec520167f96c6e3241b1324c
Author: Shivank Garg <shivankg@amd.com>

mm/migrate: add copy offload registration infrastructure

This commit adds a registration interface and reason-mask helpers allowing a
batch-copy offload provider to handle folio copying in migrate_pages_batch(=
).

> diff --git a/include/linux/migrate_copy_offload.h b/include/linux/migrate=
_copy_offload.h
> new file mode 100644
> index 0000000000000..97941ebd49791
> --- /dev/null
> +++ b/include/linux/migrate_copy_offload.h
> @@ -0,0 +1,69 @@
[ ... ]
> +/*
> + * Reasons that may ever be offloaded. A driver's mask is clamped to thi=
s.
> + * Allow all reasons by default.
> + */
> +#define MIGRATE_OFFLOAD_REASONS_ALLOWED		(BIT(MR_TYPES) - 1)

[Severity: Low]
Should MIGRATE_OFFLOAD_REASONS_ALLOWED, migrate_offload_reason_mask_parse(),
and migrate_offload_reason_mask_format() stop at MR_NEVER instead of
MR_TYPES?

In enum migrate_reason, MR_NEVER ("never_migrated") is a page_owner sentinel
for pages that have never been migrated rather than a valid migration reaso=
n.
Using MR_TYPES includes BIT(MR_NEVER) in default and "all" masks, causing
migrate_offload_reason_mask_format() to emit "never_migrated" and
migrate_offload_reason_mask_parse() to accept it as an offload reason.

> diff --git a/mm/migrate_copy_offload.c b/mm/migrate_copy_offload.c
> new file mode 100644
> index 0000000000000..335db8e805560
> --- /dev/null
> +++ b/mm/migrate_copy_offload.c
> @@ -0,0 +1,249 @@
[ ... ]
> +DEFINE_STATIC_KEY_FALSE(migrate_offload_enabled);
> +DEFINE_SRCU(migrate_offload_srcu);

[Severity: Low]
Should migrate_offload_enabled and migrate_offload_srcu be static (using
static DEFINE_STATIC_KEY_FALSE() and DEFINE_STATIC_SRCU())?  Neither symbol
is declared in a header or used outside mm/migrate_copy_offload.c, so
defining them with external linkage triggers sparse -Wdecl and compiler
-Wmissing-variable-declarations warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201141259.2124=
188-1-daniel1.byrne@intel.com?part=3D3

