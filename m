Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A55C606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpk6UTmk
Received: by kanga.kvack.org (Postfix)
	id 6F2126B05B3; Mon, 14 Dec 2026 17:45:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A3276B05B4; Mon, 14 Dec 2026 17:45:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B97B6B05B5; Mon, 14 Dec 2026 17:45:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5F106B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:45:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0C5BC14054D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:45:12 +0000 (UTC)
X-FDA: 85544070864.26.2FE7D0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 66BA51A000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:45:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gpk6UTmk;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797288310;
	b=TEX42m6hiS8UW2yXkt6kCJN1Rc+LxUPFrE0L6sK5ImzWadYDJBxiIjnrySvbDA4BxeoYHI
	IW4DHr1m59ULhiRTaSRcKfY8pMELNe37ek9nFvJdZC8RF9oX+KQp+KBbc9Fr7OjcnfZeNO
	w4sbH1KO1/iJzJRdU1wwE2LEX8JeGJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797288310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f5Ht1XW8bTYirImQgwVmYdb5RzlNebDlHMHBamYcK1o=;
	b=oSGUVdjP3AZ2mFAzqjHYZl7kPzXu9Whv2y7PiUpRsudfMo1gErGvBXXQzwtyG07HRCbkvr
	5OiHnneL0hFxnlRNNBPE6MXSeXxXBHlS+m8BnMwVCqKwtO57pA/jRGzmHHSWWKia4tZweX
	riWhKV3GpxF9ZUFOflkcDKrzd7Z8V3E=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gpk6UTmk;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C84CE61DA3;
	Mon, 14 Dec 2026 22:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C521F00936;
	Mon, 14 Dec 2026 22:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288309;
	bh=f5Ht1XW8bTYirImQgwVmYdb5RzlNebDlHMHBamYcK1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gpk6UTmkdBzr6vLOeKulls9JLiTx6W9sMcKucTYEzLBFgz1rmJyjunbyPnIr9drbv
	 Bu4TZn/UgaHx5HjuyuTEPiG9XKiPCKVRpEzJwa8wjdlbEi0JaDY214Hjijnp5yP+zn
	 8oIuiLv8096ZvypUd5GsagidmddXYG3YmwOXIt5q8v1/Onz9CJH1EyhvGH5OX8BVc2
	 G+xETMG/95EgvNO+kB/4jQQuUXlWNrHd+o8GU4W+/LCoULQ/9ePxSPe+s1TYZ1cWJW
	 s1Gk/kGHbyOdpcHs3fdzjBoPqXEQsI9G/dSr6ScekJ0fnkLlSfFE8pilGbofjwYe9Q
	 4nQNfdcHpJSog==
Date: Mon, 14 Dec 2026 23:45:03 +0100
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
Message-ID: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Stat-Signature: 8axzrs3fkq5gp5k66ss7j8ky1mmo97fr
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 66BA51A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797288310-81750
X-HE-Meta: U2FsdGVkX184mIo/+9XWCz3rZtJhzsZ19hymAHc8pLtZ4iLtm85RJOA21GpIHbxZngShTbm97sJELsbgy+ZH37a5EV9abhjIPyJari9ge3Cv8K1u0LeSdlSM4Lqc3kgTCyYNvvCN+HHFb9Whdrp5SwJX4tqWkJWlMmBWZTL5O9FluNDf5WBKy937LuAsUUHkCGw5qcnssKQuFy+xgpkB1pOTBnlFkq4gdMWHKgjHS9VdYObX9RCmMq16oDalvC+hMUWfRdKo7K3kSbaTi5FdpmIuNgoaj3JOk54YYHkWvL9kGaTJzwkBJhPcFNXyNW1WXk3fLApyjy9fEFiVaSM2WeHpSY08t4uZmZrAmzVaXMzfj8uioksH8cfW00y+dM+YVIIAPD4bBj2ss78p5LasnPBcJvJLspFWgvn7EUqWtrkfwsMyRx17u9jX7neI7mueC4k4jbRXAoYP88WDWck/geGhftpeUFyteskr0lieFQUdR9/VbOW+2pih4VUWcHddDa85mDyZ9qQe2i/Y9u5Xek8NES086G903j356wghNyeyeJX7af7VeyWNMrBHd8thTc0or5ATtMvWsP6wKTDlolTQOHHSeLP3CK/PtSwPN2F7tKa0NVigWs8Wi+MJ3lkzxiDWW4jKYuLD0reZZXnB+yrrR80g9OCyGd4PTpgXxXZGNU12/W3J5VStWz6xGlYZMP/46UPsyeTQ3RAIY9tHY+gPRkq5z85C+bwH4lmzBfT3MmHVR9/KqwspESD+blY9Yp7wWq49KRMDtTv7ulsdDt8NzjJ8uWRO6B2kTt4enJrAIm9IKKt4yv92r681aOx3ij/cfTYChsA4QuL8XtuNckZjZGKT1PCbMpi9xtTyj2dJE7v8TiyTR+Da0C3vJOPeMsLlTgGral5AqD1R6x3OK3IATx4NYkRdkuYCpdGbIk6knjeqWEMYBfd6yiV62ZNl6hSTwAzhUuWV6qHuka8
 38rEz8AS
 br3m3mriCFAw7traNxLgysRd/6+lf1DTv2FMGKsOU4kgR6PpXwaen+qrNN78vIdgjU4QkDgiCoVPPJwYkUGEDFhXQ8/Ma5v//TZHOflqgulmyvy8nvHcbzXPJNu7o9BLLsQDtd00kHKmle67D7guK4M0AyqQCF2pQrz7Y6YX0fWDPJ4TcUZ0e7l309XLBvUl9Gyll8vPdrGJhq+XnXuK8N+RaYkx3yRqKgzbkc2wLc4reoLXIuIrQuKGv2RzcGkuuOoV946DI2FGL39c308vuNoBm+BPzK8wJ1bH0F5YJcINc6U4ksgsB2hWJieo0yYRQDCzMS/JDlTfPgsgtgYwpKj/pZVd6osw2r4r7C+A7gy9KKevzU+avSprf5ycb1+ze6GrCg876Qo9KBvaNcVemu9ak4nZwzmP/SNtLe8MgS8rLtQu/ZdIZIN+Fj+Nj4kt6Png7qx26RWa0Dy1pVw86qxixnwdEGjKRWCNQ2277QbvNtX4kQj8sZVC8QlQ0CIehOy11NMBKfP3qJjQhuHYlFtwc7LwssdY+nPm+HVksxPQHIRU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:26:43PM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
> >
> > It would be great if we could get this. But I have zero idea how likely
> > it is that this gets done in a workable state in a reasonable amount of
> > time and I'm swamped enough as it is.
> 
> I've wanted a "specialized cscope for the kernel that knows to follow
> indirect branches" anyway.
> 
> Something that is more of a text grepping tool than a compiler, so
> that it generates call chain graphs that are independent of
> architecture and config options.
> 
> I asked claude to prototype something, with your "user copies under
> namespace_sem" as a first hacky trial.
> 
> I'm expressly limiting it to our normal "operation structures" kind of
> model for indirect branches: not trying to do anything truly generic,
> but something that recognizes our common "VFS function pointer" kind
> of patterns.
> 
> No guarantees. But I feel this is the perfect kind of thing for our
> automated overlords to help with before they kill us all.

Great, if you're doing this I'm all here for it.

