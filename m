Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C2CF606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 21:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xo5Eyl5P
Received: by kanga.kvack.org (Postfix)
	id 3BCF76B05B3; Sat, 19 Dec 2026 16:01:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 394226B05B6; Sat, 19 Dec 2026 16:01:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D2F56B05B7; Sat, 19 Dec 2026 16:01:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 02B846B05B3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:01:57 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 40D4780EB2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:01:57 +0000 (UTC)
X-FDA: 85561954674.14.5CBBFA2
Received: from mta1.migadu.com (out-253.mta1.migadu.com [95.215.58.253])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1F0B940014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:01:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xo5Eyl5P;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.253 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797714115;
	b=vIKh1KI0F0vrp1xbxH7xn8tpFqoiJCkokL5FBwApCVzLY1t8kZ2bZToR7nyzhXLCLQLdxt
	1VZdPDkhiVfVNyhekJlBsRpceCm7qfPNKqlJegtfT3YxPiRb5Cr3XsEawjBjpt3Znb37lB
	crifOcBQfH264ivRvL3e2l3Ebg94OW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797714115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=07ZILco2nUYhu6vgTS2NHowOFrmX7bEJ6IoIgDtC0ys=;
	b=OivmhN7e9KoUG0iNTiCiPQKrtlHdBikziKrJHX36FpiCdyDKoK17CdrlX6WC9c2GiT1K4p
	iytsZqu5cmcJXKO3zDYlYD1EVXQdRy4KYCNY+bQVSUOzE7QPKcpxlTcUog07/HQwWWzkVS
	fYfvGbMXrOj8gPSQIF6RZuFIgewFFVw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xo5Eyl5P;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.253 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=m9bmb68TpJ2/e3DVyI0YOJ4xMXoo0B7wbTHdf5wregw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797714113; v=1; x=1798318913;
 b=xo5Eyl5PXK/QKZONf/83ifGvh14OXPiHrXJxx8CXaxRaTuHpRqgID8UEJtTwdmJNbrDUEvuo
 IPVHkWrYPteaAtZDclpgj8cmrq7KKsS8Xssvo323kCvlrtCPVIxofArmI/aJ2jdB8YWQ6ruusak
 5ih54rP3GHqqHmi7vFmW7enc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 98bcedf5ec93e0ca;
	Sat, 19 Dec 2026 21:01:53 +0000
X-Mizu-Trace-ID: 98bcedf5ec93e0ca
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 13:01:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <aybwpwJBBXba-8TY@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <axsORlbPDkhOIeNV@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axsORlbPDkhOIeNV@chrisdown.name>
X-Rspamd-Queue-Id: 1F0B940014
X-Stat-Signature: 8r8pq7eyo7476c6nscm5bni7md4sb6o5
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797714114-454698
X-HE-Meta: U2FsdGVkX19ErLqu0OxuH4WckqTpAMb6J+5BdpOA6uC9o/wN2eufNgucsslux1Dvq4MxyzdRICKWZvXmW1cmjdZirEFp/Gu1e8U/pzXNcMu2+up70DGFWn6O1UW7xEkRvf/A8FLmFwGYG8cGTQB9wc7gfuYmO9HrDPgRlWGe2Ou0QfE3TKnAH7XPZY1gqYetccrFGGlSAIbtiLm3kSIZPG6Hz2Zv5+W8qSbKfeFUCR7j4dekwdwuinUg726285bWWGNksQKkgNjKlQe+tuzXM73qrnsQ2354Jw0PsEhaY6yGCm1MEC+eXmlDxS1elZgMylCYsFpxZJUARD4jkSNMDqQyzkYh7+r06DB46poaMOlB0t+0BI5fbdhkTAqRYfWZ/9gwrkDmFosxYrWf7QvGHtxrtDEuOukZT4CDsODqmH5CDtonK/IGaLndLvDu3QGgVrEznuGSObs1waIXi38f2XMcyUhK5+3fOoBbrI1cIKxZPBLDpNjJJ3Yy0C74FWHOQq5yw0R08i15e+oMsBCI3+IVvxejC6+lO+wS2sPkJp6gWNzvZF9xgtjCe5sDtz2M3pAKnWUcQ/Xm/jKBW7ir2ukQwj6E5nVEEz12RsoPhVbq26WxU4sPRU8jNP26oC9qQZ9hHcBNzbTh/OfGAIKMP2UqLzzMdhiK3D6wcG6QMu+7Ssb98njDeV7LtJnaocEJ5FiyTEc5rTpaVEN+ugxDxhzj8i8MNBrrO4DzgDLv6TDduNr3PoSp4RA2H82wV9GUZOb7XKQOkEnAGl+6RJ8KOkqUFjYKu4tAtDrihqgV0Bv95GRhhazC1cGjrmynN5Fw+Y+1peFUgIIbKGH09lXqKVHcrmj362UBDSDcrO54w/xQEQ9bR1c/86/RwqesGvpvlZC/VlCoj+ST0SHggoV2e+DRUJOBZKqP/S4LfYMvLW9F6fz/Ew4dk3cDxttY+MDluOh2ssGZRlhveHLSlaU
 Qv8Bi/h/
 Dn4upS0HI7W8MsbCbWuReZcym0Pa7GBFSK8EdSmlgAzVBYvOsvOrHCX95F6buY97eArYJAj+6Oq5pTctwqp005jqy0OrPKlHX78J7U0E+SnHLNPkIz9N2sZlZ7VTpM6Dd6V5IfiXa6eudlrsypUsOBG+02MZqsveHQkgH5nZDR+Y5X0mJtF0UQMP6N7kCpNntgYeyYsZHQaWOtzHvF1Iwr3kdvi8SheAONAe7riOcW5F86tedYgvPy7OSFR4mxxpVMNTDXUuNO4GZnTc8Q59UTab00a7A3mXSaI6Wxjp3MnFVqZHV3WUL21gJjHqh5VzvxqjeAiI7x+Yk6kkZjC9wWeigYK+Qy25YnXjYpz4NSmrj1ZhY8R1P0rcJXts76Fvm+4D5wx7dBqgW3BPxGZly3IhiwVIGJDRgR2tbR0wJvqbKONxdWC0cGF0SEVAzOM/iPOZHOqSNEO28HPRH8kLk89U0tUSvkJDHPD0hhVqT6zKR+lq7SvIFcFJ6v00l5/2g4N7O8JctcWwkoMM/l/q7DlJ0+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:40:38PM -0500, Chris Down wrote:
> Hi Shakeel,
> 
> Thanks, this looks good. I've reproduced the issue and stress tested it
> under various sanitisers and things seem quite nice.
> 
> For the series, with the kernel-doc warning from patch 6 fixed:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> 
> And for patches 2-8:
> 
> Tested-by: Chris Down <chris@chrisdown.name>

Thanks a lot Chris for the review and testing.

