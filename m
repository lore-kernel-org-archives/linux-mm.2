Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6650F606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZT3VKls
Received: by kanga.kvack.org (Postfix)
	id 7CB166B05C4; Wed, 16 Dec 2026 13:19:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77BA96B05C8; Wed, 16 Dec 2026 13:19:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 693106B05CA; Wed, 16 Dec 2026 13:19:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4920E6B05C4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:19:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5949CA0B47
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:19:45 +0000 (UTC)
X-FDA: 85550659530.08.54DDF57
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id ACB524000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:19:43 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mZT3VKls;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797445183;
	b=wuhEMv3IQzXpetEAgfTj754oceJYA2SYHZAdlNqsQFV1x7aW4xCGCltNQzHBYl4eKS2Rjx
	pq38Lnq5V1PwGSX5ViQ6pIlx4PMiqF6wfZ8I00O44c4xOeGurzZQ5FQeiO7/j0PHJO6SBU
	tR28zny+2wDESea3Mcw80UEushQ2SFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797445183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0bfrQaleIgdVpTeXGwf3ClgEhDnci9UAoEit1X4/eak=;
	b=T60ox3GmXRKZw9jIBX9NXrXLIqarbi+n6yyAaS3+36y+Mo0Z7x+XBbk/3ep6BhncLa3AY8
	in9jDDZ1vXud2M3WU+/dAuPLDd6G6/Z4eMKDjQ1wXX6nvA0uRRHdkTt8rbvdHo2Go4y7RR
	oaec/KSgP7h3xZzWXYI9w/Ugw/up4HY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mZT3VKls;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C73C941265;
	Wed, 16 Dec 2026 18:19:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867D91F00936;
	Wed, 16 Dec 2026 18:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445182;
	bh=0bfrQaleIgdVpTeXGwf3ClgEhDnci9UAoEit1X4/eak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mZT3VKlsNwv1sWIS6XxryxHwnN0QRSDV+nKQ9PkN6PjiRhu304EBXRNVTGc8kGVyE
	 J8w4mUdwK+WlPJNCG/DAgGlTvTTTeltw6lNeAfSEh80zU9R2/si1vtZLp9qh4PZERj
	 QZfb3MNTRuti5IU0NlB30hDvJgj8c7TGju24dJwp5T5e8+gyiokYk/whKDMdM/A1th
	 RvA8mNr272zN4aWnGM97B119AoAOI6psISoJJ518YSazgj3r7LnGqLbXNwfQs7FzwL
	 PngzLcGHx7cc9kcFf5sO+GiPrg3EMFkWo1b0EASPGPcZIfQZcOBksiomYLVUEpJXZF
	 lh/JQBR+LBAwA==
Date: Wed, 16 Dec 2026 18:19:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	James Houghton <jthoughton@google.com>, Peter Xu <peterx@redhat.com>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Andrei Vagin <avagin@gmail.com>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
 hugetlb page
Message-ID: <ayLWHEtAO5lIhq94@gremlin>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
 <179744217098.1830275.13523947604172975022.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179744217098.1830275.13523947604172975022.b4-reply@b4>
