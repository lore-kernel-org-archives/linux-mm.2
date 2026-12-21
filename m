Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDC54606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 08:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIK4UCem
Received: by kanga.kvack.org (Postfix)
	id C39236B05B3; Mon, 21 Dec 2026 03:11:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC2DB6B05B5; Mon, 21 Dec 2026 03:11:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8AA86B05B6; Mon, 21 Dec 2026 03:11:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 45FB86B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:11:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C1B05A94F1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:11:32 +0000 (UTC)
X-FDA: 85567270824.03.0000F45
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2AE054000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:11:31 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CIK4UCem;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797840691;
	b=osXHvTzCjEBsEx0d2H95+ru1ZpTNJOJaizo5QxK6mQF8MKxUtxdWwKgOq+BgRFYQQEMHnm
	dFqZbbvVfIjsZXrSwz3uBZHuUyGdd9A7Yb9cr05P6AT98o40HXDtGEJLQY6+awj/+Cf41Z
	A4j1uscWJqAPMpswaP2S4f+HMuOb2LM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797840691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l3uMrC6wZPrJjxPb2BLzUt2bvTHY607/n01MDiykeY8=;
	b=E5C4/Sm3xfBubBzjR+c5L1IrrdZl3z6Oe0mMxbBkORuVtkMPBo/PXYY4eo3mVokgnejRQe
	yfBiYr3oYUWlocK3Hti1Fl2W0BZ8RCb72zsf3WVgz2BhH0sOrp55sGvGUVCQyDIJVMPoau
	48EXBpXJZnXW2X/Ze7RIbPJ2JJjvsLg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CIK4UCem;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29B1843C86;
	Mon, 21 Dec 2026 08:11:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F061F000D9;
	Mon, 21 Dec 2026 08:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840690;
	bh=l3uMrC6wZPrJjxPb2BLzUt2bvTHY607/n01MDiykeY8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CIK4UCemCMevu/F9eniGbzjvyYfYqxuOZXaWpuvrNhJ42xsUoXHpjihq0wdX7hvMo
	 sy88E2BFnovlY4AEkPaK7i3hfTURVfprTJi8cpiooGhTBRCtvQ8PKi3n1k/U6SpOBn
	 HyvCFk6X5vQR/yhDRJWYV3+g8+6mFjjNlLd4Q/DdgImA+hZ2elLeEn8ZD7q83Ionrp
	 j5OkW97PllvDAK2iXaNoVASC8OlbvdkQEPE/FYb4E589MC13ljVNPreZOumyvvm+YV
	 tIPbMgIkqwl3UR0bOzkmKeWn7eF1WkK3Kxi6H89c+ug6vJVoujItnwnzGKEQw1Zsu+
	 OBIpiVwkMFfdQ==
