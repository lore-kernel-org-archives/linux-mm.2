Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4E99606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/DRDLTF
Received: by kanga.kvack.org (Postfix)
	id E67CA6B05CC; Mon, 14 Dec 2026 18:18:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E40AD6B05CD; Mon, 14 Dec 2026 18:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D56846B05CE; Mon, 14 Dec 2026 18:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 67D306B05CC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:18:14 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 04C081605A7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:18:13 +0000 (UTC)
X-FDA: 85544154108.03.3A03604
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5A24820006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:18:12 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O/DRDLTF";
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797290292;
	b=ajR0LOpcGdTpNFUSPOE1IAlYVilQQSv/CkQYEXyoLrh9NoyO9S0cWWRhMNtex3HXkCdV/j
	qt+kVWj4FPSqdVnoD9/EuHQHaYpUSzOO73wz0xJGZy+kSbEkd1fHjJz5F7Ei1Q/8xoqgxW
	wvBM8XGI6u2UsphDHGaT2cbZxqH2MAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797290292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=beOfE+VYEH9K6E9onpur8dNTGowFX3QtaKCbNowoF4o=;
	b=Md0kuQ9djoUu2n6eU0SvGR0d1yc98tM9sW+13qsAYwBmI9awxeldCGAFqNAblDTkYdGkCD
	0aNVDVwa1o4Lskz6MbqXT9dTOKhBsWVUlrrRUUvQAQ3XegknRulCMZ7ZzRasqGjzrWZjYL
	1Lrgt5KGsaA+9/HvhJidEFur0rhoH/Q=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O/DRDLTF";
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DEC64423A;
	Mon, 14 Dec 2026 23:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C888E1F00936;
	Mon, 14 Dec 2026 23:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290291;
	bh=beOfE+VYEH9K6E9onpur8dNTGowFX3QtaKCbNowoF4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O/DRDLTFV8rJrtgBwntUU+CoWQex3zgLeIb/QP62n7stOYkG/R5XspR4W7F2I8HNh
	 OJljT+CEB485u0pywf5kICX63tsK/yN17fHDZSvQ3sWQ/Kx04/oMqNVH2CGWH1TPVP
	 vV5oxcKSO/X+RgG+rMrtG4vKiQ0zmduRBfhqzdcBcTP0iTGuAG9OxypjEw4Ct7mF+q
	 4BmAT3inppEVppuhyJxRdrx3Qa2/RvuzOQr8IdqwLp1+e5NT70CrVCdbd8akL66obR
	 Qn9LtikjTBfX5fpSiNePpBRJAyvI+S94VXaKUJJ5wOHTNgFSmSLzlqmu88qCSD72Rd
	 Zow7Tzv+g92NQ==