X-Rspamd-Queue-Id: ACB524000E
X-Stat-Signature: 5k7xeiaumh55pmtn17nfyitjrrauizw4
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797445183-855174
X-HE-Meta: U2FsdGVkX18Pcx4/HsEe/p/zDRvt0EV9VBDWfVdkZcqZHR0TF3yfOw45cC3dvAt/4flMJLyF6Ro2hFQI+B6z6bPvNPT/YlTlHg/Vj/N/48jkbbWGZoLiWFiVbnC872+rvOytE5SVqKolwSpsXSR7eQPJu8FOoOkBisQLvCY3aWimgBfWk983vzBBOsVmhysX/mugEESiZAFXJOEzEsdGJ2a9AosmaFMtukqHyHPKChTLnWLsGRkg/kUx4GfegsqFW0nTLAXV94U20YhaOCMRiG8FJee/XXEQLaaJNm2cdEo9yLqhrC4w6ekD9lAwB08x6XU+7DwnZUxOHSRtgKCAJC2uu4PH1A/Pgce4ufndBhnr77phmCwlcqrdZrCCrgW7PeRVWzhwueDgpO0q+GJ/xvbkcRHB4txqiCZmBMrecP/DlaUu96xz7XGB4dGUwcA89pHdNRPeChUA+svOHANovKFq0n9Y3a1ntoLQ1/UticLp8RlG5p6yfGPfgoN+qAgpKfxyDoouwUI8mzsruuITtj/MolQqbGi9p6/9SRTUnsZqmrH3uwCoGQs5eaz0rFBZwR/RCKrY0DJaLHEwFIyj1OK9IrnDfv2KnTJCbPF+F6OP29Yf575YqIvBnm0NPEGMCJqwa3wPfJ6C9Wn5E7INzrBpgMxmsHuPrT9rDTQ5xPnPTIfcl5GOGmXoOgjSLTMDQhOPV35UBxqdqtJ8mcorH4Ccm4VOMlmhqnpt4vd+ODsVXt0SYCDMhC4XtWs0DBaepBqu37a2hVHGVu7+fmOzbK1Me4cAIWvS7BrLeR+rxlOk6ooMVQd28uykU9LMbPJSQ85V+716eML0oi76JRGtPyQjELbjm/qmMmulRnHKVXnDUEtnwVVAT2TFekUqk68btlLdblU4jhtPV9w0f0RdG4FQuyNkAz/8r7f88XcWlk7BaK0wHoQcgR4ZHdeziV1UoW86cWzPOw1cSjtTVLn
 vJYTQ/AD
 begox6XLEdKhmYBunvJMupJTtjuTidYImjYhE1VsWhHWkTaIgS/X0aRvY+K0jwaoN9xtbyXBXxSRn6aOkp865HY6/QPx19gBRixqofdlXkhRnwyQMcKTbOlijZCRNnl835ILD3vAiUzGHZ3VlYgC5GqrZ0habfXj8JmvHv0qChNoGltBAF8KLxiubHh72/QKR7bMlNNc1j9pQeQEqKYlC3fPWPjNTFSBabQvtZe87szzBRMOZ17kAV01gGITOyPRKvqu9t2Dih4RhWgRimflAKGYijGaRxzVeJxK3UH6ET3w/a+eLpJJ+wTD11qy9rw2UgFgc9e9YIv/67hCtiINOKHHPBtlp54vZoEx7S1YKTxeysTZ6WxPJV4GcRirtsgog9geUfdwx7Ba8sDZQKUV9Yi8Lrwl0CP9ewJRPUg8fL5yyZXT6dSsdvgAeUc7wODe+UGfAboMsISJ5M5vvh0bqgzvSAIVnq4mWUqKu5XCvNkzicN5qC7Y6jhtir6agTwPovZNU+gH/jBORHYFvVAu6fw5uKFEa+v/xGqc9rogGXXiBm/Wq2103cXOD0JKVtyBKhVy1iG9yvnilYQ5r8wAIqg5YW3N4SaCSbUT7B+wCIH2oCkMEi/BLF4OPag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:29:30PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> > When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
> > pages cause a bit of a headache in do_pagemap_scan().
> >
> > This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
> > and if a written hugetlb page does not fit within the remaining
> > max_pages budget (i.e. a partial hugetlb page), it skips the range by
> > resetting walk_end to the start of the page.
> >
> > However, when it does this, it still returns 0, so the walk continues.
> >
> > Subsequent smaller entries may still fit, meaning that pages beyond
> > walk_end are reported and write-protected, and walk_end may then be
> > overwritten such that the hugetlb page is skipped altogether.
> >
> > Fix this by returning -ENOSPC to stop the walk.
> >
> > Since the range was reset, do_pagemap_scan() would then retry from the
> > same hugetlb page indefinitely, so also terminate the loop there if the
> > walk made no progress.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> bleh, looking at sashiko and reproducers, seems like we need something
> like pagemap_scan_private.stop or PM_SCAN_STOP.
>
> since we already check p.arg.* values, maybe pagemap_scan_private.stop
> is cleaner?

Yeah I think so, I wouldn't want to expose a new flag to uAPI or confuse
things there. Will fix for v2!

--
Cheers, Lorenzo

