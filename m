Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AEFF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPBCSHos
Received: by kanga.kvack.org (Postfix)
	id 0AD516B05EC; Wed,  2 Dec 2026 04:46:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 084716B0638; Wed,  2 Dec 2026 04:46:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F03266B0641; Wed,  2 Dec 2026 04:46:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CD6336B05EC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:46:35 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C901D120239
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:46:34 +0000 (UTC)
X-FDA: 85498563108.30.2E2D520
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 3725D1C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:46:33 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dPBCSHos;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204793;
	b=R80TvBs20jTJrK+FAasC0Zsui0m6DmDJeztHKB04vL3m3j9/TJUJPTYSDhUrVSHfGaPFVk
	sUnwhNiGWnLpx6DNSQqt3rz6+tHPrGcMXo5P45+uaNYZdINAGybNicakqeWL3sx5NuzCMN
	4jnTizXmnvxdHMFoUcMVgF3dyIxtytk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pNWG15Tgu5fPfTLsyFVCDWLTHo4Za6LvIvcz7di1Ebg=;
	b=k6RvQtTdrCquJzfXvGIn5qLs1S1Lt1bPuQTOTWIm80AN3PogDjCWsbD5vHCEGN2nkEK9d+
	nA6pOZxLPM55/p5rXpYTL8f7TC7ifz/7Px+/3B/2WjWWXWq2Jm19cGL09425bfSpQfXmuU
	DKROSkJsj1sBIdalggr8+hvj7DfaTRI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dPBCSHos;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DD9645040;
	Wed,  2 Dec 2026 09:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEB91F00893;
	Wed,  2 Dec 2026 09:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204792;
	bh=pNWG15Tgu5fPfTLsyFVCDWLTHo4Za6LvIvcz7di1Ebg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dPBCSHosj2EWdomVUCyyGk+b+p3+O7PIG2lGbFr4cToJvB3TmwOsdj7owO3jkPRpW
	 dgUUu17NpdfrygZ32NtSqTJcUIaShzfRL8CHN2Y7wVHwcXZqB38YWUCG8XOfaDv0Gf
	 8LFX42NhoVcpT5Ho9BY6B+5BAr9DAM/kYrLNPDcTSdCFhsBZcyQ1ZNOskwwBv4cLSh
	 wanP2PuZNGV/rsXqJBXPr+V7lyTgxbfpLuIJc2rdvO3Ap03zh+21uLAxkeKE/yo22U
	 Up6R32pjeEyNrQPlP/GdA5uBN2K9d7AYaw+kl4B0oph83oJXeFkPwPUaxtEiADlwIs
	 yca48OjnUvJXA==
Date: Wed, 2 Dec 2026 10:46:23 +0100
From: Christian Brauner <brauner@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Hellwig <hch@lst.de>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/7] mm, fs: handle memory.high overage in buffered
 reads and writes
Message-ID: <20261202-entgleisen-erlitt-seelenruhig-b2b94243cd9b@brauner>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
 <20261122024737.2741569-4-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261122024737.2741569-4-shakeel.butt@linux.dev>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 3725D1C0008
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 7gnc831jiakj16w7omwjh4jhkfy7nm8r
X-HE-Tag: 1796204793-649631
X-HE-Meta: U2FsdGVkX18dgOEeEETLxF0USt95ur5hMW0vFtL4NoNIv4WHs8xZcAS6kgFuHAYMpJ7SrikEkcoPfbWJibDoCY96oWmR2agNxXTwZO9sZqYkYCWC7RH018D1aw3Lm09+XBqPj7uv3G5MENZ+6fOIoiS59kBk4VM4BAQZIcz7dialCzxOPNWiM8rS87rpBnfQQrhzs3iQ6LiJzYHOuKk8H1zzFFRQVZ8Jbyz8jlJOhiZ8RE2rePBGAJm+OF5kbvqV2/PU/11oXtBCgqbkR1uzhLfCjiNe7ze9kiPzmeyk5QrSfcvkIlGRaMiHBWLQJ6TRVR/U+PGZgFv0tGiKQHAgV751YcORDeB17Y8m8DL38IBh/ia6ImA67QihNcziSyR00X5mUOY5k6aqnuzqz2mCafZ5ElS70at97xvOeNbrJq0mPFCo22OR9BugCcKJetdMPesbS3fdBB3esx2SryfWnW5iWVDKEwIyoxxVDCWNnx227s3e1LHzqbuxWgYWKN9p1JuQ9ElU0dDxkxGQQkWe3lVKtbY01NDcxH72o7ktmLEYLtBPT/LibLx1f0OGz0lin55AvdBlykXTOGbVTezr6Hc3UFbIotAOJwRkPQyKqDcqEmronBKxPt+7OMOY+LAYs0UtgPJt+epPMPv/1Y9SKDMUDhfavo1qU+JQyM42EO36DdUeke8zPHcasTjIXycQdMpwYDGuRWdedXJ2ykYUCEotYbeQfhhb1mQMTOTKe+9kWzIx/9y0lLVvWTGhkqOLiJgvmVvN1d1Y36K0D2qcac60zb2/4qgpiQxP6mkRAGUpU/tDSjx0rDvfA5GPGOIcAkKYPGcUVUmd/cKIJJsgrLS/sBdRJvtH1PybeQfZ/GUWbiFjcFm8BZgPQqlCbls7VzBKswPOOJKLBfHCg/7Zzb0nJFBeUg6+CafEGaoT+OpHbGv4Tkr97xEJgL/P9wsND0eqM3xv6izKCOYHFSI
 TccjEsw5
 I+NyFp7hSuoASImzFX4gbpxrwhymlBZ5Dgryk2ruke0AV84qNEccJZxfQU9MlTbt+1Zuzw/6NRQ1JW3mL8FLX+7cB/ubg+M30bV/E4gvcc6/hQN/RiCBfWoFiVbFGShkzC1d2Nhh99wrmMWsIY2O/ouuVzRTfqZx15RqlJOkSzvF+ns5MZZoS1hXtQOB6MXPZ0q9BRr2rULVMIfiC46dHbFeL85HeoM52fCUMZLGOQakgE6JkDNYqmfsf5lwl2u8dJRU+ZbbSialZbKfo7660Gep3fu4iAsO13QDP3gcM6EpH6pTH7R7ZfvyphoTZSuu8oxt4pW0bD3QWJUBPPuq6hkj22oE0aiSuseaoIT2khRBkvF0ddegHKgw/iX4XuilqsEfGfi3K3hg3MOwSDYDTgPRhSX0I73z6/RHMQc/tbk2iIZHL/PujMFuTOy1umI8E0RXvY+Qj2wsYgXd3/F4jb6LlW1ZIKb5+oMj9ipediWv0vhl8+ApQjFTTw+6skvK99+GLcjeWbc4T+RPN60tITWPoyyiKxmOMf21mcWcLTd2SLqg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 21, 2026 at 06:47:33PM -0800, Shakeel Butt wrote:
> Writers hold the inode's i_rwsem there, and dirty throttling already
> sleeps under it.
> +		/*
> +		 * A large write can charge a lot before the task returns to
> +		 * userspace. Handle memory.high overage here too.
> +		 */
> +		if (!(iter->flags & IOMAP_NOWAIT))
> +			mem_cgroup_over_high_throttle(high_gfp);

Seems fine to me. Christoph should take a look though.

