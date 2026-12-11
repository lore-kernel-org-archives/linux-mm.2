Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B376606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:02:31 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 6D6556B05D5; Fri, 11 Dec 2026 02:02:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 686A16B05D7; Fri, 11 Dec 2026 02:02:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59D576B05D8; Fri, 11 Dec 2026 02:02:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2FC936B05D5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:02:30 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B760B1C4319
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:02:29 +0000 (UTC)
X-FDA: 85530808818.08.7E62CEB
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf23.hostedemail.com (Postfix) with ESMTP id 03D21140006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:02:27 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=none;
	spf=pass (imf23.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796972548;
	b=Jzhqj0HFE7frjiSSbqW8OQZ6tMmKjqWwbUSqI9Lzo57TSbRtlbC/GdGQa/0p8AtBTeFYAc
	dnp+PBdFVp1kdWelBZu4fN65wiey/2azswXEg0vPd6FAabJVa9R/WUGI5yd+g7UVz0d/Wp
	BaIEeCrUFUS6NVVhtep3mO247Q4xXN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972548;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IesvpfoQ48LePJlnFkajRELZYixK+oKZCoitmaIbMK4=;
	b=Cr4J9NVD30Eam+NiOIO3sGAzdKKtBx9gJyZOeLXzKznCiMA2JN8mnPdeIxikacEYsVSOqI
	H9eIvR+2JJ0tzLgakpN9GlsfnuSsB8zAiI4spbseRdRKcMYdVXSNMrQU1ztVeerRKWAGql
	wUIejD8/RcwRY/yHm8ScOvaUoQAf/EM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=none;
	spf=pass (imf23.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E1BBC68D0F; Fri, 11 Dec 2026 08:02:23 +0100 (CET)
Date: Fri, 11 Dec 2026 08:02:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org,
	Peter Zijlstra <peterz@infradead.org>,
	Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any
 more users
Message-ID: <20261211070223.GB27360@lst.de>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspam-User:
X-Rspamd-Queue-Id: 03D21140006
X-Rspamd-Server: rspam03
X-Stat-Signature: ht91b9tgysc9xxq4zfn1b4t8smxxytaq
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796972547-746109
X-HE-Meta: U2FsdGVkX1+xtiTGIS3kqAhbzKkEJwM8cyo6978RRsWq/TdiwXNwI3jN9do3bOXzjoRfhqEIUsL2EYdAw1LP1Cnh2b+OsR8AZG8oLE+DFz2oLjAkFL8hqJOfDvDj9E9rSRrLWIgUGMH57LtyKRSYH7AOsCTj96NntOzuVEumMO5QblVuHO3VcCJArAC5he0jcG3pFj49eSTAmBQBv82+aOpTFW/Lfy/3vzdha+df/WaKsONePvioV6CalTFlLQ7Bg21mHn1Kc8mo6lCfUy9B3CakeOv9vjJKKPM2HwWydis4t9lM+Ezyq5HrJccc22rq8n07iffF4kP9zmdkBKe7fYsePGEo8E4yJb3vPc74DVhNBFvVEUy2vAXyInA4Ro4piHQe02+X1FRqiXkp26FMiBhhpO4xI8jit4mmOvk8w0aaHO2T5g0bh/HPipMi2LZuAILvaKraz+1NrjVQ221+jyf6R6GY1e7FvjRLyaAl0AyMvEun719VB7JpuA1UimCFwMwmsbXVbRVqB3tifzNqvAE4bevoC10KdJeY2LhHs1hzwgGKSF3rR+Sc2aI6ZE//DobbZ7omjI30+I6n8LFNFBc4svgBjx0jAaxDvL7VAwVznm9NlMuIuCSSYyCi6JqyeVPDvueMZsQrQvunRotwy1y3GaA8oQ1bDFQ5y9peyoqNvZCv+r5VbUccbjjRuGtEgSsCJkKESRFES3qSUHPXyyTji8uRFCu+oA2unthN9arFXRyemqWkxspk4Z6AE1DYVY6tp35fqrirGv5ZpacqP1lC5EDLGiqQnjNmNy5TxPwYukmroMHJ0Cae1YuoMvYCSrCLNh6EvyE4YiugIZMDZbXGuEDXOdLdu/MoGY+DvVAojio2owXLzD6V4J/39830g7xFVwnuNMy46u16j8aVZkydTuB0pdfhPT7is6p17sFdFCfGqYDSlGeLnjUw1tv/PBDucYIfg1t6g/I3JcG
 wK4pCHnV
 CZJ7TvbR9c6N/cpn92VBaxGI5NgH2oD0F5eMxrpoWUgs+PPB5puNQ4oT8SJLCREkgtWsJp6AuHb5+Mz23RgM0wqGzO8YsddTj6oSnVMIKR+qLkE+TishPz0G5LOyVq+hI0iTyxA+h0hveLNbdU7kWmZqvrywq3LvzJZ7DpBRNQpKZtnQxnPUUzInsddu/Yg8Uf5qsU0tp3s9cDt7G74kWAv8DnGLGtxKR91Y/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.

Yeah:

Reviewed-by: Christoph Hellwig <hch@lst.de>

IIRC when I tried to remove it only i915 used it, so the two Xen
callers actually started using it despite the removal attempt.  Sigh.