Date: Tue, 15 Dec 2026 00:18:05 +0100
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
Message-ID: <20261215-decken-erzwingen-schmolzen-924408a3e1da@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5A24820006
X-Stat-Signature: t89q9zcaet5ysg6yz3wcgtnzzab3gkhk
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797290292-524122
X-HE-Meta: U2FsdGVkX18tQQ7T87jl/T7UTbvyF/BxLmQwXRtYsWU42xpnpNUHZoPm/IB9/ez8z4wqY+qwcQhBWueJXRpId39NYNi9i2eUVpwGOC+1oJzGN423fAC7XibnNLCN+qQkqG/WVCzS+NbSrSHpGpn+hcKVnUu91DoWLJ4PQTjBj0NTRYMVAWSMWdQ6YW4N8e2fAHCBS2aDjTRdA/EX9wCM24x1tlZKz5Q97BoDavEXFRVMHfoxyrtX6hdi3B1Sd2rAL2TIjiXDkN8OEWFIDWckSvPCbfTUiSSGowNDsB7xkgbeiwsX6iVsb96PK1n5AwaCTbGvd/BzcHxCCrjmhmuTKiM/Sku3wU5oZhhJM61z4EfwrFdAZjb51Nil2T/alO72BFB39Gy1G++NStbyfv/FuWP+QwGfLG/RtgGeYxWF/0IjstFFGOVuc9L/65Fjocx0kPyV7/7ghpfJl8jhHPppAi3RowkYTJnstRKlQyQC1ssv3qWw2LVnL74V5ffOi8UUVRpsLrUacaFqIWHqlGgc5h4zNZ7QLUWKoMbIJmCCdTQWjnPVJxQjA55zbZa4r8hlgdjtQT6e5UY1QVYUoqFMSW6J4itinkfeBkJVeLAugSuHPOHAgOB0rYgfuLImb63fR8nLsV43TO306ni74lDJYU7lFCf3MG36Ale8zCPCR4XVJE5xTrn/2wQQVkXgvwVa3lbeDA4b+LadBg891QusqQVG821FhCADGrV1oTjSOaUipxYY+qs1P75VxMON7AVCrSfUWjxDS+e1tlFnPS+e69rpZNRJBZy3GpqiZDEadU/pa48Kxr2JE4gW+/PHjVoOmd5yKfjkhkHxBejAGLmk4ZJrpzqpV8Ln+d0IRdlsC90n0FlDrR7zEvpKktkQG5hPuSZHD0cmSgQ7rL66l7soDoczACQi2CAbCfBCQKWxydhYiDsfmnX4yp2f9HMip9kXkwxDbhwnyP9XmsWkK6s
 KEFS7dyW
 9lpDyw5tT1J5xMFaDwus9bJS3OYZpJX55jbhlYV1g5rwaFMkugaCdXLTu0zDDWp/lQ3ASCmbbVX4k3diW4bYLlyScu2jzgaOhFBwH6/OOHJoFBt40ncMXWwYgPufAzjj6sdUP86vdt2Er15hCQWUIT8xcnTGr9S0/09ibgQHKnVuHZ0BsV0vYKrKByljSlMue2PQ/kYiXfP0VEhAse31t6o7r3Zh1HG37v2OEK8EpaFCEJfWmkE2DWUGWPXX/E2ZlLPjcKYbfoKVjCfX1fXgqIQgdj+qZlD/u3qhjqj8br/fcapKBtqCtUoE9dN2BA6FIh5Nh03eqfr8/f2UL5CSSWPdLgbf5xf3MZHO9K949D8xGb3bV92ALu2riRVEXMKEw3wQArvWBSN7EV8c9ZSo49NF324h740JPdQjAwJY2GLb41SI6GUuSkPa1fRH/3zefc4LeFzgaNqbTQNuo4Xb+tZ+MF7Ezfw75W/j+h8hFgkUJPOAR6M3132gL9oJ7TN1ZWR3gO//7yQT4y6o40m6KPn5HOxuCvj1k7px+4b9nY6K63Q5UF/xTpWu7rLjLtoSCx8txilnF8GJC05idi1W0rKmGd566TMI+m6a/49k1zB4ZWO2fouV5qjjH081kuSm6Q/5Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:13:32AM +0100, Christian Brauner wrote:
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> > 
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
> 
> I already fixed that. This is part of my ongoing big exec_update_lock
> rework in https://patch.msgid.link/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org
> You're Cced there as well afaict. In any case, after my pull request for
> v7.5 land and the exec_update_lock work linked above lands for v7.6
> nothing holds exec_update_lock over anything anymore that involves page
> faults or other unbounded fs work such as closing or revalidation of
> files. I can also pick it for v7.6 up to you.

Oh, forgot:

> >  - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
> > hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
> > wraps security_setselfattr() in the mutex "just as
> > proc_pid_attr_write() already does". But security_setselfattr() does
> > memdup_user() internally, while proc_pid_attr_write() copies before
> > taking the mutex. So the locking was copied but not the order. This is
> > exactly the "people keep reintroducing these" problem.

That's a whole different beast. Basically we still hold cred_guard_mutex
for ptrace around all of exec. It is the worst offender of all locks
that exist in the kernel. It basically spleeps completely unbounded over
everything including closing of files. It's not salvagable short of
removing it and it has deadlocks with ptrace(). But the fact that it got
new users is a cardinal sin.