Date: Mon, 21 Dec 2026 09:11:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <20261221-spielplatz-letztendlich-boxkampf-03e9bed143b3@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
 <ayE141yVBHzTEt52@gremlin>
 <ayE53ie-R8kvX1Sq@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayE53ie-R8kvX1Sq@gremlin>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: utumnm1ihyhfmt1qpxncfn5xu9yby8p4
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2AE054000A
X-HE-Tag: 1797840691-532202
X-HE-Meta: U2FsdGVkX1+5bC2FH/XTQAK5fv4ECucK8T1/Ow/pdTs5w3yDgARxgXja6DFNtDeN6QZh5HU4ew2t6p9Tzeuak5Sw2YN5dm1zd0kqGwnuqvXrQ/BqXYTxOHcu0rFYPrTumz4wl+UNV2X3iZ0CnxCcpcdw9XqFeoOLscR/E9XY+lmetWQiBkKqCl74+Mz+50W/yFJ//Nmm7zr1c7sIRmL3TF6fiaJwnM4sbZmAT/bKgfRGXSHoYuBaiG7JSKJ/YRcZq3oT8dvsDPPUgwMtL+vTNS2oY6HbVCNeKLrQ+pPCMZbc2L8bJollFh6UieO1uXcl3dva43lyVbWBJIfFZLHdrTnu1ODeYycW9OmrYucj/tvvAv5CGc1hMst1V3j1GdEWqkLUNGRNjRxFnL26Vx5lQta67jPox9lvq3IoLcHGjAvk/8XXVkQ/jqWM5+QbfT+IF4OHNrLN79mFlg2vtoJgo6kuXe6z+hKj7YvCndoLMxwMZNGUVcVjWkUOjeT7O2S3lW1RveSzH9U/pKM34z/o5sm977F3JHvMvJGNTajVfbB0gcQ1bCOBxy9dkcycdJDdG2fOnMH286Q1fIRYelRyDBAnIEP0w7U5WOo+YUh5XOXl5R2Qhmp3EsoAw8PncSZR3nyFjk7Z1M3b3WABhbzCofAC9Fb3X3/zW8rFVgUdT/fQeoQrWxQopxdDYccv06XFeDPHzjG1WnvA+K8dhMeS9lylXEBp018CM24XVdWMOJAMd4GuHeYUToc2qPnVO6c98kknQeqk3EK/DUxkHWRsqWbW2JndE8mOM9bZOzv94Nc/0jbMs/v9/Jgf6STNT+SHWESmT2JN9LClZNIE+HiWCYeeA2DlymZqpnH6JS1m56Szo6nD/Ab/bhWVYNcDVQRkCLn59kJNRCY/5vJFOUhzjOA3FOMt+bPcPuuHfVMGW1HpEiIolPEIDESBj6olPVZuJv4Ohwtnuf+w7JggcdE
 lm0xABgb
 tfst5Ue45oPpwB/8qhjHumQBD/qN2PdHV1Iq1dI4AJEa8uQxqpFXkItegxy1vs5vtRjJWvbmLovVUcSIM349uCrFI6s4R/ws2bEbnKCNMC8ocu5UTRtTn7egkjTxoCT8bxGxzRDEgaqQo6h4D6gApm/5JffL+K4gPW+ScUrzHzrytR80qCNtolLVoUqcXmw9sq6Sn5D2/1nD9JFcZhCv73LoKbYgz4wPWBIddpltQrt4b/MKzhg976/dobyxmVm9G7OxyCVpZKti4JkO0AOEHQaCixFSs2dWMMeeVg/8WU+ygrGxJguLEQCTWYJ5upafZFSDJFiFSFDEQcOASCRb9pXyTrUJpY+beVCPhuUynjcKZetKV//V0KrnXaSE9C0mC/7Hnl3RkelJHsLtDZAAgfwHd6Y2KLXYK6vKlkrUHAZFAiscsAMdT5y23VoEr/XLcCOToltdraXgouEWuAbUWR+xwrWNWOp3cyfBBB3xkDsH4cKr0zJuaYMcvKugoAZSLirGkE7IUI9UPJp4ywW2RmQWi2lbnmAJeKa1ex17qvBtGrHpzMFj/AGVDA2HTssoyaJ+Vpw9TdMLnll0mpJ4pGztkuUDZCfp457rK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:41:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 15, 2026 at 12:54:50PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> > > might_fault() takes mmap_lock for lockdep and so does everything else
> > > that may fault in user memory, e.g., gup. And whoever waits for
> >
> > I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
> > _really_ have to mention VMA locks here, as it's what most modern systems are
> > using for userland page faults now.
> >
> > might_fault() -> __might_fault() does:
> >
> > 	if (current->mm)
> > 		might_lock_read(&current->mm->mmap_lock);
> >
> > Which all the userland faulting should call ahead of taking _either_ the VMA
> > lock or mmap lock.
> 
> Oops, no, wrong :) my fault for not checking, only for the kernel.

I'm still wresting with the precise semantics of all of this.

