Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E276E606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nid/OJFk
Received: by kanga.kvack.org (Postfix)
	id 4F7CA6B05E9; Mon,  7 Dec 2026 11:51:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A7556B05EC; Mon,  7 Dec 2026 11:51:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BE0F6B05ED; Mon,  7 Dec 2026 11:51:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D67C86B05E9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:50:59 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5EE28C0A4D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:50:59 +0000 (UTC)
X-FDA: 85517776638.29.CE7DCDE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 939FCA0019
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:50:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nid/OJFk";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796662257;
	b=P6Akt4Csj0XEbKHRXghxySBNazuDaAH+/ofI+IU59SG5oVkD9OZCkXAPTSpCC7AAtfQW/E
	y6jP4IyqKt0iaLSONtHV8DZ5RxmzSE0wuUGcnjr/mER3UEsZqhhChRO4ulEodBYNmlBOzm
	t1Xu8ntXzQ5rV68jzR+xw5D2u1FShNE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796662257;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bFEYcK53f6TYWBdyjTDtG0zF1WyOPK2yOWES4DjNAuc=;
	b=NPE0ySaYMUaRF/YtjagIU3YV8XT0XTDUHSAAHOYYpM+XctLA6eVsWLrO0VYP0Q3ruxkl67
	0125N01mh3ftpVtfXpEJ/0L2N/+HGvUCkLLeeYA7XbLXaeDLSup5BzfrnxwHP7EVB6w2vy
	xowfYHaRaeOMlhQLShDlK4y8JoZ6+Bo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nid/OJFk";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 262286232E;
	Mon,  7 Dec 2026 16:50:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23A51F0093B;
	Mon,  7 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662256;
	bh=bFEYcK53f6TYWBdyjTDtG0zF1WyOPK2yOWES4DjNAuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nid/OJFklNz5dVuHHPomepaCCiL24kaDbQteZW56yUpZ4be6lmTPrOSm0igAVd6P9
	 vaNZdUjEBIVOq1sixuZ63QjmRiLPrq5XDdADeax92qM8mrKiDI3V3dTDypAwaEwIqd
	 8o6FGad/SsvFy2/F2HVtr5fo7WqYrv0Bro7mnQtlWCoQO+n23Z4VKFu24KOW33Mz/l
	 jv92/WnIscFkoWcvQrAHHEoDUWJoW6ETJC5m7m3+JF8Fa4H7n+/aDM+9cR9zN1/1sG
	 1jRMyxkG3ZC874FSlApNpJt2owP+1L77QWCmbvptEIfsMbS6KtyBOnljcIwYKOvH4u
	 LQkZWo/LZQYpA==
Message-ID: <sashiko-outbox-254517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-new v2 1/2] mm/damon/core: use pfns covered
 physical addresses for eligible_mem_bp
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207153830.92070-2-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
 <20261207153830.92070-2-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:50:56 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 939FCA0019
