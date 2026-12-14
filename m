Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA320606A695
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh1yRao5
Received: by kanga.kvack.org (Postfix)
	id 4D3486B05D8; Mon, 14 Dec 2026 18:39:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45D486B05D9; Mon, 14 Dec 2026 18:39:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3263B6B05DA; Mon, 14 Dec 2026 18:39:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E5BF26B05D8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:56 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 733141A0B9B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:39:56 +0000 (UTC)
X-FDA: 85544208792.18.D1F89EF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id C9F8C1C0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:39:54 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hh1yRao5;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797291595;
	b=duVbmrEEKpDh4va+hzfS4UKQXAurkvwOgJLj2+rSxEh7m/fqvcuoM+Q0/6b1E1O5xpzHBv
	/tuPHSKvRydixNKtX/chybKgAJG4Wtf2U7Vvo6jsp0pwwdKlVNtnizD11OqKxkgCRKPwXC
	fkYUK5/rcVUxDoUVjVIRfFdLrrY8Oxs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797291595;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SqYMW8pGiaGUAcb6PzarBi31xW2IEEsW/XSYSdC0YdM=;
	b=uIEtdQzEs3dw0G0HeTfBcoip9abrIdH2DwSpubRCacPJTGaWv3x7722uCzYPE8uzFqPzLt
	44KQYFKVdadu7sIo5zfll5smmS1kHOnmewXaLmdjGaROJMBynYvTmRCLpSzBlesu7pMlFA
	8BorSCFyGOy4CuOSaN2YSDvI88t5fzo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hh1yRao5;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B7AD414D1;
	Mon, 14 Dec 2026 23:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD151F01805;
	Mon, 14 Dec 2026 23:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291593;
	bh=SqYMW8pGiaGUAcb6PzarBi31xW2IEEsW/XSYSdC0YdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hh1yRao5iuxKbJcrN6+fI27hv3tCI6rkvfwYsbK2pIEBuyNjpOM4sjUxEBxRN6nHA
	 qAHEm2PQY61fdq03Atl/S+fWId1wicjCFaH64Xo1FASWZRKI8neOyTIel9SbhahU3M
	 r9qdh8ODpnSi7ckXBO2KmjEftXNsqHJIdtWt3F9IitRcu/IJ02Mxs+vuNZIa74X/ut
	 5027lePN/F2STsyJ4yNzkCnljZBjHwzrEi3gplFUSTPOcowERSQEMJtU4kQbCXgcGS
	 KmPyA0GYU+7QvdyTg7b9a8YUGoHhT++i50fqK7u65IRc4vhFOlUwPL8Jx+MTyPl4zN
	 EJqV66YOtzpXA==
Date: Tue, 15 Dec 2026 00:39:47 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C9F8C1C0011
X-Rspam-User:
X-Stat-Signature: heeen36nkjr6im5xg4h3egnr1s4g5oae
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797291594-718072
X-HE-Meta: U2FsdGVkX1/vC9xQVKGnsZeFKqaJrCnUPS8uFXxAXIh4TKAYdI05lPwQPAovAS+Dv2PH0/Dr2o/9RZ72+hFjOZBzL11pK0qTY/xxmFNct59ok2VECH3EJqvGy5xQLwJruX7USwJHmWL13O0kNMKQu83kvK4afn2ucVumLQCa6sulQN14eC+J1cVt37N2+FvDuToLYHso4UAKZekR2kztnWd4fDgTVEDhCQS2DkRvoahPzMTApJA+zkiRUxownrO2Zftc8mFJCkuxyFEw4mzadgRHpvw/1HGXvEdDoitWZJbgYCfZnMlMfLBjVS/ek1nlAN+oGpqFnNk2pia+qCLE4Y2d6XWwZhFybAZQvKI6uwHDYMGOkuMTnWulbWDSLAZX0Xu9gxgzfRaMDagCRgm1DcWgOBaaTMw3S6fTOMyWh6rQmmRVXIuWcpQMNf6PhDl7dl4ejejeaUYGZUDcAMzxucAzzLZt3syeREQY1r7BE6XQnPVvK1RNmASkkI0v2UEFQ7xSJviymNToWq54092wpkFrNl7j9HVuXKuutJoO8I5B1IvlEwh/eYyjT2eakCtD1FA5GPab97ePvXIvpzS7FQqG9r4OFT8wiqaT66Gno9EHrI1El2TxlHxzRUqd/CHAv1/v8DT4kWDvjI8ZrGAjJ9mVozRbC/7I1PhNIBW6igw4eMiItRR/99/uV6onSkfrYxm+pMCy42WcwV19Ye67XU2s6izGmwRUI23+zfNYpOCphfYkifPjoFGOotGtenTjVFau2gIBAME4Gdla6jVftnJlcQ07DSfYhMTPv0KV6uibOUXGAiUVth/x1s2YJrWgL/Hd/0nP8zqhr/W8Vxjez9Oon5ilLqyyLfqnHZkEbUm3+qa1ctgMVb3GUnIuZZX60vBv6nZfYPfN0/9sEjex5keUHeJtn/IttSXQIpwZnOHU6JSu1ugh4YkhATCUC1tRvehcB5a5O/UsxMlxEks
 uGL25Pjd
 P6DEHG1lHbuW80rrZkv64QN8GGkHC1wUi62SiIYO4/6RZP/zuCrwvx6QOI1+i7M7MsUXcrX8bltP16KHQl3kiMnje+v9MRbdoLrOKTP5YK9Lw1Pq2NGSfwRW3Sd4qd38FW8RSMrg5ph5ASvpqCA0X4W8ZyUiicHVtVTBAD1YN4eAExeFc9vfSmx6QWbtlYc/TcFzpP+n/xQvVt6g0S12UIub1y185E65MINng4lWlKE4sd+UJ93zxCDwSIV+/+b0LJNe8cq2gtcV5RvZ6ro3GtuDXlX5OApOjqKj0rWHpzehFYqv+VZzJtc4IsuC/ZlI/0o6WIlCQD2rzMQ49CzZA9+9gQmZaXwhtT0XOvkf+t2Tmg6/MxyLyHKQWttDPN8/CZQXXuFNPY2WHZDSp8fB7XkI3ibng/FVLRaQAt3QY5RGh+GJt1KoHO7CxIuDcqZIKXlLbtqFBefTEFHp7qxgpkOsvSok1myYuyj75VBQPje3jbTNDCPokfJ8fVkuwjP6xLJebIxCseuOnj44ofMwGRrhOvM0Lub+H1vKZgd4VSWg4uBg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:36:00PM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
> >
> > On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > > Look what it also points out based on reading your notes:
> > >
> > >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > > readlink_copy() while holding the target's exec_update_lock. name[] is
> > > already a stack buffer, so the fix is to move one line after
> > > up_read(). Christian's planned lockdep marking of this lock would
> >
> > I already fixed that.
> 
> Yeah, the point was not that it was a bug - the point was that the
> tool ended up able to flag it.

Right, nice.

