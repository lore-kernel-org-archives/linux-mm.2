Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27B3F606A684
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cP+6rRJU
Received: by kanga.kvack.org (Postfix)
	id DF52E6B07BA; Thu, 10 Dec 2026 11:16:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA5EF6B07DD; Thu, 10 Dec 2026 11:16:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C94766B07EC; Thu, 10 Dec 2026 11:16:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A45B16B07BA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:16:25 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E6726A79A5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:16:24 +0000 (UTC)
X-FDA: 85528575888.11.74153DB
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2150A180012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:16:21 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=cP+6rRJU;
	spf=pass (imf06.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796919382;
	b=rJ99loj+jMiu39/nCwU6/1ttgDKzPHh2ssaQik97coO9yXrEB5zhUV0o9iJ+HrTIRmn3JJ
	Sh8OQ/9WMY8CVOsKgnAskev4PXALLnPTJxq84QoG5YCtJWiFzfrnwpd+28FpiEbLYE9OV2
	XBhn9RTP/jDNuMpOZ2uBMulVemaH//Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796919382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oWB810fxzmoEZFSWHOd5Fs4/YvBcqWJkk7EJ0yQ2lGo=;
	b=ybLJKNc9Q1aLB3CWKb+mzBoggjSAQWKgP1IpRpUAElsdcOEKBSpctCcB3iU+FTQ0gFU5Lr
	KrbEPnZMEEl22Y+HL/HDZmRXmVFRpeTrC88UdKc8OfFcTr4IouZm6NUI6nutF7XsoE+qS5
	WoVEWPXSCG4p1uz09L1dv0IqK5NC2Uc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=cP+6rRJU;
	spf=pass (imf06.hostedemail.com: domain of dave.hansen@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=dave.hansen@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796919382; x=1828455382;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=oWB810fxzmoEZFSWHOd5Fs4/YvBcqWJkk7EJ0yQ2lGo=;
  b=cP+6rRJUEHiX7WaD+uUdErwDZdwyrNHi4niKQ2v/Va16kIFV6eyWbdRq
   BO5VxkDWackRQtHuM9ODL2NcWnxOhnu7LRKXlQ/Ibwqycd9aWB0Ix9A9n
   YNqZfF9gHMn1BPmSvsSpnIEZAsZYk1oPDLTlqw/n3iHxhml1E09fvIoxX
   S2ItN1cCiIlHChVqjQhnun1LT2HyrG5qVH5KpIuPuILgh/d7rh1fe/9mN
   fmbMXFSamcnoqRjeH6kl7gWUbmta952R7sOw5Ul4ZlYH9VANoFXwpExho
   eCQweCJUO+rdD9rwnyOmTXOcfXgqIz1f73FdMgSmDUcc24KKOSZ4mmGDv
   Q==;
X-CSE-ConnectionGUID: WemL940qTw23ldaxiTJ6Mg==
X-CSE-MsgGUID: bz6RLcLqTvWEiDF6lqwg0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5908097"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5908097"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:16:20 -0800
X-CSE-ConnectionGUID: d1+vUUz/QySjudlpjc1JGw==
X-CSE-MsgGUID: hQUNhivCSy+EkZMzTNYBEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15517039"
Received: from dwoodwor-mobl2.amr.corp.intel.com (HELO [10.125.109.43]) ([10.125.109.43])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:16:19 -0800
Message-ID: <70c10e69-cd2f-4d33-ac16-08b5aee8ef6c@intel.com>
Date: Thu, 10 Dec 2026 08:16:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
To: Nam Cao <namcao@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 David Hildenbrand <david@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Justinien Bouron <jbouron@amazon.com>, Balbir Singh <balbirs@nvidia.com>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fhjyezp885zrhaetukji88naeygfjm1t
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2150A180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796919381-366760
X-HE-Meta: U2FsdGVkX1+wYORwZyTo7F6WBZCvsYT1L4uDxmatz8VoCiNtY/tVXfgXIke14///3O4881f+y+QC93/XnT0Ryn02GLW4yVqrNQ+QpRodbzoVHZ7cN1Fu7AMjetD3zG5uYfnqXHBhiNfAz/HPgc4GkXo4lEqfuGVjKSVGI6clGlul8b9fB2B9Pt+euy0wRzxxa0CThMOg5G7lSINA8C+5NmZlZDySxKTfk9OfCoXaHGfFG0I7g2k2YONMMBA581TEMm95N1P8ST8PxvqrNOPBYLsBnugWY9wHgvyZv/vJGea883fI/yQIrVOpqwJfhHnDA1/XOlrDBrBr87SWPiwhJfkZhc05FH6y5/d4NZaRLSNjmkEuHLXFOqLolnZU/VhWoQz2Dy+60t1IY/VRKS0zZmOdfaWolU/YPPzRRPpSBkx6OryvjxOmZrtGdJS2X/RR3VaRRTw23Ug8SXgkEGIUczLKdPp1o9XJKDmcXo7fUTgBNbMBmXc1ovn4CotLiOOkeJmu5EHoub14vID/iEvFweAz9esr+yOuBjs4MUrKxgxq9z6+MKS/F11wLW2r43vKoDbFhQNfqhz8fGnMxtbffI+sjlKRuj+xLsDzTIEQTwcIPLLc0irqsLgg5un42bAbmC3sg+ZAOGL/997UoHzKGZLe6lyzpuPuT6CadQHb6JwlSy2gYm1xoYZcKQiTde7SfynScXLC59QFKhgOWA+EhU7rk88nm/TLc9pVayThkQH2pyiymzxkmr+CAcpsd+zu83JxtFX0rjawz85SvRqId4j7n5Eks/KutFjMcD5qpyHHX7mmNhOm5WYsXjkDojQ7HmlyVQGm1Bz0El+eE3ENIO9d4UKaJ1+JdfGGaSAX2FSRtCD7bdOu48LBMSzum05sZ7yO20bZy+iK/I+OQ92JAk00gkj0gd7iGNt7zjpEfQLZr9G/Ac+fwAXAdVqHbmSINrgC6rwARzBX399FDBv
 iMfbpMYv
 TGQdJLpN9rnjJ1cAPqaL74ntNjL9LTw3jUa7lIKd0170E6kaV4iGwBE6bpObpGxaMdX9jfLpMKQNWm3THbrtQ4WSow3dKEoX3n/SFj32FHUWYJxOzHI9GyW4A+qKbvEbIyh9zMSX9Nidwp7qXch+GIbugJAyedEwPExKkOPaic4PgJ09KycY71w5W2jkYGe71dG3qK0T7KVv8RN815KjqWFnfBK0TkmWyTlrdL67gTwMSvlU1eq9l6Teo9xHPGr+ltR/fC5P3ZufcxN8dKJhM0IHUlQ1/Egdc7aIuH89FDMUCKQaFzi4hTIVZppeuvQ9mZY7jgm69GzrAqXevO7UUdCq1OKdlt62PEc85/6Shy+sAnDVw6NtS4lTk31TZInGJXym0r2ZSLTayOnUW+p2ybOl6NmutVDDLb0Vt7S82JU27pyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 06:31, Nam Cao wrote:
> This slightly changes the tracepoints' semantic. For instance, before, the
> tracepoints are also triggered on erroneous faults; now they are only
> triggered for successfully-resolved faults. But it is unlikely that anyone
> cares about that.

I *really* care about these.

This means that if the architecture code screws up, we can't see it on
traces any more. Things like errata handling, spurious faults, or wild
user accesses no longer get caught by tracing.

To me, an an architecture maintainer, that's basically all the good
stuff. It's exactly what I need tracing *for*. I need tracing as close
as possible to the hardware event delivery.

I can't tell you how many times I've used this mechanism and the
*current* (before this patch) tracepoint placement to find and fix
things. I guess we can go back and add a new tracepoint to replace the
old one of this goes in.

I applaud moving things in to common code. The intent here is great. But
the implementation and impact makes me sad. IMNHO, this is a sign that
there is too much arch-specific code between hardware event delivery and
the core mm code.

The current structure is backwards:

	#PF => arch_page_fault() => handle_mm_fault()

It needs to be:

	#PF => handle_mm_fault() => arch_page_fault_bits()

Or at least a _very_ thin arch-specific wrapper that gets to
handle_mm_fault() as quickly as possible.

