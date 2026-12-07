Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3941A606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PZ/FiVku
Received: by kanga.kvack.org (Postfix)
	id 428576B05BB; Mon,  7 Dec 2026 12:36:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B1F36B05BC; Mon,  7 Dec 2026 12:36:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EE556B05BD; Mon,  7 Dec 2026 12:36:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0E6E96B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:36:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 987641A09AF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:23 +0000 (UTC)
X-FDA: 85517891046.07.74938CA
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	by imf09.hostedemail.com (Postfix) with ESMTP id B256D14000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:19 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="PZ/FiVku";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796664981;
	b=QU5Nr0CekplBxN+a+biqOzerLEr13ogubi1nXnZEIgbvPhxk6QZFh3LwEvTeWocHScOe2j
	PSSd/ZFFCa3rDvyi33md5pRq5pc8Jrgy16M6pEsMJhHg6d7Iw3lGSL+kNEvTY1uIsQmjUW
	BCMVjM+07nyoXASTfEVbFGHkYy3uALk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ScNFpv4D+OtOCqw9LVdpshnXmFgFbBYmby92hNyoLvA=;
	b=W51fDlCdwOadX91BKrrschs/ZtHA6m7SZ2d0YuN/JZirhlRn1IheBhBXhwqxqrwhjG16lg
	d0aLzzGQmH7UJpWlUJfeqVP9dPNYP+DjHkRgttdZMMGFH8Ci6FBVA7CBToIQ4ViuDuGRS3
	WjDw80bQUFyEsU+et559HE61yO/nEWU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="PZ/FiVku";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.16 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6zZYFsx81kUHFB42W8r+u/DHipSKMrbRY3K3pAtoVOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796664978; v=1; x=1797269778;
 b=PZ/FiVkuCHB9GSPBOXn9ArlPct1A6uOYYrwZLwENIcczmm70wh8TevtVdkak+mP37OlSOqrK
 4yfmHdjaCn58M8pGj/RfEdSeT4Gbt5fFALpSZql3lStj9N/lNF0CtAQYDLe9KqoyhArfTu0F5PF
 +ivx5QQuNHZ06TA7TAnpa0s4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b69f63150d69fca3;
	Mon, 07 Dec 2026 17:36:18 +0000
X-Mizu-Trace-ID: b69f63150d69fca3
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 09:36:12 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <guroan@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
Message-ID: <axbuXrux3PxMv-HQ@linux.dev>
References: <axElxOlX-36DW-nn@tiehlicka>
 <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
 <axFcvB3K2D5SSXZb@tiehlicka>
 <f84e9227-1e6f-406b-8d4f-3221f00c502a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f84e9227-1e6f-406b-8d4f-3221f00c502a@kernel.org>
