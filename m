Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D2F8606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhuQpcR/
Received: by kanga.kvack.org (Postfix)
	id B113B6B07F7; Thu, 10 Dec 2026 07:18:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE95F6B07F9; Thu, 10 Dec 2026 07:18:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A26286B07FA; Thu, 10 Dec 2026 07:18:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8083D6B07F7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:18:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2BA7EC0708
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:18:42 +0000 (UTC)
X-FDA: 85527976884.17.08E650B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 779FF2000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:18:40 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JhuQpcR/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905120;
	b=jBeuwzkyZFl80IzyH0/6VgMXT/goHvN2eOx5jlUcyIkkMrjFsHHNcBu4deaidIathmSJnJ
	oGrYH+BlYQSilZ7nZTl3SmwWz6PDEQY80MWd3WP3ze2TA6tABJpdXZthKMXm8FoC7mMumz
	WdXeQLz8z/4+PY/9223+aupo2JjDRak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WKg3d4ouNXoSG6CnmOo4XTdbXQ0xhnmnNsfK0/a8MWU=;
	b=5xFjc6tNEHHI/7twqcbEaetKwlZgEtWftkfWO4RpmjfjQECTUeBYnt0zvhScL72zGuMMJa
	AOlqQRsYQ5RarnitrRlw/0obBw/KK/gmi27COp1d+WrHAZcFdU9siAI9zB6gMJQpVCX+U9
	6Px+iQou8N5wbpEbzZtvpghiovI8G9I=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JhuQpcR/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96B5D410CF;
	Thu, 10 Dec 2026 12:18:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7981F0092B;
	Thu, 10 Dec 2026 12:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905119;
	bh=WKg3d4ouNXoSG6CnmOo4XTdbXQ0xhnmnNsfK0/a8MWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JhuQpcR/gmrAO74Pumo/Qg7la3P/qYTo8FuUfTGr6iTkDIBDtyE7MHGLB6W8NuaaQ
	 e65bVpHzVE4S8EgMtmvpVexpA81vSzaSH7acVwU/u+UOWU4tyME3nSHX0zjp1IEZZi
	 XiWgpzVPVJ7Bz+84c7p/OX5w/b1mGUFuP4NsytnrY8w7PIKumUwQQAT/k5uBwCLZEB
	 hfZfPClIJvkFo+yHZnDWsPWBYfbUJdscgJv9kPLLO4wh7Wjv1iWReRD04azpAShYlE
	 MJrlrnmiQDvWgUdbu7XvZKyZBLo69GellREaRKC4Q9Vr9geqDiov1vrY0Qgdkpg2fT
	 KOHHavU6XX5DA==
Date: Thu, 10 Dec 2026 14:18:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqYlGgYaYvfDaqc@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org>
 <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
 <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
X-Stat-Signature: bxcx199oxghg3s3fqbg8a93d3ewjibhz
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 779FF2000F
X-HE-Tag: 1796905120-883188
X-HE-Meta: U2FsdGVkX19mom3QeixFdiDHSsAhLfTzJrATgVxonjdLMoB8a+SYeo6Htwm6eZOZNmX/affq+sG3Juk6d2mESzSA79gqiUq3mOaMFep33RWv+iEnEbOGuNgswUGnur86htesWx3XJnILMl/o6S30wVUuu7OSCt/DjAN+k53IR3Fwz7Qs5wL2opqhQP8Wo8I1PIZDHv2hkOXI9nXBu6JxoRMV/g/gqlucPgIr4HjWnt7Q4UhZxDo8KeVGTFhjYEFqP4ElfSswOujIuDM7IaODfYbpit/V5S9QgRqmq7EyVTV1vmfH2ETI7jYJkIXsM09f4Kb59BB4gkUm0pWfJrQ40eXDNlAHW+3YxH9RHABLtuZ6ty2hNunOTCWPJxETaRLOuu5UxagP5Xo9FJAJYIc7RHzbCKykgO+wAXqalHeRmu2CdbpEdVXC19wVjJEcYzGD8TX9oi+CpeVnt5SYyF92Y3ykvmmiXe+Q7EGclxjehPOArhrXQCNNasNIunAbGsnONKoZUHN/hgpMywDoLvfLyMJu7g1FWz636MQfXee8eOb+T2bYzlW44aGX/ayB81pF5QCV44npUnW82pY6nNkAHpWk52/lCxVSFx04vihRH/ud/G2EP+sjRZzMhZJE8XyziOn51gwJYFbC7WihUFSftwQiyFfPR4IyUiV/EUvEvf5aFP+8ta6LylfvPkVlD/XYjRTGNL9ziI0S+JKNdOqHn4fQ+Egk1wzTWwrTcDPsDy6U20I3xZIwQm+foH8XXaWJIBd53JN15KGOWQf9tRU97stRO/lUuJK8Y5sXb4r+IUHD7uS4eJ/xBxFdM2rUEULKqHlowMGiITCMVpOb6V0/rmYednQYvIVWOFCC7cN28tHLjl9vDmzjoIvG2vAvzlNLzF9iHht/FCLxahYErbDrrjvCtsL0nK5G4/c9aVklyyCanbKK69enQeKvR47S4btaVQloMfKvUGbiis2Z++L
 Z3om9kml
 EiWO51S0w7H+A4K3bRuuXI584AqYB3uqx/6ehDw+gAHei8zFbJ/auFNksPeNPpNywE8H/PI0cD2GFvgr5RfsqMB8ZCmdXUbCGxMALOOlKczClr0QOC5eCiEHRvMzauab+z+D0GJg0KwCxggykYFlfBRaUTMU5N0N/SSqivc3HHxLp2dlAe0bC2YWLUcUZ21GYBa5uJKHts1xsGAiGqlXKPvOPSLwhUOFNEmdbRkGINJgIKatkzf7p5Ita0DJtQTgNKohACP1lz51lpqhT3t8q80ZgU0hb7xgjDd7k39JFNqZTiZfw0rrSMCijBI7AijoW57yOWpSyiInRhhEObVMRMs2SJM3ABFK/VMblnxFOOITqh3oBjvNGo9TR5iJWTWwSLOhttZgCSyMRV5KdDstJvyMc0R34TWvcLY3gj6F7Tv8bje6Mn9nm2OxnvIEUsO2IB1SuxDLx9k9wxrxmERmp3SaK7UFPkpfki6MzQ1AyPSghDCIfvO6xZ3So1AHRCtT8cqPU4S0bTCnUhV0rcE/v94HYxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:56:11PM +0200, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:54 PM Mike Rapoport <rppt@kernel.org> wrote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44 PM Mike Rapoport <rppt@kernel.org> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts with
> > > > > applications that preallocate and mlock the majority of system memory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a way
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> 
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

I remember they actually resolved a few issues I opened there. Took them a
while though.

Like David said, we don't want to add kludges in core-mm solely for KHO, so
the best I can offer is kho=off on the command line :)

And the docs update:

https://lore.kernel.org/all/20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org

I'm going to merge Really Soon.

-- 
Sincerely yours,
Mike.

