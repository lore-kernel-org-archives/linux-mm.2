Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AF1B606A333
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RhO08N0J
Received: by kanga.kvack.org (Postfix)
	id 71D626B00EF; Tue,  8 Dec 2026 19:59:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F4CC6B05B0; Tue,  8 Dec 2026 19:59:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60A5E6B05B1; Tue,  8 Dec 2026 19:59:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3993F6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:59:44 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AA3398020D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:59:43 +0000 (UTC)
X-FDA: 85522637046.18.7969FDB
Received: from mta0.migadu.com (out-64.mta0.migadu.com [91.218.175.64])
	by imf16.hostedemail.com (Postfix) with ESMTP id 87E2D180003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:59:41 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RhO08N0J;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.64 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796777982;
	b=jJIkZPeEOnN0hBKpjXy9p0LIoYx06Zl4JGYflZMEJLT3bkT4abMBuAhSIyIQig3pRU+ZDb
	eUFSsjHRy320SYsBl/bs6N4KabFAQUaY6k4wWk5Uf7hso+Gj5eaLM/+5yfyMjCDM89qlED
	CPr2z+rt26XD8hbXB2J5cllkljfwebc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796777982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mLJ4xLM36emdLt4OsWKSqMD67CuExOX9rSSlK8YtKvA=;
	b=7ItGKOuj+/CZLRA5fg71QuVwjRCBBDkfObXwGCcgqzbO93SIDp/nrga1NF4Lv8zoB/eQyx
	rGrpmTKow1/KQwLcc5RVwT5UQSH4BIYinhCFc+jGvdlkFKsdrR3IDtWP3bLmOo1MXBBEls
	tRb7/U++HQb7dvnxkH9DVgJ9Q+WH5A4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RhO08N0J;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.64 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PZt7opmv+GM8/CnSnm0Kd5V0VFEjZz/kK7+brE0APTI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796777979; v=1; x=1797382779;
 b=RhO08N0JlKnTFcq8g6vMbBoyEHDXEorsNNIIrNJ69TX75KedhZN8TlmPZda6Tl10e1cc1x+0
 +FqxDIy7urqbKaRpPF90ELJIKmy1SUPp553+y1V/seyOFzOdPgK44PMq5o2NKn2KD9kVw5TU9nN
 IWciNPFgrQFrVclSGtZ6Y5Jk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id dcc8da2d9bf9c558;
	Wed, 09 Dec 2026 00:59:39 +0000
X-Mizu-Trace-ID: dcc8da2d9bf9c558
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 16:59:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <axikwmKE7NPXTaYl@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-12-shakeel.butt@linux.dev>
 <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
X-Stat-Signature: msyzg4999br9owkem7qzjet3try37e5p
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 87E2D180003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796777981-697669
X-HE-Meta: U2FsdGVkX18AqyBj9DOJlMYcTsknd1rtMf7bwt/Vnjooz+UMI3KSqu+BMo6r6MEU6vB+Otr8tUNHFR1n6sFfFkHBUKivdhSi15pSx/dmOch45pACvWcpGH98rYAq7EBJQfQpjKWiNnmV02x43dFR2kFKtvW7J/tnHt/fwxLoKqa0m441DkWXWW55IW44Lx7ozcF8wLyT3X4CGPheil+bGWRZSC1povdSOKBiHRvRsIIrx5viosGuxzxlEnnq1fgUdAPlV4ugGCZ8mav0sPg/pF6Z6KWf5QmR9VtLuO/b1RvFmQyt60xn3I7U3TZS8hNSPxJOz2ElO78QJHxs+WYROhrY6E2I3UoSs99895sTqA18GjacdLprzzVgHCe7k0BuIzsomZhkM/4hcAjSHrZH14PRH6jNVlBjiT0G9pBFLGRmYVM/eDevBol3d7CoN1SLIKtCEX2Q/ggtkvIGaTwuHdBl5Q2AtGsG4fnRl5dvxgdmGFk0g2cbvEjEd2PfuTch0NtQL65KGrkDcTm5wEqVxXV79CIk/W4iupbkhMHj9oyDMVI2hj1sM7NU2YIOYovQag3DfTHrGCd77QEd5VGs75oRHlMIVU9q8hdaXlGM0/f8yaXBPJXAA89pQ1LEhEdXCCFUVbITuMXrkrnItmEDb1U8In2bm8pebn9QXNKfAFAcb4T5NoRWcQWAnKutww8Plw8zIcM4gMClM9NVx6OdMkXZkf6GFh235BXtGdTcnkLKBOBpcmsJjMDQRLAmtwVtviG7zel53D9uXntnRiRIMNQcbBXrNg5dtWc4Bmaieicc0FSXS1gKi6MzNlwMQyEZtBl+CwuFNDGacQukBdvHiXMxO39szE0V26v8lCOscCkgngW83tuafipu+kAjPa0A2gZuPQfWxfe2x+SMJV4WGVDtgVSVpeddJQeCfJW/J9HTivuBaL6a0AGGLHlWWpEjlIdIN7/9gu8qfVNKj40
 aNIje20L
 /UF3f8P/FJGrs08tI9W8gllntIWQR4d7DEGY0AxdsQ1L7BwBCjOluutAOayH9L35WSlBDImtiiLKX4FJKvUH9zm1K7EFwYHa/JRrxcD+O54ur79D5EoeeWYyxigSVVLORi0IVpkvhLHEFI04HUSRqdQEX8w2YFmjII6SkE07sQTQuUQDyF2NCnKsQ0vJwnm815/cTTcEbsQW4UcRXwY8oY7qpPKrWFk0DlruaJMZgMLZNHaf0+7TZwYidnZTeghMqhxASWlTQQm40/XFbcMkaWIA2EW9VI+xAifEUr5MsGmDBDnMhZVa00hThEjx9DLIo+7aP7oO05/AeIToRL7w9oK3DPsFk6vV21LkATi89dMBmHLyk/16gia5mR7sSKlTD2JGbu7zyfxbEUXKQpDnDUJOIyIlWlMLkO09hwirKfcRbkzATSYdjdA8mv6Qw503Ikd+BqTPtEryITVsDg8+ZCbKthGVjMmoxefVz0EsjrdOaGz6bBnr9tP9JFQMuCMuVtbHEOFnDNRaj2PUjVJHJk8fxRldDnMPJXi+iZS+f2Duh+ioRZMwtK6IDHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:14:03AM -1000, Tejun Heo wrote:
> Hello,
> 
[...]
> 
> 	/* cgroup_kill() */
> 	do {
> 		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
> 		/* walk the subtree */
> 	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));

After thinking some more, the above loop has no limit. Is that ok? Any move
inside the subtree during a walk causes another walk. A killed task stuck in D
state can still be moved, so someone can keep moving such a task and cause the
cgroup.kill caller to never return.

I don't want to fallback to cgroup_mutex here. One option to avoid retries is
when a task moves from one cgroup to another inside a subtree that is being
killed, kill it at the move. However we will need to force the kill otherwise a
pid namespace init can avoid a kill (this was identified by your review on v1).

Which one do you prefer? Keep re-walking or the kill at the move?