X-Rspamd-Queue-Id: B256D14000E
X-Stat-Signature: nd54gjc87hgwuhymfhc9p7p4fuebbebt
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796664979-487931
X-HE-Meta: U2FsdGVkX1/1emzsBmevKsuN6PHxkPjwgig7tvyvZdXR78OG+NiFCw33DDq+Mbh2soWbiw9gP5kQQI5uIatPaHwhrFORpVMoFhvS6a9ARNjUXzM0S2lSPI3xH5pDFz4rFHV46E4aG0apqhKxvuQxnFUXkvhuId8sEDJxbSFW5dZT+uuhT0ZuL+7d62kWKPA2zOHscTAHbUcGMs0M2K/n2yiJAHZU8OWZrucBHgz7DdQOggg6HZa3aMoPrRfHhsY/NXre/gpd8i2NaXXPTZozKjq7WDZJ4F3NfuFetu2O9erOaS++tDDGS2hAlfYs/Y6ccSeFCw9BJTBccU8Li05crJzcklYkgpwVovUnRaDxxwLhiiPqrtYC0H2GquBFvY+V1Mtp8w8QCpR7DVwZXLisonysQXioxaw3GGMq9KLKNowVAQH414QpRVu7thZz20js9ABP13dqu7TWGrDeUHYlIItOtTalWdQkNhZUK89+lCLPw7k+Er8cShIXDKMbYkd7cij64PPwsjobUH5r1MzN4oXUH/wpDAJY5mQkp0D3/hsq5E9e3MzcDaiSx/bOJlhpJaqmSuGFn7owela/iiAx0G0d+SVC/oqlt3tNpf5DyXl/Aafb3ugRMux/YZI2vxhpXIWrlD6zNU5eK3oFj6qK2cmoTEynx9G1QJJwSXUfae5anQoqNq0DiDWhuyya8aad9T/ypFw+Ocrtz6JLp66bjwGckc/f4SCy+MpKbg/V/3n/nikp3dyE9bYETi1ANioYjsWPgazozyZVTTLJVJekvutSoQOelG7KPwz/tkLooUvpcAdy05Z/zXy9sKjReNjqshSo/2p2L1UXosXI93ck6bNviD3jtOTaBIYFa1tVaEa4IVuIctSG3GvEJ62s7uGo/N31GVku4ABFknz/iBbIRR7xT4kzCxY4f+nckcVf7pexHCwByZSZQN4z+uYBkWFX4shTX1qMXOXkeNvWbCS
 red9Mzgc
 iPbnC/LCLarqSxOGTgMXrrRFYv7lh5IhQn71L6QY6HqVOozMImBwup+a7QorJbl29JBLlwFh0qmnbBhUtA3zEFvOLn+2yWHWtyGnhfIk9dO2LGnvyfELuVZOmwjC63vdN5RpXtMwK+tz6i/5jCHAatQ4KjwC7dzl6PUNus8CKG4/KpVNEEaJ0JgBUvS4XXNRTIdTe6uaPlfFRRHpVc8Wupd9pbt78D5hiJKMC5lI5YxdoNrdjwCUIaOrRfa/mcrLFlCpKQsWXn0+FnWaflxKtw7cTefPyq9Lfonc8a+UI8VCbH/87Qfo1faC/8zSO56zZjkRfBC+70/QEp28KXLxNvUZyF0ykJRXpU9wHWFiG4ILnbR/HJ0HZ0dLIYGtxaCaGsr5l4jMDKsO80UMTwb7Eu5Sc5ILjZU4qM68NLNxUA2EJo7qCmaDgWwHcRw898kPRtjwv6ICGPIIGVyPFSFycC5ZtZTbVPbH/ruz8cJMJnLknETygRSErbYXZtoWXovDXuy/4Lwya5gDDUVstdAnoaMqB6Y0Ag6xHLhL4AFEaMK85vpH3u99NxwY/2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:18:47PM +0100, David Hildenbrand (Arm) wrote:
> On 12/3/26 13:12, Michal Hocko wrote:
> > [Let me fix up Shakeel's email because my initial post has apparently
> > used his old email, sorry about that]
> > 
> > On Thu 03-12-26 09:28:50, David Hildenbrand wrote:
> >> On 12/3/26 09:18, Michal Hocko wrote:
> >>> Hi,
> >>> let me announce that memcg related changes (those that are covered by
> >>> "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
> >>> entries) will be maintained through a dedicated git tree and all the
> >>> changes later pushed through David's MM git tree.
> >>>
> >>> I will send the following change in a later 7.4 rc phase so that it gets
> >>> in through in 7.5 merge window. We will start collecting fixes for 7.5
> >>> and new features for 7.6.
> >>>
> >>> diff --git a/MAINTAINERS b/MAINTAINERS
> >>> index 056408bc086e..3803c79285d4 100644
> >>> --- a/MAINTAINERS
> >>> +++ b/MAINTAINERS
> >>> @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> >>>  L:	cgroups@vger.kernel.org
> >>>  L:	linux-mm@kvack.org
> >>>  S:	Maintained
> >>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> >>>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
> >>>  F:	include/linux/memcontrol.h
> >>>  F:	include/linux/page_counter.h
> >>>
> >>> On behalf of memcg maintainers
> >>
> >> Are there plans of routing oomkill things also through that tree?
> > 
> > The fit is not all that great but if it would help you to route oom
> > patches through a tree I can set up a separate one or a dedicated branch
> > wherever there is a good place.
> 
> I mean, I also pick e.g., shmem into core.git, just on separate topic branches.
> 
> I can pick oomkill as well, it's usually not a lot of volume.
> 
> But you could also just pick them on a topic branch in the memcg tree. Whatever
> you prefer.
> 
> > 
> > Until just recently the patchflow was very calm and dedicated tree seemed
> > like an overstretch. Hopefully this will calm down and this could be
> > just a temporary workaround to make your particular workflow less
> > insane.
> 
> Right. But I mean, if we have dedicated trusted component maintainers, just
> picking patches as they ack them is the best workflow IMHO :)
> 

Yeah oom topic branches on memcg tree seems reasonable to me. 