X-Stat-Signature: 81psdrifg7583s3f499je9q749yz1brc
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796662257-910364
X-HE-Meta: U2FsdGVkX1+5ajExPTm7rahMbymlKQyO1Fowf6AILtMQNITCNtPCFV94t+9DhvgqCHCz75pg85TQaoDRF4qCRRl33sXbTnVuQoMN7O1S3Jr57FWycbwgt6rSxZrUoimPqu+LR8r8qC9Y/5V9d++srOZ330GEjQoaJ/IriHmXuwggxwcA7+QkPyl98/Zzl1KvcQJ6EoX3nndqqu4ws2OqsSNmiIQSU42PBVkOPB7HTnqdXZPYGIlvcxSfQ3b89x3d1t2RAdqaPqjhnrwcTGHmFyRZGkGNTEyYcUgeavDmJY7/H77wiNvDVoC4sGkQovzOHzFVHc4UNkc7fogFwP4Zd4ZiV9nanCPK4QTM0KvV3JMRlAayJ3E0VXlvzGwvD11J/p6SQvSBC5dUAJw6Bhc+QJvLt9pEXkSSR8ym1KSPnGuJy7it2UzlqPevC4MKCbqXgzATSdxlSwwCwkBFh8z6YghS3ao37LSRVXGkKXURm6CN4kB41l4NITeZVsDYQ0k97HaYOWNotD6cBCM16zqOsmAEcj8mDeWV5iQNHC0B7JjZq0c7B3YjPwVqqOtuJ/Qe6rsy8C8R/H4KXHsf6/4W09mrI38uA8bm7TXUiHq8rr3/I4ivxcYB2t78HGt+UniBHm2HTGLJcfWIJ3VobZbsPkT8R7Y1/RYmqxZ+SBmXYh899C3bNHYCNtlVS7WS5I92Ml8XNMzwone0JBVluNyfYQ0VMdI9kMOPeZv7luLZI8vVW+wIOb6lcm7JomKWD1IhAY7NRbdlv/aRRyIlCV68fmMANvvTSvPD9Cftcu+fqsvUaKtxedp9/Rf79Cu6TTEkHVZJKNtf1hJlUY+CmlIc+zT/OJsmRWn9T9dQF27SPiwtA5Ac+AkrX8nxMhY07Gy8WC/sIcdY6wDZg1HAg9/153THfRbRhgDN7ueYQ66SfnZ2E6KDZjC60Vbu8KdonGgHdFAYEc66Zrch7Ar055U
 qQWp8/L4
 fTEDhotYIX2va9eBogHhVfofq5kcNsGoDdO698//uDzyEN66Y7tAh9HHwq1DWXUj4SQMYaNbxa8fuRKfNGAoqPCRlWS4vZCyS+gXkVcJBwICdoH7+wJ5gywEL6ELrtUYNgX9guW60PxA/nZnNawLxS5FolZ770E7jl2wQBII9aV154GgOsEQuzT0+mqQSLSQlThFm7ePHxsveMKg2/nCYQyBUkDivPJimwQIYkxylCgHy3vpu4MY1bpYnpahS7VKdyAHe1DbCmzSPH43ekJpi0ZsOnR/vLGuEWR+5sGvIXZZ9DBk8S9QYdxxKAAtUrn1q3+AyHWdv5jdj3cyJbRqV3KqFUtqnF31zM2ZTLW+8XOJYMt7zywBFdAagJHYQPSPAv45OnCBIXnYJE3AZFCuCuEJ+5Dfx0WZb3+VY/+FEV0tXxRwrdbLq/UfvEBARYHmHxWLPd5rYR541nyDOHqXHIrnLbte9Ym4CbBMViQn2xzilAlSH7whdbAytqDvKR3dBFPZ2rCHUL80k4lCIlThOwzvFfm/vaSuoaPalXw9BTO6hwXWVgTgh4Hu9cE5ATcyjuMb2ue/PyaNDHmviwUPnFnTR3Fq0IoV4rOz/VTQQP+eHQ1P7xTMaxHafeiKqq6UjeFSNvm6sJiDd2GwcEhZWsiseYo0235QeO2omCWgLEdMnsqbBaJmYtSehV8OZgA4pzkARwtt9R06Czm9LdrCdaVACaD8l37UnrvemtimG/qbSYqJrjcvESXapT7w92fT9P37fgg2pj63hzea5+dm51A1zLGGN+WBb4ArHUyCLT0CDUfOGjJBCe+Io+VwF4c8H+5j/lj2aocEwUO3sxfOa0KWoS4gim0n5gpdB23uDAfKtexZAAtaXG2DgWByUqY7iUNKp6nB+a3IyrJVEabz9vrQANYc2t+tDvSBNDTE1nRvzXR/R5l5KMGMolA==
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
- [Low] mm/damon: commit message misnames
  DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
--

commit 45340bbd7001d5e0eb11da5242161ae5fa7fb988
Author: SJ Park <sj@kernel.org>

mm/damon/core: use pfns covered physical addresses for eligible_mem_bp

This commit caps the physical addresses converted in
damos_calc_eligible_bytes() to the maximum range representable by an
unsigned long PFN, avoiding an infinite loop when phys_addr_t is wider
than unsigned long.

> For DAMOS_ELIGIBLE_MEM_BP DAMOS quota goal type,
> damos_calc_eligible_bytes() walks folios of each region.

[Severity: Low]
Should this be DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP instead of
DAMOS_ELIGIBLE_MEM_BP?  The enum value in include/linux/damon.h is
DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153830.9207=
0-1-sj@kernel.org?part=3D1

